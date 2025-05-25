import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/features/Profile/privacy_setting_page.dart';
import 'package:soulee/src/features/Profile/profile_page.dart';
import 'package:soulee/src/features/Profile/setting_page.dart';
import 'package:soulee/src/features/Profile/support_page.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [


                const SizedBox(height: 24),


                // User Avatar and Name
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage('assets/images/profilepic.png'),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Jane Cooper',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        height: 1.20,
                        color: Color(0xFFFF675C),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Text(
                  "Shortcut",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14,color: Colors.black,fontFamily: 'Poppins', fontWeight: FontWeight.w400,height: 1.20),
                ),
                const SizedBox(height: 10),

                // Shortcut Chips
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _statusChip('Away 😴', Color(0xFFFF675C),),
                    _statusChip('At Work 🖥️', Color(0xFFFF675C),),
                    _statusChip('Game 🎮', Color(0xFFFF675C),),
                    _statusChip('Busy ❌', Color(0xFFFF675C),),
                  ],
                ),

                const SizedBox(height: 32),

                // Menu Options
                _menuTile(Icons.person, 'Profile'),
                _menuTile(Icons.settings, 'Settings'),
                _menuTile(Icons.lock, 'Privacy'),
                _menuTile(Icons.support_agent, 'Support'),
                // _menuTile(Icons.logout, 'Log Out', isLogout: true),

                
                SizedBox(
                  width: double.infinity,
                  height:56,
                  child: ElevatedButton(
                    onPressed: (){
                      AuthRepository().signOut();
                      context.go('/');
                    
                    }, 
                    child: Text('Logout'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _statusChip(String label, Color color) {
    return Chip(
      backgroundColor: color.withOpacity(0.2),
      label: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w500)),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    );
  }

  Widget _menuTile(IconData icon, String label, {bool isLogout = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F0),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: isLogout ? Colors.red : Colors.black),
        title: Text(
          label,
          style: TextStyle(
            color: isLogout ? Colors.red : Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
        onTap: () {
          if (label == 'Profile') {
            Get.to(() => const ProfilePage());
          }

          if (label == 'Settings') {
            Get.to(() => const SettingsPage());
          }

          if (label == 'Privacy') {
            Get.to(() => const PrivacySettingsPage());
          }

          if (label == 'Support') {
            Get.to(() => const SupportPage());
          }
        },
      ),
    );
  }
}
