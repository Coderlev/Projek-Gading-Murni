import 'package:flutter/material.dart';

/// ✅ REUSABLE BOTTOM NAVIGATION BAR COMPONENT WITH ANIMATION
///
/// Cara pakai:
/// 1. Import file ini di page kamu
/// 2. Tambahkan di Scaffold:
///    bottomNavigationBar: CustomBottomNavBar(currentIndex: 0)
///

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int)? onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNavItem(
                context,
                icon: Icons.home,
                label: "Home",
                index: 0,
              ),
              _buildNavItem(
                context,
                icon: Icons.shopping_bag,
                label: "Catalog",
                index: 1,
              ),
              _buildNavItem(
                context,
                icon: Icons.access_time,
                label: "Wishlist",
                index: 2,
              ),
              _buildNavItem(
                context,
                icon: Icons.person,
                label: "Profile",
                index: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ✅ Build individual nav item dengan animasi
  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int index,
  }) {
    final bool isSelected = currentIndex == index;

    return Flexible(
      flex: isSelected ? 2 : 1,
      child: GestureDetector(
        onTap: () {
          if (onTap != null) {
            onTap!(index);
          } else {
            _defaultNavigation(context, index);
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF386BF6).withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ✅ Icon dengan animasi ukuran dan warna
              Icon(
                icon,
                color: isSelected ? const Color(0xFF386BF6) : Colors.grey,
                size: 26,
              ),
              // ✅ Spacing dan text hanya muncul saat dipilih
              if (isSelected) ...[
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      color: Color(0xFF386BF6),
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Default navigation logic
  void _defaultNavigation(BuildContext context, int index) {
    // Implement your navigation logic here
    switch (index) {
      case 0:
        // Navigate to Home
        Navigator.pushReplacementNamed(context, '/home');
        break;
      case 1:
        // Navigate to Catalog
        Navigator.pushReplacementNamed(context, '/catalog');
        break;
      case 2:
        // Navigate to History
        Navigator.pushReplacementNamed(context, '/history');
        break;
      case 3:
        // Navigate to Profile
        Navigator.pushReplacementNamed(context, '/profile');
        break;
    }
  }
}
