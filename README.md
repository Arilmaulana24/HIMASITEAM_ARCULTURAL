# ARCultural - Mobile Homepage

Homepage mobile untuk aplikasi ARCultural yang menampilkan warisan budaya Nusantara dengan teknologi AR.

## Fitur

- 🎨 Design sesuai dengan mockup yang diberikan
- 🔍 Search bar untuk pencarian
- 🏛️ Banner informasi budaya
- 📱 Card untuk Putri Pukes dan Rumah Aceh dengan tombol "Lihat Dalam AR"
- 📰 Section artikel budaya
- 🧭 Bottom navigation bar dengan 5 menu (Home, Notification, Scan Disini, Subscription, Profil)

## Cara Menjalankan

1. Pastikan Flutter sudah terinstall di komputer Anda
2. Buka terminal di folder project ini
3. Jalankan perintah berikut:

```bash
flutter pub get
```

4. Jalankan aplikasi:

```bash
flutter run
```

## Struktur Project

```
ARCULTURAL/
├── assets/
│   └── img/
│       ├── Artikel.png
│       ├── batik.png
│       ├── logoHomepage.png
│       ├── menuputripukes.png
│       └── menuRumahAdat.png
├── lib/
│   ├── main.dart          # Entry point aplikasi
│   └── homepage.dart      # UI Homepage
├── pubspec.yaml
├── analysis_options.yaml
└── README.md
```

## Warna yang Digunakan

- Primary Color: `#8B2635` (Merah Maroon)
- Background: `#F5F5F5` (Abu-abu terang)
- Banner: `#FFF8E1` (Cream)
- Card: `#2D1810` (Coklat gelap)

## Catatan

- Aplikasi ini menggunakan Flutter SDK 3.0.0 atau lebih tinggi
- Semua asset gambar sudah dikonfigurasi di `pubspec.yaml`
- Design responsive untuk berbagai ukuran layar mobile

