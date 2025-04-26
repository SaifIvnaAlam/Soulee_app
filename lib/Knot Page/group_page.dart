import 'package:flutter/material.dart';

class GroupPage extends StatelessWidget {
  const GroupPage({super.key});

  @override
  Widget build(BuildContext context) => _pageTemplate(context, "Knot");

  Widget _pageTemplate(BuildContext context, String title) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Back Button
              Row(
                children: [

                ],
              ),
              const SizedBox(height: 8),

              // Tabs
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _tabButton("Knots", isActive: true),
                  const SizedBox(width: 16),
                  _tabButton("Connection", isActive: false),
                ],
              ),
              const SizedBox(height: 16),

              // Profile Image and Name
              Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage:
                    AssetImage('assets/images/farhan.png'), // use correct image
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Farhan',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '😂 Funny   🧠 Gossiping',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Hobbies Section
              _sectionTitle('Hobbies'),
              const SizedBox(height: 12),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 20,
                runSpacing: 16,
                children: [
                  _iconLabel('assets/images/skateboard.png', 'Skateboard'),
                  _iconLabel('assets/images/bademinton.png', 'Badminton'),
                  _iconLabel('assets/images/basketball.png', 'Basketball'),
                  _iconLabel('assets/images/cardrive.png', 'Car Drive'),
                ],
              ),
              const SizedBox(height: 24),

              // Preferences Section
              _sectionTitle('Preferences'),
              const SizedBox(height: 12),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 20,
                runSpacing: 16,
                children: [
                  _iconLabel('assets/images/comfort.png', 'Comfort'),
                  _iconLabel('assets/images/aesthetics.png', 'Aesthetics'),
                  _iconLabel('assets/images/careerpath.png', 'Career Path'),
                  _iconLabel('assets/images/lifestyle.png', 'Life Style'),
                ],
              ),
              const Spacer(),

              // Bottom Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _bottomButton(Icons.arrow_drop_down, "Select", () {}),
                  Container(
                    height: 56,
                    width: 56,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF675C),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.link, color: Colors.white),
                  ),
                  _bottomButton(Icons.filter_list, "Filter", () {}),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabButton(String label, {required bool isActive}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFFF675C) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFFF675C)),
        boxShadow: isActive
            ? [const BoxShadow(color: Colors.black12, blurRadius: 4)]
            : [],
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.white : const Color(0xFFFF675C),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _iconLabel(String assetPath, String label) {
    return Column(
      children: [
        Container(
          height: 56,
          width: 56,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF5F4),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Image.asset(assetPath, height: 32, width: 32),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  Widget _bottomButton(IconData icon, String label, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFFF675C),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      ),
      icon: Icon(icon),
      label: Text(label),
    );
  }
}
