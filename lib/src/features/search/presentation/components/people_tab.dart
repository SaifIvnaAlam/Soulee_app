
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/Chat/infrastructure/chat_service.dart';
import 'package:soulee/src/features/Profile/application/profile_search_cubit/profile_search_cubit.dart';

class PeopleTab extends StatelessWidget {
  const PeopleTab({required this.stream, required this.term});
  final Stream<QuerySnapshot> stream;
  final String term;

  @override
  Widget build(BuildContext context) {
    if (term.isEmpty) {
      return const Center(child: Text('Search'));
    }
    return StreamBuilder<QuerySnapshot>(
      stream: stream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text('No users found.'));
        }

        final users = snapshot.data!.docs;
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: users.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, i) {
            final user = users[i];
            final name = user['name'];
            final photoUrl = user['imageUrl'] ?? '';
            final uuid = user['uuid'];

            return ListTile(
              leading: CircleAvatar(
                backgroundImage: photoUrl.isNotEmpty ? NetworkImage(photoUrl) : null,
                child: photoUrl.isEmpty ? const Icon(Icons.person) : null,
              ),
              title: Text(name),
              trailing: TextButton(
                onPressed: () async {
                  final roomId = await ChatService().createRoom(uuid); // returns room id
                  context.pushNamed(ChatPage.route, extra: (name: name, id: roomId, imageUrl: photoUrl, userId: uuid));
                },
                child: const Text('Chat'),
              ),
            onTap: () => context.read<ProfileSearchCubit>().getSearchUserInfo(uuid), // open profile
            );
          },
        );
      },
    );
  }
}