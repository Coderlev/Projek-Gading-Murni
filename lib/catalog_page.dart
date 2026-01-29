import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/home.dart';
import 'services/firestore_service.dart';
import 'wishlist.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CatalogPage extends StatefulWidget {
  final String initialCategory;
  const CatalogPage({super.key, this.initialCategory = "All"});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  final FirestoreService firestoreService = FirestoreService();
  String selectedCategory = "All";
  String selectedFilter = "";
  User? currentUser; // ✅ store Firebase user safely

  @override
  void initState() {
    super.initState();
    currentUser = FirebaseAuth.instance.currentUser;
    selectedCategory = widget.initialCategory;
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Check login first
    if (currentUser == null) {
      return const Scaffold(
        body: Center(
          child: Text(
            "Please log in to view your catalog and wishlist.",
            style: TextStyle(fontSize: 16),
          ),
        ),
      );
    }

    final userId = currentUser!.uid; // ✅ safe use

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Catalog"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomePage()),
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => WishlistPage(userId: userId),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 🔍 Search + Filter
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: "Search",
                          prefixIcon: Icon(Icons.search, color: Colors.blue),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.filter_list, color: Colors.blue),
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: Colors.grey),
                    ),
                    onSelected: (value) {
                      setState(() {
                        selectedFilter = value;
                      });
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: "Highest",
                        child: Text("Highest Price"),
                      ),
                      const PopupMenuItem(
                        value: "Lowest",
                        child: Text("Lowest Price"),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 🔘 Category Chips
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _buildChip("All"),
                  _buildChip("Ink"),
                  _buildChip("SparePart"),
                  _buildChip("Machinery"),
                  _buildChip("Type 4"),
                  _buildChip("Type 5"),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // 🧩 Product Grid
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream:
                    firestoreService.getProductsByCategory(selectedCategory),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  List<Map<String, dynamic>> products = snapshot.data!.docs
                      .map((doc) => {
                            "id": doc.id,
                            ...doc.data() as Map<String, dynamic>,
                          })
                      .toList();

                  // Sort by filter
                  if (selectedFilter == "Highest") {
                    products.sort(
                        (a, b) => (b["price"] ?? 0).compareTo(a["price"] ?? 0));
                  } else if (selectedFilter == "Lowest") {
                    products.sort(
                        (a, b) => (a["price"] ?? 0).compareTo(b["price"] ?? 0));
                  }

                  return GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];

                      return FutureBuilder<bool>(
                        future: firestoreService.isInWishlist(product['id']),
                        builder: (context, snapshot) {
                          final isFavorite = snapshot.data ?? false;

                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 8,
                                  spreadRadius: 2,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Stack(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Center(
                                        child: Image.network(
                                          product["imageUrl"] ?? '',
                                          fit: BoxFit.contain,
                                          width: double.infinity,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                            return const Icon(
                                              Icons.broken_image,
                                              size: 80,
                                              color: Colors.red,
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      product["name"] ?? "Unknown",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    Text(
                                      product["size"] ?? "",
                                      style: const TextStyle(
                                          fontSize: 14, color: Colors.black87),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      "Rp ${NumberFormat.decimalPattern().format(product["price"] ?? 0)}",
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                  ],
                                ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: GestureDetector(
                                    onTap: () {
                                      firestoreService.toggleWishlist(product);
                                      setState(() {});
                                    },
                                    child: AnimatedSwitcher(
                                      duration:
                                          const Duration(milliseconds: 300),
                                      transitionBuilder: (child, anim) =>
                                          ScaleTransition(
                                              scale: anim, child: child),
                                      child: Icon(
                                        isFavorite
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        key: ValueKey(isFavorite),
                                        color: isFavorite
                                            ? Colors.red
                                            : Colors.grey,
                                        size: 28,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String label) {
    bool isSelected = selectedCategory == label;
    return InkWell(
      onTap: () {
        setState(() {
          selectedCategory = label;
        });
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.white,
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.blue,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
