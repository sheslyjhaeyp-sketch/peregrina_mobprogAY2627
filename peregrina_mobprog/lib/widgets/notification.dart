import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../models/notification_item.dart';
import 'custom_text.dart';
import 'user_avatar.dart';

/// One row in the Notification screen.
/// Named `Notification` like the lab sample. Flutter also has a class called
/// Notification, so screens import this file with a prefix (`as notif`).
class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.time = '',
    this.type = NotificationType.like,
    this.avatarPath,
    this.isRead = true,
    this.onTap,
  });

  final String name;
  final String post;
  final String description;
  final String time;
  final NotificationType type;
  final String? avatarPath;
  final bool isRead;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        // Unread notifications get a light tint so they stand out.
        color: isRead
            ? Colors.white
            : APP_LIGHT_PRIMARY.withValues(alpha: 0.25),
        padding: EdgeInsets.all(ScreenUtil().setSp(12)),
        child: Row(
          children: [
            _avatarWithBadge(),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(15),
                    color: APP_DARK_PRIMARY,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black87,
                  ),
                  CustomText(
                    text: 'Post: $post',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black54,
                    fontStyle: FontStyle.italic,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(2)),
                  CustomText(
                    text: time,
                    fontSize: ScreenUtil().setSp(11),
                    color: isRead ? Colors.grey : APP_PRIMARY,
                    fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                  ),
                ],
              ),
            ),
            if (!isRead)
              Container(
                width: ScreenUtil().setSp(10),
                height: ScreenUtil().setSp(10),
                margin: EdgeInsets.only(right: ScreenUtil().setWidth(6)),
                decoration: const BoxDecoration(
                  color: APP_ACCENT,
                  shape: BoxShape.circle,
                ),
              ),
            const Icon(Icons.more_horiz, color: Colors.black54),
          ],
        ),
      ),
    );
  }

  /// Profile photo with a small icon in the corner showing the type
  /// (like, comment, share...).
  Widget _avatarWithBadge() {
    final badge = ScreenUtil().setSp(20);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        UserAvatar(name: name, imagePath: avatarPath, size: 50),
        Positioned(
          right: -2,
          bottom: -2,
          child: Container(
            width: badge,
            height: badge,
            decoration: BoxDecoration(
              color: type.color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Icon(type.icon, color: Colors.white, size: badge * 0.55),
          ),
        ),
      ],
    );
  }
}
