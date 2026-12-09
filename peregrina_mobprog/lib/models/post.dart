import '../constants.dart';

/// One post's data. The newsfeed and the Profile screen build a PostCard
/// from each Post instead of hard-coding the cards.
///
/// Lab 3A: [imageUrl] and [profileImageUrl] take either an asset path
/// ('assets/images/...') or a network URL ('https://...').
/// Empty ('') or broken values fall back to a placeholder / initials.
class Post {
  const Post({
    required this.userName,
    required this.content,
    required this.date,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.hasImage = false,
    this.imageUrl,
    this.profileImageUrl,
  });

  final String userName;
  final String content;
  final DateTime date; // a real date, formatted when shown
  final int numOfLikes;
  final int numOfComments;

  /// true = the post has a photo area. If [imageUrl] is null, empty or fails
  /// to load, the card shows a Placeholder there instead.
  final bool hasImage;
  final String? imageUrl;
  final String? profileImageUrl;
}

const List<String> _months = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

/// "December 5 at 3:15 PM". The year is added only when it isn't this year.
String formatPostDate(DateTime d, {DateTime? now}) {
  now ??= DateTime.now();
  final hour = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final minute = d.minute.toString().padLeft(2, '0');
  final amPm = d.hour < 12 ? 'AM' : 'PM';
  final year = d.year == now.year ? '' : ', ${d.year}';
  return '${_months[d.month - 1]} ${d.day}$year at $hour:$minute $amPm';
}

/// General Enhancement (Lab 2A): 10+ posts. A mix of photo posts, posts whose photo
/// is missing (placeholder), and text-only posts.
final List<Post> samplePosts = [
  Post(
    userName: CURRENT_USER,
    content:
        'Lab Activity 3A: building my profile page with tabs and a photo grid.',
    date: DateTime(2026, 12, 9, 10, 15),
    numOfLikes: 31,
    numOfComments: 8,
    hasImage: true,
    imageUrl: 'https://picsum.photos/id/0/800/500', // network photo
    profileImageUrl: PROFILE_PHOTO,
  ),
  Post(
    userName: 'Bea Villanueva',
    content: 'Group study at the library later, 4 PM. Bring snacks!',
    date: DateTime(2026, 12, 7, 9, 30),
    numOfLikes: 42,
    numOfComments: 6,
    profileImageUrl: 'assets/images/avatar_bea.jpg',
  ),
  Post(
    userName: 'Carlo Mendoza',
    content: 'Early paddle before the long drive home. Worth waking up at 5.',
    date: DateTime(2026, 12, 6, 6, 12),
    numOfLikes: 128,
    numOfComments: 14,
    hasImage: true,
    imageUrl: 'assets/images/post_lake.jpg',
    profileImageUrl: 'assets/images/avatar_carlo.jpg',
  ),
  Post(
    userName: 'Mochi the Lab',
    content: 'Tita is making sinigang today. I am supervising.',
    date: DateTime(2026, 12, 5, 11, 45),
    numOfLikes: 305,
    numOfComments: 37,
    hasImage: true,
    imageUrl: 'assets/images/post_veggies.jpg',
    profileImageUrl: 'assets/images/avatar_mochi.jpg',
  ),
  Post(
    userName: CURRENT_USER,
    content: 'Photos from the weekend coming soon!',
    date: DateTime(2026, 12, 4, 20, 5),
    numOfLikes: 7,
    numOfComments: 2,
    hasImage: true,
    imageUrl: '', // empty value -> placeholder (fallback)
    profileImageUrl: PROFILE_PHOTO,
  ),
  Post(
    userName: 'Joaquin Reyes',
    content: 'Finally passed my driving test on the second try. Jeepney drivers, I respect you now.',
    date: DateTime(2026, 12, 3, 15, 20),
    numOfLikes: 89,
    numOfComments: 21,
    profileImageUrl: 'https://picsum.photos/id/237/200/200', // network avatar
  ),
  Post(
    userName: 'Lia Santos',
    content: 'New mural going up at the barangay hall. Sneak peek soon.',
    date: DateTime(2026, 12, 1, 13, 0),
    numOfLikes: 56,
    numOfComments: 4,
    hasImage: true,
    // broken network URL -> placeholder (fallback)
    imageUrl: 'https://picsum.photos/id/this-photo-does-not-exist.jpg',
  ),
  Post(
    userName: 'Paolo Cruz',
    content: 'Anyone selling a secondhand calculator for Calculus? Mine took a swim.',
    date: DateTime(2026, 11, 29, 22, 41),
    numOfLikes: 12,
    numOfComments: 9,
    profileImageUrl: '', // empty -> initials (fallback)
  ),
  Post(
    userName: 'Carlo Mendoza',
    content: 'Back on the lake one last time before the semester gets busy.',
    date: DateTime(2026, 11, 27, 7, 3),
    numOfLikes: 74,
    numOfComments: 3,
    hasImage: true,
    imageUrl: 'assets/images/post_lake.jpg',
    profileImageUrl: 'assets/images/avatar_carlo.jpg',
  ),
  Post(
    userName: CURRENT_USER,
    content: 'Lab Activity 2A done. ListView.builder is my new best friend.',
    date: DateTime(2026, 11, 25, 18, 30),
    numOfLikes: 23,
    numOfComments: 5,
    profileImageUrl: PROFILE_PHOTO,
  ),
  Post(
    userName: 'Bea Villanueva',
    content: 'Throwback to last year\'s Christmas party!',
    date: DateTime(2025, 12, 20, 19, 0),
    numOfLikes: 150,
    numOfComments: 18,
    hasImage: true, // placeholder
    profileImageUrl: 'assets/images/avatar_bea.jpg',
  ),
];
