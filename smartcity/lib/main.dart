// Mengimpor paket bawaan Flutter Material Design untuk menggunakan komponen UI (Scaffold, Text, Button, dll.)
import 'package:flutter/material.dart';

// Fungsi main() sebagai titik awal (entry point) saat aplikasi dijalankan
void main() {
  // Menjalankan widget utama aplikasi yaitu EcoCityApp
  runApp(const SmartCity());
}

// Widget utama aplikasi yang bersifat statis (StatelessWidget)
class SmartCity extends StatelessWidget {
  // Konstruktor konstan untuk EcoCityApp
  const SmartCity({super.key});

  // Method build() untuk merender struktur antarmuka utama
  @override
  Widget build(BuildContext context) {
    // MaterialApp membungkus seluruh aplikasi dengan tema dan navigasi standar Material Design
    return MaterialApp(
      // Judul aplikasi pada task manager perangkat
      title: 'SmartCity',
      // Menghilangkan pita tulisan "DEBUG" di pojok kanan atas layar
      debugShowCheckedModeBanner: false,
      // Mengatur tema warna utama aplikasi menjadi hijau
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      // Menentukan halaman pertama yang dibuka saat aplikasi berjalan (SplashScreen)
      home: const SplashScreen(),
    );
  }
}

// ============================================================================
// SOAL 1 - SPLASH SCREEN
// ============================================================================
// Widget SplashScreen menggunakan StatefulWidget karena memiliki proses siklus hidup (timer perpindahan halaman)
class SplashScreen extends StatefulWidget {
  // Konstruktor konstan untuk SplashScreen
  const SplashScreen({super.key});

  // Membuat objek State untuk mengelola logika SplashScreen
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

// Kelas State yang menyimpan logika dan tampilan untuk SplashScreen
class _SplashScreenState extends State<SplashScreen> {
  // initState() dipanggil satu kali secara otomatis saat halaman pertama kali dibuat
  @override
  void initState() {
    // Memanggil inisialisasi bawaan dari kelas induk (State)
    super.initState();
    // Memanggil fungsi untuk memulai hitungan mundur perpindahan halaman
    _pindahKeHalaman();
  }

