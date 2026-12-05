import 'package:material_ui/material_ui.dart';
import '../constants.dart';
import '../models/notification.dart';

class CustomInfo extends StatelessWidget {
  final AppNotification notification;

  const CustomInfo({
    super.key,
    required this.notification,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 6,
      ),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: notification.isRead
            ? fbWhite
            : fbSecondary,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
CircleAvatar(
  radius: 23,
  backgroundColor: fbPrimary.withValues(alpha: 0.15),
  backgroundImage: notification.image != null
      ? AssetImage(notification.image!)
      : null,
  child: notification.image == null
      ? const Icon(
          Icons.person_outline,
          color: fbPrimary,
        )
      : null,
),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: fbText,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  notification.message,
                  style: const TextStyle(
                    fontSize: 13,
                    color: fbLightText,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  notification.time,
                  style: const TextStyle(
                    fontSize: 11,
                    color: fbPrimary,
                  ),
                ),
              ],
            ),
          ),

          if (!notification.isRead)
            const CircleAvatar(
              radius: 4,
              backgroundColor: fbPrimary,
            ),
        ],
      ),
    );
  }
}