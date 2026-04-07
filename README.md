# Aplikasi Simulasi Pemesanan Makanan (Flutter)

Aplikasi ini adalah project demonstrasi antarmuka interaktif pemesanan makanan menggunakan Flutter (Tugas Pertemuan 5 - Teknik Informatika). Fokus utama pada aplikasi ini ada pada UI/UX yang modern, terstruktur, dan fungsional menyerupai aplikasi pemesanan makanan komersial (seperti GoFood/GrabFood) dengan memanfaatkan manajemen Status.

## ✨ Fitur Utama

- **Desain UI/UX Profesional**: Menggunakan komponen Material Card modern lengkap dengan _drop-shadow_ dinamis, Tipografi tegas (`w800`, `w900`), dan garis pemisah (Divider).
- **Manajemen Konteks (StatefulWidget)**: Mengaplikasikan _Reactivity_ pada Flutter. State akan diperbarui dan me-*render* ulang bagian komponen UI yang spesifik ketika variabel data berubah.
- **Kalkulasi Harga Dinamis (Real-time)**: 
    - Penambahan `(+)` dan Pengurangan `(-)` kuantitas pesanan (Qty) melalui tombol pill modern.
    - Mencegah _counter_ kuantitas pesanan berada di bawah angka `0` (Minus).
    - Melakukan _update_ nilai pada **Total Harga Pembayaran** secara otomatis mengikuti banyak jumlah barang.
- **Image Error Handling**: Memiliki penanganan *fallback* menggunakan `errorBuilder` pada Network Image. Ini mencegah layar memunculkan tulisan *error merah/kuning (overflow)* yang merusak formasi layout ketika _link_ gambar gagal dimuat ataupun koneksi internet pengguna terputus.

## 📸 Tampilan (UI)
Desain terbagi menjadi dua bagian interaktif dalam satu layar utama:
1. **Atas**: Menampilkan Gambar Nasi Goreng (menggunakan ClipRRect), Judul, Rating lengkap dengan bintang (1.2k+ Ulasan), Deskripsi potong otomatis menggunakan `TextOverflow.ellipsis`, beserta Harga Satuan.
2. **Bawah**: Menampilkan Total Harga dari pesanan saat ini disertai kontrol dinamis _plus_ dan _minus_ yang tertata rapi di dalam *Rounded Container*.

## 🚀 Memulai Project / Instalasi

Aplikasi ini berjalan dengan standar instalasi *Flutter*:

1. Di dalam direktori project ini (`pertemuan4_2306082`), ambil seluruh ekstensi dependency yang dibutuhkan:
```bash
flutter pub get
```

2. Jalankan aplikasi langsung pada Virtual Emulator, Chrome, atau real device dengan mengeksekusi:
```bash
flutter run
```

## 🛠️ Struktur Komponen Kode
Seluruh fungsionalitas dan layout untuk saat ini diletakkan pada: `lib/main.dart`:
- `MyApp` (`StatelessWidget`): Berisi kerangka Root dari `MaterialApp` dengan Header AppBar "Pertemuan 5".
- `NumberScreen` (`StatefulWidget`): Layar utama pemesanan makanan.
- **Variabel State Utama**:
    - `name`, `description`, `photo` => Konfigurasi Teks Visual dari Makanan.
    - `qty` => Berisi jumlah barang pesanan (Default: 0).
    - `price`, `total` => Berisi harga pokok dan hasil kalkulasi (Price x Qty).


## Screenshot
![alt text](image.png)