import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_action_button.dart';
import '../widgets/post_card.dart';
import '../widgets/user_avatar.dart';

/// Lab 4A: opens when a PostCard (Enhancement 1) or a notification is
/// tapped and shows that one post on its own page.
///
/// It is a StatefulWidget because the like count changes on screen
/// (Enhancement 3). The lab sample marked the class `must_be_immutable` and
/// changed `numOfLikes` directly, which doesn't redraw the screen. Here the
/// count lives in the State and `setState` redraws it.
class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes; // starting count
  final bool hasImage;
  final String? imageUrl; // asset path or network URL
  final String? profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes = widget.numOfLikes;
  bool _liked = false;

  // Enhancement 3: every tap adds one like.
  void _like() => setState(() {
    _likes++;
    _liked = true;
  });

  @override
  Widget build(BuildContext context) {
    final showImage = widget.hasImage || hasImageUrl(widget.imageUrl);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: CustomText(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(20),
          color: Colors.black,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // No photo -> no image area (same rule as the sample code).
            if (showImage)
              AppImage(
                url: widget.imageUrl,
                width: double.infinity,
                height: ScreenUtil().setHeight(260),
                fallback: MissingImage(height: ScreenUtil().setHeight(260)),
              ),
            SizedBox(height: ScreenUtil().setHeight(20)),
            _header(),
            SizedBox(height: ScreenUtil().setHeight(15)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(20),
              ),
              child: CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(18),
                color: Colors.black,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(30)),
            const Divider(),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(12),
              ),
              // Same PostActionButton the PostCard uses (code reuse).
              child: Row(
                children: [
                  PostActionButton(
                    icon: _liked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                    label: _likes == 0 ? 'Like' : '$_likes',
                    highlighted: _liked,
                    onPressed: _like,
                  ),
                  PostActionButton(
                    icon: Icons.chat_bubble_outline,
                    label: 'Comment',
                    onPressed: () => showComingSoon(context, 'Commenting'),
                  ),
                  PostActionButton(
                    icon: Icons.reply,
                    label: 'Share',
                    onPressed: () => showComingSoon(context, 'Sharing'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
      child: Row(
        children: [
          UserAvatar(
            name: widget.userName,
            imageUrl: widget.profileImageUrl,
            size: 50,
          ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: widget.userName,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                Row(
                  children: [
                    Flexible(
                      child: CustomText(
                        text: widget.date,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(width: ScreenUtil().setWidth(3)),
                    Icon(
                      Icons.public,
                      color: Colors.grey,
                      size: ScreenUtil().setSp(18),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: APP_DARK_PRIMARY),
        ],
      ),
    );
  }
}
