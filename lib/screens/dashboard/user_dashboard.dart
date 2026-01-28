import 'package:flutter/material.dart';
import '../../common/widgets/drawer/app_drawer.dart';
// <-- SellerProfileScreen yahan import karo

class UserDashboardScreen extends StatelessWidget {
  const UserDashboardScreen({super.key});

  static const Color darkGreen = Color(0xFF1E7F73);
  static const Color mintGreen = Color(0xFF4FD1C5);
  static const Color bgColor = Color(0xFFF1F8EC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,

      // ✅ APP BAR
      appBar: AppBar(
        backgroundColor: darkGreen,
        title: const Text("Find Services"),
        centerTitle: true,
        elevation: 0,
      ),
drawer: AppDrawer(
  userName: "Fariya Farooq", // <-- yahan user ka naam do
  isProfileComplete: true,    // agar profile complete ho
  hasService: true,           // agar seller ne service add ki hai
),

      // ✅ BODY
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // WELCOME TEXT
            const Text(
              "Find trusted women\nservice providers near you",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A34),
              ),
            ),

            const SizedBox(height: 16),

            // SEARCH BAR
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search),
                  hintText: "Search services",
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // CATEGORIES
            const Text(
              "Categories",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  CategoryCard(title: "Mehndi", icon: Icons.brush),
                  CategoryCard(title: "Tutoring", icon: Icons.menu_book),
                  CategoryCard(title: "Tailoring", icon: Icons.checkroom),
                  CategoryCard(title: "Beauty", icon: Icons.face),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // PROVIDERS
            const Text(
              "Recommended Women",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            const ProviderCard(
              name: "Ayesha Khan",
              service: "Mehndi Artist",
              location: "Karachi",
            ),

            const ProviderCard(
              name: "Fatima Ali",
              service: "Math Tutor",
              location: "Lahore",
            ),

            const ProviderCard(
              name: "Sana Noor",
              service: "Tailor",
              location: "Islamabad",
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////
// CATEGORY CARD
//////////////////////////////////////////////////

class CategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const CategoryCard({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 32, color: Color(0xFF1E7F73)),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////
// PROVIDER CARD
//////////////////////////////////////////////////

class ProviderCard extends StatelessWidget {
  final String name;
  final String service;
  final String location;

  const ProviderCard({
    super.key,
    required this.name,
    required this.service,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 26,
            backgroundImage: AssetImage('assets/images/default_user.png'),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(service),
                Text(
                  location,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4FD1C5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: const Text("View"),
          ),
        ],
      ),
    );
  }
}
