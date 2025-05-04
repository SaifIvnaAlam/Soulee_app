// Your imports stay the same
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:soulee/Home%20Page/voiceover_page.dart';
import '../Trending Page/activity_page.dart';
import '../Chat Page/chat_page.dart';
import '../Knot Page/group_page.dart';
import '../Profile/menu_page.dart';
import '../Profile/notification_page.dart';
import '../models/media_model.dart';
import '../components/carousel_slider.dart';
import 'create_post_page.dart';
import 'reels_page.dart';
import 'home_page2.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late PageController _pageController;
  bool _fabExpanded = false;
  final bool _hasNotification = true;
  final bool _hasMessage = true;

  void toggleFab() {
    setState(() {
      _fabExpanded = !_fabExpanded;
    });
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 7, vsync: this);
    _pageController = PageController();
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
                _tabIcon('assets/images/chat.png', showNotification: _hasMessage),
                _tabIcon('assets/images/notification.png', showNotification: _hasNotification),
                _tabIcon('assets/images/menu.png'),
              ],
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            children: [
              TabBarView(
                controller: _tabController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  const MainFeed(),
                  const ReelsPage(),
                  const ActivityPage(),
                  const GroupPage(),
                  const ChatPage(),
                  const NotificationPage(),
                  const MenuPage(),
                ],
              ),
              const HomePage2(),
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
                  _fabOption("Voice", Icons.mic, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const VoiceOverPage()));
                  }),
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

  Widget _tabIcon(String assetPath, {bool showNotification = false}) {
    return Tab(
      icon: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 2.0),
              child: SizedBox(
                height: 28,
                width: 28,
                child: Image.asset(assetPath, fit: BoxFit.contain),
              ),
            ),
          ),
          if (showNotification)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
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

class MainFeed extends StatefulWidget {
  const MainFeed({super.key});

  @override
  State<MainFeed> createState() => _MainFeedState();
}

class _MainFeedState extends State<MainFeed> {
  final List<Map<String, dynamic>> _posts = [];

  @override
  void initState() {
    super.initState();
    // Add sample posts
    _posts.addAll([
      {
        'text': 'Enjoying a beautiful day!',
        'media': [
          const MediaModel(url: 'https://picsum.photos/800/800', mediaType: MediaType.image, aspectRatioValue: 1.0),
          const MediaModel(url: 'https://picsum.photos/1200/800', mediaType: MediaType.image, aspectRatioValue: 1.5),
          const MediaModel(url: 'https://picsum.photos/800/800', mediaType: MediaType.image, aspectRatioValue: 1.0),
          const MediaModel(url: 'https://picsum.photos/1200/800', mediaType: MediaType.image, aspectRatioValue: 1.5),
        ],
        'tags': ['Nature', 'Beautiful', 'Forest'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
        'user': {'name': 'John Doe', 'username': '@johndoe'},
      },
      {
        'text': 'Enjoying a beautiful day!',
        'media': [
          const MediaModel(url: 'https://picsum.photos/1200/800', mediaType: MediaType.image, aspectRatioValue: 1.5),
        ],
        'tags': ['Nature', 'Beautiful', 'Forest'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
        'user': {'name': 'Haylee Pena', 'username': '@hayleepena'},
      },
      {
        'text': 'Enjoying a beautiful day!',
        'media': [
          const MediaModel(url: 'https://picsum.photos/800/800', mediaType: MediaType.image, aspectRatioValue: 1.0)
        ],
        'tags': ['Nature', 'Beautiful', 'Forest'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
        'user': {'name': 'Gracie Fields', 'username': '@graciefields'},
      },
      {
        'text': 'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using Content here, content here, making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for lorem ipsum will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like).',
        'tags': ['Writing', 'Text', 'Aesthetic'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
        'user': {'name': 'Josie Herrera', 'username': '@josieherrera'},
      },
      {
        'text': 'Check out this amazing video!',
        'media': [
          const MediaModel(
            url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
            mediaType: MediaType.video,
            aspectRatioValue: 0.5625,
            thumbnailUrl: 'https://picsum.photos/1200/800',
          ),
          const MediaModel(
            url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
            mediaType: MediaType.video,
            aspectRatioValue: 0.5625,
            thumbnailUrl: 'https://picsum.photos/1200/800',
          ),
          const MediaModel(
            url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
            mediaType: MediaType.video,
            aspectRatioValue: 0.5625,
            thumbnailUrl: 'https://picsum.photos/1200/800',
          ),
        ],
        'tags': ['Content', 'Video', 'Creative'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 4)),
        'user': {'name': 'Jane Smith', 'username': '@janesmith'},
      },
      {
        'text': 'Check out this amazing video!',
        'media': [
          const MediaModel(
            url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
            mediaType: MediaType.video,
            aspectRatioValue: 0.5625,
            thumbnailUrl: 'https://picsum.photos/1200/800',
          ),
        ],
        'tags': ['Content', 'Video', 'Creative'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 4)),
        'user': {'name': 'Jane Smith', 'username': '@janesmith'},
      },
      {
        'text': 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which dont look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isnt anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet. It uses a dictionary of over 200 Latin words, combined with a handful of model sentence structures, to generate Lorem Ipsum which looks reasonable. The generated Lorem Ipsum is therefore always free from repetition, injected humour, or non-characteristic words etc.',
        'tags': ['Friend', 'Area', 'essay'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 4)),
        'user': {'name': 'Liliana Dodson', 'username': '@lilianadodsaon'},
      },
      {
        'text': 'Check out this amazing video!',
        'media': [
          const MediaModel(
            url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
            mediaType: MediaType.video,
            aspectRatioValue: 0.5625,
            thumbnailUrl: 'https://picsum.photos/1200/800',
          ),
        ],
        'tags': ['Content', 'Video', 'Creative'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 4)),
        'user': {'name': 'Yamileth Booker', 'username': '@yamilethbooker'},
      },
    ]);
  }

