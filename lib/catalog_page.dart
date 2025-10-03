import 'package:flutter/material.dart';
import 'package:flutter_application_1/home.dart';
import 'package:flutter_application_1/wishlist.dart';
import 'package:intl/intl.dart';
import 'wishlist.dart';
import 'home.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  String selectedCategory = "All";
  String selectedFilter = "";

  // Products
  final List<Map<String, dynamic>> products = [
    {
      "image": "assets/images/trodat_blue.png",
      "name": "TRODAT 3642",
      "price": 120000,
      "isFavorite": false
    },
    {
      "image": "assets/images/trodat_blue.png",
      "name": "TRODAT 368",
      "price": 150000,
      "isFavorite": false
    },
    {
      "image": "assets/images/trodat_blue.png",
      "name": "TRODAT 4820",
      "price": 100000,
      "isFavorite": false
    },
    {
      "image": "assets/images/trodat_blue.png",
      "name": "TRODAT 4912",
      "price": 135000,
      "isFavorite": false
    },
    {
      "image": "assets/images/trodat_blue.png",
      "name": "TRODAT 4729",
      "price": 180000,
      "isFavorite": false
    },
    {
      "image": "assets/images/trodat_blue.png",
      "name": "TRODAT 5205",
      "price": 200000,
      "isFavorite": false
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Copy dulu biar bisa di-sort tanpa ganggu original
    List<Map<String, dynamic>> displayedProducts = List.from(products);

    // Sorting berdasarkan filter
    if (selectedFilter == "Highest") {
      displayedProducts.sort((a, b) => b["price"].compareTo(a["price"]));
    } else if (selectedFilter == "Lowest") {
      displayedProducts.sort((a, b) => a["price"].compareTo(b["price"]));
    }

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
                MaterialPageRoute(builder: (_) => HomePage()),
              );
            }),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () {
              final wishlist =
                  products.where((p) => p["isFavorite"] == true).toList();

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => WishlistPage(
                    wishlist: wishlist,
                    products: [],
                  ),
                ),
              ).then((_) {
                setState(() {}); // Refresh catalog when coming back
              });
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            /// Top bar search + filter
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
                        child: Text("Highest"),
                      ),
                      const PopupMenuItem(
                        value: "Lowest",
                        child: Text("Lowest"),
                      ),
                      const PopupMenuItem(
                        value: "Type 3",
                        child: Text("Type 3"),
                      ),
                      const PopupMenuItem(
                        value: "Type 4",
                        child: Text("Type 4"),
                      ),
                      const PopupMenuItem(
                        value: "Type 5",
                        child: Text("Type 5"),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// Category Chips
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _buildChip("All"),
                  _buildChip("Ink"),
                  _buildChip("SparePart"),
                  _buildChip("Machine 1"),
                  _buildChip("Machine 2"),
                  _buildChip("Machine 3"),
                ],
              ),
            ),

            const SizedBox(height: 12),

            /// Grid of Products
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemCount: displayedProducts.length,
                itemBuilder: (context, index) {
                  final p = displayedProducts[index];
                  return _buildProduct(p, products.indexOf(p));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Category Chip Widget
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

  /// Product Card Widget with Wishlist
  Widget _buildProduct(Map<String, dynamic> product, int index) {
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
          /// Main content
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Center(
                  child: Image.asset(
                    product["image"],
                    height: 230,
                    fit: BoxFit.contain,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.broken_image,
                          size: 80, color: Colors.red);
                    },
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                product["name"],
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "Rp ${NumberFormat.decimalPattern().format(product["price"])}",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),

          /// Heart icon
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  products[index]["isFavorite"] =
                      !products[index]["isFavorite"];
                });
              },
              child: Icon(
                product["isFavorite"] ? Icons.favorite : Icons.favorite_border,
                color: product["isFavorite"] ? Colors.red : Colors.grey,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
