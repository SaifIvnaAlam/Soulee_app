import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';

final List<Post> dummyPosts = [
  Post(
    postedBy: PostedBy(id: 'u1', name: 'Alice Blue', imageUrl: 'https://example.com/img1.jpg'),
    postedAt: '2025-05-18T09:00:00Z',
    caption: 'Lovely day in the garden 🌷',
    images: ['https://example.com/flower1.jpg'],
    flowers: ['🌸', '🌼'],
    comments: [
      Comment(
        commentedBy: 'u2',
        comment: 'So beautiful!',
        commentedAt: '2025-05-18T09:30:00Z',
        replies: 'Thanks!',
        flowers: '🌼',
      ),
    ],
    id: 'as',
  ),
  Post(
    id: "12",
    postedBy: PostedBy(id: 'u2', name: 'Ben Green', imageUrl: 'https://example.com/img2.jpg'),
    postedAt: '2025-05-17T15:00:00Z',
    caption: 'Sunset hiking 🌄',
    images: ['https://example.com/sunset.jpg'],
    flowers: ['🌻'],
    comments: [
      Comment(
        commentedBy: 'u1',
        comment: 'Incredible view!',
        commentedAt: '2025-05-17T15:10:00Z',
        replies: 'Yeah, nature rocks!',
        flowers: '🌺',
      ),
    ],
  ),
  Post(
    id: "12",
    postedBy: PostedBy(id: 'u3', name: 'Clara Red', imageUrl: 'https://example.com/img3.jpg'),
    postedAt: '2025-05-16T12:00:00Z',
    caption: 'Calm rainy afternoon ☔',
    images: [],
    flowers: ['💧'],
    comments: [],
  ),
  Post(
    id: "1212",
    postedBy: PostedBy(id: 'u4', name: 'Derek White', imageUrl: 'https://example.com/img4.jpg'),
    postedAt: '2025-05-15T08:00:00Z',
    caption: 'Coffee and morning light ☕🌞',
    images: ['https://example.com/coffee.jpg'],
    flowers: ['🌹'],
    comments: [
      Comment(
        commentedBy: 'u2',
        comment: 'I need this vibe daily.',
        commentedAt: '2025-05-15T08:15:00Z',
        replies: 'Same!',
        flowers: '🌻',
      ),
    ],
  ),
  Post(
    id: "121232",
    postedBy: PostedBy(id: 'u5', name: 'Eva Black', imageUrl: 'https://example.com/img5.jpg'),
    postedAt: '2025-05-14T18:00:00Z',
    caption: 'Night sky & stars 🌌',
    images: ['https://example.com/stars.jpg'],
    flowers: ['🌟'],
    comments: [
      Comment(
        commentedBy: 'u3',
        comment: 'Galactic!',
        commentedAt: '2025-05-14T18:30:00Z',
        replies: 'Right?',
        flowers: '✨',
      ),
    ],
  ),
];

Future<void> uploadDummyPosts() async {
  final firestore = FirebaseFirestore.instance;
  final postsCollection = firestore.collection('posts');

  WriteBatch batch = firestore.batch();

  for (var post in dummyPosts) {
    final doc = postsCollection.doc();
    batch.set(doc, post.toJson());
  }

  await batch.commit();
  print('✅ Dummy posts uploaded to Firestore');
}
