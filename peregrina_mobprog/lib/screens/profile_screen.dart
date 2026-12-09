import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../models/post.dart';
import '../models/profile.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_action_button.dart';
import '../widgets/post_card.dart';
import '../widgets/user_avatar.dart';

/// Lab 3A: Profile screen.
/// Cover photo + profile picture, name, followers/following, Follow and
/// Message buttons, then three tabs: Posts, About and Photos.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _following = false; // the Follow button toggles this

  @override
  Widget build(BuildContext context) {
    // The lab sample put the TabBarView in a SizedBox(height: 2000) inside a
    // SingleChildScrollView. NestedScrollView does this properly: the header
    // scrolls away, the tab bar sticks to the top, and each tab scrolls on
    // its own with no fixed height and no empty space.
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerScrolled) => [
            SliverToBoxAdapter(child: _header()),
            SliverPersistentHeader(pinned: true, delegate: _TabBarDelegate()),
          ],
          body: TabBarView(children: [_posts(), _about(), _photos()]),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------- header

  Widget _header() {
    final coverHeight = ScreenUtil().setHeight(190);
    final avatarSize = 110.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            // Cover photo: network URL, falls back to a teal banner.
            AppImage(
              url: COVER_PHOTO,
              height: coverHeight,
              width: double.infinity,
              fallback: Container(
                height: coverHeight,
                width: double.infinity,
                color: APP_LIGHT_PRIMARY,
              ),
            ),
            Positioned(
              bottom: -ScreenUtil().setSp(avatarSize) / 2,
              left: ScreenUtil().setWidth(16),
              child: _profilePicture(avatarSize),
            ),
          ],
        ),
        SizedBox(height: ScreenUtil().setSp(avatarSize) / 2 + 10),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Enhancement 1: the profile name is my name.
              CustomText(
                text: CURRENT_USER,
                fontSize: ScreenUtil().setSp(22),
                color: APP_DARK_PRIMARY,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(height: ScreenUtil().setHeight(4)),
              _followCounts(),
              SizedBox(height: ScreenUtil().setHeight(12)),
              Wrap(
                spacing: ScreenUtil().setWidth(10),
                runSpacing: ScreenUtil().setHeight(8),
                children: [
                  CustomButton(
                    buttonName: _following ? 'Following' : 'Follow',
                    icon: _following ? Icons.check : Icons.person_add,
                    buttonType: _following
                        ? ButtonType.outlined
                        : ButtonType.elevated,
                    onPressed: () => setState(() => _following = !_following),
                  ),
                  CustomButton(
                    buttonName: 'Message',
                    icon: Icons.chat_bubble_outline,
                    buttonType: ButtonType.outlined,
                    onPressed: () => showComingSoon(context, 'Messaging'),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: ScreenUtil().setHeight(8)),
      ],
    );
  }

  Widget _profilePicture(double size) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          // Asset photo; if me.jpg isn't there, the initials show instead.
          child: UserAvatar(
            name: CURRENT_USER,
            imageUrl: PROFILE_PHOTO,
            size: size,
          ),
        ),
        Positioned(
          bottom: 4,
          right: 4,
          child: CircleAvatar(
            radius: ScreenUtil().setSp(15),
            backgroundColor: Colors.grey[200],
            child: Icon(
              Icons.camera_alt,
              size: ScreenUtil().setSp(17),
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  /// Enhancement 2: "1.3K followers • 312 following"
  Widget _followCounts() {
    final followers = NUM_FOLLOWERS + (_following ? 1 : 0);
    Widget count(String n, String label) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomText(
          text: n,
          fontSize: ScreenUtil().setSp(15),
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(width: ScreenUtil().setWidth(4)),
        CustomText(
          text: label,
          fontSize: ScreenUtil().setSp(15),
          color: Colors.grey,
        ),
      ],
    );

    // Wrap instead of Row: on a narrow screen or with large text the
    // "following" part moves to the next line instead of overflowing.
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        count(formatCount(followers), 'followers'),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(6)),
          child: Icon(
            Icons.circle,
            size: ScreenUtil().setSp(5),
            color: Colors.grey,
          ),
        ),
        count(formatCount(NUM_FOLLOWING), 'following'),
      ],
    );
  }

  // ------------------------------------------------------------------ tabs

  /// Enhancement 3: wall posts reuse PostCard (formerly NewsFeedCard).
  Widget _posts() {
    final myPosts = samplePosts
        .where((p) => p.userName == CURRENT_USER)
        .toList();
    return Container(
      color: APP_BACKGROUND,
      child: ListView.builder(
        padding: EdgeInsets.only(top: ScreenUtil().setHeight(6)),
        itemCount: myPosts.length,
        itemBuilder: (context, index) {
          final p = myPosts[index];
          return PostCard(
            userName: p.userName,
            postContent: p.content,
            date: formatPostDate(p.date),
            numOfLikes: p.numOfLikes,
            numOfComments: p.numOfComments,
            hasImage: p.hasImage,
            imageUrl: p.imageUrl,
            profileImageUrl: p.profileImageUrl,
          );
        },
      ),
    );
  }

  /// Enhancement 4: About tab, reusing CustomInformation (formerly the
  /// notification row) with an icon instead of a photo.
  Widget _about() {
    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(6)),
      itemCount: aboutMe.length,
      separatorBuilder: (_, _) => const Divider(height: 1, indent: 16),
      itemBuilder: (context, index) {
        final a = aboutMe[index];
        return CustomInformation(
          name: a.title,
          post: a.detail,
          description: a.note,
          icon: Icon(a.icon),
        );
      },
    );
  }

  /// Enhancement 5: Photos tab with GridView.
  Widget _photos() {
    return GridView.builder(
      padding: EdgeInsets.all(ScreenUtil().setSp(8)),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
      ),
      itemCount: myPhotos.length,
      itemBuilder: (context, index) => ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: AppImage(
          url: myPhotos[index],
          fallback: Container(
            color: APP_LIGHT_PRIMARY.withValues(alpha: 0.4),
            alignment: Alignment.center,
            child: const Icon(
              Icons.image_not_supported_outlined,
              color: APP_PRIMARY,
            ),
          ),
        ),
      ),
    );
  }
}

/// Keeps the Posts / About / Photos tab bar stuck to the top while scrolling.
class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  static const double _height = 48;

  @override
  double get minExtent => _height;
  @override
  double get maxExtent => _height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) {
    return Container(
      color: Colors.white,
      child: const TabBar(
        indicatorColor: APP_PRIMARY,
        indicatorWeight: 3,
        labelColor: APP_PRIMARY,
        unselectedLabelColor: Colors.black54,
        labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        tabs: [
          Tab(text: 'Posts'),
          Tab(text: 'About'),
          Tab(text: 'Photos'),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _TabBarDelegate oldDelegate) => false;
}
