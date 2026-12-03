import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

typedef _Tab = ({String label, String title, IconData icon, Widget screen});

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<_Tab> _tabs = [
    (
      label: 'Home',
      title: appName,
      icon: Icons.home_rounded,
      screen: NewsFeedScreen(),
    ),
    (
      label: 'Notifications',
      title: 'Notifications',
      icon: Icons.notifications_outlined,
      screen: NotificationScreen(),
    ),
    (
      label: 'People',
      title: 'People',
      icon: Icons.people_outline,
      screen: _PeopleScreen(),
    ),
    (
      label: 'Profile',
      title: 'Profile',
      icon: Icons.person_outline,
      screen: _ProfileScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _tabs[_selectedIndex].title,
          style: TextStyle(
            color: AppColors.facebookBlue,
            fontSize: 25.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [for (final tab in _tabs) tab.screen],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.facebookBlue,
        unselectedItemColor: AppColors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 11,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: [
          for (final tab in _tabs)
            BottomNavigationBarItem(icon: Icon(tab.icon), label: tab.label),
        ],
      ),
    );
  }
}

class _PeopleScreen extends StatelessWidget {
  const _PeopleScreen();

  static const _people = [
    ('Jacho Aberin', 'JA', 'Classmate'),
    ('Mika Reyes', 'MR', 'Library study group'),
    ('Luis Santos', 'LS', 'Mobile Programming'),
    ('Hannah Cruz', 'HC', 'Campus photography'),
    ('Noah Dizon', 'ND', 'Design club'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _people.length,
      separatorBuilder: (context, index) =>
          const Divider(indent: 72, height: 1),
      itemBuilder: (context, index) {
        final (name, initials, connection) = _people[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: AppColors.lightGrey,
            foregroundColor: AppColors.facebookBlue,
            child: Text(initials),
          ),
          title: Text(name),
          subtitle: Text(connection),
        );
      },
    );
  }
}

class _ProfileScreen extends StatelessWidget {
  const _ProfileScreen();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: CircleAvatar(
            radius: 32,
            backgroundColor: AppColors.lightGrey,
            foregroundColor: AppColors.facebookBlue,
            child: Text('KC', style: TextStyle(fontSize: 23)),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          profileName,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(color: AppColors.black, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          'Mobile Programming',
          style: TextStyle(color: AppColors.grey),
        ),
      ],
    );
  }
}
