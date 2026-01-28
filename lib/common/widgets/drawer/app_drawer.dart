import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final String userName;
  final bool isProfileComplete;
  final bool hasService;

  const AppDrawer({
    super.key,
    required this.userName,
    this.isProfileComplete = false,
    this.hasService = false,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // 🔹 HEADER (ONLY NAME)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 50, 16, 20),
            color: const Color(0xFF1E7F73),
            child: Text(
              userName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // 🔹 DASHBOARD
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text("Dashboard"),
            onTap: () {
              Navigator.pop(context);
            },
          ),

          // 🔹 MY PROFILE (ALWAYS VISIBLE)
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("My Profile"),
            onTap: () {
              Navigator.pop(context);
             Navigator.pushNamed(context, '/sellerProfile');
            },
          ),

          // 🔹 MY SERVICES (ONLY AFTER SERVICE ADDED)
          if (hasService)
            ListTile(
              leading: const Icon(Icons.work),
              title: const Text("My Services"),
              onTap: () {
                Navigator.pop(context);
                 Navigator.pushNamed(context, '/sellerMyServices');
              },
            ),

          const Spacer(),

          // 🔹 LOGOUT
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Logout"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }
}
