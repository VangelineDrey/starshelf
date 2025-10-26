# StarShelf

**StarShelf** adalah aplikasi Flutter yang dirancang untuk menyimpan dan mengorganisir daftar buku dan film favoritmu. Terinspirasi dari tema galaksi, aplikasi ini menggabungkan desain yang playful dan nyaman dengan fitur yang fungsional cocok untuk pelajar, kreator, dan siapa pun yang suka mengoleksi cerita-cerita penuh makna.

---

## Fitur Utama

- Simpan dan kelola daftar **buku dan film favorit**
- Beri rating dengan bintang (1-5)
- Tambahkan catatan pribadi dan gambar cover
- Melakukan operasi **CRUD lengkap** (Tambah, Edit, Hapus)
- Menampilkan data dalam bentuk ListView atau GridView
- Filter berdasarkan genre dan urutkan berdasarkan rating (opsional)
- Data disimpan secara lokal menggunakan **Hive** (cocok digunakan secara offline)

---

## Dependencies yang Digunakan

- `provider` : state management
- `hive_flutter` : database lokal Hive
- `path_provider` : akses direktori lokal
- `image_picker` : memilih gambar dari galeri
- `flutter_launcher_icons` : custom icon untuk aplikasi

---

## Database

Menggunakan **Hive** untuk menyimpan data secara lokal (offline support).  
Data yang disimpan meliputi:
- Judul
- Genre
- Rating
- Catatan (opsional)
- Gambar cover (opsional)
- Tipe item (Book atau Movie)

---

## Desain & Branding

- Warna utama: Cosmic Purple, Nebula Blue, Starlight Yellow
- Maskot: **CosmoCorgi** (karakter corgi chibi astronot yang muncul di UI aplikasi)
- UI yang clean, dreamy, dan responsif
- Logo: Rak buku berbentuk bintang dengan buku dan film reel

---

## Struktur Project

- `models` : struktur data item favorit
- `providers` : state management
- `screens` : halaman utama aplikasi (Home & Add/Edit)
- `widgets` : komponen UI yang reusable (contohnya: ItemCard)
- `theme` : warna dan gaya visual aplikasi
- `main.dart` : entry point dari aplikasi

---

## Cara Menjalankan Project

1. Pilih device (disarankan langsung emulate ke handphone)
2. Jalankan command berikut di terminal Android Studio / Visual Studio Code:
```bash
flutter pub get
flutter run
```

Dibuat oleh:
## Evangeline Audrey Kartawahyudi (825230015)
