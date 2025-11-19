Fitur lengkap:

Register akun (username & password)

Login menggunakan data tersimpan

Home Page dengan Side Menu

Profile Page yang menampilkan username user

Info Page

Logout & hapus session

1. main.dart

File utama yang menjalankan aplikasi.

Fungsi:

Menjadi entry point (runApp)

Menghilangkan banner "DEBUG"

Mengarahkan user ke halaman awal, yaitu LoginPage

Kode Inti:
return const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: LoginPage(),
);

2. login_page.dart

Berisi halaman Login dengan input username dan password.

Fitur:

Mengambil username & password dari SharedPreferences

Memvalidasi login

Menampilkan dialog berhasil / gagal

Navigasi ke HomePage atau RegisterPage

Mekanisme Login:
String? savedUser = prefs.getString("saved_username");
String? savedPass = prefs.getString("saved_password");

if (_username == savedUser && _password == savedPass) {
    // login sukses
}


Jika login berhasil → pindah ke Home Page
Jika gagal → kembali ke Login Page

3. register_page.dart

Berfungsi untuk membuat akun baru.

Fitur:

Input username dan password

Validasi input agar tidak kosong

Menyimpan data menggunakan SharedPreferences:

prefs.setString("saved_username", username);
prefs.setString("saved_password", password);


Menampilkan dialog sukses

Kembali ke halaman Login

4. home_page.dart

Halaman utama setelah login berhasil.

Fitur:

Menampilkan AppBar

Memanggil SideMenu() sebagai drawer

Menampilkan teks sambutan sederhana

Halaman ini menjadi pusat navigasi karena drawer hanya ada di HomePage.

5. sidemenu.dart

Drawer atau menu samping yang berisi navigasi utama aplikasi.

Isi Menu:

Home → Kembali ke HomePage

Profile → Menuju ProfilePage

Info → Menuju InfoPage

Logout → Menghapus sesi & kembali ke LoginPage

Mekanisme Logout:
prefs.clear();
Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(builder: (_) => const LoginPage()),
  (route) => false,
);


Hal ini memastikan user benar-benar keluar dan tidak bisa kembali ke halaman sebelumnya.

6. profile_page.dart

Menampilkan informasi dasar user.

Fitur:

Mengambil username dari SharedPreferences:

username = prefs.getString("saved_username") ?? "Guest";


Menampilkan avatar icon + username

Tidak memakai SideMenu, hanya AppBar dengan tombol kembali

Tujuannya agar terasa seperti halaman detail.

7. info_page.dart

Halaman informasi sederhana.

Fitur:

Menampilkan teks info aplikasi

Tidak menggunakan SideMenu

Tampilan clean dan minimalis

Screenshot Aplikasi
![1c53fd43-c347-4dda-8177-6e1aaa3cf1d9](https://github.com/user-attachments/assets/de68c7df-df21-44dd-b751-d073945908ab)
![450e9bfc-b1c6-479c-826e-770f8a484bca](https://github.com/user-attachments/assets/3403d13a-78af-445e-be63-f4edb47d7fb5)
![2bd40e5c-0806-4c7f-b40d-d2f49712301e](https://github.com/user-attachments/assets/8aa4d7a9-9324-43a7-ac7e-65b4624bb3c9)
![85624824-3162-46eb-b137-5f518c4bd343](https://github.com/user-attachments/assets/6c08336e-1305-4d83-8c6d-1534e852ce52)

