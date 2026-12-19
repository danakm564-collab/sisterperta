package com.unej.sisterforstudent.config.util;

import android.app.Activity;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import android.widget.Toast;

import androidx.core.content.FileProvider;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * In-App Over-The-Air (OTA) Update Manager for Sister for Perta.
 *
 * 4-Stage Pipeline:
 * 1. Fetch version.json from primary + fallback URLs on app launch.
 * 2. Compare server versionCode against installed PackageInfo versionCode.
 * 3. Download APK directly into internal filesDir/updates/ with dialog + notification progress & SHA-256/PackageInfo verification.
 * 4. Check REQUEST_INSTALL_PACKAGES (API 26+), auto-resume install in onAppResumed(), and open via FileProvider for in-place upgrade.
 */
public final class OtaUpdateManager {

    private static final String TAG = "SisterOTA";
    private static final String DEFAULT_PRIMARY_URL = "https://sisterperta.vercel.app/version.json";
    private static final String DEFAULT_FALLBACK_1 = "https://github.com/danakm564-collab/sisterperta/releases/latest/download/version.json";
    private static final String DEFAULT_FALLBACK_2 = "https://raw.githubusercontent.com/danakm564-collab/sisterperta/main/public/version.json";
    private static final String DEFAULT_FALLBACK_3 = "https://sister.cure.my.id/version.json";
    private static final String DEFAULT_FILEPROVIDER_AUTHORITY = "com.unej.sisterforstudent.fileprovidermg";

    private static final String PREFS_NAME = "sister_ota_prefs";
    private static final String KEY_PENDING_APK_PATH = "pending_apk_path";
    private static final String KEY_AWAITING_PERMISSION = "awaiting_install_permission";
    private static final String NOTIF_CHANNEL_ID = "sister_ota_updates";
    private static final int NOTIF_ID = 48192;

    private static final int CONNECT_TIMEOUT_MS = 10000;
    private static final int READ_TIMEOUT_MS = 15000;
    private static final int DOWNLOAD_READ_TIMEOUT_MS = 30000;
    private static final int MAX_REDIRECTS = 6;

    private static final Handler MAIN_HANDLER = new Handler(Looper.getMainLooper());
    private static final AtomicBoolean CHECK_IN_PROGRESS = new AtomicBoolean(false);
    private static volatile boolean checkedThisSession = false;
    private static volatile boolean dismissedThisSession = false;

    private static volatile ReleaseInfo cachedRelease = null;
    private static volatile File downloadedApkFile = null;
    private static volatile WeakReference<OtaUpdateDialog> activeDialogRef = new WeakReference<OtaUpdateDialog>(null);
    private static final AtomicBoolean DOWNLOAD_IN_PROGRESS = new AtomicBoolean(false);
    private static final AtomicBoolean DOWNLOAD_CANCELLED = new AtomicBoolean(false);

    public static final class ReleaseInfo {
        public final long versionCode;
        public final String versionName;
        public final String apkUrl;
        public final List<String> fallbackApkUrls;
        public final long apkSize;
        public final String sha256;
        public final boolean forceUpdate;
        public final List<String> changelog;

        public ReleaseInfo(
                long versionCode,
                String versionName,
                String apkUrl,
                List<String> fallbackApkUrls,
                long apkSize,
                String sha256,
                boolean forceUpdate,
                List<String> changelog
        ) {
            this.versionCode = versionCode;
            this.versionName = versionName;
            this.apkUrl = apkUrl;
            this.fallbackApkUrls = fallbackApkUrls;
            this.apkSize = apkSize;
            this.sha256 = sha256;
            this.forceUpdate = forceUpdate;
            this.changelog = changelog;
        }

