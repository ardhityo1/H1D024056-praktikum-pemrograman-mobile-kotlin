# Praktikum Pemrograman Mobile - Flutter & Dart

## Data Praktikan

- **Nama:** Johanes Ardhityo Priharsanto
- **NIM:** H1D024056
- **Shift KRS:** Shift D
- **Shift Sekarang:** Shift H

---

## Modul 1 - Dasar Dart

Modul ini membahas dasar bahasa Dart yang menjadi fondasi Flutter:

- Tipe data `int`, `double`, `String`, `bool`, dan `var`
- Operasi matematika dan logika
- Struktur kontrol dan percabangan
- Fungsi
- Kelas dan objek
- Import, eksepsi, serta `async`/`await`

Implementasi ada di `lib/modul1/` dan diuji melalui `test/modul1/`.

![Modul 1 - Dasar Dart](screenshot/modul1/dart_basics.png)

---

## Modul 2 - Widget dan Desain Flutter

Modul ini membahas widget dan dasar desain antarmuka Flutter:

- `StatelessWidget` dan `StatefulWidget`
- `MaterialApp`, `Scaffold`, `AppBar`, `Center`, dan `Text`
- `Column` dan `Row`
- `Form`, `TextFormField`, dan validasi input
- `ListView` untuk menampilkan daftar produk

Halaman yang tersedia:

| Halaman | Deskripsi |
| --- | --- |
| Hello World | Contoh `StatelessWidget` pertama |
| Column | Menyusun widget secara vertikal |
| Row | Menyusun widget secara horizontal |
| Form Produk | Input nama, harga, dan deskripsi produk |
| Daftar Produk | `ListView` berisi tiga produk contoh |

Implementasi ada di `lib/modul2/` dan diuji melalui `test/modul2/`.
Kode form juga menggunakan kembali validasi dan format Rupiah dari
`lib/modul2/product_data.dart`.

| Menu Modul 2 | Form Produk | Daftar Produk |
| --- | --- | --- |
| ![Menu Modul 2](screenshot/modul2/menu.png) | ![Form Produk](screenshot/modul2/form_produk.png) | ![Daftar Produk](screenshot/modul2/daftar_produk.png) |

---

## Modul 3 - Routes, Side Menu, Login, dan Local Storage

Modul ini membahas navigasi dan penyimpanan data lokal:

- `Navigator` dan named routes (`/login`, `/home`, `/about`)
- Halaman login dengan validasi username dan password
- Penyimpanan username menggunakan `shared_preferences`
- Halaman home yang membaca username dari local storage
- Side menu (`Drawer`) berisi Home, About, dan Logout
- Dialog berhasil/gagal login dan logout

Akun demo: **admin / admin**.

Alur aplikasi:

1. Aplikasi dibuka pada halaman login.
2. Login berhasil menyimpan username ke `shared_preferences` dan
   menampilkan dialog "Anda berhasil login".
3. Home menampilkan "Selamat datang, admin" dari data lokal.
4. Side menu membuka halaman About atau melakukan logout.

Implementasi ada di `lib/modul3/` dan diuji melalui `test/modul3/`.

| Login | Home | About |
| --- | --- | --- |
| ![Login](screenshot/modul3/login.png) | ![Home](screenshot/modul3/home.png) | ![About](screenshot/modul3/about.png) |

---

## Modul 4 - REST API CodeIgniter 4

Modul ini membuat backend TokoKita dengan CodeIgniter 4 dan MySQL:

- Database `toko_api` berisi tabel `member`, `member_token`, dan `produk`
- Registrasi dan login member dengan password hash serta token acak
- CRUD produk melalui REST API
- Format respons standar `{ code, status, data }`
- Smoke test PowerShell untuk seluruh endpoint

Source backend ada di `backend/toko-api/`, sedangkan skema database dan smoke
test ada di `backend/database/` dan `backend/tests/`. Backend dijalankan dari
`C:\xampp\htdocs\toko-api` (junction ke folder tersebut) pada
`http://localhost/toko-api/public`.

| Method | Endpoint | Keterangan |
| --- | --- | --- |
| POST | `/registrasi` | Registrasi member |
| POST | `/login` | Login dan ambil token |
| GET | `/produk` | Daftar produk |
| POST | `/produk` | Tambah produk |
| GET | `/produk/{id}` | Detail produk |
| PUT | `/produk/{id}` | Ubah produk |
| POST | `/produk/{id}/update` | Alias update |
| DELETE | `/produk/{id}` | Hapus produk |

Akun demo: **admin@admin.com / admin**.

Setup lengkap dan dokumentasi endpoint ada di
[`backend/toko-api/README.md`](backend/toko-api/README.md). Smoke test:

```powershell
powershell -ExecutionPolicy Bypass -File backend\tests\api-smoke.ps1
```

![Respons API daftar produk](screenshot/modul4/api_produk.png)

### Menjalankan

```bash
flutter pub get
flutter run
```

### Pengujian

```bash
flutter analyze
flutter test
```
