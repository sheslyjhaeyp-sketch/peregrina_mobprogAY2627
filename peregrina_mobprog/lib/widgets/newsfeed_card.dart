import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';
import 'post_action_button.dart';
import 'user_avatar.dart';

class NewsFeedCard extends StatelessWidget {
  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.hasImage = false,
    this.imagePath,
    this.avatarPath,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final bool hasImage;
  final String? imagePath; // the post's photo (optional)
  final String? avatarPath; // the user's profile photo (optional)

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(12)),
      ),
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(8),
        vertical: ScreenUtil().setHeight(5),
      ),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            SizedBox(height: ScreenUtil().setHeight(8)),
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(13),
              color: Colors.black87,
            ),
            SizedBox(height: ScreenUtil().setHeight(8)),

            // The image area is only added when the post has an image.
            if (hasImage) PostImage(imagePath: imagePath),

            const Divider(height: 1),
            // Enhancement 3: reusable action buttons
            Row(
              children: [
                LikeButton(likes: numOfLikes),
                PostActionButton(
                  icon: Icons.chat_bubble_outline,
                  label: numOfComments == 0
                      ? 'Comment'
                      : 'Comment ($numOfComments)',
                  onPressed: () => showComingSoon(context, 'Commenting'),
                ),
                PostActionButton(
                  icon: Icons.reply,
                  label: 'Share',
                  onPressed: () => showComingSoon(context, 'Sharing'),
                ),
              ],
            ),
            const Divider(height: 1),
            SizedBox(height: ScreenUtil().setHeight(8)),
            _commentBox(),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        UserAvatar(name: userName, imagePath: avatarPath),
        SizedBox(width: ScreenUtil().setWidth(10)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: userName,
                fontSize: ScreenUtil().setSp(14),
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              Row(
                children: [
                  // Flexible: long dates wrap instead of overflowing.
                  Flexible(
                    child: CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(4)),
                  Icon(
                    Icons.public,
                    color: Colors.grey,
                    size: ScreenUtil().setSp(13),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Icon(Icons.more_horiz, color: Colors.black54),
      ],
    );
  }

  Widget _commentBox() {
    return Row(
      children: [
        const UserAvatar(name: CURRENT_USER, size: 30),
        SizedBox(width: ScreenUtil().setWidth(8)),
        Expanded(
          child: Container(
            height: ScreenUtil().setHeight(32),
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtil().setWidth(12),
            ),
            decoration: BoxDecoration(
              color: APP_BACKGROUND,
              borderRadius: BorderRadius.circular(ScreenUtil().setSp(16)),
            ),
            child: CustomText(
              text: 'Write a comment...',
              fontSize: ScreenUtil().setSp(12),
              color: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }
}

/// Shows the post's photo. If the post should have a photo but there is
/// no file (no path, or the path is wrong), it shows a Placeholder
/// with a short note instead (Enhancement 1).
class PostImage extends StatelessWidget {
  const PostImage({super.key, this.imagePath});

  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    final height = ScreenUtil().setHeight(220);
    final missing = _MissingImage(height: height);

    return Padding(
      padding: EdgeInsets.only(bottom: ScreenUtil().setHeight(8)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
        child: imagePath == null
            ? missing
            : Image.asset(
                imagePath!,
                height: height,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) => missing,
              ),
      ),
    );
  }
}

class _MissingImage extends StatelessWidget {
  const _MissingImage({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Placeholder(color: APP_LIGHT_PRIMARY, strokeWidth: 1.5),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtil().setWidth(10),
              vertical: ScreenUtil().setHeight(4),
            ),
            color: Colors.white,
            child: CustomText(
              text: 'Image not available',
              fontSize: ScreenUtil().setSp(12),
              color: APP_DARK_PRIMARY,
            ),
          ),
        ],
      ),
    );
  }
}
