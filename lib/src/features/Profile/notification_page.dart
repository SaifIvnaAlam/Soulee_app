import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  final List<Map<String, String>> notifications = const [
    {
      'name': 'Floyd',
      'title': 'Welcome to Soulee',
      'time': '2 hours ago',
      'image': 'assets/images/notify1.png',
      'highlight': 'true',
    },
    {
      'name': 'Samantha',
      'title': 'Samantha has invited you',
      'time': '2 hours ago',
      'image': 'assets/images/notify2.png',
    },
    {
      'name': 'Floyd',
      'title': 'Welcome to Soulee',
      'time': '2 hours ago',
      'image': 'assets/images/notify3.png',
    },
    {
      'name': 'James',
      'title': 'Welcome to Soulee',
      'time': '2 hours ago',
      'image': 'assets/images/notify1.png',
    },
    {
      'name': 'Ashley',
      'title': 'Welcome to Soulee',
      'time': '2 hours ago',
      'image': 'assets/images/notify2.png',
    },
    {
      'name': 'Emily',
      'title': 'Welcome to Soulee',
      'time': '2 hours ago',
      'image': 'assets/images/notify3.png',
    },
    {
      'name': 'Mike',
      'title': 'Welcome to Soulee',
      'time': '2 hours ago',
      'image': 'assets/images/notify1.png',
    },
    {
      'name': 'Zack',
      'title': 'Welcome to Soulee',
      'time': '2 hours ago',
      'image': 'assets/images/notify2.png',
    },
    {
      'name': 'Liam',
      'title': 'Welcome to Soulee',
      'time': '2 hours ago',
      'image': 'assets/images/notify3.png',
    },
    {
      'name': 'Ella',
      'title': 'Welcome to Soulee',
      'time': '2 hours ago',
      'image': 'assets/images/notify2.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final item = notifications[index];
          final bool isHighlighted = item['highlight'] == 'true';

          return Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: isHighlighted ? const Color(0xFFFF675C) : const Color(0xFFFFF1F0),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage(item['image']!),
                  radius: 22,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title']!,
                        style: TextStyle(
                          color: isHighlighted ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['time']!,
                        style: TextStyle(
                          color: isHighlighted ? Colors.white70 : Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
