import 'package:flutter/material.dart';

class EditServiceScreen extends StatefulWidget {
  const EditServiceScreen({super.key});

  @override
  State<EditServiceScreen> createState() => _EditServiceScreenState();
}

class _EditServiceScreenState extends State<EditServiceScreen> {
  // 🔹 pre-filled (already added service)
  String? selectedCategory = 'Beauty';
  String? selectedService = 'Mehndi Artist';
  String? selectedPrice = '1000 - 2000 PKR';
  String? selectedAvailability = 'Full Day';

  final List<String> categories = [
    'Beauty',
    'Education',
    'Tailoring',
    'Home Services',
  ];

  final List<String> services = [
    'Mehndi Artist',
    'Makeup Artist',
    'Home Tutor',
    'Tailor',
  ];

  final List<String> prices = [
    '500 - 1000 PKR',
    '1000 - 2000 PKR',
    '2000 - 5000 PKR',
  ];

  final List<String> availability = [
    'Morning',
    'Evening',
    'Full Day',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4FBF8),

      appBar: AppBar(
        backgroundColor: const Color(0xFF1E7F73),
        title: const Text("Edit Service"),
        centerTitle: true,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            _dropdown(
              "Category",
              categories,
              selectedCategory,
              (v) => setState(() => selectedCategory = v),
            ),

            _dropdown(
              "Service",
              services,
              selectedService,
              (v) => setState(() => selectedService = v),
            ),

            _dropdown(
              "Charges",
              prices,
              selectedPrice,
              (v) => setState(() => selectedPrice = v),
            ),

            _dropdown(
              "Availability",
              availability,
              selectedAvailability,
              (v) => setState(() => selectedAvailability = v),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // later update Firebase
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4FD1C5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "Update Service",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dropdown(
    String label,
    List<String> items,
    String? value,
    ValueChanged<String?> onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        hint: Text(label),
        items: items
            .map(
              (e) => DropdownMenuItem(
                value: e,
                child: Text(e),
              ),
            )
            .toList(),
        onChanged: onChanged,
        decoration: const InputDecoration(border: InputBorder.none),
      ),
    );
  }
}