  void _addNewPost(Map<String, dynamic> post) {
    setState(() {
      _posts.insert(0, post);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _posts.length,
      itemBuilder: (context, index) => PostCard(
        text: _posts[index]['text'],
        mediaItems: _posts[index]['media'],
        tags: List<String>.from(_posts[index]['tags']),
        timestamp: _posts[index]['timestamp'],
        user: _posts[index]['user'],
      ),
    );
  }
}

class PostCard extends StatefulWidget {
  final List<MediaModel>? mediaItems;
  final String? text;
  final List<String>? tags;
  final DateTime? timestamp;
  final Map<String, dynamic>? user;

  const PostCard({
    super.key,
    this.mediaItems,
    this.text,
    this.tags,
    this.timestamp,
    this.user,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  String? selectedReaction;
  int reactionCount = 1385;
  bool showCommentInput = false;
  bool showReactionBar = false;
  final TextEditingController _commentController = TextEditingController();

  String get timeAgo {
    if (widget.timestamp == null) return '';
    final difference = DateTime.now().difference(widget.timestamp!);
    if (difference.inDays > 0) return '${difference.inDays}d';
    if (difference.inHours > 0) return '${difference.inHours}h';
    if (difference.inMinutes > 0) return '${difference.inMinutes}m';
    return 'now';
  }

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
                  title: Row(
                    children: [
                      Text(
                        widget.user?['name'] ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        widget.user?['username'] ?? '',
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                    ],
                  ),
                  subtitle: Text(timeAgo, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                  trailing: const Icon(Icons.more_vert),
                ),
                const SizedBox(height: 8),
                if (widget.text != null)
                  Text(
                    widget.text!,
                    style: const TextStyle(fontSize: 14),
                  ),
                const SizedBox(height: 8),
                if (widget.tags != null && widget.tags!.isNotEmpty)
                  Wrap(
                    spacing: 6,
                    children: widget.tags!
                        .map((tag) => Chip(
                      label: Text(tag, style: const TextStyle(color: Colors.white)),
                      backgroundColor: Colors.red,
                    ))
                        .toList(),
                  ),
                const SizedBox(height: 10),
                if (widget.mediaItems != null && widget.mediaItems!.isNotEmpty)
                  CarouselSlider(mediaItems: widget.mediaItems!),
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
