# Panduan Lengkap Mengelola Server Absensi

Dokumen ini berisi panduan mengenai cara menghidupkan, mematikan, dan mengatur server Aplikasi Absensi agar dapat diakses oleh karyawan dari perangkat lain (HP/Laptop) di jaringan yang sama.

Semua skrip pengaturan di bawah ini dapat Anda temukan di dalam folder utama:
`C:\lalang\mainan program\Absensi`

---

## 1. Menyalakan Server (Mode Manual)

Terdapat dua cara untuk menyalakan server secara manual. Pilih salah satu sesuai dengan kebutuhan Anda.

### A. Mode Terminal (Terlihat)
Mode ini sangat cocok digunakan jika Anda ingin melihat aktivitas server secara langsung (melihat siapa yang sedang absen) atau untuk keperluan pengecekan _error_ (Debug).

1. Buka folder aplikasi.
2. Klik dua kali pada file **`run.bat`**.
3. Sebuah jendela hitam (Terminal/Console) akan terbuka. Jendela ini **tidak boleh ditutup** selama Anda ingin server tetap menyala.

### B. Mode Latar Belakang (Tersembunyi)
Mode ini cocok jika Anda tidak ingin ada jendela hitam yang mengganggu tampilan layar Anda (server bekerja tanpa terlihat).

1. Buka folder aplikasi.
2. Klik dua kali pada file **`start_silent.vbs`**.
3. Layar tidak akan menampilkan apa-apa, namun server sudah otomatis menyala di latar belakang.

---

## 2. Mematikan Server (Stop)

Jika Anda ingin mematikan server secara aman (berlaku untuk Mode Latar Belakang maupun Mode Terminal), lakukan cara ini:

1. Klik dua kali pada file **`stop_server.bat`**.
2. Skrip akan melacak program yang menggunakan *Port 8080* dan mematikannya dengan aman.
3. Tunggu hingga muncul tulisan `[OK] Server Absensi berhasil dihentikan`, lalu tekan sembarang tombol untuk menutupnya.

---

## 3. Menjalankan Otomatis Saat Komputer Dinyalakan (Auto-Start)

Anda bisa mengatur agar server absensi menyala secara otomatis setiap kali komputer / laptop server di-*restart* atau dihidupkan. Dengan fitur ini, Anda tidak perlu repot menyalakan server setiap pagi.

### Cara Mengaktifkan Auto-Start:
1. Cari file **`install_autostart.bat`**.
2. **Klik Kanan** file tersebut, lalu pilih **"Run as administrator"**.
3. Klik "Yes" jika muncul peringatan *User Account Control*.
4. Selesai! Aplikasi kini didaftarkan ke *Task Scheduler* Windows.

### Cara Mematikan Auto-Start:
Jika suatu saat Anda tidak ingin server menyala otomatis lagi:
1. Cari file **`uninstall_autostart.bat`**.
2. **Klik Kanan** file tersebut, lalu pilih **"Run as administrator"**.
3. Aplikasi akan dihapus dari daftar putar otomatis Windows.

---

## 4. Cara Karyawan Mengakses Aplikasi

Setelah server menyala (menggunakan cara nomor 1 atau nomor 3), aplikasi absensi bisa langsung diakses dari perangkat lain (HP atau Laptop Karyawan).

**Syarat Utama:** 
HP Karyawan dan Laptop Server harus terhubung ke **jaringan WiFi yang sama**.

**Langkah-langkah untuk Karyawan:**
1. Di komputer server, Anda bisa melihat alamat IP dengan membuka *Command Prompt* (`cmd`) dan mengetik `ipconfig`. (Bila Anda menggunakan `run.bat`, alamat IP jaringan akan langsung tertera di layar).
2. Misalkan alamat IPv4 server Anda adalah `192.168.100.160`.
3. Minta karyawan untuk membuka _browser_ (Chrome/Safari) di HP mereka.
4. Masukkan alamat berikut di _address bar_ browser:
   `http://192.168.100.160:8080`
5. Aplikasi akan terbuka dan karyawan bisa langsung *Login* untuk melakukan *Check In*.
