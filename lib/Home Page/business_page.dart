import 'package:flutter/material.dart';

class BusinessPage extends StatefulWidget {
  const BusinessPage({super.key});

  @override
  State<BusinessPage> createState() => _BusinessPageState();
}

class _BusinessPageState extends State<BusinessPage> {
  String selectedCategory = 'Food';

  final List<Map<String, dynamic>> categories = [
    {'label': 'Food', 'icon': 'assets/images/food.png'},
    {'label': 'Health Care', 'icon': 'assets/images/health.png'},
    {'label': 'Gadget', 'icon': 'assets/images/gadget.png'},
    {'label': 'Life Style', 'icon': 'assets/images/life.png'},
    {'label': 'Vehicle', 'icon': 'assets/images/vehicle.png'},
    {'label': 'Groceries', 'icon': 'assets/images/grocery.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Bussiness',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 3,
                  children: categories.map((category) {
                    bool isSelected = selectedCategory == category['label'];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategory = category['label'];
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFFFF675C) : Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.grey.shade300),
                          boxShadow: isSelected
                              ? [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3))]
                              : [],
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(category['icon'], height: 24, width: 24),
                            const SizedBox(width: 8),
                            Text(
                              category['label'],
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Handle continue
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF675C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
