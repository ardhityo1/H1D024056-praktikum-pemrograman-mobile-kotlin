# TokoKita API - CodeIgniter 4

REST API untuk aplikasi TokoKita (Modul 4 dan 5 Praktikum Pemrograman Mobile).

## Kebutuhan

- PHP 8.1+ dengan ekstensi `intl`, `mysqli`, dan `mbstring`
- Composer
- MySQL/MariaDB (XAMPP)
- Apache (XAMPP)

## Struktur

- `app/Controllers/RestfulController.php` - format respons standar
- `app/Controllers/RegistrasiController.php` - registrasi member
- `app/Controllers/LoginController.php` - login dan pembuatan token
- `app/Controllers/ProdukController.php` - CRUD produk
- `app/Models/` - model `member`, `member_token`, dan `produk`
- `../database/schema.sql` - skema database `toko_api`
- `../tests/api-smoke.ps1` - smoke test endpoint

## Setup

1. Jalankan Apache dan MySQL dari XAMPP.
2. Buat database dan tabel:

   ```powershell
   cmd /c "C:\xampp\mysql\bin\mysql.exe -u root < C:\Pemmob\backend\database\schema.sql"
   ```

3. Install dependency:

   ```powershell
   cd backend\toko-api
   composer install
   ```

4. Expose project sebagai `toko-api` di htdocs. Salah satu caranya:

   ```powershell
   cmd /c "mklink /J C:\xampp\htdocs\toko-api C:\Pemmob\backend\toko-api"
   ```

5. Konfigurasi database ada di `app/Config/Database.php` dengan nilai default
   XAMPP: host `localhost`, user `root`, password kosong, database `toko_api`.

6. Seed akun admin (sekali saja):

   ```powershell
   $body = '{"nama":"Administrator","email":"admin@admin.com","password":"admin"}'
   Invoke-RestMethod -Method Post -Uri http://localhost/toko-api/public/registrasi `
     -ContentType 'application/json' -Body $body
   ```

## Endpoint

Base URL: `http://localhost/toko-api/public`

| Method | Endpoint | Body | Keterangan |
| --- | --- | --- | --- |
| POST | `/registrasi` | `nama`, `email`, `password` | Registrasi member baru |
| POST | `/login` | `email`, `password` | Mendapatkan token dan data user |
| GET | `/produk` | - | Daftar produk |
| POST | `/produk` | `kode_produk`, `nama_produk`, `harga` | Tambah produk |
| GET | `/produk/{id}` | - | Detail produk |
| PUT | `/produk/{id}` | `kode_produk`, `nama_produk`, `harga` | Ubah produk |
| POST | `/produk/{id}/update` | `kode_produk`, `nama_produk`, `harga` | Alias update untuk klien Flutter |
| DELETE | `/produk/{id}` | - | Hapus produk |

Semua respons memakai format:

```json
{
  "code": 200,
  "status": true,
  "data": {}
}
```

`code` pada body mengikuti API spec modul (200 sukses, 400 gagal), sedangkan
status HTTP tetap 200 agar mudah dikonsumsi aplikasi praktikum.

## Smoke Test

Dengan Apache dan MySQL berjalan:

```powershell
powershell -ExecutionPolicy Bypass -File backend\tests\api-smoke.ps1
```

Script akan menguji registrasi, login (termasuk password salah), CRUD produk,
dan alias update. Script keluar dengan kode 1 jika ada check yang gagal.

## CORS

CORS diaktifkan melalui filter `cors` di `app/Config/Filters.php` dengan origin
yang diizinkan di `app/Config/Cors.php`:

- `http://localhost:8090`
- `http://127.0.0.1:8090`
- `http://localhost:8080`

Route `OPTIONS` catch-all disediakan agar preflight request dari Flutter web
mendapat respons 204 dengan header CORS yang benar.

## Akun Demo

- Email: `admin@admin.com`
- Password: `admin`
