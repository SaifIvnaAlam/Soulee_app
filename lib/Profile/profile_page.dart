import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeColor = const Color(0xFFE93D56); // Soulee red

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.red),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top Section with cover and profile picture
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Cover photo
                  Container(
                    height: 180,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/banner.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  // Cover photo edit button
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.camera_alt,
                        color: themeColor,
                        size: 20,
                      ),
                    ),
                  ),
                  // Soulee Logo
                  Positioned(
                    top: -40,
                    left: 40,
                    child: Image.asset(
                      'assets/images/soulee.png',
                      height: 30,
                    ),
                  ),
                  // Public profile toggle
                  Positioned(
                    bottom: -40,
                    right: 16,
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 0.8,
                          child: Switch(
                            value: true, // Default value
                            onChanged: (bool value) {
                              // Handle toggle change
                            },
                            activeColor: const Color(0xFFE93D56),
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Text("Public profile", style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                  // Profile picture
                  Positioned(
                    bottom: -40,
                    left: 20,
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundColor: Colors.white,
                              child: CircleAvatar(
                                radius: 37,
                                backgroundImage: AssetImage('assets/images/profilepic.png'),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: themeColor,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.camera_alt,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Color(0xFF5E17EB),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Color(0xFFFF675C),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 56),

              // Profile box
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.red.shade100),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.person, color: themeColor, size: 16),
                          const SizedBox(width: 8),
                          const Text("Musarrat Tabassum", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFE93D56))),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 16,
                        runSpacing: 12,
                        children: const [
                          InfoIconText(icon: Icons.cake, label: "24"),
                          InfoIconText(icon: Icons.pets, label: "Fur Parent"),
                          InfoIconText(icon: Icons.calendar_month, label: "Jan 12"),
                          InfoIconText(icon: Icons.female, label: "Female"),
                          InfoIconText(icon: Icons.create, label: "Post"),
                          InfoIconText(icon: Icons.add, label: "Add a moment"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Insight
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Text(
                      '"Everyone is Everyone"',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontStyle: FontStyle.italic,
                        color: themeColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFF5E17EB),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFF675C),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Personal Information
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Personal Information", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFE93D56))),
                    Row(
                      children: [
                        const Text("Edit"),
                        const SizedBox(width: 4),
                        Icon(Icons.edit, size: 16, color: themeColor),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.person_outline, size: 16, color: themeColor),
                          const SizedBox(width: 4),
                          Text("ARU", style: TextStyle(color: themeColor)),
                        ],
                      ),
                      backgroundColor: Colors.transparent,
                      shape: StadiumBorder(side: BorderSide.none),
                    ),
                    Chip(
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star_outline, size: 16, color: themeColor),
                          const SizedBox(width: 4),
                          Text("PERSEVERANCE", style: TextStyle(color: themeColor)),
                        ],
                      ),
                      backgroundColor: Colors.transparent,
                      shape: StadiumBorder(side: BorderSide.none),
                    ),
                    Chip(
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.school_outlined, size: 16, color: themeColor),
                          const SizedBox(width: 4),
                          Text("AUST", style: TextStyle(color: themeColor)),
                        ],
                      ),
                      backgroundColor: Colors.transparent,
                      shape: StadiumBorder(side: BorderSide.none),
                    ),
                    Chip(
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.location_on_outlined, size: 16, color: themeColor),
                          const SizedBox(width: 4),
                          Text("UTTARA, DHAKA", style: TextStyle(color: themeColor)),
                        ],
                      ),
                      backgroundColor: Colors.transparent,
                      shape: StadiumBorder(side: BorderSide.none),
                    ),
                    Chip(
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.computer_outlined, size: 16, color: themeColor),
                          const SizedBox(width: 4),
                          Text("CSE", style: TextStyle(color: themeColor)),
                        ],
                      ),
                      backgroundColor: Colors.transparent,
                      shape: StadiumBorder(side: BorderSide.none),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Compatibility
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Compatibility", style: TextStyle(fontSize: 12)),
                    const SizedBox(width: 8),
                    Row(
                      children: List.generate(
                        4,
                        (index) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: const Color(0xFF5E17EB).withOpacity(index < 2 ? 1 : 0.3),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text("35%", style: TextStyle(color: themeColor, fontSize: 12)),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Affiliations
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Affiliations", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16,color: themeColor)),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 130,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: const [
                            AffiliationItem(title: "ZODIAC", imagePath: 'assets/images/wolf1.png'),
                            SizedBox(width: 16),
                            AffiliationItem(title: "SPIRIT ANIMAL", imagePath: 'assets/images/wolf2.png'),
                            SizedBox(width: 16),
                            AffiliationItem(title: "ELEMENT", imagePath: 'assets/images/wolf3.png'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class InfoIconText extends StatelessWidget {
  final IconData icon;
  final String label;

  const InfoIconText({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: const Color(0xFFE93D56)),
        const SizedBox(width: 4),
        Text(label, overflow: TextOverflow.ellipsis, style: TextStyle(color: const Color(0xFFE93D56))),
      ],
    );
  }
}

class AffiliationItem extends StatelessWidget {
  final String title;
  final String imagePath;

  const AffiliationItem({super.key, required this.title, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Image.asset(imagePath, width: 80, height: 80, fit: BoxFit.cover),
        ),
        const SizedBox(height: 4),
        const Text("WOLF", style: TextStyle(fontSize: 12)),
      ],
    );
  }
}
