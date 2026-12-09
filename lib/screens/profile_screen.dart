import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _following = false;

  @override
  Widget build(BuildContext context) {
    const tabs = TabBar(
      tabs: [Tab(text: 'Posts'), Tab(text: 'About'), Tab(text: 'Photos')],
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
        body: const TabBarView(
          children: [
            Center(child: Text('Profile posts')),
            Center(child: Text('About section')),
            Center(child: Text('Photos section')),
          ],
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
                padding: const EdgeInsets.only(bottom: 37),
                child: Image.asset(
                  'assets/images/campus_cover.jpg',
                  width: double.infinity,
                  height: 154,
                  fit: BoxFit.cover,
                  semanticLabel: 'Campus walkway',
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
                    backgroundImage: AssetImage('assets/images/student_avatar.jpg'),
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
                  'Profile Name',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_following ? 1 : 0} followers  ·  0 following',
                  style: const TextStyle(color: AppColors.grey),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    CustomButton(
                      label: _following ? 'Following' : 'Follow',
                      icon: _following ? Icons.check : Icons.person_add_outlined,
                      filled: true,
                      onPressed: () => setState(() => _following = !_following),
                    ),
                    CustomButton(
                      label: 'Message',
                      icon: Icons.chat_bubble_outline,
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Messaging is a local demo.')),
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
}
