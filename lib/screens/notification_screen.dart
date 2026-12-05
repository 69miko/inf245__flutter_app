import 'package:material_ui/material_ui.dart';
import '../constants.dart';
import '../models/notification.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  final List<AppNotification> notifications = const [
    AppNotification(
  name: 'Alex Morgan',
  message: 'appreciated your recent post.',
  time: '2 minutes ago',
image: 'assets/avatars/steve_rogers.jpeg',
),
    AppNotification(
      name: 'Samantha Lee',
      message: 'mentioned you in a comment.',
      time: '15 minutes ago',
      image: 'assets/avatars/tony_avatar.jpg',
    ),
    AppNotification(
      name: 'Daniel Cruz',
      message: 'started following your profile.',
      time: '1 hour ago',
      image: 'assets/avatars/thor_avatar.jpg',
    ),
    AppNotification(
      name: 'Jessica Tan',
      message: 'replied to your post.',
      time: '3 hours ago',
    ),
    AppNotification(
      name: 'Michael Reyes',
      message: 'appreciated your photo.',
      time: '5 hours ago',
    ),
    AppNotification(
      name: 'Olivia Smith',
      message: 'mentioned you in a post.',
      time: 'Yesterday',
    ),
    AppNotification(
      name: 'Ryan Garcia',
      message: 'started following your profile.',
      time: 'Yesterday',
    ),
    AppNotification(
      name: 'Emily Wilson',
      message: 'appreciated your comment.',
      time: 'Yesterday',
    ),
    AppNotification(
      name: 'Joshua Lim',
      message: 'replied to your comment.',
      time: '2 days ago',
    ),
    AppNotification(
      name: 'Sophia Chen',
      message: 'mentioned you in a discussion.',
      time: '2 days ago',
    ),
    AppNotification(
      name: 'Noah Santos',
      message: 'appreciated your post.',
      time: '3 days ago',
    ),
    AppNotification(
      name: 'Isabella Garcia',
      message: 'started following your profile.',
      time: '3 days ago',
    ),
    AppNotification(
      name: 'Ethan Miller',
      message: 'replied to your post.',
      time: '4 days ago',
    ),
    AppNotification(
      name: 'Mia Anderson',
      message: 'appreciated your photo.',
      time: '4 days ago',
    ),
    AppNotification(
      name: 'Lucas Brown',
      message: 'mentioned you in a comment.',
      time: '5 days ago',
    ),
    AppNotification(
      name: 'Ava Martinez',
      message: 'started following your profile.',
      time: '5 days ago',
    ),
    AppNotification(
      name: 'Gabriel Torres',
      message: 'appreciated your post.',
      time: '6 days ago',
    ),
    AppNotification(
      name: 'Chloe Rivera',
      message: 'replied to your comment.',
      time: '1 week ago',
    ),
    AppNotification(
      name: 'Liam Johnson',
      message: 'mentioned you in a post.',
      time: '1 week ago',
    ),
    AppNotification(
      name: 'Grace Kim',
      message: 'appreciated your recent photo.',
      time: '1 week ago',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fbBackground,
      appBar: AppBar(
        backgroundColor: fbWhite,
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: fbPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return CustomInfo(
            notification: notifications[index],
          );
        },
      ),
    );
  }
}