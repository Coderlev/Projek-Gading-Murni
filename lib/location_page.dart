// import 'package:flutter/material.dart';

// class LocationPage extends StatefulWidget {
//   const LocationPage({super.key});

//   @override
//   _LocationPageState createState() => _LocationPageState();
// }

// class _LocationPageState extends State<LocationPage> {
//   String? selectedLocation;
//   final List<String> locations = [
//     "Jakarta",
//     "Bandung",
//     "Surabaya",
//     "Medan",
//     "Bali",
//     "Makassar",
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFFdbeafe), Color(0xFFeff6ff)],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(24.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Back button
//                 IconButton(
//                   icon: const Icon(Icons.arrow_back, size: 28),
//                   onPressed: () => Navigator.pop(context),
//                 ),

//                 const SizedBox(height: 10),

//                 // Title
//                 const Text(
//                   "Select Location",
//                   style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),

//                 const SizedBox(height: 8),
//                 const Text(
//                   "Choose your current location to continue",
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.grey,
//                   ),
//                 ),

//                 const SizedBox(height: 30),

//                 // Dropdown field
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 16),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(color: Colors.grey.shade300),
//                   ),
//                   child: DropdownButtonHideUnderline(
//                     child: DropdownButton<String>(
//                       value: selectedLocation,
//                       hint: const Text("Select your location"),
//                       isExpanded: true,
//                       items: locations.map((String location) {
//                         return DropdownMenuItem<String>(
//                           value: location,
//                           child: Text(location),
//                         );
//                       }).toList(),
//                       onChanged: (value) {
//                         setState(() {
//                           selectedLocation = value;
//                         });
//                       },
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 40),

//                 // Continue Button
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blueAccent,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     onPressed: () {
//                       if (selectedLocation != null) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text("Location set to $selectedLocation"),
//                           ),
//                         );
//                       }
//                     },
//                     child: const Text(
//                       "Continue",
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
