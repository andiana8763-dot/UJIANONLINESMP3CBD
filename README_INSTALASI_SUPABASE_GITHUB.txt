========================================================================
CBT PRO v5.0 — MODE SUPABASE + GITHUB PAGES
Keamanan Anti-Curang Penuh + Penilaian Essay Manual + Aksara Daerah +
Kop Custom + Berita Acara + Jurusan SMK + Hapus Siswa Massal
========================================================================

LANGKAH INSTALASI BARU:
1. Buka proyek Supabase Anda -> SQL Editor -> New Query.
2. Salin seluruh isi `supabase_setup.sql` lalu klik RUN (pastikan muncul
   status Success).
3. Buka Storage di Supabase -> pastikan bucket publik `cbt-media` aktif.
4. Buka `index.html`, lalu isi `SUPABASE_URL` dan `SUPABASE_ANON_KEY`
   sesuai Project Settings -> API di Supabase Anda.
5. Unggah `index.html` ke repositori GitHub Pages Anda.
6. Login default: admin / admin123.

CARA UPDATE DARI v4.3 SUPABASE KE v5.0:
1. Jalankan seluruh isi `supabase_setup.sql` di SQL Editor Supabase
   (aman untuk database yang sudah ada karena seluruh tabel memakai
   `CREATE TABLE IF NOT EXISTS` dan kolom baru memakai
   `ADD COLUMN IF NOT EXISTS`, sekaligus memperbarui fungsi RPC v5.0).
2. Timpa `index.html` di GitHub Pages (jangan lupa isi kembali
   `SUPABASE_URL` dan `SUPABASE_ANON_KEY` Anda).
3. Muat ulang halaman dengan Ctrl + F5.
========================================================================
