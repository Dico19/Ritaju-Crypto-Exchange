# Ritaju Crypto Exchange

Aplikasi *Ritaju Crypto* adalah aplikasi mobile berbasis Flutter yang menampilkan UI modern untuk simulasi trading dan monitoring portofolio aset kripto. Aplikasi ini masih menggunakan data dummy (belum terhubung ke backend/API), namun sudah memiliki struktur dan tampilan seperti aplikasi crypto exchange sungguhan.

---

## 📌 Identitas

- *Nama*  : Ritaju Arrifkiyani
- *NIM*   : 14022300007  
- *Kelas* : 5B-INF
- *Mata Kuliah* : Pemrograman Mobile
- *Dosen Pengampu* : Faisal Akhmad S.Kom., M.Kom.
- *Prodi* : Sistem Informasi
- *Fakultas* : Ilmu Komputer
- *UNIVERSITAS BINA BANGSA SERANG*

---

## 🧾 Deskripsi Singkat

Ritaju Crypto menampilkan informasi portofolio kripto, daftar market, halaman trading, dan profil pengguna dalam satu aplikasi. UI menggunakan tema dark dengan gaya glassmorphism sehingga terasa modern dan elegan.

Aplikasi ini cocok sebagai:
- Studi kasus pemrograman mobile dengan *Flutter*
- Contoh implementasi *multi screen, **bottom navigation, dan **routing*
- Template awal untuk aplikasi crypto yang nantinya bisa dihubungkan dengan API asli

---

## ⭐ Fitur Utama

### 1. Login Screen
- Form *Email* & *Password* dengan validasi sederhana
- Tombol *Masuk* dengan efek loading singkat
- Setelah login akan diarahkan ke halaman utama (Dashboard)

### 2. Dashboard (Home)
- Menampilkan *Total Balance / Total Portfolio Value* (dummy)
- Section *Top Movers*: coin dengan perubahan harga 24 jam terbesar
- Section *Your Holdings*: daftar kepemilikan koin lengkap dengan:
  - Simbol koin
  - Jumlah holdings
  - Nilai dalam USD
- Desain kartu menggunakan efek *glassmorphism* melalui widget _GlassCard

### 3. Market
- Daftar semua koin dari CryptoService.coins
- Fitur *search* (mencari berdasarkan nama atau simbol coin)
- Menampilkan:
  - Nama dan simbol coin
  - Harga terkini (dummy)
  - Perubahan 24 jam (persentase)
  - Nilai estimasi holdings dalam USD
- Klik salah satu koin → menuju halaman *Coin Detail*

### 4. Quick Trade
- Memilih coin dari dropdown
- Mengatur mode *BUY / SELL* dengan ToggleButtons
- Input jumlah coin yang ingin diperdagangkan
- Perhitungan otomatis total dalam USD
- Tombol *Konfirmasi* menampilkan dialog hasil order (dummy, belum terhubung server)

### 5. Portfolio
- Menampilkan *Total Portfolio Value*
- Daftar seluruh holdings:
  - Nama coin + simbol
  - Jumlah koin
  - Nilai USD dan persentase terhadap total portofolio
- Data diambil dari CryptoService (dummy)

### 6. Profile
- Menampilkan informasi user demo (nama & email)
- Menu:
  - Pengaturan Theme (placeholder)
  - About App
  - Logout → kembali ke halaman login

### 7. Detail Coin & Trade Per Coin
- Halaman detail koin:
  - Nama, simbol, harga, dan perubahan 24 jam
  - Informasi holdings untuk coin tersebut
- Tombol *Trade* pada detail coin akan membuka halaman TradeScreen khusus coin yang dipilih

---

## 🛠 Teknologi yang Digunakan

- *Flutter* (Dart)  
- *Material Design Components*  
- State sederhana menggunakan *StatefulWidget* dan setState  
- *Routing* menggunakan MaterialApp.routes dan Navigator.pushNamed  

---

## ▶ Cara Menjalankan Aplikasi

1. Pastikan *Flutter SDK* sudah terinstal dan terkonfigurasi  
   ```bash
   flutter doctor
Clone / buka project ini di VS Code atau Android Studio.

1. Jalankan perintah berikut di folder project (tempat pubspec.yaml berada):
- bash
- Copy code
- flutter pub get
- Jalankan emulator Android / sambungkan device fisik.

2. Jalankan aplikasi:
- bash
- Copy code
- flutter run

atau via VS Code:
- Tekan F5, atau
- Buka tab Run & Debug → pilih Run
- Login (dummy):
- Email : bebas (misal demo@mail.com)
- Password : minimal 4 karakter (misal 1234)

---

## 📸 Screenshot Semua Halaman
![Home](screenshots/home.jpg)
![Market](screenshots/market.jpg)
![Profile](screenshots/profile.jpg)
![Portofolio](screenshots/portofolio.jpg)
![Trade](screenshots/trade.jpg)

---

📚 Catatan
- Semua data yang tampil di aplikasi saat ini masih dummy dari kelas CryptoService.
- Aplikasi dapat dikembangkan lebih lanjut dengan:
- Mengganti sumber data menjadi API nyata (misal: CoinGecko / Binance)
- Menambah grafik harga (chart)
- Menambahkan autentikasi sebenarnya (Firebase/Auth, dsb)

---

✍ Dibuat oleh
## Ritaju Arrifkiyani – 5B-INF