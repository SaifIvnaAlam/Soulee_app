// Your imports stay the same
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../Trending Page/activity_page.dart';
import '../Chat Page/chat_page.dart';
import '../Knot Page/group_page.dart';
import '../Profile/menu_page.dart';
import '../Profile/notification_page.dart';
import '../models/media_model.dart';
import '../widgets/carousel_slider.dart';
import 'create_post_page.dart';
import 'reels_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _fabExpanded = false;

  void toggleFab() {
    setState(() {
      _fabExpanded = !_fabExpanded;
    });
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 7, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Image.asset('assets/images/soulee.png', height: 34.85, width: 76),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchPage()));
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(72),
          child: Container(
            width: double.infinity,
            color: const Color(0xFFFFF5F4),
            child: TabBar(
              controller: _tabController,
              isScrollable: false,
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorColor: Colors.red,
              labelColor: Colors.red,
              unselectedLabelColor: Colors.grey,
              labelPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
              tabs: [
                _tabIcon('assets/images/home.png'),
                _tabIcon('assets/images/reel.png'),
                _tabIcon('assets/images/runfast.png'),
                _tabIcon('assets/images/group.png'),
                _tabIcon('assets/images/chat.png'),
                _tabIcon('assets/images/notification.png'),
                _tabIcon('assets/images/menu.png'),
              ],
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          TabBarView(
            controller: _tabController,
            physics: const NeverScrollableScrollPhysics(),
            children: const [
              MainFeed(),
              ReelsPage(),
              ActivityPage(),
              GroupPage(),
              ChatPage(),
              NotificationPage(),
              MenuPage(),
            ],
          ),
          Positioned(
            bottom: 30,
            right: 20,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_fabExpanded) ...[
                  _fabOption("Post", Icons.edit, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const CreatePostPage()));
                  }),
                  const SizedBox(height: 10),
                  _fabOption("Voice", Icons.mic, () {}),
                  const SizedBox(height: 10),
                  _fabOption("Live Stream", Icons.podcasts, () {}),
                  const SizedBox(height: 10),
                  _fabOption("Memories", Icons.image, () {}),
                  const SizedBox(height: 10),
                ],
                FloatingActionButton(
                  backgroundColor: const Color(0xFFFF675C),
                  onPressed: toggleFab,
                  child: Icon(_fabExpanded ? Icons.close : Icons.add, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabIcon(String assetPath) {
    return Tab(
      icon: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 2.0),
          child: SizedBox(
            height: 28,
            width: 28,
            child: Image.asset(assetPath, fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }

  Widget _fabOption(String label, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: () {
        onTap();
        toggleFab();
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFF675C)),
            padding: const EdgeInsets.all(10),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
            ),
            child: Text(label, style: const TextStyle(fontSize: 14, color: Colors.black)),
          ),
        ],
      ),
    );
  }
}

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) => _pageTemplate("Search Page");
}

Widget _pageTemplate(String title) {
  return Scaffold(
    backgroundColor: Colors.white,
    body: Center(child: Text(title, style: const TextStyle(fontSize: 20))),
  );
}

class MainFeed extends StatelessWidget {
  const MainFeed({super.key});

  static final List<List<MediaModel>> sampleMedia = [
    [
      const MediaModel(url: 'https://picsum.photos/800/800', mediaType: MediaType.image, aspectRatio: '1:1'),
      const MediaModel(url: 'https://picsum.photos/1200/800', mediaType: MediaType.image, aspectRatio: '3:2'),
    ],
    [
      const MediaModel(
        url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
        mediaType: MediaType.video,
        aspectRatio: '9:16',
        thumbnailUrl: 'https://picsum.photos/1200/800',
      ),
      const MediaModel(url: 'https://picsum.photos/900/900', mediaType: MediaType.image, aspectRatio: '1:1'),
    ],
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: sampleMedia.length,
      itemBuilder: (context, index) => PostCard(mediaItems: sampleMedia[index]),
    );
  }
}

