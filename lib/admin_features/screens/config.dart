import 'package:flutter/material.dart';

// ==========================================
// 1. KONFIGURASI WARNA & VARIABEL GLOBAL
// ==========================================

// --- WARNA TEMA ---
const Color mainBlue = Color(0xFF0085FF);
const Color inputCyan = Color(0xFF2DD4BF);
const Color cardGrey = Color(0xFFD9D9D9);
const Color logoPink = Color(0xFFFF2E63);
const Color chartTeal = Color(0xFF009688);
const Color chartYellow = Color(0xFFFFC107);

// --- DATA USER (LOGIN) ---
List<Map<String, String>> databaseUser = [
  {
    'username': 'admin',
    'password': '123',
    'role': 'Admin',
    'nama': 'Ari Firmansyah',
  },
];

// --- DATA ANAK (MASTER DATA) ---
List<Map<String, dynamic>> globalDataAnak = [
  {
    'nik': '2313132913921839',
    'nama': 'Mevy Kumalasari',
    'tempat_lahir': 'Bondowoso',
    'tgl_lahir': '2020-05-20',
    'anak_ke': '1',
    'gol_darah': 'O',
    'jk': 'Perempuan',
    'no_kk': '3511000000000001',
    'ibu': 'Mevy Wardhana',
    'nama_ayah': 'Agus Wardhana',
    'alamat': 'Koncer Kidul, Bondowoso',
  },
  {
    'nik': '3512040304200001',
    'nama': 'MUHAMMAD BUSYRO',
    'tempat_lahir': 'Bondowoso',
    'tgl_lahir': '2023-11-12',
    'anak_ke': '1',
    'gol_darah': 'A',
    'jk': 'Laki-laki',
    'no_kk': '3512040304200099',
    'ibu': 'JUMIYATUN HASANAH',
    'nama_ayah': 'Budi Santoso',
    'alamat': 'Tegalampel, Bondowoso',
  },
  {
    'nik': '3512040606200001',
    'nama': 'MOHAMMAD ZADID TAQWA',
    'tempat_lahir': 'Bondowoso',
    'tgl_lahir': '2023-08-01',
    'anak_ke': '2',
    'gol_darah': 'AB',
    'jk': 'Laki-laki',
    'no_kk': '3512040606200088',
    'ibu': 'Rpusmawati',
    'nama_ayah': 'Hadi Prayitno',
    'alamat': 'Curahdami, Bondowoso',
  },
  {
    'nik': '3512040912200001',
    'nama': 'MOCH.DIRGANTARA SYABILAL PUTRA',
    'tempat_lahir': 'Bondowoso',
    'tgl_lahir': '2023-02-20',
    'anak_ke': '1',
    'gol_darah': 'O',
    'jk': 'Laki-laki',
    'no_kk': '3512040912200077',
    'ibu': 'NUR AISYAH',
    'nama_ayah': 'Slamet Riyadi',
    'alamat': 'Tamansari, Bondowoso',
  },
  {
    'nik': '3512041409200002',
    'nama': 'KENZI ADHINATA PRATAMA',
    'tempat_lahir': 'Bondowoso',
    'tgl_lahir': '2024-01-15',
    'anak_ke': '2',
    'gol_darah': 'B',
    'jk': 'Laki-laki',
    'no_kk': '3512041409200066',
    'ibu': 'Fitri Maulida',
    'nama_ayah': 'Joko Widodo',
    'alamat': 'Maesan, Bondowoso',
  },
];

