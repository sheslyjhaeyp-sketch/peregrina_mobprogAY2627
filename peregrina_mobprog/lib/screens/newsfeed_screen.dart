import 'package:material_ui/material_ui.dart';

import '../models/post.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key, this.posts});

  /// Which posts to show. Defaults to the whole feed; the Profile tab
  /// passes only the current user's posts.
  final List<Post>? posts;

  @override
  Widget build(BuildContext context) {
    final feed = posts ?? samplePosts;
    // Enhancement 1: the cards are built from data, one per Post.
    // ListView.builder creates cards lazily as they scroll into view.
    return ListView.builder(
      itemCount: feed.length,
      itemBuilder: (context, index) {
        final p = feed[index];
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
    );
  }
}
