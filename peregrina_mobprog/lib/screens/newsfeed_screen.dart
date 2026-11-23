import 'package:material_ui/material_ui.dart';
import '../constants.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        // 1. Text only, with a profile photo
        NewsFeedCard(
          userName: 'Bea Villanueva',
          postContent: 'Group study at the library later, 4 PM. Bring snacks!',
          date: 'November 20',
          numOfLikes: 42,
          avatarPath: 'assets/images/avatar_bea.jpg',
        ),
        // 2. Post with a photo
        NewsFeedCard(
          userName: 'Carlo Mendoza',
          postContent: 'Early paddle before the long drive home. Worth waking up at 5.',
          date: 'November 18',
          numOfLikes: 128,
          hasImage: true,
          imagePath: 'assets/images/post_lake.jpg',
          avatarPath: 'assets/images/avatar_carlo.jpg',
        ),
        // 3. Another photo post
        NewsFeedCard(
          userName: 'Mochi the Lab',
          postContent: 'Tita is making sinigang today. I am supervising.',
          date: 'November 17',
          numOfLikes: 305,
          hasImage: true,
          imagePath: 'assets/images/post_veggies.jpg',
          avatarPath: 'assets/images/avatar_mochi.jpg',
        ),
        // 4. No profile photo -> initials (Enhancement 2)
        //    hasImage is true but there is no file -> Placeholder (Enhancement 1)
        NewsFeedCard(
          userName: CURRENT_USER,
          postContent: 'Photos from the weekend coming soon!',
          date: 'November 23',
          numOfLikes: 7,
          hasImage: true,
        ),
      ],
    );
  }
}