// --- DATA ORANG TUA (MASTER DATA) ---
List<Map<String, dynamic>> globalDataOrangTua = [
  {
    'no_kk': '3172010502090982',
    'nik_ibu': '3511001298643251',
    'nama_ibu': 'Amanda Azahra Kirana',
    'tempat_lahir_ibu': 'Bondowoso',
    'tgl_lahir_ibu': '15/04/1999',
    'gol_darah_ibu': 'AB',
    'nik_ayah': '3511004216657001',
    'nama_ayah': 'Bimantara Dwi Aditya',
    'alamat': 'Jalan Sukowono, Desa Sumbersari',
    'telepon': '082365958119',
  },
  {
    'no_kk': '3216061907160050',
    'nik_ibu': '3511001298643000',
    'nama_ibu': 'Razia Ulfa',
    'tempat_lahir_ibu': 'Jember',
    'tgl_lahir_ibu': '20/05/2000',
    'gol_darah_ibu': 'O',
    'nik_ayah': '3511004216657002',
    'nama_ayah': 'Farisy Rafsanjani',
    'alamat': 'Jalan Mawar No 12',
    'telepon': '081973245963',
  },
];

// --- DATA IMUNISASI ---
List<Map<String, dynamic>> globalDataImunisasi = [
  {'nama_vaksin': 'Hepatitis B'},
  {'nama_vaksin': 'BCG'},
  {'nama_vaksin': 'Polio Tetes 1'},
  {'nama_vaksin': 'DPT-HB-Hib 1'},
  {'nama_vaksin': 'Polio Tetes 2'},
];

// --- DATA JADWAL POSYANDU ---
List<Map<String, dynamic>> globalDataJadwalPosyandu = [
  {'tanggal': '04-06-2024', 'jam_buka': '09:00', 'jam_tutup': '12:00'},
  {'tanggal': '09-07-2024', 'jam_buka': '09:00', 'jam_tutup': '12:00'},
];

// --- DATA EDUKASI ---
List<Map<String, dynamic>> globalDataEdukasi = [
  {
    'judul': 'Ketahui 6 Ciri-ciri Anak Sehat',
    'isi':
        'Ciri-ciri anak yang mempunyai pertumbuhan baik adalah aktif bergerak dan ceria.',
    'foto': '',
  },
  {
    'judul': 'Pentingnya Makanan Gizi Seimbang',
    'isi':
        'Memastikan si kecil mendapatkan asupan makanan 4 sehat 5 sempurna setiap hari.',
    'foto': '',
  },
  {
    'judul': 'Begini Membentuk Pola Makan Sehat',
    'isi':
        'Ada banyak manfaat yang bisa diperoleh jika membiasakan pola makan sehat sejak dini.',
    'foto': '',
  },
];

// --- DATA POSYANDU (DATA PENIMBANGAN/PENCATATAN) ---
List<Map<String, dynamic>> globalDataPosyandu = [
  {
    'nama_anak': 'Mevy Kumalasari',
    'tb': '72',
    'bb': '8.5',
    'umur': '9',
    'tgl_posyandu': '12-06-2024',
    'vaksin': ['Hepatitis B', 'BCG'],
    'kondisi': 'Sehat',
  },
  {
    'nama_anak': 'Jihan Kayla',
    'tb': '100',
    'bb': '30',
    'umur': '47',
    'tgl_posyandu': '12-06-2024',
    'vaksin': ['Campak'],
    'kondisi': 'Sehat',
  },
];

// --- DATA PENGATURAN AKUN (ADMIN) ---
// Ini yang baru ditambahkan untuk fitur Pengaturan Akun
List<Map<String, dynamic>> globalDataAkun = [
  {
    'nama': 'Yanuar Ardhika',
    'email': 'ardhikayanuar58@gmail.com',
    'password': '123',
    'jk': 'Laki-laki',
  },
  {
    'nama': 'Rafika Dwi Shefira',
    'email': 'rafika8711@gmail.com',
    'password': '123',
    'jk': 'Perempuan',
  },
  {
    'nama': 'Insan Hidayah',
    'email': 'insan@gmail.com',
    'password': '123',
    'jk': 'Perempuan',
  },
  {
    'nama': 'Herawati Landara Sinaga',
    'email': 'herawatilandarasinaga04@gmail.com',
    'password': '123',
    'jk': 'Perempuan',
  },
  {
    'nama': 'Nike Wulan Avrilia',
    'email': 'nikewulan9079@gmail.com',
    'password': '123',
    'jk': 'Perempuan',
  },
];
