# InteractiveWallpaperPixel-Art
Wallpaper ini bisa kalian gunakan secara gratis menggunakan aplikasi Lively Wallpaper yang tersedia di Microsoft Store.   Wallpaper ini dilengkapi dengan fitur pengatur waktu Pomodoro, kalender, jurnal atau catatan harian, mutabaah harian, catatan tempel, serta berbagai elemen interaktif lainnya yg dapat membantu meningkatkan produktivitas kalian.


Tentang Proyek
Wallpaper interaktif ini dirancang untuk membantu meningkatkan produktivitas harian Anda langsung dari layar utama. Proyek ini gratis dan menggunakan aplikasi Lively Wallpaper.

Fitur Utama
- Pomodoro Timer untuk mengatur waktu kerja dan istirahat.
- Kalender untuk memantau jadwal dan tanggal.
- Jurnal dan Catatan Harian untuk refleksi atau menulis kegiatan.
- Mutabaah Harian untuk memantau ibadah atau kebiasaan baik.
- Catatan Tempel (Sticky Notes) untuk pengingat cepat.
- Elemen Interaktif lainnya yang membuat tampilan lebih dinamis.

DESK PEGBOARD - desktop workshop gelap (Windows)
================================================

Isi: wallpaper hidup (jam, timer pomodoro, to-do, kalender Google, sticky note,
jurnal harian, progress)  + skrip pemasangan.

Yang dibutuhkan
  - Windows 10/11
  - Lively Wallpaper (gratis) untuk menampilkan wallpaper HTML
  - Internet (untuk font dan Google Calendar)

Cara pasang (urut)
  1. Ekstrak seluruh folder DeskPegboard ini ke tempat biasa (misal Documents).

  2. Klik 2x  1-Rapikan-Desktop.bat
     - Membuat folder Kuliah, Kerja, Proyek, Dokumen, Media, Arsip di Desktop
       dan memasang ikonnya. Isi folder yang sudah ada tidak diubah.
     - Menawarkan memindahkan file lepas (pdf, foto, zip, dll) ke folder yang
       sesuai. Ada konfirmasi (y/N). Tidak ada yang dihapus, dan bisa
       dibalikin dengan Urungkan-Rapikan.bat.
     - Shortcut (.lnk) tidak pernah disentuh.

  3. Klik 2x  2-Pasang-Wallpaper.bat
     - Menyalin wallpaper ke %LOCALAPPDATA%\DeskPegboard\wallpaper
     - Minta "alamat rahasia iCal" Google Calendar (boleh dikosongkan).
       Ambil di: Google Calendar > Setelan > pilih kalendermu >
       Integrasikan kalender > Alamat rahasia dalam format iCal.
       Alamat ini jangan dibagikan. Hanya disimpan di komputermu.
     - Mencetak alamat file wallpaper dan menyalinnya ke clipboard.

  4. Di Lively Wallpaper: tombol + > Enter URL > tempel alamat tadi > OK.
     Lalu Pengaturan Lively > Wallpaper > Input > Mouse + Keyboard, supaya
     timer, to-do, sticky, dan jurnal bisa diklik dan diketik.

  5. Klik kanan desktop > View > matikan "Auto arrange icons", lalu seret 6
     folder ke panel FOLDER di wallpaper.

Sehari-hari
  - Agenda kalender baru: klik 3-Update-Kalender.bat, lalu di Lively klik kanan
    wallpaper > Reload.
  - Pomodoro: 25 menit fokus, 5 menit istirahat, istirahat panjang 15 menit
    setiap sesi ke-4. Ada bunyi bip saat selesai.
  - To-do, sticky note (geser lewat pita di atasnya), dan jurnal tersimpan
    otomatis. Tombol "+ STICKY" menambah catatan baru.
  - Klik buku JURNAL untuk menulis: mood, 3 rasa syukur, cerita hari ini.

Catatan
  - Kalender membaca acara berulang yang sederhana (harian, mingguan, bulanan,
    tahunan). Pola rumit seperti "Senin pertama tiap bulan" belum didukung.
  - Zona waktu acara dianggap sama dengan zona waktu komputermu.
  - Kalau Lively tidak menerima alamat file:///, coba path biasa yang juga
    dicetak oleh 2-Pasang-Wallpaper.bat.
  - Kalau ikon folder belum berubah: klik desktop lalu tekan F5.
  - Mau ganti nama folder atau isi to-do/sticky awal? Bilang saja ke Claude.

