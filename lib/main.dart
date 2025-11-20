import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedIndex = 0;

  // List halaman
  final List<Widget> _pages = [HomePage(), ProfilePage(), SettingsPage()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
    appBar: AppBar(
      backgroundColor: const Color.fromARGB(255, 230, 226, 226),
      leading: Padding(
        padding: const EdgeInsets.all(8.0), 
        child: Image.asset(
          'assets/images/TelkomLogo.png',
          height: 40,
          width: 40,
        ),
      ),
      title: const Text(
        "Telkom University",
        style: TextStyle(color: Colors.black),
      ),
      centerTitle: false, 
    ),

        body: _pages[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.red,
          onTap: (index) {
            setState(() => _selectedIndex = index);
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Setting",
            ),
          ],
        ),
      ),
    );
  }
}

// ================== HOME PAGE ==================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 16),

        // Gambar halaman utama
        Center(
          child: Image.asset(
            'assets/images/home.jpg',
            height: 150,
            width: 150,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 16),
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            "Selamat datang di aplikasi sederhana saya. "
            "Saya H.Eben Haezer Thonak, mahasiswa D4 Smart City Information System di Telkom University, NIM 7070124005.",
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

// ================== PROFILE PAGE ==================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [

        const SizedBox(height: 16),
        // Gambar profil
        Center(
          child: Image.asset(
            'assets/images/profil.jpg',
            height: 150,
            width: 150,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 16),
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            "Mahasiswa aktif Telkom University dengan NIM 7070124005 "
            "yang sedang mengembangkan keterampilan di bidang teknologi Smart City.",
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

// ================== SETTINGS PAGE ==================
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [

        const SizedBox(height: 16),
        // Gambar settings
        Center(
          child: Image.asset(
            'assets/images/setting.jpg',
            height: 150,
            width: 150,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 16),
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            "Pengaturan aplikasi untuk mendukung pengalaman belajar dan "
            "pengembangan aplikasi Flutter sebagai bagian dari perjalanan akademik saya.",
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
