Nama: Cindy Claudia Septiani
NPM:23552011412
Kelas: 23 CNS A

BAGIAN A – TEORI (Penjelasan Lengkap)
1. Perbedaan antara Cubit dan Bloc dalam arsitektur Flutter
Cubit
•	Bagian dari package flutter_bloc
•	Lebih sederhana
•	Hanya memiliki state dan fungsi untuk mengubah state
•	Tidak memiliki event
•	Perubahan langsung dengan memanggil method
Bloc
•	Lebih kompleks
•	Menggunakan konsep event → blocker → state
•	Cocok untuk aplikasi besar
•	Alur data lebih terstruktur dan predictable
2. Mengapa penting memisahkan model, logic bisnis, dan UI dalam Flutter
•	Mudah di-maintain karena kode rapi dan modular
•	Logic & UI tidak bercampur, sehingga perubahan UI tidak mengubah bisnis logic
•	Reusable components
•	Testing lebih mudah
•	Scalability lebih baik
Ini mengikuti prinsip Clean Architecture dan Separation of Concern.
3. Minimal tiga state yang mungkin digunakan dalam CartCubit
Contoh 3 state:
1.	CartInitial
o	Saat keranjang masih kosong
2.	CartUpdated
o	Saat item ditambahkan/diubah/hapus
3.	CartLoading / CartError
o	Jika ada proses berat (opsional)
State ini membantu UI merespon setiap perubahan keranjang.

2. Penjelasan Proyek Flutter – Aplikasi Toko Boneka
a. Tujuan Proyek
Proyek ini dibuat untuk membangun aplikasi sederhana yang menampilkan katalog boneka, lengkap dengan:
•	Daftar Produk
•	Gambar Boneka
•	Detail Produk
•	Fitur Keranjang (Cart)
b. Struktur Halaman Aplikasi
Aplikasi dibangun menggunakan beberapa file utama:
1. Home Page (Daftar Boneka)
Berisi:
•	Grid view produk
•	Gambar boneka dari URL
•	Harga
•	Nama
•	Tombol menuju halaman detail
Setiap produk ditampilkan dalam format kartu (ProductCard).
2. Detail Produk
Menampilkan:
•	Foto ukuran besar
•	Nama boneka
•	Harga
•	Deskripsi produk
•	Tombol Tambah ke Keranjang
Data diambil dari ProductModel.
3. Keranjang (Cart Page)
Berisi daftar produk yang ditambahkan pengguna.
Fitur:
•	Menampilkan total harga
•	Menghapus item
•	Menambah item
c. Dataset Produk
Semua produk boneka menggunakan gambar dari link online yang kamu berikan, misalnya:
•	Teddy Bear Pixabay
•	Boneka kucing dari Istana Boneka
•	Boneka dari Shopee
•	Boneka Miniso look-alike
•	Boneka Panda
•	Boneka Pink
•	Boneka Cute Premium
Semua produk ini ditampung dalam file product_model.dart.
d. Cara Kerja Aplikasi
1.	Home Page menampilkan semua produk melalui GridView.
2.	Saat produk diklik, aplikasi membuka Detail Page.
3.	Pengguna dapat menambahkan boneka ke keranjang.
4.	Data keranjang disimpan sementara dalam list global atau state.
5.	Halaman Cart Page menampilkan isi keranjang serta total harga.
________________________________________
e. Output Akhir Proyek
Aplikasi menghasilkan:
Tampilan katalog boneka
Halaman detail lengkap
Gambar high-quality dari link internet
Fitur menambahkan ke keranjang
 Total belanja otomatis
Proyek ini dapat dikembangkan lebih lanjut menjadi aplikasi e-commerce lengkap.

f. Kesimpulan
Aplikasi toko boneka ini merupakan implementasi dasar Flutter untuk:
•	Pengelolaan data menggunakan model
•	Navigasi antar halaman
•	Menampilkan gambar network
•	State management sederhana (cart)
•	Pembuatan UI e-commerce sederhana dengan Material Design
Proyek ini cocok sebagai studi kasus untuk mahasiswa dalam memahami dasar pembuatan aplikasi mobile.