  // Fungsi asynchronous (async) untuk memberikan jeda waktu sebelum pindah halaman
  Future<void> _pindahKeHalaman() async {
    // Menunggu selama 3 detik menggunakan Future.delayed
    await Future.delayed(const Duration(seconds: 5));
    // Mengecek apakah widget masih aktif di layar; jika sudah ditutup, hentikan fungsi agar tidak error
    if (!mounted) return;
    // Berpindah ke HalamanUtama dan menghapus SplashScreen dari riwayat navigasi (pushReplacement)
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HalamanUtama()),
    );
  }

  // Merender tampilan antarmuka SplashScreen
  @override
  Widget build(BuildContext context) {
    // Scaffold menyediakan kerangka dasar halaman (latar belakang, body, dll.)
    return Scaffold(
      // Mengatur warna latar belakang halaman menjadi putih
      backgroundColor: Colors.white,
      // Center menempatkan seluruh isi tepat di tengah layar (vertikal & horizontal)
      body: Center(
        // Column menyusun elemen-elemen di dalamnya secara vertikal (atas ke bawah)
        child: Column(
          // Mengatur posisi elemen agar berkumpul di tengah sumbu vertikal
          mainAxisAlignment: MainAxisAlignment.center,
          // Daftar widget anak di dalam Column
          children: const [
            // Menampilkan ikon daun/lingkungan
            Icon(
              Icons.location_city,
              size: 100, // Ukuran ikon 100 piksel
              color: Colors.blue, // Warna ikon hijau
            ),
            // Memberikan jarak kosong vertikal sebesar 16 piksel
            SizedBox(height: 16),
            // Menampilkan teks nama aplikasi "EcoCity"
            Text(
              'Smart City',
              style: TextStyle(
                fontSize: 32, // Ukuran huruf 32
                fontWeight: FontWeight.bold, // Huruf dicetak tebal
                color: Colors.blue, // Warna teks hijau
              ),
            ),
            // Memberikan jarak kosong vertikal sebesar 8 piksel
            SizedBox(height: 8),
            // Menampilkan teks slogan aplikasi
            Text(
              'Aplikasi Pelaporan Fasilitas Umum',
              style: TextStyle(
                fontSize: 16, // Ukuran huruf 16
                color: Colors.black54, // Warna teks abu-abu gelap
              ),
            ),
            // Memberikan jarak kosong vertikal sebesar 24 piksel
            SizedBox(height: 24),
            // Menampilkan animasi indikator loading melingkar
            CircularProgressIndicator(
              color: Colors.blue, // Warna indikator loading hijau
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// HALAMAN UTAMA (MENGGABUNGKAN SOAL 2, 3, 4, 5, 6, DAN 7)
// ============================================================================
// HalamanUtama menggunakan StatefulWidget karena tampilan berubah saat menu navigasi ditekan atau form direset
class HalamanUtama extends StatefulWidget {
  // Konstruktor konstan untuk HalamanUtama
  const HalamanUtama({super.key});

  // Membuat objek State untuk HalamanUtama
  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

// Kelas State yang mengelola data input form, navigasi, dan tampilan HalamanUtama
class _HalamanUtamaState extends State<HalamanUtama> {
  // Variabel penyimpan indeks menu BottomNavigationBar yang sedang aktif (0 = Laporan, 1 = Tentang)
  int _selectedIndex = 0;


  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _nomorController = TextEditingController();
  // Controller untuk mengambil, mengubah, dan menghapus teks pada TextField Jenis Permasalahan
  final TextEditingController _jenisController = TextEditingController();
  // Controller untuk mengambil, mengubah, dan menghapus teks pada TextField Lokasi
  final TextEditingController _lokasiController = TextEditingController();
  // Controller untuk mengambil, mengubah, dan menghapus teks pada TextField Keterangan
  final TextEditingController _keteranganController = TextEditingController();

  // dispose() dipanggil saat halaman dihapus dari memori untuk membersihkan controller agar tidak bocor memori
  @override
  void dispose() {
    _namaController.dispose();
    _nomorController.dispose();
    _jenisController.dispose(); // Membersihkan controller jenis permasalahan
    _lokasiController.dispose(); // Membersihkan controller lokasi
    _keteranganController.dispose(); // Membersihkan controller keterangan
    super.dispose(); // Memanggil method dispose milik kelas induk
  }

  // Fungsi yang dijalankan saat tombol "Kirim Laporan" ditekan
  void _kirimLaporan() {
    // Menggunakan ScaffoldMessenger untuk memunculkan notifikasi SnackBar di bagian bawah layar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        // Row menyusun ikon checklist dan teks pesan secara horizontal di dalam SnackBar
        content: Row(
          children: const [
            // Ikon checklist berwarna putih
            Icon(
              Icons.check_circle,
              color: Colors.white,
            ),
            // Jarak horizontal antara ikon checklist dan teks sebesar 12 piksel
            SizedBox(width: 12),
            // Expanded agar teks menyesuaikan ruang yang tersedia di dalam SnackBar
            Expanded(
              // Isi pesan notifikasi
              child: Text('Laporan kebersihan berhasil dikirim'),
            ),
          ],
        ),
        // Durasi tampilnya SnackBar selama 3 detik
        duration: const Duration(seconds: 3),
        // Warna latar belakang SnackBar hijau
        backgroundColor: Colors.blue,
      ),
    );
  }

  // Fungsi yang dijalankan saat tombol "Reset Form" ditekan
  void _tampilkanDialogReset() {
    // showDialog() menampilkan jendela pop-up konfirmasi di atas layar
    showDialog(
      context: context,
      builder: (BuildContext context) {
        // AlertDialog membentuk kotak dialog standar dengan judul, isi pesan, dan tombol aksi
        return AlertDialog(
          // Judul dialog konfirmasi
          title: const Text('Konfirmasi Hapus'),
          // Isi pertanyaan konfirmasi
          content: const Text('Apakah Anda yakin ingin mengosongkan form?'),
          // Daftar tombol pilihan tindakan
          actions: [
            // Tombol pilihan pertama: BATAL
            TextButton(
              onPressed: () {
                // Navigator.pop() menutup dialog tanpa mengubah isi form
                Navigator.pop(context);
              },
              child: const Text('BATAL'),
            ),
            // Tombol pilihan kedua: RESET
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red, // Warna latar tombol merah
                foregroundColor: Colors.white, // Warna teks tombol putih
              ),
              onPressed: () {
                _namaController.clear();
                _nomorController.clear();
                _jenisController.clear(); // Mengosongkan isi input Jenis Permasalahan
                _lokasiController.clear(); // Mengosongkan isi input Lokasi
                _keteranganController.clear(); // Mengosongkan isi input Keterangan
                Navigator.pop(context); // Menutup dialog setelah form dikosongkan
              },
              child: const Text('HAPUS'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHalamanBeranda() {
    // SingleChildScrollView membuat halaman bisa digulir (scroll) agar tidak terpotong saat keyboard muncul
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            // Jarak dalam kotak sebesar 16 piksel
            padding: const EdgeInsets.all(16.0),
            // Mengatur gaya kotak (warna latar, sudut melengkung, dan garis tepi)
            decoration: BoxDecoration(
              color: Colors.blue, // Warna latar hijau sangat muda
              borderRadius: BorderRadius.circular(12), // Sudut membulat radius 12
              border: Border.all(color: Colors.green.shade200), // Garis tepi hijau muda
            ),
            // Row menyusun ikon dan teks informasi secara horizontal (kiri ke kanan)
            child: Row(
              children: [
                // Ikon tempat sampah/lingkungan di sisi kiri kartu
                const Icon(
                  Icons.location_city_outlined,
                  size: 55, // Ukuran ikon 48 piksel
                  color: Colors.blue, // Warna ikon hijau
                ),
                // Jarak horizontal antara ikon dan teks sebesar 16 piksel
                const SizedBox(width: 16),
                // Expanded membuat kolom teks mengisi sisa ruang horizontal yang tersedia agar tidak overflow
                Expanded(
                  // Column menyusun judul dan deskripsi secara vertikal
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri
                    children: const [
                      // Judul kartu informasi
                      Text(
                        'Smart City',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      // Jarak vertikal kecil sebesar 4 piksel
                      SizedBox(height: 4),
                      // Deskripsi singkat kartu informasi
                      Text(
                        'Aplikasi Pelaporan Fasilitas Umum di Kota Anda',
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Jarak vertikal antara kartu informasi dan form input sebesar 20 piksel
          const SizedBox(height: 20),

          Container(
            // Jarak dalam kotak sebesar 16 piksel
            padding: const EdgeInsets.all(16.0),
            // Mengatur gaya kotak (warna latar, sudut melengkung, dan garis tepi)
            decoration: BoxDecoration(
              color: Colors.blue, // Warna latar hijau sangat muda
              borderRadius: BorderRadius.circular(12), // Sudut membulat radius 12
              border: Border.all(color: Colors.blue.shade300), // Garis tepi hijau muda
            ),
            // Row menyusun ikon dan teks informasi secara horizontal (kiri ke kanan)
            child: Row(
              children: [
                // Ikon tempat sampah/lingkungan di sisi kiri kartu
                const Icon(
                  Icons.add_road,
                  size: 30, // Ukuran ikon 48 piksel
                  color: Colors.blue, // Warna ikon hijau
                ),
                // Jarak horizontal antara ikon dan teks sebesar 16 piksel
                const SizedBox(width: 16),
                // Expanded membuat kolom teks mengisi sisa ruang horizontal yang tersedia agar tidak overflow
                Expanded(
                  // Column menyusun judul dan deskripsi secara vertikal
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri
                    children: const [
                      // Judul kartu informasi
                      Text(
                        'Jalan Rusak',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      // Jarak vertikal kecil sebesar 4 piksel
                      SizedBox(height: 4),
                      // Deskripsi singkat kartu informasi
                      Text(
                        'Pelaporan kerusakan jalan dan trotoar',
                        style: TextStyle(fontSize: 1300),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Container(
            // Jarak dalam kotak sebesar 16 piksel
            padding: const EdgeInsets.all(16.0),
            // Mengatur gaya kotak (warna latar, sudut melengkung, dan garis tepi)
            decoration: BoxDecoration(
              color: Colors.blue, // Warna latar hijau sangat muda
              borderRadius: BorderRadius.circular(12), // Sudut membulat radius 12
              border: Border.all(color: Colors.blue.shade300), // Garis tepi hijau muda
            ),
            // Row menyusun ikon dan teks informasi secara horizontal (kiri ke kanan)
            child: Row(
              children: [
                // Ikon tempat sampah/lingkungan di sisi kiri kartu
                const Icon(
                  Icons.light,
                  size: 30, // Ukuran ikon 48 piksel
                  color: Colors.blue, // Warna ikon hijau
                ),
                // Jarak horizontal antara ikon dan teks sebesar 16 piksel
                const SizedBox(width: 16),
                // Expanded membuat kolom teks mengisi sisa ruang horizontal yang tersedia agar tidak overflow
                Expanded(
                  // Column menyusun judul dan deskripsi secara vertikal
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri
                    children: const [
                      // Judul kartu informasi
                      Text(
                        'Lampu Jalan',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      // Jarak vertikal kecil sebesar 4 piksel
                      SizedBox(height: 4),
                      // Deskripsi singkat kartu informasi
                      Text(
                        'Pelaporan lampu jalan yang tidak berfungsi',
                        style: TextStyle(fontSize: 1300),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Container(
            // Jarak dalam kotak sebesar 16 piksel
            padding: const EdgeInsets.all(16.0),
            // Mengatur gaya kotak (warna latar, sudut melengkung, dan garis tepi)
            decoration: BoxDecoration(
              color: Colors.blue, // Warna latar hijau sangat muda
              borderRadius: BorderRadius.circular(12), // Sudut membulat radius 12
              border: Border.all(color: Colors.blue.shade300), // Garis tepi hijau muda
            ),
            // Row menyusun ikon dan teks informasi secara horizontal (kiri ke kanan)
            child: Row(
              children: [
                // Ikon tempat sampah/lingkungan di sisi kiri kartu
                const Icon(
                  Icons.delete_rounded,
                  size: 30, // Ukuran ikon 48 piksel
                  color: Colors.blue, // Warna ikon hijau
                ),
                // Jarak horizontal antara ikon dan teks sebesar 16 piksel
                const SizedBox(width: 16),
                // Expanded membuat kolom teks mengisi sisa ruang horizontal yang tersedia agar tidak overflow
                Expanded(
                  // Column menyusun judul dan deskripsi secara vertikal
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri
                    children: const [
                      // Judul kartu informasi
                      Text(
                        'Kebersihan',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      // Jarak vertikal kecil sebesar 4 piksel
                      SizedBox(height: 4),
                      // Deskripsi singkat kartu informasi
                      Text(
                        'Pelaporan sampah dan kebersihan lingkungan',
                        style: TextStyle(fontSize: 1300),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ]    
    );
  }

  // Method terpisah untuk membangun tampilan halaman "Laporan" (Soal 2 & Soal 3)
  Widget _buildHalamanLaporan() {
    // SingleChildScrollView membuat halaman bisa digulir (scroll) agar tidak terpotong saat keyboard muncul
    return SingleChildScrollView(
      // Memberikan jarak tepi dalam sebesar 16 piksel di semua sisi
      padding: const EdgeInsets.all(16.0),
      // Column menyusun kartu informasi dan form input secara vertikal
      child: Column(
        // Meratakan seluruh komponen anak ke sisi kiri (start)
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Container digunakan untuk membuat kotak/kartu informasi
          Container(
            // Jarak dalam kotak sebesar 16 piksel
            padding: const EdgeInsets.all(16.0),
            // Mengatur gaya kotak (warna latar, sudut melengkung, dan garis tepi)
            decoration: BoxDecoration(
              color: Colors.blue, // Warna latar hijau sangat muda
              borderRadius: BorderRadius.circular(12), // Sudut membulat radius 12
              border: Border.all(color: Colors.blue.shade200), // Garis tepi hijau muda
            ),
            // Row menyusun ikon dan teks informasi secara horizontal (kiri ke kanan)
            child: Row(
              children: [
                // Ikon tempat sampah/lingkungan di sisi kiri kartu
                const Icon(
                  Icons.location_city_outlined,
                  size: 55, // Ukuran ikon 48 piksel
                  color: Colors.white, // Warna ikon hijau
                ),
                // Jarak horizontal antara ikon dan teks sebesar 16 piksel
                const SizedBox(width: 16),
                // Expanded membuat kolom teks mengisi sisa ruang horizontal yang tersedia agar tidak overflow
                Expanded(
                  // Column menyusun judul dan deskripsi secara vertikal
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri
                    children: const [
                      // Judul kartu informasi
                      Text(
                        'Form Laporan Masyarakat',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      // Jarak vertikal kecil sebesar 4 piksel
                      SizedBox(height: 4),
                      // Deskripsi singkat kartu informasi
                      Text(
                        'Lengkapi data laporan fasilitas umum',
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Jarak vertikal antara kartu informasi dan form input sebesar 20 piksel
          const SizedBox(height: 20),

          const Text(
            'Nama Pelapor',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          // Kolom input teks untuk Jenis Permasalahan yang terhubung dengan _jenisController
          TextField(
            controller: _namaController,
            decoration: const InputDecoration(
              hintText: 'Nama Anda', // Teks petunjuk contoh pengisian
              border: OutlineInputBorder(), // Bingkai kotak di sekeliling input
            ),
          ),
          const SizedBox(height: 16),

          const Text(
            'No. Telepon',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          // Kolom input teks untuk Jenis Permasalahan yang terhubung dengan _jenisController
          TextField(
            controller: _nomorController,
            decoration: const InputDecoration(
              hintText: 'Nomor Anda', // Teks petunjuk contoh pengisian
              border: OutlineInputBorder(), // Bingkai kotak di sekeliling input
            ),
          ),
          const SizedBox(height: 16),

          // Label untuk input pertama
          const Text(
            'Judul Laporan',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          // Kolom input teks untuk Jenis Permasalahan yang terhubung dengan _jenisController
          TextField(
            controller: _jenisController,
            decoration: const InputDecoration(
              hintText: 'Contoh: Jalan Berlubang', // Teks petunjuk contoh pengisian
              border: OutlineInputBorder(), // Bingkai kotak di sekeliling input
            ),
          ),
          const SizedBox(height: 16),

          // Label untuk input kedua
          const Text(
            'Lokasi Laporan',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          // Kolom input teks untuk Lokasi yang terhubung dengan _lokasiController
          TextField(
            controller: _lokasiController,
            decoration: const InputDecoration(
              hintText: 'Contoh: Braga', // Teks petunjuk contoh pengisian
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),

          // Label untuk input ketiga
          const Text(
            'Deskripsi Laporan',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          // Kolom input teks untuk Keterangan yang terhubung dengan _keteranganController
          TextField(
            controller: _keteranganController,
            maxLines: 3, // Mengatur tinggi kotak input menjadi 3 baris teks
            decoration: const InputDecoration(
              hintText: 'Contoh: Jalan berlubang di tengah jalan.',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }

  // Method terpisah untuk membangun tampilan halaman "Tentang" (Soal 7)
  Widget _buildHalamanTentang() {
    // Center memposisikan konten di tengah layar
    return Column(
      children: [
        Padding(padding: EdgeInsets.all(10)),
        Icon(
          Icons.person_pin_circle_sharp,
          color: Colors.blue,
          size: 80,
        ),
        SizedBox(height: 10),

        Text('Profil Mahasiswa', style: TextStyle(color: Colors.black, fontSize: 20)),
        SizedBox(height: 10),
        
        Container(
            // Jarak dalam kotak sebesar 16 piksel
            padding: const EdgeInsets.all(16.0),
            margin: EdgeInsets.all(10),
            // Mengatur gaya kotak (warna latar, sudut melengkung, dan garis tepi)
            decoration: BoxDecoration(
              color: Colors.blue, // Warna latar hijau sangat muda
              borderRadius: BorderRadius.circular(12), // Sudut membulat radius 12
              border: Border.all(color: Colors.blue), // Garis tepi hijau muda
            ),
            // Row menyusun ikon dan teks informasi secara horizontal (kiri ke kanan)
            child: Row(
              children: [
                // Ikon tempat sampah/lingkungan di sisi kiri kartu
                const Icon(
                  Icons.person,
                  size: 55, // Ukuran ikon 48 piksel
                ),
                // Jarak horizontal antara ikon dan teks sebesar 16 piksel
                const SizedBox(width: 10),

                // Expanded membuat kolom teks mengisi sisa ruang horizontal yang tersedia agar tidak overflow
                Expanded(
                  // Column menyusun judul dan deskripsi secara vertikal
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri
                    children: const [
                      // Judul kartu informasi
                      Text(
                        'Nama',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      // Jarak vertikal kecil sebesar 4 piksel
                      SizedBox(height: 4),
                      // Deskripsi singkat kartu informasi
                      Text(
                        'Morris Sumando Malau',
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5),

          Container(
            // Jarak dalam kotak sebesar 16 piksel
            padding: const EdgeInsets.all(16.0),
            margin: EdgeInsets.all(10),
            // Mengatur gaya kotak (warna latar, sudut melengkung, dan garis tepi)
            decoration: BoxDecoration(
              color: Colors.blue, // Warna latar hijau sangat muda
              borderRadius: BorderRadius.circular(12), // Sudut membulat radius 12
              border: Border.all(color: Colors.blue), // Garis tepi hijau muda
            ),
            // Row menyusun ikon dan teks informasi secara horizontal (kiri ke kanan)
            child: Row(
              children: [
                // Ikon tempat sampah/lingkungan di sisi kiri kartu
                const Icon(
                  Icons.chrome_reader_mode_outlined,
                  size: 55, // Ukuran ikon 48 piksel
                ),
                // Jarak horizontal antara ikon dan teks sebesar 16 piksel
                const SizedBox(width: 16),
                // Expanded membuat kolom teks mengisi sisa ruang horizontal yang tersedia agar tidak overflow
                Expanded(
                  // Column menyusun judul dan deskripsi secara vertikal
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri
                    children: const [
                      // Judul kartu informasi
                      Text(
                        'NIM',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      // Jarak vertikal kecil sebesar 4 piksel
                      SizedBox(height: 4),
                      // Deskripsi singkat kartu informasi
                      Text(
                        '707012500025',
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5),

          Container(
            // Jarak dalam kotak sebesar 16 piksel
            padding: const EdgeInsets.all(16.0),
            margin: EdgeInsets.all(10),
            // Mengatur gaya kotak (warna latar, sudut melengkung, dan garis tepi)
            decoration: BoxDecoration(
              color: Colors.blue, // Warna latar hijau sangat muda
              borderRadius: BorderRadius.circular(12), // Sudut membulat radius 12
              border: Border.all(color: Colors.blue), // Garis tepi hijau muda
            ),
            // Row menyusun ikon dan teks informasi secara horizontal (kiri ke kanan)
            child: Row(
              children: [
                // Ikon tempat sampah/lingkungan di sisi kiri kartu
                const Icon(
                  Icons.location_city_outlined,
                  size: 55, // Ukuran ikon 48 piksel
                ),
                // Jarak horizontal antara ikon dan teks sebesar 16 piksel
                const SizedBox(width: 16),
                // Expanded membuat kolom teks mengisi sisa ruang horizontal yang tersedia agar tidak overflow
                Expanded(
                  // Column menyusun judul dan deskripsi secara vertikal
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri
                    children: const [
                      // Judul kartu informasi
                      Text(
                        'Kelas',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      // Jarak vertikal kecil sebesar 4 piksel
                      SizedBox(height: 4),
                      // Deskripsi singkat kartu informasi
                      Text(
                        '49-03',
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5),

          Container(
            // Jarak dalam kotak sebesar 16 piksel
            padding: const EdgeInsets.all(16.0),
            margin: EdgeInsets.all(10),
            // Mengatur gaya kotak (warna latar, sudut melengkung, dan garis tepi)
            decoration: BoxDecoration(
              color: Colors.blue, // Warna latar hijau sangat muda
              borderRadius: BorderRadius.circular(12), // Sudut membulat radius 12
              border: Border.all(color: Colors.blue), // Garis tepi hijau muda
            ),
            // Row menyusun ikon dan teks informasi secara horizontal (kiri ke kanan)
            child: Row(
              children: [
                // Ikon tempat sampah/lingkungan di sisi kiri kartu
                const Icon(
                  Icons.location_city_outlined,
                  size: 55, // Ukuran ikon 48 piksel
                ),
                // Jarak horizontal antara ikon dan teks sebesar 16 piksel
                const SizedBox(width: 16),
                // Expanded membuat kolom teks mengisi sisa ruang horizontal yang tersedia agar tidak overflow
                Expanded(
                  // Column menyusun judul dan deskripsi secara vertikal
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri
                    children: const [
                      // Judul kartu informasi
                      Text(
                        'Program Studi',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      // Jarak vertikal kecil sebesar 4 piksel
                      SizedBox(height: 4),
                      // Deskripsi singkat kartu informasi
                      Text(
                        'Sistem Informasi Kota Cerdas',
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5),
      ],
    );
  }

  // Merender kerangka utama HalamanUtama
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Bagian bilah atas layar (AppBar) dengan judul "EcoCity"
      appBar: AppBar(
        title: const Text('SmartCity'),
        backgroundColor: Colors.blue, // Warna latar AppBar hijau
        foregroundColor: Colors.white, // Warna teks judul putih
      ),

      // Menampilkan isi halaman sesuai indeks menu yang dipilih (0 = Laporan, selain 0 = Tentang)
      body: _selectedIndex == 0
          ? _buildHalamanLaporan()
          : _buildHalamanTentang(),


      // Bagian bawah layar yang menumpuk BottomAppBar dan BottomNavigationBar secara vertikal
      bottomNavigationBar: Column(
        // MainAxisSize.min memastikan tinggi Column hanya sebesar isi di dalamnya (tidak memenuhi seluruh layar)
        mainAxisSize: MainAxisSize.min,
        children: [
          // Kondisi if: BottomAppBar hanya ditampilkan ketika pengguna berada di menu Laporan (_selectedIndex == 0)
          if (_selectedIndex == 0)
            // BottomAppBar sebagai wadah tombol tindakan di bagian bawah
            BottomAppBar(
              // Row menyusun tombol Kirim Laporan dan Reset Form secara berdampingan (horizontal)
              child: Row(
                children: [
                  // Expanded membagi lebar tombol pertama secara merata (50%)
                  Expanded(
                    // Tombol dengan ikon dan teks untuk mengirim laporan
                    child: ElevatedButton.icon(
                      onPressed: _kirimLaporan, // Memanggil fungsi SnackBar saat ditekan
                      icon: const Icon(Icons.save), // Ikon pesawat kertas
                      label: const Text('Simpan'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue, // Warna tombol hijau
                        foregroundColor: Colors.white, // Warna teks & ikon putih
                      ),
                    ),
                  ),
                  // Jarak horizontal antar tombol sebesar 12 piksel
                  const SizedBox(width: 12),
                  // Expanded membagi lebar tombol kedua secara merata (50%)
                  Expanded(
                    // Tombol bergaris tepi dengan ikon dan teks untuk mereset form
                    child: OutlinedButton.icon(
                      onPressed: _tampilkanDialogReset, // Memanggil fungsi AlertDialog saat ditekan
                      icon: const Icon(Icons.delete_outline, color: Colors.red), // Ikon hapus merah
                      label: const Text(
                        'Hapus',
                        style: TextStyle(color: Colors.red), // Teks berwarna merah
                      ),
                      style: ElevatedButton.styleFrom(
                        side: const BorderSide(color: Colors.red), // Garis tepi tombol merah
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // BottomNavigationBar untuk navigasi perpindahan antarhalaman
          BottomNavigationBar(
            // Menunjukkan indeks menu yang sedang aktif
            currentIndex: _selectedIndex,
            // Warna ikon dan label saat menu sedang dipilih
            selectedItemColor: Colors.blue,
            // Fungsi yang dijalankan saat salah satu item navigasi diketuk
            onTap: (int index) {
              // setState() memberitahu Flutter untuk memperbarui tampilan layar sesuai indeks baru
              setState(() {
                _selectedIndex = index;
              });
            },
            // Daftar item menu navigasi (2 menu: Laporan dan Tentang)
            items: const [
              // Item menu pertama (indeks 0)
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Beranda',
              ),
              // Item menu kedua (indeks 1)
              BottomNavigationBarItem(
                icon: Icon(Icons.info_outline),
                label: 'Laporan',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.info_outline),
                label: 'Profil',
              ),
            ],
          ),
        ],
      ),
    );
  }
}