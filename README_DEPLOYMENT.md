# PANDUAN DEPLOYMENT & DATABASE SUPABASE: PORTAL CAT SSCASN CPNS 2026

Selamat! Aplikasi **Portal Simulasi CAT SSCASN BKN 2026** telah siap digunakan secara mandiri (Standalone) maupun di-deploy ke cloud agar selalu online 24 jam.

---

## 📁 Struktur Berkas pada Folder `D:\SSCASN\CPNS 2026\CAT_ONLINE\`

1. **`index.html`** (3.34 MB)
   - Seluruh kode antarmuka (UI/UX), aset gambar ilustrasi kartun ASN 3D, logo resmi SSCASN Garuda BKN, favicon tab browser, dan 110 bank butir soal SKD telah **di-embed langsung (inlined Base64 & JSON)**.
   - Siap dibuka langsung di browser manapun (Chrome, Edge, Firefox, Safari) baik secara offline maupun online.
2. **`supabase_schema.sql`**
   - Skrip SQL lengkap untuk menginisialisasi database PostgreSQL di Supabase (tabel `cat_profiles` dan `cat_test_results`, indexing, trigger waktu otomatis, dan Row Level Security).
3. **`README_DEPLOYMENT.md`**
   - Panduan konfigurasi online dan integrasi database cloud.

---

## 🗄️ Langkah Integrasi Database Supabase Cloud (Gratis & Cepat)

Jika Anda ingin menyimpan data akun peserta, status verifikasi email, dan seluruh riwayat nilai ujian ke server online database Supabase:

1. **Buat Akun & Project di Supabase:**
   - Kunjungi [https://supabase.com](https://supabase.com) dan buat akun (gratis).
   - Klik **"New Project"**, beri nama misalnya `sscasn-cat-2026`, pilih password database dan region terdekat (misalnya `Singapore`).
2. **Eksekusi Skrip SQL:**
   - Masuk ke dashboard Supabase $\rightarrow$ menu **"SQL Editor"** di bilah kiri.
   - Buka berkas `D:\SSCASN\CPNS 2026\CAT_ONLINE\supabase_schema.sql`, salin seluruh isinya, tempelkan ke SQL Editor Supabase, lalu klik tombol **"Run"**.
   - Supabase akan membuat tabel `cat_profiles` dan `cat_test_results` secara otomatis.
3. **Hubungkan ke Aplikasi:**
   - Buka menu **"Project Settings"** $\rightarrow$ **"API"**.
   - Salin **Project URL** (contoh: `https://xyzabcdefg.supabase.co`) dan **Project API Keys (anon public)**.
   - Buka aplikasi `index.html` di browser, klik tombol hijau **"🗄️ Supabase Ready"** di pojok kanan atas navbar.
   - Masukkan Project URL dan Anon Key Anda, lalu klik **"Simpan Konfigurasi"**.
   - Sistem kini otomatis tersinkronisasi 2-arah ke cloud database Supabase!

> *Catatan Cerdas:* Jika belum memasukkan Supabase URL dan Key, aplikasi secara otomatis berjalan dalam **Mode Lokal Cerdas (IndexedDB / LocalStorage)** sehingga registrasi, verifikasi email, simulasi ujian, dan riwayat skor tetap berjalan lancar 100%.

---

## 🌐 Cara Menjadikan Aplikasi Selalu Online (Free Hosting Options)

### Opsi 1: Netlify Drop (Paling Mudah, 10 Detik Siap Pakai)
1. Buka [https://app.netlify.com/drop](https://app.netlify.com/drop) di browser.
2. Seret (*drag and drop*) folder `D:\SSCASN\CPNS 2026\CAT_ONLINE` langsung ke jendela Netlify.
3. Aplikasi Anda langsung online seketika dan mendapatkan tautan publik HTTPS gratis (contoh: `https://cat-sscasn-2026.netlify.app`).

### Opsi 2: Vercel
1. Buka [https://vercel.com](https://vercel.com).
2. Impor direktori atau gunakan CLI `vercel deploy`.

### Opsi 3: GitHub Pages
1. Buat repository baru di GitHub.
2. Unggah berkas `index.html`.
3. Buka **Settings** $\rightarrow$ **Pages** $\rightarrow$ pilih branch `main` $\rightarrow$ Simpan.

---

## 🔒 Fitur Unggulan Sistem

1. **Form Login Angular Style:**
   - Input Username/Email `{masukan username atau email}`.
   - Input Password `{masukan password}` dengan fitur intip/sembunyikan sandi.
   - Verifikasi Matematika Captcha anti-bot.
   - Checkbox *Ingat Saya*.
   - Tautan *Lupa Password* & *Daftar Sekarang*.
2. **Halaman Pendaftaran Akun (Register):**
   - Username unik.
   - Masukkan Email & **Verifikasi Email Wajib Ketik Manual** (Fitur Copy-Paste dan Shortcut Ctrl+V dinonaktifkan secara ketat dengan peringatan sistem demi akurasi data).
   - Password & **Verifikasi Password Wajib Ketik Manual** (Fitur Copy-Paste dinonaktifkan).
   - Captcha Matematika acak.
   - Tombol **Simpan (Beritahu Email)**.
3. **Format Notifikasi Email Resmi:**
   - Menyediakan simulasi kotak masuk email resmi SSCASN BKN lengkap dengan kop surat nasional, rincian data pendaftar (IP patokan resmi), kode verifikasi OTP 6-digit, dan tombol **"AKTIFKAN & VERIFIKASI AKUN SAYA SEKARANG"**.
4. **Laman Verifikasi Email:**
   - Tampilan aktivasi token dengan pembaruan status langsung menjadi `✅ Terverifikasi (Active)`.
   - Mengalihkan kembali pengguna secara otomatis ke form login awal.
5. **Simulasi CAT SKD 110 Butir Soal PermenPAN-RB:**
   - 30 Soal TWK (Passing Grade 65)
   - 35 Soal TIU (Passing Grade 80)
   - 45 Soal TKP (Passing Grade 166)
   - Timer 100 menit dengan palet navigasi 110 nomor.
   - Drawer kunci jawaban dan pembahasan mendalam.
6. **Proteksi Kriptografi Digital Signature SHA-256 HMAC:**
   - Setiap skor ditandatangani dengan cryptographic salt rahasia BKN.
   - Tersedia modul **🛡️ Uji Simulasi Hack** untuk membuktikan bahwa manipulasi nilai otomatis ditolak dan dibersihkan oleh sistem.
7. **Dukungan Bilingual (Dua Bahasa):**
   - Tombol toggle `🇮🇩 ID` / `🇬🇧 EN` di bilah atas untuk beralih antara Bahasa Indonesia dan Bahasa Inggris pada seluruh antarmuka.

---
**Hak Cipta:** `2026 @ Computer Assisted Test. All Right Reserved.`
