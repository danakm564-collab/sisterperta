# Panduan Sistem OTA Update — Sister for Perta

Repository GitHub: **`https://github.com/danakm564-collab/sisterperta`**

Sistem Over-The-Air (OTA) Update sudah dikonfigurasi agar **langsung bekerja bahkan sebelum domain kustom terpasang** (menggunakan GitHub Releases + `sisterperta.vercel.app` + Raw GitHub), dan otomatis mendukung domain kustom nanti tanpa merusak aplikasi yang sudah terinstal.

---

## 1. Informasi Sertifikat Keystore (Wajib Disimpan Aman!)

Agar semua update OTA berikutnya selalu bisa **langsung menimpa tanpa uninstall & tanpa menghapus data pengguna**, gunakan keystore yang sama di GitHub Actions Secrets:

- **File Keystore Lokal:** `keystore/sister-perta-release.jks` *(terlindungi di `.gitignore`, tidak ikut ter-push ke GitHub)*
- **Key Alias:** `sister_perta`
- **Password Keystore & Key:** `SisterPertaOta2026!`
- **SHA-256 Sertifikat:** `99:7F:22:13:F2:14:6A:76:F8:51:4A:37:C5:5A:98:C8:3C:3D:43:D6:0B:6A:74:EA:60:C2:02:26:D7:E0:37:B4`

---

## 2. Urutan Endpoint `version.json` di Aplikasi

Terdaftar di `decoded/res/values/strings.xml`:

1. **Utama:** `https://sisterperta.vercel.app/version.json` *(langsung aktif begitu repo dihubungkan ke Vercel)*
2. **Cadangan 1:** `https://github.com/danakm564-collab/sisterperta/releases/latest/download/version.json` *(langsung aktif begitu GitHub Actions selesai berjalan, tanpa butuh Vercel sekalipun!)*
3. **Cadangan 2:** `https://raw.githubusercontent.com/danakm564-collab/sisterperta/main/public/version.json`
4. **Cadangan 3:** `https://sister.cure.my.id/version.json` *(siap untuk domain kustom menyusul)*

---

## 3. Setup GitHub Secrets (Lakukan Sebelum Push Pertama!)

### Langkah A — Copy Base64 Keystore ke Clipboard (PowerShell)
```powershell
[Convert]::ToBase64String([IO.File]::ReadAllBytes("D:\Projek\antigrafity\sister mod\keystore\sister-perta-release.jks")) | Set-Clipboard
```

### Langkah B — Tambahkan Secrets di GitHub
Buka **`https://github.com/danakm564-collab/sisterperta/settings/secrets/actions`** → klik **New repository secret**:

| Secret Name | Nilai | Wajib? |
|---|---|---|
| `KEYSTORE_BASE64` | Hasil Base64 dari Langkah A | **Wajib** |
| `KEYSTORE_PASSWORD` | `SisterPertaOta2026!` | **Wajib** |
| `KEY_ALIAS` | `sister_perta` | **Wajib** |
| `KEY_PASSWORD` | `SisterPertaOta2026!` | **Wajib** |
| `VERCEL_TOKEN` | Token Vercel *(opsional — Vercel tetap auto-deploy `public/version.json` saat repo dihubungkan di dashboard Vercel)* | Opsional |
| `VERCEL_ORG_ID` | Org ID Vercel | Opsional |
| `VERCEL_PROJECT_ID` | Project ID Vercel | Opsional |

### Langkah C — Push Pertama ke GitHub
```powershell
cd "D:\Projek\antigrafity\sister mod"
git add .
git commit -m "feat: dark botanical redesign and in-app OTA update system"
git push -u origin main
```

---

## 4. Menghubungkan Vercel & Domain Kustom Nanti

1. Buka **Vercel Dashboard → Add New Project → Import `danakm564-collab/sisterperta`**.
2. Framework Preset pilih **Other** (file `vercel.json` sudah mengatur `outputDirectory: "public"` dan header anti-cache `version.json`).
3. Setelah domain kustom Anda aktif (misal `https://sister.cure.my.id`), tambahkan domain tersebut di **Vercel → Settings → Domains**.
4. *(Opsional)* Jika ingin domain kustom menjadi URL utama di `version.json` dan aplikasi:
   - Ubah `ota_version_url_primary` di `decoded/res/values/strings.xml` ke `https://<domain-anda>/version.json`.
   - Isi `CUSTOM_DOMAIN_URL` di `.github/workflows/ota-release.yml` jika juga men-deploy `.apk` ke Vercel, lalu push.

---

## 5. Cara Merilis Update OTA Berikutnya

1. Ubah tampilan/fitur di `decoded/` atau `ota-src/`.
2. Naikkan `versionCode` di `decoded/apktool.yml` (`88` → `89`, dst.).
3. Perbarui daftar perubahan di `changelog.txt`.
4. `git push` ke branch `main` — GitHub Actions otomatis mem-build APK, menandatanganinya dengan keystore yang sama, memperbarui `public/version.json`, dan merilisnya ke GitHub Releases & Vercel.
