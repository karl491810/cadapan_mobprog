import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/custom_info.dart';

typedef _NotificationEntry = ({
  String name,
  String post,
  String description,
  String? image,
});

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<_NotificationEntry> _notifications = [
    (
      name: 'Jacho Aberin',
      image: schoolPhoto,
      post: 'Another productive day at school!',
      description: 'Shared a photo from campus.',
    ),
    (
      name: 'Mika Reyes',
      image: null,
      post: 'Study group notes',
      description: 'Added the notes from the library session.',
    ),
    (
      name: 'Luis Santos',
      image: networkSchoolPhoto,
      post: 'ListView practice',
      description: 'Shared a tip about building rows on demand.',
    ),
    (
      name: 'Hannah Cruz',
      image: null,
      post: 'Around campus',
      description: 'Shared a photo from the courtyard.',
    ),
    (
      name: 'Noah Dizon',
      image: null,
      post: 'Theme swatches',
      description: 'Posted a new set of colors for the design club.',
    ),
    (
      name: 'Alyssa Flores',
      image: null,
      post: 'Lab checklist',
      description: 'Shared a checklist for the next lab.',
    ),
    (
      name: 'Paolo Garcia',
      image: null,
      post: 'Wi-Fi in the library',
      description: 'Shared an update from the second floor.',
    ),
    (
      name: 'Sofia Lim',
      image: null,
      post: 'Lab room reminder',
      description: 'Posted the room number for the review.',
    ),
    (
      name: 'Diego Morales',
      image: null,
      post: 'Welcome, new members',
      description: 'Shared a message for the coding club.',
    ),
    (
      name: 'Bea Ramos',
      image: null,
      post: 'Photo walk',
      description: 'Posted the route for the campus photo walk.',
    ),
    (
      name: 'Enzo Tan',
      image: null,
      post: 'Debugging notes',
      description: 'Shared a fix for a Flutter layout error.',
    ),
    (
      name: 'Lara Aquino',
      image: null,
      post: 'Group presentation',
      description: 'Shared the order for the practice presentations.',
    ),
    (
      name: 'Sam Rivera',
      image: null,
      post: 'Shared slides',
      description: 'Added the slides to the class folder.',
    ),
    (
      name: 'Iris Salazar',
      image: null,
      post: 'Icon practice',
      description: 'Shared examples of labeled navigation icons.',
    ),
    (
      name: 'Nico Mendoza',
      image: null,
      post: 'Coffee after class',
      description: 'Posted a meetup plan for Friday.',
    ),
    (
      name: 'Janelle Ong',
      image: null,
      post: 'Asset check',
      description: 'Shared a tip for checking image paths.',
    ),
    (
      name: 'Theo Villanueva',
      image: null,
      post: 'Dart records',
      description: 'Posted an example from the study session.',
    ),
    (
      name: 'Gwen Bautista',
      image: null,
      post: 'Reading list',
      description: 'Shared resources on accessible text sizes.',
    ),
    (
      name: 'Marco Yu',
      image: null,
      post: 'Weekend study group',
      description: 'Suggested a time for the next session.',
    ),
    (
      name: 'Lea Torres',
      image: null,
      post: 'First campus meetup',
      description: 'Shared a recap from the opening week.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.white,
      child: ListView.separated(
        key: const PageStorageKey('notifications'),
        itemCount: _notifications.length,
        separatorBuilder: (context, index) =>
            const Divider(height: 1, indent: 72, endIndent: 16),
        itemBuilder: (context, index) {
          final entry = _notifications[index];
          return CustomInfo(
            name: entry.name,
            post: entry.post,
            description: entry.description,
            imageSource: entry.image,
          );
        },
      ),
    );
  }
}
