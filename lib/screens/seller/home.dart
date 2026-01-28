import 'package:flutter/material.dart';
import '../../common/widgets/drawer/app_drawer.dart';

class SellerHomeScreen extends StatelessWidget {
  const SellerHomeScreen({super.key});

  // 🔹 abhi dummy values (baad me Firebase se ayengi)
  final bool isProfileComplete = false;
  final bool hasService = false;
  final String userName = "Ayesha Khan";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4FBF8),

      // 🔹 DRAWER
      drawer: AppDrawer(
        userName: userName,
        isProfileComplete: isProfileComplete,
        hasService: hasService,
      ),

      // 🔹 APP BAR
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E7F73),
        title: const Text("Dashboard"),
        centerTitle: true,
        elevation: 0,
        actions: const [
          Icon(Icons.notifications_none),
          SizedBox(width: 12),
          Icon(Icons.chat_bubble_outline),
          SizedBox(width: 12),
        ],
      ),

      // 🔹 BODY
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ⚠ PROFILE INCOMPLETE BANNER
            if (!isProfileComplete)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Complete your profile to start",
                      style: TextStyle(color: Colors.orange),
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () {
                        Navigator.pushNamed(
                            context, '/sellerCompleteProfile');
                      },
                    )
                  ],
                ),
              ),

            const SizedBox(height: 24),

            // 🔹 STATS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _StatCard("Orders", "0"),
                _StatCard("Reviews", "0"),
                _StatCard("Rating", "0.0"),
              ],
            ),

            const SizedBox(height: 30),

            // ➕ ADD SERVICE
            ListTile(
              enabled: isProfileComplete,
              leading: const Icon(Icons.add),
              title: const Text("Add Service"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: isProfileComplete
                  ? () {
                      Navigator.pushNamed(context, '/sellerAddService');
                    }
                  : null,
            ),

            // ✏ EDIT PROFILE
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Edit Profile"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
               Navigator.pushNamed(context, '/sellerEditService');

              },
            ),

            // 💬 CHATBOT
            const ListTile(
              enabled: false,
              leading: Icon(Icons.chat),
              title: Text("Chatbot (Coming Soon)"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////
// 🔹 STAT CARD
//////////////////////////////////////////////////

class _StatCard extends StatelessWidget {
  final String title;
  final String value;

  const _StatCard(this.title, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 95,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
