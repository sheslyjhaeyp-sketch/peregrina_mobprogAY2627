import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../models/notification_item.dart';
import '../widgets/custom_text.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Stateful because tapping a notification marks it as read.
  final List<NotificationItem> _items = buildSampleNotifications();

  int get _unreadCount => _items.where((n) => !n.isRead).length;

  void _markAllAsRead() {
    setState(() {
      for (final n in _items) {
        n.isRead = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: Column(
        children: [
          _header(),
          const Divider(height: 1),
          Expanded(
            // ListView.builder only builds the rows that are on screen,
            // so 20 (or 2,000) notifications cost the same to scroll.
            child: ListView.separated(
              itemCount: _items.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final n = _items[index];
                return notif.Notification(
                  name: n.name,
                  post: n.post,
                  description: n.description,
                  time: n.time,
                  type: n.type,
                  avatarPath: n.avatarPath,
                  isRead: n.isRead,
                  onTap: () => setState(() => n.isRead = true),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(12),
        vertical: ScreenUtil().setHeight(6),
      ),
      child: Row(
        children: [
          CustomText(
            text: _unreadCount == 0 ? 'All caught up' : '$_unreadCount new',
            fontSize: ScreenUtil().setSp(13),
            color: APP_DARK_PRIMARY,
            fontWeight: FontWeight.bold,
          ),
          const Spacer(),
          TextButton(
            onPressed: _unreadCount == 0 ? null : _markAllAsRead,
            child: CustomText(
              text: 'Mark all as read',
              fontSize: ScreenUtil().setSp(12),
              color: _unreadCount == 0 ? Colors.grey : APP_PRIMARY,
            ),
          ),
        ],
      ),
    );
  }
}
