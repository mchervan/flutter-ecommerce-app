# Flutter E-Commerce App

## Informasi Mahasiswa

* **Nama**: MOCHAMAD ERVAN
* **NIM**: 2205101111
* **Mata Kuliah**: Pemrograman Mobile / Flutter
* **Jenis Tugas**: Tugas Kuliah – Proyek Aplikasi Mobile

---

## Deskripsi Proyek

Flutter E-Commerce App adalah aplikasi mobile berbasis **Flutter** yang dirancang sebagai simulasi aplikasi e-commerce sederhana. Aplikasi ini bertujuan untuk menerapkan konsep dasar pengembangan aplikasi mobile menggunakan Flutter, seperti struktur proyek, routing halaman, penggunaan widget, manajemen aset, serta integrasi data sederhana.

Proyek ini dibuat untuk memenuhi kebutuhan tugas perkuliahan dan sebagai sarana pembelajaran dalam memahami pengembangan aplikasi lintas platform (Android, iOS, Web, dan Desktop) menggunakan satu basis kode.

---

## Fitur Aplikasi

* Halaman utama (Home)
* Daftar produk
* Detail produk
* Tampilan gambar produk
* Navigasi antar halaman
* Desain UI responsif
* Mendukung multi-platform (Android, iOS, Web, Desktop)

---

## Struktur Direktori Proyek

Berikut adalah struktur utama proyek Flutter ini (fokus pada folder **lib**):

```
lib/
│── main.dart            # Entry point aplikasi Flutter
└── src/
    │── config/
    │   └── route.dart   # Konfigurasi routing / navigasi aplikasi
    │
    │── model/
    │   │── category.dart  # Model data kategori produk
    │   │── data.dart      # Data dummy / sumber data produk
    │   └── product.dart   # Model data produk
    │
    │── pages/
    │   │── homePage.dart          # Halaman utama (Home)
    │   │── mainPage.dart          # Halaman utama dengan navigasi
    │   │── product_detail.dart    # Halaman detail produk
    │   └── shoping_cart_page.dart # Halaman keranjang belanja
    │
    │── theme/
    │   │── light_color.dart # Konfigurasi warna tema terang
    │   └── theme.dart       # Pengaturan tema aplikasi
    │
    └── widgets/
        │── BottomNavigationBar/
        │   │── bootom_navigation_bar.dart
        │   │── bottom_curved_Painter.dart
        │   └── centered_elasticIn_curve.dart
        │
        │── bottom_navigation_bar.dart
        │── customRoute.dart
        │── prduct_icon.dart
        │── product_card.dart
        └── title_text.dart
```

Struktur ini menerapkan pemisahan kode berdasarkan **fungsi dan tanggung jawab** (config, model, pages, theme, widgets) sehingga aplikasi lebih terorganisir, mudah dipahami, dan mudah dikembangkan.

---

## Teknologi yang Digunakan

* **Flutter SDK**
* **Dart**
* **Material Design**
* **Multi-platform Flutter (Android, iOS, Web, Desktop)**

---

## Cara Menjalankan Proyek

1. Pastikan Flutter SDK sudah terinstall

   ```bash
   flutter --version
   ```

2. Clone atau buka direktori proyek

   ```bash
   cd flutter_ecommerce_app-1.0.0
   ```

3. Install dependency

   ```bash
   flutter pub get
   ```

4. Jalankan aplikasi

   ```bash
   flutter run
   ```

---

## Tujuan Pembelajaran

* Memahami struktur proyek Flutter
* Mengimplementasikan UI menggunakan widget Flutter
* Menerapkan navigasi antar halaman
* Mengelola asset dalam aplikasi Flutter
* Menjalankan aplikasi Flutter di berbagai platform

---

## Catatan

Proyek ini dikembangkan untuk keperluan **akademik** dan pembelajaran. Data produk dan fitur masih bersifat simulasi dan belum terhubung dengan sistem backend atau payment gateway.

---

## Penutup

Dengan adanya proyek Flutter E-Commerce App ini, diharapkan mahasiswa dapat memahami dasar-dasar pengembangan aplikasi mobile menggunakan Flutter serta siap untuk mengembangkan aplikasi yang lebih kompleks di masa mendatang.

---

© 2026 – MOCHAMAD ERVAN (2205101111)
