// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class AuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   // Register/Daftar
//   Future<bool> register({
//     required String email,
//     required String password,
//     required String fullName,
//     String phoneNumber = '',
//     String location = '',
//   }) async {
//     try {
//       UserCredential userCredential =
//           await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );

//       // Simpan data user di Firestore
//       await _firestore.collection('users').doc(userCredential.user!.uid).set({
//         'uid': userCredential.user!.uid,
//         'email': email,
//         'fullName': fullName,
//         'phoneNumber': phoneNumber,
//         'location': location,
//         'membershipTier': 'basic',
//         'createdAt': DateTime.now(),
//       });

//       return true;
//     } on FirebaseAuthException catch (e) {
//       print('Register Error: ${e.message}');
//       return false;
//     }
//   }

//   // Login
//   Future<bool> login({
//     required String email,
//     required String password,
//   }) async {
//     try {
//       await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       return true;
//     } on FirebaseAuthException catch (e) {
//       print('Login Error: ${e.message}');
//       return false;
//     }
//   }

//   // Logout
//   Future<void> logout() async {
//     await _auth.signOut();
//   }

//   // Dapatkan user saat ini
//   User? getCurrentUser() {
//     return _auth.currentUser;
//   }

//   // Dapatkan data user dari Firestore
//   Future<Map<String, dynamic>?> getUserData(String uid) async {
//     try {
//       DocumentSnapshot doc =
//           await _firestore.collection('users').doc(uid).get();
//       return doc.data() as Map<String, dynamic>?;
//     } catch (e) {
//       print('Get User Data Error: $e');
//       return null;
//     }
//   }

//   // Update user data
//   Future<bool> updateUserData({
//     required String uid,
//     required String fullName,
//     required String phoneNumber,
//     required String location,
//   }) async {
//     try {
//       await _firestore.collection('users').doc(uid).update({
//         'fullName': fullName,
//         'phoneNumber': phoneNumber,
//         'location': location,
//         'updatedAt': DateTime.now(),
//       });
//       return true;
//     } catch (e) {
//       print('Update User Data Error: $e');
//       return false;
//     }
//   }

//   // Update membership tier
//   Future<bool> updateMembershipTier({
//     required String uid,
//     required String newTier,
//   }) async {
//     try {
//       // Validasi tier
//       List<String> validTiers = ['basic', 'premium', 'platinum', 'diamond'];
//       if (!validTiers.contains(newTier.toLowerCase())) {
//         print('Invalid tier: $newTier');
//         return false;
//       }

//       await _firestore.collection('users').doc(uid).update({
//         'membershipTier': newTier.toLowerCase(),
//         'updatedAt': DateTime.now(),
//       });
//       return true;
//     } catch (e) {
//       print('Update Membership Tier Error: $e');
//       return false;
//     }
//   }
// }
