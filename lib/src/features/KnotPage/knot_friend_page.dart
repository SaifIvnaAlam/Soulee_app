import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:soulee/src/features/TrendingPage/activity_page.dart';



class KnotFriendPage extends StatefulWidget {
  const KnotFriendPage({super.key});

  @override
  State<KnotFriendPage> createState() => _KnotFriendPageState();
}

class _KnotFriendPageState extends State<KnotFriendPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFDFD),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(child: _buildContent()),
            _buildMessageBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.red),
            onPressed: () => Get.back(),
          ),
          const SizedBox(width: 8),
          Image.asset('assets/images/soulee.png', height: 30), // Soulee logo
        ],
      ),
    );
  }


  Widget _buildContent() {
    return Column(
      children: [
        const SizedBox(height: 12),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              const Text("Matches Friends",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 12),
              const CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage('assets/images/anya.png'),
              ),
              const SizedBox(height: 10),
              const Text(
                "Anya S, 21",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const Text("ECB Dhaka, 1216",
                  style: TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 24),
              const Text("TEXT WITHIN 5 MIN",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _timerBox("04", "Minutes"),
                  const SizedBox(width: 8),
                  _timerBox("59", "Seconds"),
                  const SizedBox(width: 8),
                  _timerBox("59", "Nano Second"),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tabButton(String label, {bool isActive = false}) {
    return GestureDetector(
      onTap: () {
        if (label == "Knots") {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) =>  ActivityPage()),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? Colors.redAccent : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.redAccent),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.redAccent,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _timerBox(String value, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 18, color: Colors.redAccent)),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildMessageBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.redAccent,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Write your message",
                hintStyle: const TextStyle(color: Colors.white70),
                border: InputBorder.none,
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          const Icon(Icons.send, color: Colors.white),
        ],
      ),
    );
  }
}
