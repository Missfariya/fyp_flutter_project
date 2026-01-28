import 'package:flutter/material.dart';
import 'package:service_app/screens/dashboard/user_dashboard.dart';
import 'package:service_app/screens/seller/home.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  static const Color mintGreen = Color(0xFF4FD1C5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [

          // 🔹 TOP IMAGE
          Container(
            height: MediaQuery.of(context).size.height * 0.45,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Role.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 BOTTOM CARD
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Select Your Role",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Choose how you want to continue.\n"
                    "Service Provider offers services.\n"
                    "User finds services.",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 30),

                  // 🔹 SERVICE PROVIDER BUTTON
                  OutlinedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SellerHomeScreen(),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: mintGreen),
                      minimumSize: const Size(double.infinity, 52),
                    ),
                    child: const Text(
                      "Service Provider",
                      style: TextStyle(color: mintGreen),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // 🔹 USER BUTTON
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const UserDashboardScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mintGreen,
                      minimumSize: const Size(double.infinity, 52),
                    ),
                    child: const Text(
                      "User",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
