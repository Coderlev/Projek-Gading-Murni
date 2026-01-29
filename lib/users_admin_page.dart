import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserAdminPage extends StatelessWidget {
  const UserAdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    final usersRef = FirebaseFirestore.instance.collection('users');

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "User Management",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: usersRef.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No users found"));
          }

          return ListView(
            children: snapshot.data!.docs.map((doc) {
              final user = doc.data() as Map<String, dynamic>;
              final points = user['points'] ?? 0;

              return Card(
                color: Colors.white,
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  title: Text(
                    user['fullName'] ?? '',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  subtitle: Text(
                    "Points: $points • ${user['membershipTier'] ?? 'Basic'}",
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit, color: Colors.green),
                    onPressed: () {
                      _showEditPointsDialog(
                        context,
                        doc.id,
                        points,
                      );
                    },
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }

  // ============================
  // EDIT POINTS DIALOG
  // ============================
  void _showEditPointsDialog(
    BuildContext context,
    String userId,
    int currentPoints,
  ) {
    final TextEditingController pointController =
        TextEditingController(text: "0");

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          "Edit Member Points",
          style: TextStyle(color: Colors.blue),
        ),
        content: TextField(
          controller: pointController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: "Points (+ / -)",
            hintText: "Example: 10 or -5",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
            ),
            onPressed: () async {
              final int change = int.tryParse(pointController.text.trim()) ?? 0;

              final newPoints = currentPoints + change;

              await FirebaseFirestore.instance
                  .collection('users')
                  .doc(userId)
                  .update({
                "points": newPoints < 0 ? 0 : newPoints,
              });

              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Member points updated successfully"),
                ),
              );
            },
            child: const Text(
              "Save",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
