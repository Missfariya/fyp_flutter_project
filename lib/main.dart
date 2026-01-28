import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:service_app/screens/dashboard/user_dashboard.dart';
import 'package:service_app/screens/seller/add_service.dart';
import 'package:service_app/screens/seller/complete_profile.dart';
import 'package:service_app/screens/seller/edit_service.dart';
import 'package:service_app/screens/seller/my_service.dart';
import 'package:service_app/screens/seller/profile.dart';

// AUTH
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';

// WELCOME & ROLE
import 'screens/welcom/welcome.dart';
import 'screens/role_selection/role_selection.dart';

// SERVICE PROVIDER (SELLER)
import 'screens/seller/home.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
 await Firebase.initializeApp();
  runApp(const WESPApp());
}

class WESPApp extends StatelessWidget {
  const WESPApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WESP',
      debugShowCheckedModeBanner: false,

      // 🌱 App theme (green family – professional)
      theme: ThemeData(
        primaryColor: const Color(0xFF1E7F73),
        scaffoldBackgroundColor: const Color(0xFFF4FBF8),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E7F73),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),

      // Initial Screen
      initialRoute: '/',

      // Routes
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/role': (context) => const RoleSelectionScreen(),
        '/userDashboard': (context) => const UserDashboardScreen(),
        '/sellerProfile': (context) => const SellerProfileScreen(),
        '/sellerAddService': (context) => const AddServiceScreen(),
        '/sellerEditService': (context) => const EditServiceScreen(),
        '/sellerMyServices': (context) => const MyServicesScreen(),
        '/sellerCompleteProfile': (context) => const CompleteProfileScreen(),

        // ✅ Seller Dashboard (ONLY ONE dashboard)
        '/sellerHome': (context) => const SellerHomeScreen(),
      },
    );
  }
}
