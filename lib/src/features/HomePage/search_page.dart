import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/Chat/infrastructure/chat_service.dart';
import 'package:soulee/src/features/Profile/application/cubit/profile_search_cubit.dart';
import 'package:soulee/src/features/Profile/presentation/profile_page_new.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});
  static const route = 'search_page';

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchTerm = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Stream<QuerySnapshot> _searchUsers() {
    if (_searchTerm.trim().isEmpty) {
      return const Stream.empty();
    }

    return FirebaseHelper.users
        .where('name', isGreaterThanOrEqualTo: _searchTerm.toLowerCase())
        .where('name', isLessThan: '${_searchTerm.toLowerCase()}\uf8ff')
        .snapshots();
  }

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.grey[100],
      // appBar: AppBar(
      //   backgroundColor: Colors.transparent,
      //   elevation: 0,
      //   leading: IconButton(
      //     icon: const Icon(Icons.arrow_back_ios_new, color: Colors.red),
      //     onPressed: () => context.pop(),
      //   ),
      // ),
      appBar: AppAppBar(title: 'Search'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BlocListener<ProfileSearchCubit, ProfileSearchState>(
          listener: (context, state) {
            state.map(
              loading: (_) {
                setState(() {
                  isLoading = true;
                });
              },
              loaded: (value) {
                context.pushNamed(
                  ProfilePageNew.route,
                  extra: (
                    user: value.user,
                    individual: value.individualProfile,
                    business: value.businessProfile,
                    professional: value.professionalProfile,
                    contentCreator: value.contentCreatorProfile,
                  ),
                );
                setState(() {
                  isLoading = false;
                });
              },
              error: (_) {},
            );
          },
          child: Stack(
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      Image.asset('assets/images/soulee.png', height: 30),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF675C),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.search, color: Colors.white),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  controller: _searchController,
                                  onChanged: (value) {
                                    setState(() => _searchTerm = value.trim());
                                  },
                                  style: const TextStyle(color: Colors.white),
                                  decoration: InputDecoration(
                                    hintText: 'Search',
                                    border: InputBorder.none,
                                    hintStyle: TextStyle(color: Colors.grey[200]),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Results
                  Expanded(
                    child: StreamBuilder<QuerySnapshot>(
                      stream: _searchUsers(),
                      builder: (context, snapshot) {
                        if (_searchTerm == '') {
                          return const Center(child: Text('Start typing....'));
                        }

                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        }

                        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                          return const Center(child: Text('No users found.'));
                        }

                        final users = snapshot.data!.docs;

                        return ListView.builder(
                          itemCount: users.length,
                          itemBuilder: (context, index) {
                            final user = users[index];
                            final name = user['name'];
                            final photoUrl = user['imageUrl'] ?? '';

                            return ListTile(
                              leading: CircleAvatar(
                                backgroundImage: photoUrl.isNotEmpty ? NetworkImage(photoUrl) : null,
                                child: photoUrl.isEmpty ? const Icon(Icons.person) : null,
                              ),
                              title: Row(children: [Text(name), Text('(Own)')]),
                              onTap: () async {
                                var currentUser = await Userx.getCurrentUserx();

                                if (currentUser != null) {
                                  // if (currentUser.uuid == user['uuid']) {
                                  //   context.pushNamed(ProfilePage.route);
                                  // } else {
                                  //   // context.pushNamed(OtherUserProfilePage.route, extra: user['uuid']);
                                  //   await context.read<ProfileSearchCubit>().getOtherUserInfo(user['uuid']);
                                  // }
                                  await context.read<ProfileSearchCubit>().getSearchUserInfo(user['uuid']);
                                } else {
                                  // Optional: handle unauthenticated user (e.g., show login screen or snackbar)
                                  ScaffoldMessenger.of(
                                    context,
                                  ).showSnackBar(SnackBar(content: Text('Please log in to view profiles.')));
                                }
                              },
                              trailing: TextButton(
                                onPressed: () {
                                  final id = user['uuid'];
                                  ChatService().createRoom(id).then((value) {
                                    AuthRepository().getCurrentUserData();
                                    context.pushNamed(
                                      ChatPage.route,
                                      extra: (name: name, id: value, imageUrl: photoUrl, userId: id),
                                    );
                                  });
                                },
                                child: Text("Chat"),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
              if (isLoading) Center(child: CircularProgressIndicator()),
            ],
          ),
        ),
      ),
    );
  }
}
