import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../models/post.dart';
import '../widgets/custom_text.dart';
import '../widgets/user_avatar.dart';
import 'newsfeed_screen.dart';

/// Enhancement 3: screen for the new "Profile" tab.
/// Reuses NewsFeedScreen, filtered to the signed-in user's posts.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final myPosts = samplePosts
        .where((p) => p.userName == CURRENT_USER)
        .toList();

    return Column(
      children: [
        Container(
          width: double.infinity,
          color: Colors.white,
          padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(16)),
          child: Column(
            children: [
              const UserAvatar(name: CURRENT_USER, size: 80),
              SizedBox(height: ScreenUtil().setHeight(8)),
              CustomText(
                text: CURRENT_USER,
                fontSize: ScreenUtil().setSp(18),
                color: APP_DARK_PRIMARY,
                fontWeight: FontWeight.bold,
              ),
              CustomText(
                text: '${myPosts.length} posts',
                fontSize: ScreenUtil().setSp(12),
                color: Colors.grey,
              ),
            ],
          ),
        ),
        Expanded(child: NewsFeedScreen(posts: myPosts)),
      ],
    );
  }
}
