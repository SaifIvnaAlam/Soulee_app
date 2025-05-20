import 'package:flutter/material.dart';

import '../components/chat_card.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});
  static String route = 'chat_list_page';
  @override
  Widget build(BuildContext context) {
    return Scaffold(

        body: Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: 12,
            itemBuilder: (context, index){

              return ChatCard();
            },),
        )
    );
    //   ListView.builder(
    //   padding: const EdgeInsets.all(10),
    //   itemCount: 6,
    //   itemBuilder: (context, index) => Padding(
    //     padding: const EdgeInsets.symmetric(vertical: 6),
    //     child: Card(
    //       shape: RoundedRectangleBorder(
    //         side: const BorderSide(color: Colors.redAccent),
    //         borderRadius: BorderRadius.circular(12),
    //       ),
    //       child: Padding(
    //         padding: const EdgeInsets.all(8),
    //         child: Column(
    //           children: [
    //             Row(
    //               children: [
    //                 const CircleAvatar(
    //                   backgroundImage: AssetImage('assets/images/chat1.png'),
    //                   radius: 24,
    //                 ),
    //                 const SizedBox(width: 10),
    //                 const Expanded(
    //                   child: Column(
    //                     crossAxisAlignment: CrossAxisAlignment.start,
    //                     children: [
    //                       Text("Floyd Miles", style: TextStyle(color:Color(0xFF333333),fontSize:12,fontFamily:'Lora',fontWeight: FontWeight.w400,height: 1.20)),
    //                       Text("Hello, are you here?",style: TextStyle(color: const Color(0xFF757575),fontSize: 10,fontFamily: 'Lora',fontWeight: FontWeight.w400,height: 1.20),),
    //                     ],
    //                   ),
    //                 ),
    //                 const Text("4:30 PM", style: TextStyle(color: Colors.grey)),
    //               ],
    //             ),
    //             const SizedBox(height: 10),
    //             Row(
    //               children: [
    //                 const Icon(Icons.favorite, color: Colors.pink, size: 16),
    //                 const SizedBox(width: 6),
    //                 const Icon(Icons.check, color: Colors.grey, size: 16),
    //                 const SizedBox(width: 6),
    //                 const Icon(Icons.verified, color: Colors.blue, size: 16),
    //                 const Spacer(),
    //                 const Text("55%", style: TextStyle(color: Colors.redAccent)),
    //               ],
    //             ),
    //             const SizedBox(height: 10),
    //             Row(
    //               children: [
    //                 Expanded(
    //                   child: ClipRRect(
    //                     borderRadius: BorderRadius.circular(8),
    //                     child: Image.asset('assets/images/chat2.png', height: 90, fit: BoxFit.cover),
    //                   ),
    //                 ),
    //                 const SizedBox(width: 10),
    //                 ElevatedButton(
    //                   style: ElevatedButton.styleFrom(
    //                     backgroundColor: Colors.redAccent,
    //                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    //                   ),
    //                   onPressed: () {},
    //                   child: const Text("Swipe", style: TextStyle(color: Colors.white,fontSize: 15,fontFamily: 'poppins',fontWeight: FontWeight.w500)),
    //                 ),
    //               ],
    //             ),
    //           ],
    //         ),
    //       ),
    //     ),
    //   ),
    // );
  }
}