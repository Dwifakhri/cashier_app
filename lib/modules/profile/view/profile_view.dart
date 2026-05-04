import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Center(

              child: CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  'assets/images/camelia_store.jpg',
                ),
              ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Camelia Store',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                'Cashier Admin',
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 20),

              ListTile(
                leading: const Icon(Icons.person),
                title: const Text('Edit Profile'),
                onTap: () {},
              ),

              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () {},
              ),


            ],
          ),
        ),
      ),
    );
  }
}