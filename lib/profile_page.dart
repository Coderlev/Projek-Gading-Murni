import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/services/firestore_service.dart';
import 'about_us.dart';
import 'detail_profile.dart';
import 'help_center.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final FirestoreService _firestoreService = FirestoreService();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  late Future<Map<String, dynamic>?> _userDataFuture;

  String _getMembershipTier(String? tier) {
    switch (tier?.toLowerCase()) {
      case 'platinum':
        return 'Platinum';
      case 'diamond':
        return 'Diamond';
      case 'premium':
        return 'Premium';
      default:
        return 'Basic';
    }
  }

  Color _getTierColor(String? tier) {
    switch (tier?.toLowerCase()) {
      case 'platinum':
        return const Color(0xFFE5E4E2);
      case 'diamond':
        return const Color(0xFF00D4FF);
      case 'premium':
        return const Color(0xFFFFD700);
      default:
        return const Color(0xFF9E9E9E);
    }
  }

  Color _getTierIconColor(String? tier) {
    switch (tier?.toLowerCase()) {
      case 'platinum':
        return const Color(0xFF737373);
      case 'diamond':
        return const Color(0xFF0099CC);
      case 'premium':
        return const Color(0xFFFFA500);
      default:
        return const Color(0xFF616161);
    }
  }

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    User? currentUser = _auth.currentUser;
    if (currentUser != null) {
      _userDataFuture = _firestoreService.getUserData(currentUser.uid);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF6699FF),
              Colors.white,
            ],
            stops: [0.0, 0.4],
          ),
        ),
        child: SafeArea(
          child: FutureBuilder<Map<String, dynamic>?>(
            future: _userDataFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (!snapshot.hasData) {
                return const Center(child: Text('Gagal memuat data'));
              }

              Map<String, dynamic> userData = snapshot.data ?? {};
              String fullName = userData['fullName'] ?? 'User';
              String email = userData['email'] ?? '';
              String phoneNumber = userData['phoneNumber'] ?? '';
              String membershipTier = userData['membershipTier'] ?? 'basic';

              return ListView(
                padding: const EdgeInsets.all(0),
                children: [
                  // Header Profile Section
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 32, 16, 32),
                    child: Column(
                      children: [
                        // Avatar with border
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 4,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 50,
                            backgroundColor: const Color(0xFF6699FF),
                            child: Text(
                              fullName.isNotEmpty
                                  ? fullName[0].toUpperCase()
                                  : 'U',
                              style: const TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Membership Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: _getTierColor(membershipTier),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.star,
                                color: _getTierIconColor(membershipTier),
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _getMembershipTier(membershipTier),
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: _getTierIconColor(membershipTier),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Name
                        Text(
                          fullName,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Email
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.email_outlined,
                              color: Colors.black87,
                              size: 16,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                email,
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  color: Colors.black87,
                                  fontSize: 14,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),

                        // Phone
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.phone_outlined,
                              color: Colors.black87,
                              size: 16,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              phoneNumber.isNotEmpty ? phoneNumber : '-',
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                color: Colors.black87,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Menu Section
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        _buildMenuItem(
                          context,
                          Icons.person_outline,
                          "Detail Profile",
                          const Color(0xFF6699FF),
                          "Detail Profile",
                        ),
                        const SizedBox(height: 12),
                        _buildMenuItem(
                          context,
                          Icons.card_giftcard_outlined,
                          "Referral Reward",
                          const Color(0xFFFF6B9D),
                          "Referral Reward",
                        ),
                        const SizedBox(height: 12),
                        _buildMenuItem(
                          context,
                          Icons.info_outline,
                          "About Us",
                          const Color(0xFF4CAF50),
                          "About Us",
                        ),
                        const SizedBox(height: 12),
                        _buildMenuItem(
                          context,
                          Icons.support_agent_outlined,
                          "Customer Service",
                          const Color(0xFFFF9800),
                          "Customer Service",
                        ),
                        const SizedBox(height: 12),
                        _buildMenuItem(
                          context,
                          Icons.logout,
                          "Logout",
                          const Color(0xFFE74C3C),
                          "Logout",
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String title,
    Color iconColor,
    String action,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, 4),
            spreadRadius: -2,
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: iconColor,
            size: 24,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
            fontSize: 15,
            color: Colors.black87,
          ),
        ),
        trailing: Container(
          height: 32,
          width: 32,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.arrow_forward_ios,
            size: 14,
            color: Colors.grey,
          ),
        ),
        onTap: () {
          if (action == "About Us") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AboutUsPage()),
            );
          } else if (action == "Detail Profile") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DetailProfilePage(),
              ),
            );
          } else if (action == "Customer Service") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const HelpCenterPage(),
              ),
            );
          } else if (action == "Logout") {
            _showLogoutDialog(context);
          }
        },
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Apakah Anda yakin ingin logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              await _firestoreService.logout();
              if (mounted) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/login',
                  (route) => false,
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
