import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/notification.dart' as notif;

typedef _NotificationEntry = ({String name, String post, String description});

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<_NotificationEntry> _notifications = [
    (
      name: 'Jacho Aberin',
      post: 'Another productive day at school!',
      description: 'Shared a photo from campus.',
    ),
    (
      name: 'Mika Reyes',
      post: 'Study group notes',
      description: 'Added the notes from the library session.',
    ),
    (
      name: 'Luis Santos',
      post: 'ListView practice',
      description: 'Shared a tip about building rows on demand.',
    ),
    (
      name: 'Hannah Cruz',
      post: 'Around campus',
      description: 'Shared a photo from the courtyard.',
    ),
    (
      name: 'Noah Dizon',
      post: 'Theme swatches',
      description: 'Posted a new set of colors for the design club.',
    ),
    (
      name: 'Alyssa Flores',
      post: 'Lab checklist',
      description: 'Shared a checklist for the next lab.',
    ),
    (
      name: 'Paolo Garcia',
      post: 'Wi-Fi in the library',
      description: 'Shared an update from the second floor.',
    ),
    (
      name: 'Sofia Lim',
      post: 'Lab room reminder',
      description: 'Posted the room number for the review.',
    ),
    (
      name: 'Diego Morales',
      post: 'Welcome, new members',
      description: 'Shared a message for the coding club.',
    ),
    (
      name: 'Bea Ramos',
      post: 'Photo walk',
      description: 'Posted the route for the campus photo walk.',
    ),
    (
      name: 'Enzo Tan',
      post: 'Debugging notes',
      description: 'Shared a fix for a Flutter layout error.',
    ),
    (
      name: 'Lara Aquino',
      post: 'Group presentation',
      description: 'Shared the order for the practice presentations.',
    ),
    (
      name: 'Sam Rivera',
      post: 'Shared slides',
      description: 'Added the slides to the class folder.',
    ),
    (
      name: 'Iris Salazar',
      post: 'Icon practice',
      description: 'Shared examples of labeled navigation icons.',
    ),
    (
      name: 'Nico Mendoza',
      post: 'Coffee after class',
      description: 'Posted a meetup plan for Friday.',
    ),
    (
      name: 'Janelle Ong',
      post: 'Asset check',
      description: 'Shared a tip for checking image paths.',
    ),
    (
      name: 'Theo Villanueva',
      post: 'Dart records',
      description: 'Posted an example from the study session.',
    ),
    (
      name: 'Gwen Bautista',
      post: 'Reading list',
      description: 'Shared resources on accessible text sizes.',
    ),
    (
      name: 'Marco Yu',
      post: 'Weekend study group',
      description: 'Suggested a time for the next session.',
    ),
    (
      name: 'Lea Torres',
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
          return notif.Notification(
            name: entry.name,
            post: entry.post,
            description: entry.description,
          );
        },
      ),
    );
  }
}
