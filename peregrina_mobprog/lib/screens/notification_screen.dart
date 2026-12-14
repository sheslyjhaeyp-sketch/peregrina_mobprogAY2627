import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../models/notification_item.dart';
import '../widgets/custom_text.dart';
import 'detail_screen.dart';
import '../widgets/custom_info.dart';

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

  /// Tapping a notification marks it read and opens the post it is about
  /// (same DetailScreen a PostCard opens).
  void _open(NotificationItem n) {
    setState(() => n.isRead = true);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: n.name,
          postContent: n.post,
          date: n.time,
          numOfLikes: n.numOfLikes,
          profileImageUrl: n.imageUrl,
        ),
      ),
    );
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
                return CustomInformation(
                  name: n.name,
                  post: n.description,
                  description: 'Post: ${n.post}',
                  time: n.time,
                  type: n.type,
                  imageUrl: n.imageUrl,
                  isRead: n.isRead,
                  onTap: () => _open(n),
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
