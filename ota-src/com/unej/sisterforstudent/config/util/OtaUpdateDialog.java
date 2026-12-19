package com.unej.sisterforstudent.config.util;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/**
 * Dark Botanical themed in-app OTA Update dialog for Sister for Perta.
 * Built programmatically to avoid XML resource ID coupling across apktool rebuilds.
 */
public final class OtaUpdateDialog {

    public interface Listener {
        void onUpdateClicked(OtaUpdateDialog dialog);
        void onLaterOrCancelClicked(OtaUpdateDialog dialog, boolean wasDownloading);
    }

    private final Activity activity;
    private final Dialog dialog;
    private final boolean forceUpdate;
    private final Listener listener;

    private LinearLayout progressContainer;
    private View progressFill;
    private View progressTrack;
    private TextView tvStatus;
    private TextView tvPercent;
    private TextView btnPrimary;
    private TextView btnSecondary;

    private boolean isDownloading = false;
    private boolean isInstalling = false;

    public OtaUpdateDialog(
            Activity activity,
            long installedCode,
            OtaUpdateManager.ReleaseInfo info,
            Listener listener
    ) {
        this.activity = activity;
        this.forceUpdate = info.forceUpdate;
        this.listener = listener;

        this.dialog = new Dialog(activity);
        this.dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        this.dialog.setCancelable(!forceUpdate);
        this.dialog.setCanceledOnTouchOutside(!forceUpdate);

        View root = buildContentView(installedCode, info);
        this.dialog.setContentView(root);

        Window window = this.dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            WindowManager.LayoutParams lp = window.getAttributes();
            int screenW = activity.getResources().getDisplayMetrics().widthPixels;
            int maxW = dp(380);
            lp.width = Math.min((int) (screenW * 0.90f), maxW);
            lp.height = WindowManager.LayoutParams.WRAP_CONTENT;
            lp.gravity = Gravity.CENTER;
            window.setAttributes(lp);
        }
    }

    private View buildContentView(long installedCode, OtaUpdateManager.ReleaseInfo info) {
        // Outer Dark Botanical Spruce Card (#162D27 + #2E584B border, 20dp radius)
        LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(20), dp(20), dp(20), dp(18));
        card.setBackground(makeRoundedRect(0xFF162D27, 0xFF2E584B, dp(1.2f), dp(20)));

        // Header Row: Logo + Title + Version/Size Badge
        LinearLayout header = new LinearLayout(activity);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);

        int logoId = activity.getResources().getIdentifier("ic_header_login", "drawable", activity.getPackageName());
        if (logoId == 0) {
            logoId = activity.getResources().getIdentifier("ic_launcher_round", "mipmap", activity.getPackageName());
        }
        if (logoId != 0) {
            ImageView ivLogo = new ImageView(activity);
            LinearLayout.LayoutParams lpLogo = new LinearLayout.LayoutParams(dp(44), dp(44));
            lpLogo.rightMargin = dp(12);
            ivLogo.setLayoutParams(lpLogo);
            ivLogo.setScaleType(ImageView.ScaleType.FIT_CENTER);
            ivLogo.setImageResource(logoId);
            header.addView(ivLogo);
        }

        LinearLayout titleCol = new LinearLayout(activity);
        titleCol.setOrientation(LinearLayout.VERTICAL);
        titleCol.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView tvTitle = new TextView(activity);
        tvTitle.setText("Pembaruan Tersedia");
        tvTitle.setTextColor(0xFFF2F0E8);
        tvTitle.setTextSize(TypedValue.COMPLEX_UNIT_SP, 17f);
        tvTitle.setTypeface(Typeface.DEFAULT_BOLD);
        titleCol.addView(tvTitle);

        StringBuilder meta = new StringBuilder();
        if (info.versionName != null && info.versionName.length() > 0) {
            meta.append(info.versionName).append(" (v").append(installedCode).append(" \u2192 v").append(info.versionCode).append(")");
        } else {
            meta.append("v").append(installedCode).append(" \u2192 v").append(info.versionCode);
        }
        if (info.apkSize > 0) {
            meta.append("  \u2022  ").append(OtaUpdateManager.formatSize(info.apkSize));
        }
        TextView tvMeta = new TextView(activity);
        tvMeta.setText(meta.toString());
        tvMeta.setTextColor(0xFFE0BC8E);
        tvMeta.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        tvMeta.setTypeface(Typeface.DEFAULT_BOLD);
        LinearLayout.LayoutParams lpMeta = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lpMeta.topMargin = dp(2);
        tvMeta.setLayoutParams(lpMeta);
        titleCol.addView(tvMeta);

        header.addView(titleCol);
        card.addView(header);

        // Divider
        View div = new View(activity);
        LinearLayout.LayoutParams lpDiv = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1));
        lpDiv.topMargin = dp(14);
        lpDiv.bottomMargin = dp(12);
        div.setLayoutParams(lpDiv);
        div.setBackgroundColor(0xFF234239);
        card.addView(div);

        // Section Label: Apa yang baru
        TextView tvChangelogLabel = new TextView(activity);
        tvChangelogLabel.setText("Daftar Perubahan");
        tvChangelogLabel.setTextColor(0xFFA3BDB3);
        tvChangelogLabel.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        tvChangelogLabel.setTypeface(Typeface.DEFAULT_BOLD);
        LinearLayout.LayoutParams lpClLbl = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lpClLbl.bottomMargin = dp(6);
        tvChangelogLabel.setLayoutParams(lpClLbl);
        card.addView(tvChangelogLabel);

        // Scrollable Changelog Container
        ScrollView scroll = new ScrollView(activity);
        scroll.setBackground(makeRoundedRect(0xFF10221D, 0xFF203D34, dp(1), dp(12)));
        scroll.setPadding(dp(12), dp(10), dp(12), dp(10));
        LinearLayout.LayoutParams lpScroll = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lpScroll.bottomMargin = dp(14);
        scroll.setLayoutParams(lpScroll);

        TextView tvChangelog = new TextView(activity);
        tvChangelog.setText(info.formatChangelog());
        tvChangelog.setTextColor(0xFFECEAE2);
        tvChangelog.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
        tvChangelog.setLineSpacing(dp(3), 1.0f);
        tvChangelog.setMaxLines(14);
        scroll.addView(tvChangelog);
        card.addView(scroll);

        // Dynamic Progress Section (hidden until download begins)
        progressContainer = new LinearLayout(activity);
        progressContainer.setOrientation(LinearLayout.VERTICAL);
        progressContainer.setVisibility(View.GONE);
        LinearLayout.LayoutParams lpProg = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lpProg.bottomMargin = dp(14);
        progressContainer.setLayoutParams(lpProg);

        LinearLayout statusRow = new LinearLayout(activity);
        statusRow.setOrientation(LinearLayout.HORIZONTAL);
        statusRow.setGravity(Gravity.CENTER_VERTICAL);

        tvStatus = new TextView(activity);
        tvStatus.setText("Menyiapkan unduhan\u2026");
        tvStatus.setTextColor(0xFFA3BDB3);
        tvStatus.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        tvStatus.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        statusRow.addView(tvStatus);

        tvPercent = new TextView(activity);
        tvPercent.setText("0%");
        tvPercent.setTextColor(0xFFE0BC8E);
        tvPercent.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        tvPercent.setTypeface(Typeface.DEFAULT_BOLD);
        statusRow.addView(tvPercent);

        progressContainer.addView(statusRow);

        // Custom smooth rounded progress track + fill bar
        FrameLayout trackWrap = new FrameLayout(activity);
        LinearLayout.LayoutParams lpTrack = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(8));
        lpTrack.topMargin = dp(8);
        trackWrap.setLayoutParams(lpTrack);
        trackWrap.setBackground(makeRoundedRect(0xFF0C1A16, 0xFF234239, dp(1), dp(4)));
        progressTrack = trackWrap;

        progressFill = new View(activity);
        FrameLayout.LayoutParams lpFill = new FrameLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT);
        progressFill.setLayoutParams(lpFill);
        GradientDrawable fillGrad = new GradientDrawable(
                GradientDrawable.Orientation.LEFT_RIGHT,
                new int[]{0xFF5AD096, 0xFFE0BC8E}
        );
        fillGrad.setCornerRadius(dp(4));
        progressFill.setBackground(fillGrad);
        trackWrap.addView(progressFill);

        progressContainer.addView(trackWrap);
        card.addView(progressContainer);

        // Action Buttons Row
        LinearLayout actions = new LinearLayout(activity);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);

        btnSecondary = new TextView(activity);
        btnSecondary.setText("Nanti");
        btnSecondary.setTextColor(0xFFA3BDB3);
        btnSecondary.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        btnSecondary.setTypeface(Typeface.DEFAULT_BOLD);
        btnSecondary.setGravity(Gravity.CENTER);
        btnSecondary.setPadding(dp(18), dp(10), dp(18), dp(10));
        btnSecondary.setBackground(makeRoundedRect(0x00000000, 0xFF2B4E43, dp(1), dp(22)));
        LinearLayout.LayoutParams lpSec = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, dp(44));
        lpSec.rightMargin = dp(10);
        btnSecondary.setLayoutParams(lpSec);
        if (forceUpdate) {
            btnSecondary.setVisibility(View.GONE);
        }
        btnSecondary.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (listener != null) {
                    listener.onLaterOrCancelClicked(OtaUpdateDialog.this, isDownloading);
                }
            }
        });
        actions.addView(btnSecondary);

        btnPrimary = new TextView(activity);
        btnPrimary.setText("Perbarui");
        btnPrimary.setTextColor(0xFF0B1613);
        btnPrimary.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14.5f);
        btnPrimary.setTypeface(Typeface.DEFAULT_BOLD);
        btnPrimary.setGravity(Gravity.CENTER);
        btnPrimary.setPadding(dp(26), dp(10), dp(26), dp(10));
        GradientDrawable ctaBg = new GradientDrawable(
                GradientDrawable.Orientation.LEFT_RIGHT,
                new int[]{0xFFE6C699, 0xFFCAA16F}
        );
        ctaBg.setCornerRadius(dp(22));
        btnPrimary.setBackground(ctaBg);
        btnPrimary.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, dp(44)));
        btnPrimary.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (isDownloading || isInstalling) return;
                if (listener != null) {
                    listener.onUpdateClicked(OtaUpdateDialog.this);
                }
            }
        });
        actions.addView(btnPrimary);

        card.addView(actions);
        return card;
    }

    public void show() {
        if (!isActivityAlive()) return;
        try {
            dialog.show();
        } catch (Throwable ignored) {
        }
    }

    public void dismiss() {
        try {
            if (dialog.isShowing()) {
                dialog.dismiss();
            }
        } catch (Throwable ignored) {
        }
    }

    public boolean isShowing() {
        try {
            return dialog.isShowing();
        } catch (Throwable ignored) {
            return false;
        }
    }

    public void setDownloadingState(long downloadedBytes, long totalBytes) {
        if (!isActivityAlive()) return;
        isDownloading = true;
        isInstalling = false;
        dialog.setCancelable(false);
        dialog.setCanceledOnTouchOutside(false);

        progressContainer.setVisibility(View.VISIBLE);
        tvStatus.setTextColor(0xFFA3BDB3);

        int pct = 0;
        if (totalBytes > 0) {
            pct = (int) Math.min(100, (downloadedBytes * 100L) / totalBytes);
            tvStatus.setText("Mengunduh " + OtaUpdateManager.formatSize(downloadedBytes)
                    + " / " + OtaUpdateManager.formatSize(totalBytes));
            tvPercent.setText(pct + "%");
        } else {
            tvStatus.setText("Mengunduh " + OtaUpdateManager.formatSize(downloadedBytes) + "\u2026");
            tvPercent.setText("\u2026");
        }

        final int finalPct = pct;
        progressTrack.post(new Runnable() {
            @Override
            public void run() {
                int trackW = progressTrack.getWidth();
                if (trackW > 0) {
                    ViewGroup.LayoutParams lp = progressFill.getLayoutParams();
                    lp.width = (int) (trackW * (finalPct / 100f));
                    progressFill.setLayoutParams(lp);
                }
            }
        });

        btnPrimary.setText("Mengunduh\u2026");
        btnPrimary.setAlpha(0.55f);
        btnPrimary.setEnabled(false);

        if (!forceUpdate) {
            btnSecondary.setVisibility(View.VISIBLE);
            btnSecondary.setText("Batal");
        }
    }

    public void setValidatingState() {
        if (!isActivityAlive()) return;
        isDownloading = false;
        isInstalling = true;
        progressContainer.setVisibility(View.VISIBLE);
        tvStatus.setTextColor(0xFF5AD096);
        tvStatus.setText("Memvalidasi paket APK\u2026");
        tvPercent.setText("100%");
        btnPrimary.setText("Memasang\u2026");
        btnPrimary.setAlpha(0.55f);
        btnPrimary.setEnabled(false);
        btnSecondary.setVisibility(View.GONE);
    }

    public void setReadyToInstallState(String statusMsg) {
        if (!isActivityAlive()) return;
        isDownloading = false;
        isInstalling = false;
        progressContainer.setVisibility(View.VISIBLE);
        tvStatus.setTextColor(0xFF5AD096);
        tvStatus.setText(statusMsg);
        tvPercent.setText("100%");
        btnPrimary.setText("Pasang");
        btnPrimary.setAlpha(1.0f);
        btnPrimary.setEnabled(true);
        if (!forceUpdate) {
            btnSecondary.setVisibility(View.VISIBLE);
            btnSecondary.setText("Nanti");
            dialog.setCancelable(true);
            dialog.setCanceledOnTouchOutside(true);
        }
    }

    public void setErrorState(String message) {
        if (!isActivityAlive()) return;
        isDownloading = false;
        isInstalling = false;
        dialog.setCancelable(!forceUpdate);
        dialog.setCanceledOnTouchOutside(!forceUpdate);

        progressContainer.setVisibility(View.VISIBLE);
        tvStatus.setTextColor(0xFFE66E72);
        tvStatus.setText(message);
        tvPercent.setText("!");

        btnPrimary.setText("Coba Lagi");
        btnPrimary.setAlpha(1.0f);
        btnPrimary.setEnabled(true);

        if (!forceUpdate) {
            btnSecondary.setVisibility(View.VISIBLE);
            btnSecondary.setText("Nanti");
        }
    }

    private boolean isActivityAlive() {
        if (activity == null || activity.isFinishing()) return false;
        if (Build.VERSION.SDK_INT >= 17 && activity.isDestroyed()) return false;
        return true;
    }

    private GradientDrawable makeRoundedRect(int fillColor, int strokeColor, int strokePx, float radiusPx) {
        GradientDrawable gd = new GradientDrawable();
        gd.setShape(GradientDrawable.RECTANGLE);
        gd.setColor(fillColor);
        if (strokePx > 0) {
            gd.setStroke(strokePx, strokeColor);
        }
        gd.setCornerRadius(radiusPx);
        return gd;
    }

    private int dp(float v) {
        return Math.round(TypedValue.applyDimension(
                TypedValue.COMPLEX_UNIT_DIP, v, activity.getResources().getDisplayMetrics()));
    }
}
