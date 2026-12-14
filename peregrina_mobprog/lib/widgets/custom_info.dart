import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../models/notification_item.dart';
import 'custom_text.dart';
import 'user_avatar.dart';

/// Lab 3A: renamed from `Notification` (notification.dart).
///
/// One reusable "info row": a picture on the left and three lines of text
/// (name / post / description). It is used in two places:
///  - the Notification screen (with a type badge, time and unread state);
///    tapping one opens the post in DetailScreen (Lab 4A)
///  - the Profile screen's About tab (with an icon instead of a photo)
///
/// The old name clashed with Flutter's own `Notification` class and needed
/// `import ... as notif`; `CustomInformation` doesn't, so the prefix is gone.
class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
    this.time = '',
    this.type,
    this.isRead = true,
    this.onTap,
  });

  final String name;
  final String post;
  final String description;

  /// Lab 4A Enhancement 2: the picture is an image (asset path or network
  /// URL). Empty or broken -> a person icon.
  final String? imageUrl;

  /// Shown instead of a photo when set (used by the About tab).
  final Widget? icon;

  final String time; // empty = not shown
  final NotificationType? type; // null = no badge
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
            _leading(),
            SizedBox(width: ScreenUtil().setWidth(12)),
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
                  if (post.isNotEmpty)
                    CustomText(
                      text: post,
                      fontSize: ScreenUtil().setSp(13),
                      color: Colors.black87,
                    ),
                  if (description.isNotEmpty)
                    CustomText(
                      text: description,
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.black54,
                      fontStyle: FontStyle.italic,
                    ),
                  if (time.isNotEmpty) ...[
                    SizedBox(height: ScreenUtil().setHeight(2)),
                    CustomText(
                      text: time,
                      fontSize: ScreenUtil().setSp(11),
                      color: isRead ? Colors.grey : APP_PRIMARY,
                      fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                    ),
                  ],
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
            if (type != null)
              const Icon(Icons.more_horiz, color: Colors.black54),
          ],
        ),
      ),
    );
  }

  Widget _leading() {
    final size = ScreenUtil().setSp(50);
    if (icon != null) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: APP_LIGHT_PRIMARY.withValues(alpha: 0.35),
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: IconTheme(
          data: IconThemeData(color: APP_PRIMARY, size: size * 0.5),
          child: icon!,
        ),
      );
    }

    final avatar = UserAvatar(
      name: name,
      imageUrl: imageUrl,
      size: 50,
      fallbackIcon: Icons.person,
    );
    if (type == null) return avatar;

    // Small badge in the corner showing what happened (like, comment...).
    final badge = ScreenUtil().setSp(20);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        avatar,
        Positioned(
          right: -2,
          bottom: -2,
          child: Container(
            width: badge,
            height: badge,
            decoration: BoxDecoration(
              color: type!.color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Icon(type!.icon, color: Colors.white, size: badge * 0.55),
          ),
        ),
      ],
    );
  }
}
