// lib/screens/buyer/search_service_screen.dart

import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import 'service_detail_screen.dart';

class SearchServiceScreen extends StatelessWidget {
  const SearchServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // Drawer (Side Panel)
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: AppColors.primary),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  CircleAvatar(radius: 30, backgroundColor: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    "User Name",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  Text(
                    "Buyer Account",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const ListTile(title: Text("My Profile")),
            const ListTile(title: Text("My Bookings")),
            const ListTile(title: Text("Chats")),
            const ListTile(title: Text("Settings")),
            const ListTile(title: Text("Logout")),
          ],
        ),
      ),

      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text("Find Services"),
        actions: [
          IconButton(
            icon: const Icon(Icons.mic),
            onPressed: () {
              // Voice search later add hoga
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // Search Field
            TextField(
              decoration: InputDecoration(
                hintText: "Search services e.g 5th class tuition",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.card,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.border),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Services List
            Expanded(
              child: ListView.builder(
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const CircleAvatar(),
                      title: const Text(
                        "Home Tuition - 5th Class",
                        style: TextStyle(
                          color: AppColors.heading,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: const Text(
                        "Location: Karachi\nPrice: Rs 8,000",
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                       Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => const ServiceDetailScreen(),
  ),
);

                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