class PostCard extends StatefulWidget {
  final List<MediaModel>? mediaItems;
  const PostCard({super.key, this.mediaItems});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  String? selectedReaction;
  int reactionCount = 1385;
  bool showCommentInput = false;
  bool showReactionBar = false;
  final TextEditingController _commentController = TextEditingController();

  final Map<String, String> reactions = {
    '🌸': 'Cherry Blossom',
    '🌺': 'Hibiscus',
    '🌹': 'Rose',
    '🌼': 'Blossom',
    '🌷': 'Tulip',
    '💐': 'Bouquet',
  };

  Widget _buildReactionsBar() {
    return Positioned(
      bottom: 45,
      left: 30,
      child: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(30),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: reactions.entries.map((entry) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedReaction = entry.key;
                    reactionCount++;
                    showReactionBar = false;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(entry.key, style: const TextStyle(fontSize: 24)),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _reactionIconWithCount() {
    return GestureDetector(
      onLongPress: () => setState(() => showReactionBar = true),
      onTap: () {
        setState(() {
          if (selectedReaction != null) {
            selectedReaction = null;
            reactionCount--;
          } else {
            selectedReaction = '🌸';
            reactionCount++;
          }
        });
      },
      child: Row(
        children: [
          Text(selectedReaction ?? '🌸', style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 4),
          Text('$reactionCount', style: TextStyle(color: Colors.grey.shade700)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const CircleAvatar(backgroundImage: AssetImage('assets/images/user.jpg')),
                  title: const Text('Beauty of Bangladesh', style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: const Text('34m ago'),
                  trailing: const Icon(Icons.more_vert),
                ),
                const SizedBox(height: 8),
                const Text(
                  "The riverine country of Bangladesh is one of the most densely populated countries in the world.",
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  children: ['Nature', 'Beautiful', 'Forest']
                      .map((tag) => Chip(label: Text(tag, style: const TextStyle(color: Colors.white)), backgroundColor: Colors.red))
                      .toList(),
                ),
                const SizedBox(height: 10),
                if (widget.mediaItems != null && widget.mediaItems!.isNotEmpty)
                  CarouselSlider(mediaItems: widget.mediaItems!)
                else
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset('assets/images/beach.jpg'),
                  ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _reactionIconWithCount(),
                    _iconWithText(iconAssetPath: 'assets/images/chat3.png', text: '58', isCommentButton: true),
                    _iconWithText(iconAssetPath: 'assets/images/hand3.png', text: '9'),
                    _iconWithText(iconAssetPath: 'assets/images/person3.png', text: '23', onTap: () {
                      Share.share(
                        '''
Check out this beautiful post on Soulee! 🌸

"The riverine country of Bangladesh is one of the most densely populated countries in the world."

#Nature #Beautiful #Forest
''',
                        subject: 'Soulee Post',
                      );
                    }),
                  ],
                ),
                if (showCommentInput)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _commentController,
                            decoration: InputDecoration(
                              hintText: 'Write a comment...',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: BorderSide(color: Colors.grey.shade300),
                              ),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.send),
                          onPressed: () {
                            if (_commentController.text.isNotEmpty) {
                              _commentController.clear();
                              setState(() => showCommentInput = false);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (showReactionBar) _buildReactionsBar(),
      ],
    );
  }

  Widget _iconWithText({IconData? icon, String? iconAssetPath, String? text, bool isCommentButton = false, VoidCallback? onTap}) {
    return Flexible(
      child: GestureDetector(
        onTap: isCommentButton
            ? () => setState(() => showCommentInput = !showCommentInput)
            : onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (iconAssetPath != null)
              Image.asset(iconAssetPath, width: 60, height: 60, fit: BoxFit.contain)
            else if (icon != null)
              Icon(icon, color: Colors.grey.shade700, size: 40),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                text ?? '',
                style: TextStyle(color: Colors.grey.shade700),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
