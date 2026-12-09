import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/post_card.dart';

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    required this.shares,
    this.imageAsset,
    this.avatarSource,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final int comments;
  final int shares;
  final String? imageAsset;
  final String? avatarSource;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: profileName,
      avatarSource: profilePhoto,
      date: 'November 23',
      text: 'Enjoying my day! Keep learning and improving.',
      likes: 100,
      comments: 42,
      shares: 5,
    ),
    Post(
      authorName: 'Jacho Aberin',
      date: 'November 23',
      text: 'Another productive day at school!',
      likes: 200,
      comments: 27,
      shares: 8,
      imageAsset: schoolPhoto,
      avatarSource: schoolPhoto,
    ),
    Post(
      authorName: 'Mika Reyes',
      date: 'November 22',
      text: 'I left our study group notes in the shared class folder.',
      likes: 38,
      comments: 6,
      shares: 4,
    ),
    Post(
      authorName: 'Luis Santos',
      date: 'November 21',
      text: 'Tried ListView.builder today. Adding a new post is down to one list entry.',
      likes: 27,
      comments: 9,
      shares: 2,
    ),
    Post(
      authorName: 'Hannah Cruz',
      avatarSource: networkSchoolPhoto,
      date: 'November 20',
      text: 'The courtyard is quiet right after the morning rush.',
      likes: 63,
      comments: 4,
      shares: 1,
    ),
    Post(
      authorName: 'Noah Dizon',
      date: 'November 19',
      text: 'Testing a green palette for the design club mockup.',
      likes: 46,
      comments: 11,
      shares: 3,
    ),
    Post(
      authorName: 'Alyssa Flores',
      date: 'November 18',
      text: 'My lab checklist starts with testing every screen at phone width.',
      likes: 52,
      comments: 7,
      shares: 6,
    ),
    Post(
      authorName: 'Paolo Garcia',
      date: 'November 17',
      text: 'The Wi-Fi near the second-floor library desks is working again.',
      likes: 19,
      comments: 3,
      shares: 0,
    ),
    Post(
      authorName: 'Sofia Lim',
      date: 'November 16',
      text: 'Our mobile programming review group is meeting in 412MB.',
      likes: 34,
      comments: 8,
      shares: 2,
    ),
    Post(
      authorName: 'Lea Torres',
      date: 'November 15',
      text: 'Thanks to everyone who came to our first campus meetup.',
      likes: 71,
      comments: 12,
      shares: 7,
    ),
  ];

  void _likePost(Post post) {
    setState(() => post.likes++);
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      key: const PageStorageKey('newsfeed'),
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return PostCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          comments: post.comments,
          shares: post.shares,
          imageAsset: post.imageAsset,
          avatarSource: post.avatarSource,
          onLike: () => _likePost(post),
        );
      },
    );
  }
}
