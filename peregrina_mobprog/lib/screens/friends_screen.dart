import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../models/post.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_action_button.dart';
import '../widgets/user_avatar.dart';

/// Enhancement 3: screen for the new "Friends" tab.
/// The friend list is taken from the people who posted in the feed.
class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // One entry per person (a Map keeps the first avatar we find).
    final friends = <String, String?>{};
    for (final p in samplePosts) {
      if (p.userName != CURRENT_USER) {
        friends.putIfAbsent(p.userName, () => p.profileImageUrl);
      }
    }
    final names = friends.keys.toList();

    return Container(
      color: Colors.white,
      child: ListView.separated(
        itemCount: names.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final name = names[index];
          return ListTile(
            leading: UserAvatar(name: name, imageUrl: friends[name], size: 44),
            title: CustomText(
              text: name,
              fontSize: ScreenUtil().setSp(14),
              color: APP_DARK_PRIMARY,
              fontWeight: FontWeight.bold,
            ),
            subtitle: CustomText(
              text:
                  '${samplePosts.where((p) => p.userName == name).length} post(s) in your feed',
              fontSize: ScreenUtil().setSp(12),
              color: Colors.grey,
            ),
            trailing: IconButton(
              icon: const Icon(Icons.chat_bubble_outline, color: APP_PRIMARY),
              onPressed: () => showComingSoon(context, 'Messaging'),
            ),
          );
        },
      ),
    );
  }
}
