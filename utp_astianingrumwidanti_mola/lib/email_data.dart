import 'package:flutter/material.dart';

const String namaUser = 'Astianingrum Widanti';
const String emailUser = 'astia.widanti@gmail.com';

class Email {
  final int id;
  final String pengirim;
  final String emailPengirim;
  final String subjek;
  final String isi;
  final String waktu;
  final Color warna;
  bool sudahDibaca;
  bool berbintang;

  Email({
    required this.id,
    required this.pengirim,
    required this.emailPengirim,
    required this.subjek,
    required this.isi,
    required this.waktu,
    required this.warna,
    this.sudahDibaca = false,
    this.berbintang = false,
  });
}

final List<Email> daftarEmail = [
  Email(
    id: 1,
    pengirim: 'Google',
    emailPengirim: 'no-reply@accounts.google.com',
    subjek: 'Peringatan keamanan',
    isi: 'Login baru terdeteksi di perangkat Windows.\n\n'
        'Jika ini memang Anda, Anda tidak perlu melakukan apa pun. '
        'Jika bukan, kami akan membantu Anda mengamankan akun.',
    waktu: '10.24',
    warna: Colors.blue,
  ),
  Email(
    id: 2,
    pengirim: 'Asdos Mobile Lanjut',
    emailPengirim: 'asdos.mola@gmail.com',
    subjek: 'Informasi Ujian Tengah Praktikum',
    isi: 'Halo semuanya,\n\n'
        'UTP akan diperiksa langsung secara offline pada pertemuan 9 '
        'sesuai jadwal kelas masing-masing. Pastikan aplikasi sudah dapat '
        'dijalankan sebelum kelas dimulai.\n\nSemangat mengerjakannya!',
    waktu: '09.15',
    warna: Colors.teal,
    berbintang: true,
  ),
  Email(
    id: 3,
    pengirim: 'GitHub',
    emailPengirim: 'noreply@github.com',
    subjek: '[GitHub] Pull request berhasil di-merge',
    isi: 'Pull request "Pertemuan 7" telah berhasil di-merge ke branch main.\n\n'
        'Anda dapat menghapus branch tersebut dengan aman.',
    waktu: '08.02',
    warna: Colors.blueGrey,
    sudahDibaca: true,
  ),
  Email(
    id: 4,
    pengirim: 'Siakadu Unila',
    emailPengirim: 'siakadu@unila.ac.id',
    subjek: 'Pengingat Pengisian KRS',
    isi: 'Yth. Mahasiswa,\n\n'
        'Batas akhir pengisian KRS semester ganjil adalah minggu depan. '
        'Segera lakukan pengisian dan konsultasikan dengan dosen PA.',
    waktu: 'Kemarin',
    warna: Colors.orange,
    sudahDibaca: true,
  ),
  Email(
    id: 5,
    pengirim: 'Spotify',
    emailPengirim: 'no-reply@spotify.com',
    subjek: 'Playlist baru untuk menemani belajarmu',
    isi: 'Kami membuat playlist "Fokus Belajar" khusus untukmu.\n\n'
        'Dengarkan sekarang dan tetap semangat!',
    waktu: 'Kemarin',
    warna: Colors.green,
    sudahDibaca: true,
  ),
  Email(
    id: 6,
    pengirim: 'Rina Putri',
    emailPengirim: 'rina.putri@gmail.com',
    subjek: 'Bahan kerja kelompok',
    isi: 'Hai,\n\n'
        'Aku sudah upload bahan presentasi ke Drive ya. '
        'Tolong dicek bagian kamu sebelum hari Jumat.\n\nTerima kasih!',
    waktu: '18 Okt',
    warna: Colors.pink,
    sudahDibaca: true,
    berbintang: true,
  ),
  Email(
    id: 7,
    pengirim: 'LinkedIn',
    emailPengirim: 'messages-noreply@linkedin.com',
    subjek: 'Anda muncul di 12 penelusuran minggu ini',
    isi: 'Lihat siapa saja yang mencari profil Anda minggu ini.',
    waktu: '17 Okt',
    warna: Colors.indigo,
    sudahDibaca: true,
  ),
  Email(
    id: 8,
    pengirim: 'Canva',
    emailPengirim: 'hello@canva.com',
    subjek: 'Desain Anda siap dibagikan',
    isi: 'Desain "Poster Seminar" sudah selesai diunduh.\n\n'
        'Bagikan ke teman-teman Anda sekarang.',
    waktu: '15 Okt',
    warna: Colors.purple,
    sudahDibaca: true,
  ),
];