        public String formatChangelog() {
            if (changelog == null || changelog.isEmpty()) {
                return "\u2022 Peningkatan performa, stabilitas, dan pembaruan tampilan.";
            }
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < changelog.size(); i++) {
                String item = changelog.get(i);
                if (item == null) continue;
                item = item.trim();
                if (item.length() == 0) continue;
                if (sb.length() > 0) sb.append('\n');
                if (!item.startsWith("\u2022") && !item.startsWith("-")) {
                    sb.append("\u2022 ");
                }
                sb.append(item);
            }
            return sb.length() > 0 ? sb.toString() : "\u2022 Pembaruan versi terbaru tersedia.";
        }
    }

    private OtaUpdateManager() {
    }

    /**
     * Entry point called from HomeMain.onCreate() and Login.onCreate().
     */
    public static void checkForUpdate(final Activity activity) {
        if (!isActivityAlive(activity)) return;
        if (dismissedThisSession) return;

        // If we already fetched a newer release during an earlier Activity transition (e.g. Login -> HomeMain), show it now!
        if (cachedRelease != null) {
            long installed = getInstalledVersionCode(activity);
            if (cachedRelease.versionCode > installed) {
                showUpdateDialogIfPossible(activity, installed, cachedRelease);
                return;
            }
        }

        if (checkedThisSession) return;
        if (!CHECK_IN_PROGRESS.compareAndSet(false, true)) return;

        final Context appCtx = activity.getApplicationContext();
        final WeakReference<Activity> actRef = new WeakReference<Activity>(activity);
        final long installedCode = getInstalledVersionCode(appCtx);

        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    List<String> urls = getVersionCheckUrls(appCtx);
                    String jsonBody = null;
                    for (int i = 0; i < urls.size(); i++) {
                        String url = urls.get(i);
                        if (url == null || url.trim().length() == 0) continue;
                        try {
                            jsonBody = fetchUrlAsString(url.trim(), installedCode);
                            if (jsonBody != null && jsonBody.trim().startsWith("{")) {
                                break;
                            }
                        } catch (Throwable e) {
                            Log.w(TAG, "Check failed on " + url + ": " + e.getMessage());
                        }
                    }

                    if (jsonBody == null) {
                        return;
                    }

                    final ReleaseInfo info = parseReleaseInfo(jsonBody);
                    if (info == null || info.apkUrl == null || info.apkUrl.length() == 0) {
                        return;
                    }

                    checkedThisSession = true;

                    if (info.versionCode > installedCode) {
                        cachedRelease = info;
                        MAIN_HANDLER.post(new Runnable() {
                            @Override
                            public void run() {
                                Activity act = actRef.get();
                                if (isActivityAlive(act)) {
                                    showUpdateDialogIfPossible(act, installedCode, info);
                                }
                            }
                        });
                    }
                } catch (Throwable e) {
                    Log.w(TAG, "OTA check error: " + e.getMessage());
                } finally {
                    CHECK_IN_PROGRESS.set(false);
                }
            }
        }, "SisterOTA-Check");
        t.start();
    }

    /**
     * Entry point called from HomeMain.onResume() and Login.onResume().
     * Automatically resumes APK installation once user returns from "Install Unknown Apps" Settings.
     */
    public static void onAppResumed(final Activity activity) {
        if (!isActivityAlive(activity)) return;

        SharedPreferences prefs = activity.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
        boolean awaiting = prefs.getBoolean(KEY_AWAITING_PERMISSION, false);
        String pendingPath = prefs.getString(KEY_PENDING_APK_PATH, null);

        if (awaiting && pendingPath != null) {
            // Clear awaiting flag immediately so user is never stuck in an infinite Settings loop
            prefs.edit().putBoolean(KEY_AWAITING_PERMISSION, false).apply();

            File apkFile = new File(pendingPath);
            if (!apkFile.exists() || apkFile.length() == 0) {
                prefs.edit().remove(KEY_PENDING_APK_PATH).apply();
                return;
            }

            if (canInstallPackages(activity)) {
                prefs.edit().remove(KEY_PENDING_APK_PATH).apply();
                launchSystemInstaller(activity, apkFile);
            } else {
                OtaUpdateDialog dlg = activeDialogRef.get();
                if (dlg != null && dlg.isShowing()) {
                    dlg.setReadyToInstallState("Izin pemasangan belum aktif. Tekan Pasang untuk mencoba lagi.");
                } else {
                    Toast.makeText(activity, "Izin pemasangan aplikasi belum diaktifkan.", Toast.LENGTH_SHORT).show();
                }
            }
            return;
        }

        // If a newer release was fetched during Login -> HomeMain transition and not yet shown
        if (cachedRelease != null && !dismissedThisSession) {
            OtaUpdateDialog cur = activeDialogRef.get();
            if (cur == null || !cur.isShowing()) {
                long installed = getInstalledVersionCode(activity);
                if (cachedRelease.versionCode > installed) {
                    showUpdateDialogIfPossible(activity, installed, cachedRelease);
                }
            }
        }
    }

    private static void showUpdateDialogIfPossible(
            final Activity activity,
            final long installedCode,
            final ReleaseInfo info
    ) {
        if (!isActivityAlive(activity)) return;
        OtaUpdateDialog existing = activeDialogRef.get();
        if (existing != null && existing.isShowing()) return;

        OtaUpdateDialog dialog = new OtaUpdateDialog(activity, installedCode, info, new OtaUpdateDialog.Listener() {
            @Override
            public void onUpdateClicked(OtaUpdateDialog dlg) {
                // If already downloaded & valid, jump straight to install
                if (downloadedApkFile != null && downloadedApkFile.exists()
                        && isValidUpdateApk(activity, downloadedApkFile, info, installedCode)) {
                    proceedToInstall(activity, dlg, downloadedApkFile);
                    return;
                }
                startDownloadAndInstall(activity, dlg, info, installedCode);
            }

            @Override
            public void onLaterOrCancelClicked(OtaUpdateDialog dlg, boolean wasDownloading) {
                if (wasDownloading) {
                    DOWNLOAD_CANCELLED.set(true);
                    cancelNotification(activity);
                    dlg.dismiss();
                    dismissedThisSession = true;
                } else {
                    dismissedThisSession = true;
                    dlg.dismiss();
                }
            }
        });
        activeDialogRef = new WeakReference<OtaUpdateDialog>(dialog);
        dialog.show();
    }

    private static void startDownloadAndInstall(
            final Activity activity,
            final OtaUpdateDialog dialog,
            final ReleaseInfo info,
            final long installedCode
    ) {
        if (!DOWNLOAD_IN_PROGRESS.compareAndSet(false, true)) return;
        DOWNLOAD_CANCELLED.set(false);

        final Context appCtx = activity.getApplicationContext();
        final WeakReference<Activity> actRef = new WeakReference<Activity>(activity);
        dialog.setDownloadingState(0, info.apkSize);
        showDownloadNotification(appCtx, 0, true, "Mengunduh pembaruan Sister for Perta\u2026");

        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    File updatesDir = new File(appCtx.getFilesDir(), "updates");
                    if (!updatesDir.exists()) {
                        updatesDir.mkdirs();
                    }
                    // Clean old updates to keep internal storage tidy
                    cleanOldUpdates(updatesDir);

                    File tmpFile = new File(updatesDir, "sister-update-v" + info.versionCode + ".apk.tmp");
                    File finalFile = new File(updatesDir, "sister-update-v" + info.versionCode + ".apk");

                    List<String> downloadUrls = new ArrayList<String>();
                    downloadUrls.add(info.apkUrl);
                    if (info.fallbackApkUrls != null) {
                        downloadUrls.addAll(info.fallbackApkUrls);
                    }

                    String computedSha256 = null;
                    String lastError = "Gagal mengunduh pembaruan.";

                    for (int i = 0; i < downloadUrls.size(); i++) {
                        if (DOWNLOAD_CANCELLED.get()) {
                            safeDelete(tmpFile);
                            return;
                        }
                        String u = downloadUrls.get(i);
                        if (u == null || u.trim().length() == 0) continue;
                        try {
                            computedSha256 = downloadFileWithProgress(appCtx, dialog, u.trim(), tmpFile, info.apkSize, installedCode);
                            if (computedSha256 != null) {
                                break;
                            }
                        } catch (Throwable e) {
                            lastError = e.getMessage() != null ? e.getMessage() : "Koneksi terputus saat mengunduh.";
                            Log.w(TAG, "APK download failed from " + u + ": " + lastError);
                            safeDelete(tmpFile);
                        }
                    }

                    if (DOWNLOAD_CANCELLED.get()) {
                        safeDelete(tmpFile);
                        return;
                    }

                    if (computedSha256 == null || !tmpFile.exists() || tmpFile.length() == 0) {
                        final String errMsg = lastError;
                        cancelNotification(appCtx);
                        MAIN_HANDLER.post(new Runnable() {
                            @Override
                            public void run() {
                                dialog.setErrorState(errMsg);
                            }
                        });
                        return;
                    }

                    MAIN_HANDLER.post(new Runnable() {
                        @Override
                        public void run() {
                            dialog.setValidatingState();
                        }
                    });

                    // Verify optional SHA-256 checksum
                    if (info.sha256 != null && info.sha256.trim().length() == 64) {
                        if (!info.sha256.trim().equalsIgnoreCase(computedSha256)) {
                            safeDelete(tmpFile);
                            cancelNotification(appCtx);
                            MAIN_HANDLER.post(new Runnable() {
                                @Override
                                public void run() {
                                    dialog.setErrorState("Verifikasi integritas SHA-256 gagal. Coba unduh ulang.");
                                }
                            });
                            return;
                        }
                    }

                    // Atomic rename .tmp -> .apk
                    safeDelete(finalFile);
                    if (!tmpFile.renameTo(finalFile)) {
                        safeDelete(tmpFile);
                        cancelNotification(appCtx);
                        MAIN_HANDLER.post(new Runnable() {
                            @Override
                            public void run() {
                                dialog.setErrorState("Gagal menyimpan file APK di penyimpanan internal.");
                            }
                        });
                        return;
                    }

                    // Validate APK archive, packageName, and versionCode
                    if (!isValidUpdateApk(appCtx, finalFile, info, installedCode)) {
                        safeDelete(finalFile);
                        cancelNotification(appCtx);
                        MAIN_HANDLER.post(new Runnable() {
                            @Override
                            public void run() {
                                dialog.setErrorState("File APK tidak valid atau tidak cocok dengan aplikasi ini.");
                            }
                        });
                        return;
                    }

                    downloadedApkFile = finalFile;
                    showDownloadNotification(appCtx, 100, false, "Unduhan selesai. Siap memasang pembaruan.");

                    final File readyFile = finalFile;
                    MAIN_HANDLER.post(new Runnable() {
                        @Override
                        public void run() {
                            Activity act = actRef.get();
                            if (isActivityAlive(act)) {
                                proceedToInstall(act, dialog, readyFile);
                            }
                        }
                    });
                } finally {
                    DOWNLOAD_IN_PROGRESS.set(false);
                }
            }
        }, "SisterOTA-Download");
        t.start();
    }

    private static String downloadFileWithProgress(
            final Context appCtx,
            final OtaUpdateDialog dialog,
            String urlStr,
            File destFile,
            long expectedSize,
            long installedCode
    ) throws Exception {
        HttpURLConnection conn = openConnectionFollowingRedirects(urlStr, installedCode, DOWNLOAD_READ_TIMEOUT_MS);
        try {
            int code = conn.getResponseCode();
            if (code < 200 || code >= 300) {
                throw new Exception("Server mengembalikan kode HTTP " + code);
            }

            long contentLength = conn.getContentLength();
            final long totalBytes = contentLength > 0 ? contentLength : expectedSize;

            MessageDigest md = MessageDigest.getInstance("SHA-256");
            InputStream in = new BufferedInputStream(conn.getInputStream());
            FileOutputStream out = new FileOutputStream(destFile);
            try {
                byte[] buffer = new byte[16384];
                long downloaded = 0L;
                long lastUiUpdate = 0L;
                int lastNotifPct = -1;
                int n;
                while ((n = in.read(buffer)) != -1) {
                    if (DOWNLOAD_CANCELLED.get()) {
                        return null;
                    }
                    out.write(buffer, 0, n);
                    md.update(buffer, 0, n);
                    downloaded += n;

                    long now = System.currentTimeMillis();
                    if (now - lastUiUpdate >= 120L || (totalBytes > 0 && downloaded >= totalBytes)) {
                        lastUiUpdate = now;
                        final long dlNow = downloaded;
                        MAIN_HANDLER.post(new Runnable() {
                            @Override
                            public void run() {
                                dialog.setDownloadingState(dlNow, totalBytes);
                            }
                        });
                        if (totalBytes > 0) {
                            int pct = (int) Math.min(100, (downloaded * 100L) / totalBytes);
                            if (pct >= lastNotifPct + 4 || pct == 100) {
                                lastNotifPct = pct;
                                showDownloadNotification(appCtx, pct, true,
                                        "Mengunduh pembaruan (" + pct + "%)");
                            }
                        }
                    }
                }
                out.flush();
            } finally {
                try { out.close(); } catch (Throwable ignored) {}
                try { in.close(); } catch (Throwable ignored) {}
            }

            return toHex(md.digest());
        } finally {
            conn.disconnect();
        }
    }

    private static void proceedToInstall(Activity activity, OtaUpdateDialog dialog, File apkFile) {
        if (!isActivityAlive(activity)) return;

        if (!canInstallPackages(activity)) {
            SharedPreferences prefs = activity.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            prefs.edit()
                    .putString(KEY_PENDING_APK_PATH, apkFile.getAbsolutePath())
                    .putBoolean(KEY_AWAITING_PERMISSION, true)
                    .apply();

            dialog.setReadyToInstallState("Aktifkan izin pemasangan sumber ini, instalasi akan lanjut otomatis.");
            Toast.makeText(activity, "Aktifkan 'Izinkan dari sumber ini' lalu kembali ke aplikasi.", Toast.LENGTH_LONG).show();

            try {
                Intent settingsIntent = new Intent(
                        Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                        Uri.parse("package:" + activity.getPackageName())
                );
                activity.startActivity(settingsIntent);
            } catch (Throwable e) {
                try {
                    activity.startActivity(new Intent(Settings.ACTION_SECURITY_SETTINGS));
                } catch (Throwable ignored) {
                }
            }
            return;
        }

        dialog.setReadyToInstallState("Membuka pemasang sistem Android\u2026");
        launchSystemInstaller(activity, apkFile);
    }

    private static void launchSystemInstaller(Activity activity, File apkFile) {
        try {
            Intent intent = new Intent(Intent.ACTION_VIEW);
            Uri uri;
            if (Build.VERSION.SDK_INT >= 24) {
                String authority = getStringResOrDefault(activity, "ota_fileprovider_authority", DEFAULT_FILEPROVIDER_AUTHORITY);
                uri = FileProvider.getUriForFile(activity, authority, apkFile);
                intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            } else {
                uri = Uri.fromFile(apkFile);
            }
            intent.setDataAndType(uri, "application/vnd.android.package-archive");
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            activity.startActivity(intent);
            cancelNotification(activity);
        } catch (Throwable e) {
            Log.e(TAG, "Failed launching installer: " + e.getMessage());
            Toast.makeText(activity, "Gagal membuka installer APK: " + e.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    private static boolean canInstallPackages(Context ctx) {
        if (Build.VERSION.SDK_INT < 26) {
            return true;
        }
        try {
            return ctx.getPackageManager().canRequestPackageInstalls();
        } catch (Throwable e) {
            return true;
        }
    }

    private static boolean isValidUpdateApk(Context ctx, File apkFile, ReleaseInfo info, long installedCode) {
        if (apkFile == null || !apkFile.exists() || apkFile.length() < 100000L) {
            return false;
        }
        if (info.apkSize > 0 && apkFile.length() != info.apkSize) {
            Log.w(TAG, "APK size mismatch: expected=" + info.apkSize + " actual=" + apkFile.length());
            return false;
        }
        try {
            PackageInfo pi = ctx.getPackageManager().getPackageArchiveInfo(apkFile.getAbsolutePath(), 0);
            if (pi == null) return false;
            if (!ctx.getPackageName().equals(pi.packageName)) {
                Log.w(TAG, "Package mismatch: expected=" + ctx.getPackageName() + " got=" + pi.packageName);
                return false;
            }
            long archiveCode = getVersionCodeFromInfo(pi);
            if (archiveCode <= installedCode) {
                Log.w(TAG, "Archive versionCode not newer: archive=" + archiveCode + " installed=" + installedCode);
                return false;
            }
            return true;
        } catch (Throwable e) {
            Log.w(TAG, "Package archive validation failed: " + e.getMessage());
            return false;
        }
    }

    private static HttpURLConnection openConnectionFollowingRedirects(String urlStr, long versionCode, int readTimeoutMs) throws Exception {
        String current = urlStr;
        for (int hop = 0; hop <= MAX_REDIRECTS; hop++) {
            URL url = new URL(current);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setInstanceFollowRedirects(false);
            conn.setConnectTimeout(CONNECT_TIMEOUT_MS);
            conn.setReadTimeout(readTimeoutMs);
            conn.setRequestMethod("GET");
            conn.setRequestProperty("User-Agent", "SisterForPerta-OTA/" + versionCode);
            conn.setRequestProperty("Cache-Control", "no-cache");
            conn.connect();

            int code = conn.getResponseCode();
            if (code == 301 || code == 302 || code == 303 || code == 307 || code == 308) {
                String loc = conn.getHeaderField("Location");
                conn.disconnect();
                if (loc == null || loc.length() == 0) {
                    throw new Exception("Redirect tanpa header Location.");
                }
                URL nextUrl = new URL(url, loc);
                current = nextUrl.toString();
            } else {
                return conn;
            }
        }
        throw new Exception("Terlalu banyak redirect HTTP.");
    }

    private static String fetchUrlAsString(String urlStr, long versionCode) throws Exception {
        HttpURLConnection conn = openConnectionFollowingRedirects(urlStr, versionCode, READ_TIMEOUT_MS);
        try {
            int code = conn.getResponseCode();
            if (code < 200 || code >= 300) {
                throw new Exception("HTTP " + code);
            }
            InputStream in = new BufferedInputStream(conn.getInputStream());
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            try {
                byte[] buf = new byte[4096];
                int n;
                int total = 0;
                while ((n = in.read(buf)) != -1) {
                    total += n;
                    if (total > 262144) break; // 256 KB safety cap for version.json
                    baos.write(buf, 0, n);
                }
            } finally {
                try { in.close(); } catch (Throwable ignored) {}
            }
            return new String(baos.toByteArray(), "UTF-8");
        } finally {
            conn.disconnect();
        }
    }

    private static ReleaseInfo parseReleaseInfo(String jsonStr) throws Exception {
        JSONObject obj = new JSONObject(jsonStr);
        long versionCode = obj.optLong("versionCode", -1L);
        if (versionCode <= 0) return null;

        String versionName = obj.optString("versionName", "");
        String apkUrl = obj.optString("apkUrl", "");
        if (apkUrl.length() == 0) apkUrl = obj.optString("downloadUrl", "");
        if (apkUrl.length() == 0) apkUrl = obj.optString("url", "");

        List<String> fallbacks = new ArrayList<String>();
        JSONArray fbArr = obj.optJSONArray("fallbackApkUrls");
        if (fbArr != null) {
            for (int i = 0; i < fbArr.length(); i++) {
                String s = fbArr.optString(i, "");
                if (s.length() > 0) fallbacks.add(s);
            }
        }

        long apkSize = obj.optLong("apkSize", obj.optLong("size", 0L));
        String sha256 = obj.optString("sha256", "");
        boolean forceUpdate = obj.optBoolean("forceUpdate", false);

        List<String> changelog = new ArrayList<String>();
        Object clObj = obj.opt("changelog");
        if (clObj instanceof JSONArray) {
            JSONArray arr = (JSONArray) clObj;
            for (int i = 0; i < arr.length(); i++) {
                String s = arr.optString(i, "");
                if (s.length() > 0) changelog.add(s);
            }
        } else if (clObj instanceof String) {
            String[] lines = ((String) clObj).split("\\r?\\n");
            for (int i = 0; i < lines.length; i++) {
                String s = lines[i].trim();
                if (s.length() > 0) changelog.add(s);
            }
        }

        return new ReleaseInfo(versionCode, versionName, apkUrl, fallbacks, apkSize, sha256, forceUpdate, changelog);
    }

    private static List<String> getVersionCheckUrls(Context ctx) {
        List<String> urls = new ArrayList<String>();
        urls.add(getStringResOrDefault(ctx, "ota_version_url_primary", DEFAULT_PRIMARY_URL));
        urls.add(getStringResOrDefault(ctx, "ota_version_url_fallback_1", DEFAULT_FALLBACK_1));
        urls.add(getStringResOrDefault(ctx, "ota_version_url_fallback_2", DEFAULT_FALLBACK_2));
        urls.add(getStringResOrDefault(ctx, "ota_version_url_fallback_3", DEFAULT_FALLBACK_3));
        return urls;
    }

    private static String getStringResOrDefault(Context ctx, String name, String fallback) {
        try {
            int id = ctx.getResources().getIdentifier(name, "string", ctx.getPackageName());
            if (id != 0) {
                String v = ctx.getString(id);
                if (v != null && v.trim().length() > 0) return v.trim();
            }
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    private static long getInstalledVersionCode(Context ctx) {
        try {
            PackageInfo pi = ctx.getPackageManager().getPackageInfo(ctx.getPackageName(), 0);
            return getVersionCodeFromInfo(pi);
        } catch (Throwable e) {
            return 0L;
        }
    }

    @SuppressWarnings("deprecation")
    private static long getVersionCodeFromInfo(PackageInfo pi) {
        if (pi == null) return 0L;
        if (Build.VERSION.SDK_INT >= 28) {
            return pi.getLongVersionCode();
        }
        return (long) pi.versionCode;
    }

    private static void showDownloadNotification(Context ctx, int progress, boolean ongoing, String contentText) {
        try {
            NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm == null) return;

            if (Build.VERSION.SDK_INT >= 26) {
                NotificationChannel ch = new NotificationChannel(
                        NOTIF_CHANNEL_ID,
                        "Pembaruan Aplikasi",
                        NotificationManager.IMPORTANCE_LOW
                );
                ch.setDescription("Progres unduhan pembaruan OTA Sister for Perta");
                nm.createNotificationChannel(ch);
            }

            int smallIcon = ctx.getResources().getIdentifier("ic_small_notif_logo", "drawable", ctx.getPackageName());
            if (smallIcon == 0) {
                smallIcon = android.R.drawable.stat_sys_download;
            }

            Notification.Builder builder;
            if (Build.VERSION.SDK_INT >= 26) {
                builder = new Notification.Builder(ctx, NOTIF_CHANNEL_ID);
            } else {
                builder = new Notification.Builder(ctx);
            }
            builder.setSmallIcon(smallIcon)
                    .setContentTitle("Sister for Perta")
                    .setContentText(contentText)
                    .setOngoing(ongoing)
                    .setOnlyAlertOnce(true);

            if (ongoing) {
                builder.setProgress(100, Math.max(0, Math.min(100, progress)), progress <= 0);
            } else {
                builder.setProgress(0, 0, false);
                builder.setAutoCancel(true);
            }

            Notification notif = Build.VERSION.SDK_INT >= 16 ? builder.build() : builder.getNotification();
            nm.notify(NOTIF_ID, notif);
        } catch (Throwable ignored) {
            // Gracefully skip if POST_NOTIFICATIONS is not granted on Android 13+
        }
    }

    private static void cancelNotification(Context ctx) {
        try {
            NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null) nm.cancel(NOTIF_ID);
        } catch (Throwable ignored) {
        }
    }

    private static void cleanOldUpdates(File updatesDir) {
        try {
            File[] files = updatesDir.listFiles();
            if (files == null) return;
            for (int i = 0; i < files.length; i++) {
                safeDelete(files[i]);
            }
        } catch (Throwable ignored) {
        }
    }

    private static void safeDelete(File f) {
        try {
            if (f != null && f.exists()) f.delete();
        } catch (Throwable ignored) {
        }
    }

    private static boolean isActivityAlive(Activity activity) {
        if (activity == null || activity.isFinishing()) return false;
        if (Build.VERSION.SDK_INT >= 17 && activity.isDestroyed()) return false;
        return true;
    }

    private static String toHex(byte[] bytes) {
        StringBuilder sb = new StringBuilder(bytes.length * 2);
        for (int i = 0; i < bytes.length; i++) {
            int v = bytes[i] & 0xFF;
            if (v < 16) sb.append('0');
            sb.append(Integer.toHexString(v));
        }
        return sb.toString();
    }

    public static String formatSize(long bytes) {
        if (bytes <= 0) return "";
        double mb = bytes / (1024.0 * 1024.0);
        if (mb >= 1.0) {
            return String.format(Locale.US, "%.1f MB", mb);
        }
        double kb = bytes / 1024.0;
        return String.format(Locale.US, "%.0f KB", kb);
    }
}
