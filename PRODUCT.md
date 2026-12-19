# Product

<!-- impeccable:product-schema 1 -->

## Platform

android

## Users

Mahasiswa Fakultas Teknik / Universitas Jember (pengguna portal akademik mobile SISTER) yang membuka aplikasi setiap hari dari ponsel Android — baik di ruang kelas dengan cahaya terang maupun di malam hari / ruang kuliah redup — untuk melakukan presensi, memantau jadwal kuliah, mengakses MMP/E-Learning, mengecek nilai/KRS/transkrip, perpustakaan, pembayaran UKT, aduan UC3, serta chat akademik.

## Product Purpose

Portal akademik mobile Android native (**Sister for Perta**, berbasis aplikasi SISTER UNEJ) yang menyatukan seluruh layanan akademik harian mahasiswa dalam satu aplikasi — termasuk fitur Auto Presensi, scan QR presensi, jadwal mingguan, hasil studi, transkrip, KRS, e-learning, perpustakaan, pembayaran, helpdesk, dan pesan. Keberhasilan desain berarti mahasiswa langsung mengenali semua menu dan informasi penting dalam hitungan detik dengan tampilan visual yang jauh lebih modern, premium, berkarakter gelap, dan nyaman dilihat tanpa mengganggu alur kerja yang sudah ada.

## Positioning

Modifikasi visual premium bertema gelap (*dark botanical*) dengan identitas **Sister for Perta** dan kredit **deathcure** di atas sistem SISTER mobile yang sudah stabil — menjaga 100% keandalan fitur dan backend bawaan sambil mengganti antarmuka biru-terang lama dengan karakter visual gelap yang elegan dan konsisten.

## Operating Context

- Aplikasi Android native (Views/XML, `minSdkVersion 16`, `targetSdkVersion 33`), terdistribusi sebagai APK mandiri (`base.apk` sebagai sumber asli, menghasilkan APK baru yang sudah di-zipalign dan ditandatangani tanpa menimpa `base.apk`).
- 204 layar/komponen layout XML (Splash Screen, Login, Home dashboard dengan kartu identitas + grid menu + switch Auto Presensi + WeekCalendar + jadwal hari ini + event UNEJ/Ormawa, Profil/Akun, Presensi, Jadwal, Hasil Studi, Kehadiran, E-Learning, Chat, Perpustakaan, Payment, UC3 Helpdesk, About, dan App Widget).
- Seluruh logika backend, API, Firebase, AutoPresensi, `smali` logic, ID komponen (`@id/...`), dan `package` (`com.fana.teknikforstudent`) tetap utuh agar tidak merusak sistem yang sudah berjalan.

## Capabilities and Constraints

- **Backend & fitur tidak boleh diubah:** Hanya modifikasi visual/UI, aset grafis, warna, tema, logo, serta teks identitas yang diminta.
- **Tata letak utama dipertahankan:** Tidak merombak posisi layout secara besar-besaran; hanya pergeseran minor, spacing, proporsi, dan radius agar lebih estetis dan rapi.
- **Ikon menu awal (Opsi B):** Bentuk/simbol seluruh ikon menu awal dipertahankan 100% asli, sementara warna lingkaran/latarnya diselaraskan dengan palet tema gelap agar menyatu.
- **Output APK:** Dibuild sebagai APK baru terpisah yang telah di-`zipalign` dan ditandatangani menggunakan `testkey`, menjaga `base.apk` asli sebagai backup.

## Brand Commitments

- **Nama aplikasi:** `Sister for Perta` (menggantikan `Sister for Teknik`).
- **Kredit / versi:**
  - Splash Screen: `redesign with deathcure` (menggantikan `Made With ❤️ MasFana`).
  - `versionName`: `deathcure` (menggantikan `MasFana`).
- **Logo utama:** Menggunakan logo rumah dengan dua daun hijau yang diunggah pengguna (`media_1797655449411_5ba456e5.png`), disesuaikan agar menyatu secara alami dengan tema gelap di launcher icon (adaptive + legacy), splash screen, layar login, header home, dan ikon notifikasi/widget.
- **Referensi arah visual (pinned):** Referensi gambar bertema *dark botanical* (`media_1797654729794_a74b7c6f.jpg`) sebagai inspirasi karakter warna gelap, tekstur background organik, dan kesan premium profesional (bukan tiruan literal).

## Evidence on Hand

- Sumber APK asli: `D:\Projek\antigrafity\sister mod\base.apk` (didekompilasi ke `D:\Projek\antigrafity\sister mod\decoded`).
- Gambar referensi desain: `C:/Users/danak/.gemini/antigravity/brain/b25c4e1c-47bb-4bf3-96d8-92a7aa6f1373/.user_uploaded/media_1797654729794_a74b7c6f.jpg`
- Gambar logo pengguna: `C:/Users/danak/.gemini/antigravity/brain/b25c4e1c-47bb-4bf3-96d8-92a7aa6f1373/.user_uploaded/media_1797655449411_5ba456e5.png`
- Tooling lokal: `D:\Projek\dsh sister\_tools\apktool_3.0.3.jar`, `D:\Projek\dsh sister\_tools\keys\testkey.{pk8,x509.pem}`, Android SDK Build Tools 35.0.1 (`zipalign`, `apksigner`, `aapt2`), JDK 11, Python 3.13, Node.js, FFmpeg.

## Product Principles

1. **Zero-regression visual layer:** Setiap perubahan visual tidak boleh mengubah kontrak ID view, struktur adapter, atau alur backend.
2. **Dark-first legibility:** Setiap layar, kartu, input, kalender, dialog, dan bottom sheet wajib memiliki kontras teks dan kontrol yang jelas (≥ 4.5:1 untuk teks isi) tanpa sisa latar putih menyilaukan atau teks gelap-di-atas-gelap.
3. **Earned familiarity:** Mahasiswa langsung mengenali setiap menu, jadwal, tombol presensi, dan navigasi tanpa perlu belajar ulang struktur aplikasi.
4. **Cohesive craft across all surfaces:** Transformasi tema tidak hanya berhenti di Splash/Login/Home, melainkan konsisten hingga halaman Profil, Jadwal, Kehadiran, Hasil Studi, E-Learning, Chat, Perpustakaan, Dialog, dan App Widget.

## Accessibility & Inclusion

- Target sentuh tombol utama minimal 44–48 dp agar nyaman dioperasikan satu tangan.
- Kontras teks ≥ 4.5:1 di seluruh permukaan gelap dan kartu berwarna; ukuran font menggunakan `sp` agar mengikuti preferensi ukuran teks sistem Android.
