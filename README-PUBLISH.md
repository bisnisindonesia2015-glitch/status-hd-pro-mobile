STATUS HD PRO MOBILE V0.5.3 — PANDUAN PUBLIKASI GRATIS

TUJUAN
Mempublikasikan STATUS HD PRO sebagai website HTTPS melalui GitHub Pages.
Pemrosesan foto/video tetap dilakukan di browser/perangkat pengguna. Website statis
tidak memerlukan VPS atau server pemrosesan video.

PENTING SEBELUM PUBLIKASI
- Paket ini memakai GitHub Actions untuk membangun situs dan menerbitkan folder dist.
- Repository GitHub harus PUBLIC jika memakai GitHub Free untuk GitHub Pages.
- Yang diunggah adalah ISI folder ini, bukan file ZIP dan bukan folder induknya.
- Sertakan folder tersembunyi .github beserta isinya.
- Jangan unggah node_modules atau folder dist (keduanya dibuat otomatis saat build).
- Jangan masukkan video pribadi ke repository. Video pengguna diproses di browser.

LANGKAH 1 — BUAT REPOSITORY
1. Buka https://github.com dan masuk/daftar akun.
2. Klik tombol + di kanan atas, lalu pilih New repository.
3. Repository name: status-hd-pro-mobile
4. Pilih Public.
5. Jangan centang Add a README, .gitignore, atau license (repository harus kosong).
6. Klik Create repository.

LANGKAH 2 — UNGGAH FILE APLIKASI
1. Di komputer, ekstrak ZIP ini.
2. Buka folder STATUS-HD-PRO-V0.5.3-GITHUB-PUBLISH.
3. Di File Explorer Windows, pilih View > Show > Hidden items agar folder .github terlihat.
4. Buka halaman repository baru di GitHub.
5. Klik Add file > Upload files.
6. Seret SEMUA ISI folder STATUS-HD-PRO-V0.5.3-GITHUB-PUBLISH ke area upload.
   Pastikan folder .github ikut terunggah.
7. Isi pesan commit: Publish STATUS HD PRO V0.5.3.
8. Klik Commit changes.

STRUKTUR YANG HARUS TERLIHAT DI ROOT REPOSITORY
.github/
  workflows/
    pages.yml
site/
  app.js
  index.html
  style.css
  manifest.webmanifest
  sw.js
  icons/
build.mjs
package.json
serve.mjs
TEST-LOKAL.bat
BACA-DULU.txt
README-PUBLISH.md

LANGKAH 3 — AKTIFKAN GITHUB PAGES
1. Di repository, buka Settings.
2. Pilih Pages di menu sebelah kiri.
3. Pada Build and deployment > Source, pilih GitHub Actions.
4. Simpan jika diminta.

LANGKAH 4 — TUNGGU DEPLOYMENT
1. Buka tab Actions pada repository.
2. Pilih workflow "Deploy STATUS HD PRO".
3. Tunggu sampai proses terakhir berstatus hijau / Success.
4. Buka Settings > Pages. GitHub akan menampilkan alamat website.
5. Bentuk alamat biasanya:
   https://NAMA-AKUN.github.io/status-hd-pro-mobile/

Jika workflow gagal:
- Buka Actions > pilih proses yang gagal > klik langkah yang merah.
- Salin pesan error (jangan kirim token atau rahasia akun).
- Kirim screenshot kepada pendamping untuk diperiksa.

LANGKAH 5 — PASANG DI IPHONE 15 PRO MAX
1. Buka alamat GitHub Pages menggunakan Safari di iPhone.
2. Tunggu halaman selesai dimuat.
3. Tekan tombol Share (kotak dengan panah ke atas).
4. Pilih Add to Home Screen / Tambahkan ke Layar Utama.
5. Pastikan nama STATUS HD PRO, lalu tekan Add.

PENGUJIAN PERTAMA DI IPHONE
- Pastikan koneksi internet aktif saat pertama kali membuka aplikasi.
- Mesin FFmpeg WebAssembly diunduh saat pemrosesan video pertama; ukurannya sekitar puluhan MB.
- Uji video MP4/H.264 SDR 5–10 detik terlebih dahulu.
- Pilih Natural, Fit 9:16, target 9,5 MB, audio AAC.
- Biarkan Safari tetap terbuka dan layar tidak terkunci selama proses.
- Simpan hasil ke Photos/Foto lalu putar dari galeri untuk membandingkan dengan file asli.

BATASAN DAN BIAYA
- GitHub Pages gratis untuk repository public pada akun GitHub Free.
- Tidak ada VPS, API AI, atau server pemrosesan video dalam rancangan ini.
- Pemrosesan video berlangsung pada perangkat. Performa, dukungan codec, memori, dan keberhasilan ekspor di iPhone harus diuji langsung.
- HDR/Dolby Vision belum didukung pada beta ini; gunakan sumber SDR.
- Target 9,5 MB dapat mengurangi detail pada video panjang atau banyak gerakan. Memilih target lebih besar atau memotong video dapat menjaga kualitas lebih baik.
- GitHub Pages menghosting kode website secara publik. Jangan menaruh video, foto pribadi, password, token, atau data pribadi di repository.
- Ini adalah beta, bukan aplikasi App Store dan belum diuji secara menyeluruh di semua iPhone.

PRIVASI
Kode aplikasi dan aset website dapat dilihat publik pada repository. File media yang dipilih diproses lokal di browser dan tidak dikirim ke server aplikasi menurut rancangan V0.5.3. Pengguna tetap perlu memastikan hanya memakai file dan jaringan yang dipercaya.
