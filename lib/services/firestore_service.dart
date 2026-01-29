import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  final CollectionReference productsCollection =
      FirebaseFirestore.instance.collection('products');
  final CollectionReference usersCollection =
      FirebaseFirestore.instance.collection('users');

// ==========================================================
// 🔹 AUTHENTICATION METHODS
// ==========================================================

  Future<bool> register({
    required String email,
    required String password,
    required String fullName,
    String phoneNumber = '',
    String location = '',
  }) async {
    try {
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await _db.collection('users').doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'email': email,
        'fullName': fullName,
        'phoneNumber': phoneNumber,
        'location': location,
        'membershipTier': 'basic',
        'createdAt': DateTime.now(),
      });

      return true;
    } on FirebaseAuthException catch (e) {
      print('Register Error: ${e.message}');
      return false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return true;
    } on FirebaseAuthException catch (e) {
      print('Login Error: ${e.message}');
      return false;
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  User? getCurrentUser() {
    return _auth.currentUser;
  }

// ==========================================================
// 🔹 USER DATA
// ==========================================================

  Future<Map<String, dynamic>?> getUserData(String uid) async {
    try {
      DocumentSnapshot doc = await _db.collection('users').doc(uid).get();
      return doc.data() as Map<String, dynamic>?;
    } catch (e) {
      print('Get User Data Error: $e');
      return null;
    }
  }

  Future<bool> updateUserData({
    required String uid,
    required String fullName,
    required String phoneNumber,
    required String location,
  }) async {
    try {
      await _db.collection('users').doc(uid).update({
        'fullName': fullName,
        'phoneNumber': phoneNumber,
        'location': location,
        'updatedAt': DateTime.now(),
      });
      return true;
    } catch (e) {
      print('Update User Data Error: $e');
      return false;
    }
  }

  Future<bool> updateMembershipTier({
    required String uid,
    required String newTier,
  }) async {
    try {
      List<String> validTiers = ['basic', 'premium', 'platinum', 'diamond'];
      if (!validTiers.contains(newTier.toLowerCase())) {
        print('Invalid tier: $newTier');
        return false;
      }

      await _db.collection('users').doc(uid).update({
        'membershipTier': newTier.toLowerCase(),
        'updatedAt': DateTime.now(),
      });
      return true;
    } catch (e) {
      print('Update Membership Tier Error: $e');
      return false;
    }
  }

// ==========================================================
// 🔹 PRODUCT METHODS
// ==========================================================

  Stream<QuerySnapshot> getProducts() => productsCollection.snapshots();

  Future<void> addProduct(Map<String, dynamic> data) async {
    await productsCollection.add(data);
  }

  Future<void> deleteProduct(String id) async {
    await productsCollection.doc(id).delete();
  }

  Stream<QuerySnapshot> getProductsByCategory(String category) {
    if (category == "All") {
      return _db.collection("products").snapshots();
    } else {
      return _db
          .collection("products")
          .where("category", isEqualTo: category)
          .snapshots();
    }
  }

  Future<void> seedProducts() async {
    final trodatProducts = [
      {
        "id": "3642",
        "name": "TRODAT 3642",
        "size": "20x20mm",
        "price": 120000,
        "category": "SparePart",
        "isFavorite": false,
        "imageUrl":
            "[https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/sparepart.png](https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/sparepart.png)",
      },
      {
        "id": "4926",
        "name": "TRODAT 4926",
        "size": "30x50mm",
        "price": 150000,
        "category": "Type 5",
        "isFavorite": false,
        "imageUrl":
            "[https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/trodat_black.png](https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/trodat_black.png)",
      },
      {
        "id": "4921",
        "name": "TRODAT 4921",
        "size": "12x12mm",
        "price": 95000,
        "category": "Machinery",
        "isFavorite": false,
        "imageUrl":
            "[https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/machinery.png](https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/machinery.png)",
      },
    ];

    for (var product in trodatProducts) {
      await productsCollection.add(product);
    }

    print("✅ Trodat products added successfully!");
  }

// ==========================================================
// ❤️ WISHLIST METHODS
// ==========================================================

  Future<bool> isInWishlist(String productId) async {
    final user = _auth.currentUser;
    if (user == null) return false;

    final doc = await _db
        .collection("users")
        .doc(user.uid)
        .collection("wishlist")
        .doc(productId)
        .get();

    return doc.exists;
  }

  Future<void> toggleWishlist(Map<String, dynamic> product) async {
    final user = _auth.currentUser;
    if (user == null) {
      print("⚠️ No user logged in");
      return;
    }

    final userId = user.uid;
    final productId = product['id'];

    if (productId == null || productId.toString().isEmpty) {
      print("⚠️ Product missing 'id' field!");
      return;
    }

    final wishlistRef = _db
        .collection('users')
        .doc(userId)
        .collection('wishlist')
        .doc(productId.toString());

    final doc = await wishlistRef.get();
    if (doc.exists) {
      await wishlistRef.delete();
      print("💔 Removed from wishlist: $productId");
    } else {
      await wishlistRef.set({
        "id": productId,
        "name": product["name"],
        "price": product["price"],
        "imageUrl": product["imageUrl"],
        "category": product["category"],
        "size": product["size"],
        "timestamp": FieldValue.serverTimestamp(),
      });
      print("❤️ Added to wishlist: $productId");
    }
  }

  Future<void> removeFromWishlist(String userId, String productId) async {
    await usersCollection
        .doc(userId)
        .collection('wishlist')
        .doc(productId)
        .delete();
  }

  Stream<QuerySnapshot> getWishlist(String userId) {
    return usersCollection.doc(userId).collection('wishlist').snapshots();
  }
}
