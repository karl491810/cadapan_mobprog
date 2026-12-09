import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _followers = 248;
  static const _followingCount = 128;
  static const _photos = [
    (source: profileCover, label: 'FORMBOUND cover'),
    (source: profilePostPhoto, label: 'FORMBOUND shirts'),
    (source: profilePhoto, label: 'Cat profile photo'),
  ];
  bool _following = false;
  int _postLikes = 12;

  @override
  Widget build(BuildContext context) {
    const tabs = TabBar(
      tabs: [
        Tab(text: 'Posts'),
        Tab(text: 'About'),
        Tab(text: 'Photos'),
      ],
    );
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          SliverToBoxAdapter(child: _buildHeader(context)),
          const SliverAppBar(
            automaticallyImplyLeading: false,
            pinned: true,
            toolbarHeight: 0,
            bottom: tabs,
          ),
        ],
        body: TabBarView(
          children: [_buildPosts(), _buildAbout(), _buildPhotos()],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return ColoredBox(
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 75),
                child: AspectRatio(
                  aspectRatio: 851 / 315,
                  child: Image.asset(
                    profileCover,
                    fit: BoxFit.contain,
                    semanticLabel: 'FORMBOUND Original Series cover',
                  ),
                ),
              ),
              const Positioned(
                left: 16,
                bottom: 0,
                child: CircleAvatar(
                  radius: 45,
                  backgroundColor: AppColors.white,
                  child: CircleAvatar(
                    radius: 41,
                    backgroundImage: AssetImage(profilePhoto),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profileName,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_followers + (_following ? 1 : 0)} followers  ·  $_followingCount following',
                  style: const TextStyle(color: AppColors.grey),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    CustomButton(
                      label: _following ? 'Following' : 'Follow',
                      icon: _following
                          ? Icons.check
                          : Icons.person_add_outlined,
                      filled: true,
                      onPressed: () => setState(() => _following = !_following),
                    ),
                    CustomButton(
                      label: 'Message',
                      icon: Icons.chat_bubble_outline,
                      onPressed: () => ScaffoldMessenger.of(context)
                          .showSnackBar(
                            const SnackBar(
                              content: Text('Messaging is a local demo.'),
                            ),
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPosts() {
    return ListView(
      key: const PageStorageKey('profile-posts'),
      children: [
        PostCard(
          authorName: profileName,
          avatarSource: profilePhoto,
          date: 'December 9',
          text:
              'A look at the front and back of the FORMBOUND Original '
              'Series 001 shirts.',
          imageAsset: profilePostPhoto,
          likes: _postLikes,
          comments: 3,
          shares: 1,
          onLike: () => setState(() => _postLikes++),
        ),
      ],
    );
  }

  Widget _buildAbout() {
    return ListView(
      key: const PageStorageKey('profile-about'),
      children: const [
        CustomInfo(
          name: 'About me',
          description:
              'I’m Karl Michael Cadapan. I’m learning how to build '
              'mobile apps with Flutter.',
          icon: Icons.person_outline,
        ),
        Divider(height: 1, indent: 64),
        CustomInfo(
          name: 'Coursework',
          description: 'Mobile Programming and app interface design',
          icon: Icons.school_outlined,
        ),
        Divider(height: 1, indent: 64),
        CustomInfo(
          name: 'FORMBOUND',
          description: 'Working on Original Series 001, my debut collection.',
          icon: Icons.checkroom_outlined,
        ),
      ],
    );
  }

  Widget _buildPhotos() {
    return GridView.builder(
      key: const PageStorageKey('profile-photos'),
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemCount: _photos.length,
      itemBuilder: (context, index) => ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: AppPhoto(
          source: _photos[index].source,
          semanticLabel: _photos[index].label,
          fallback: const ColoredBox(
            color: AppColors.lightGrey,
            child: Icon(Icons.image_not_supported_outlined),
          ),
        ),
      ),
    );
  }
}
