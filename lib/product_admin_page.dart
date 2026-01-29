import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:excel/excel.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  final CollectionReference productsRef =
      FirebaseFirestore.instance.collection("products");

  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController sizeController = TextEditingController();
  final TextEditingController imageUrlController = TextEditingController();

  String searchQuery = "";
  String selectedCategory = "All";
  String selectedSort = "";

  Future<void> importFromExcel() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['xlsx'],
      );

      if (result == null) return;

      final fileBytes = result.files.first.bytes!;
      final excel = Excel.decodeBytes(fileBytes);

      int successCount = 0;

      for (var table in excel.tables.keys) {
        for (var row in excel.tables[table]!.rows.skip(1)) {
          final name = row[0]?.value.toString() ?? "";
          final price = int.tryParse(row[1]?.value.toString() ?? "0") ?? 0;
          final category = row[2]?.value.toString() ?? "";
          final size = row[3]?.value.toString() ?? "";
          final imageUrl = row[4]?.value.toString() ?? "";

          if (name.isEmpty) continue;

          await productsRef.add({
            "name": name,
            "price": price,
            "category": category,
            "size": size,
            "imageUrl": imageUrl,
            "isFavorite": false,
          });

          successCount++;
        }
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Imported $successCount products successfully")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Import failed: $e")),
      );
    }
  }

  void openProductDialog({String? id, Map<String, dynamic>? data}) {
    if (data != null) {
      nameController.text = data["name"];
      priceController.text = data["price"].toString();
      categoryController.text = data["category"];
      sizeController.text = data["size"];
      imageUrlController.text = data["imageUrl"];
    } else {
      nameController.clear();
      priceController.clear();
      categoryController.clear();
      sizeController.clear();
      imageUrlController.clear();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text(id == null ? "Add Product" : "Edit Product",
            style: const TextStyle(color: Colors.blue)),
        content: SingleChildScrollView(
          child: Column(
            children: [
              _buildInputField("Name", nameController),
              _buildInputField("Price", priceController, number: true),
              _buildInputField("Category", categoryController),
              _buildInputField("Size", sizeController),
              _buildInputField("Image URL", imageUrlController),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            onPressed: () async {
              final product = {
                "name": nameController.text,
                "price": int.tryParse(priceController.text) ?? 0,
                "category": categoryController.text,
                "size": sizeController.text,
                "imageUrl": imageUrlController.text,
                "isFavorite": false,
              };

              if (id == null) {
                await productsRef.add(product);
              } else {
                await productsRef.doc(id).update(product);
              }

              Navigator.pop(context);
            },
            child: const Text("Save", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController controller,
      {bool number = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: number ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.blue),
          filled: true,
          fillColor: Colors.blue.withOpacity(0.05),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.blue, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.blue),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  void deleteProduct(String id) {
    productsRef.doc(id).delete();
  }

  List<Map<String, dynamic>> applyFilters(List<Map<String, dynamic>> items) {
    if (searchQuery.isNotEmpty) {
      items = items
          .where(
              (p) => p["name"].toString().toLowerCase().contains(searchQuery))
          .toList();
    }

    if (selectedCategory != "All") {
      items = items.where((p) => p["category"] == selectedCategory).toList();
    }

    if (selectedSort == "Highest") {
      items.sort((a, b) => b["price"].compareTo(a["price"]));
    } else if (selectedSort == "Lowest") {
      items.sort((a, b) => a["price"].compareTo(b["price"]));
    }

    return items;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Admin Panel", style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: const Icon(Icons.upload_file, color: Colors.white),
            onPressed: importFromExcel,
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () => openProductDialog(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Column(
        children: [
          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search, color: Colors.blue),
                filled: true,
                fillColor: Colors.blue.withOpacity(0.05),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.blue)),
              ),
              onChanged: (value) =>
                  setState(() => searchQuery = value.toLowerCase()),
            ),
          ),

          // CATEGORY + SORT
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: DropdownButton<String>(
                    value: selectedCategory,
                    underline: const SizedBox(),
                    dropdownColor: Colors.white,
                    items: [
                      "All",
                      "Ink",
                      "SparePart",
                      "Machinery",
                      "Type 4",
                      "Type 5"
                    ]
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (value) =>
                        setState(() => selectedCategory = value!),
                  ),
                ),
                const SizedBox(width: 20),
                PopupMenuButton<String>(
                  onSelected: (v) => setState(() => selectedSort = v),
                  icon: const Icon(Icons.filter_list, color: Colors.black),
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: "Highest",
                      child: Text(
                        "Highest Price",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    PopupMenuItem(
                      value: "Lowest",
                      child: Text(
                        "Lowest Price",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                  color: Colors.white,
                ),
              ],
            ),
          ),

          // LIST
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: productsRef.snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                List<Map<String, dynamic>> items = snapshot.data!.docs
                    .map((doc) => {
                          "id": doc.id,
                          ...doc.data() as Map<String, dynamic>,
                        })
                    .toList();

                items = applyFilters(items);

                if (items.isEmpty) {
                  return const Center(child: Text("No products found."));
                }

                return ListView(
                  padding: const EdgeInsets.only(bottom: 80),
                  children: items.map((product) {
                    return Card(
                      elevation: 3,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.all(10),
                      child: ListTile(
                        leading: Image.network(
                          product["imageUrl"] ?? "",
                          width: 50,
                          height: 50,
                          errorBuilder: (c, e, s) =>
                              const Icon(Icons.error, color: Colors.red),
                        ),
                        title: Text(product["name"],
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue)),
                        subtitle: Text(
                          "Rp ${product["price"]} — Category: ${product["category"]}",
                          style: const TextStyle(color: Colors.black),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon:
                                  const Icon(Icons.edit, color: Colors.orange),
                              onPressed: () => openProductDialog(
                                  id: product["id"], data: product),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => deleteProduct(product["id"]),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
