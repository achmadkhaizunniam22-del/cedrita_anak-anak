import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          // FOTO PROFIL
          const CircleAvatar(
            radius: 55,
            backgroundImage: NetworkImage('images/Profil.png'),
          ),

          const SizedBox(height: 12),

          // NAMA
          const Text(
            'Achamad Khaizun Ni\'am',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          // EMAIL
          const Text(
            'mahasiswa@email.com',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 30),

          // MENU PROFIL
          profileItem(Icons.book, 'Cerita Dibaca'),
          profileItem(Icons.favorite, 'Favorit'),
          profileItem(Icons.info, 'Tentang Aplikasi'),
          profileItem(Icons.logout, 'Keluar'),
        ],
      ),
    );
  }

  static Widget profileItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurpleAccent),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}
