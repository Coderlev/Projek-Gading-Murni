import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.blue,
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // User card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: const [
                Text(
                  "Premium",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(height: 8),
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage("assets/profile.jpg"),
                ),
                SizedBox(height: 12),
                Text(
                  "John Doe",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  "johndoe@email.com",
                  style: TextStyle(color: Colors.grey),
                ),
                SizedBox(height: 2),
                Text(
                  "082345263305",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Menu items
          _buildMenuItem(Icons.person, "Detail Profile"),
          _buildMenuItem(Icons.card_giftcard, "Referral Reward"),
          _buildMenuItem(Icons.info_outline, "About Us"),
          _buildMenuItem(Icons.support_agent, "Customer Service"),
        ],
      ),
    );
  }

  static Widget _buildMenuItem(IconData icon, String title) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: const Color.fromARGB(255, 0, 0, 0)),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // TODO: add navigation
        },
      ),
    );
  }
}
