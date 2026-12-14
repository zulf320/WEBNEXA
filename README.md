# WEBNEXA — Marketplace Jasa Pembuatan Website

## Versi demo siap digunakan
1. Ekstrak berkas ZIP.
2. Buka folder `WEBNEXA`.
3. Jalankan dengan membuka `index.html` melalui browser.
4. Tidak perlu memasang database untuk versi demo.

### Akun demo
- Admin: `admin@webnexa.id` / `admin123`
- Pelanggan: `user@webnexa.id` / `user123`

### Fitur demo
Katalog layanan, pencarian, filter kategori, pengurutan harga, detail jasa, pilihan paket, favorit, keranjang, checkout simulasi, riwayat pesanan, dashboard admin ringkas, registrasi demo, dan konsultasi WhatsApp.

### Harga
Seluruh harga awal layanan pada katalog berada di bawah Rp1.000.000. Pilihan paket juga dibatasi agar tidak melebihi Rp990.000. Harga pada demo merupakan harga contoh yang dapat disesuaikan. Proposal harga terpisah tidak disertakan dalam berkas yang diterima saat revisi ini; karena itu harga sudah disesuaikan dengan batas maksimal yang diminta, belum diverifikasi terhadap rincian proposal.

### Catatan demo
Data tersimpan di LocalStorage browser/perangkat. Ini bukan sistem multi-pengguna. Pembayaran tidak diproses sungguhan; pilihan QRIS/e-wallet/transfer hanya simulasi. Konsultasi WhatsApp membuka aplikasi/situs WhatsApp dengan pesan yang telah disiapkan.

## Starter PHP + MySQL (XAMPP)
1. Pasang XAMPP.
2. Salin folder `WEBNEXA` ke `C:/xampp/htdocs/`.
3. Jalankan Apache dan MySQL.
4. Buka phpMyAdmin, lalu impor `database/database.sql`.
5. Buka `http://localhost/WEBNEXA/backend/`.
6. Konfigurasi database tersedia di `config/database.php`.

Akun admin starter:
- Email: `admin@webnexa.local`
- Password: `Admin123!`

Backend PHP merupakan fondasi awal autentikasi berbasis session dan endpoint CRUD layanan. Belum seluruh modul admin/pelanggan, pembayaran, notifikasi, unggah berkas, dan manajemen pesanan selesai untuk produksi. Untuk pemakaian publik, perlu audit keamanan, HTTPS, penggantian kredensial awal, dan pengujian lanjutan.
