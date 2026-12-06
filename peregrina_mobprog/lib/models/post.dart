import '../constants.dart';

/// Enhancement 1: one post's data. The newsfeed builds a card from each
/// Post instead of hard-coding ten NewsFeedCard widgets.
class Post {
  const Post({
    required this.userName,
    required this.content,
    required this.date,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.hasImage = false,
    this.imagePath,
    this.avatarPath,
  });

  final String userName;
  final String content;
  final DateTime date; // a real date, formatted when shown
  final int numOfLikes;
  final int numOfComments;

  /// true = the post has a photo area. If [imagePath] is null (or the file
  /// is missing) the card shows a Placeholder there instead.
  final bool hasImage;
  final String? imagePath;
  final String? avatarPath;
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

/// General Enhancement: 10 posts. A mix of photo posts, posts whose photo
/// is missing (placeholder), and text-only posts.
final List<Post> samplePosts = [
  Post(
    userName: 'Bea Villanueva',
    content: 'Group study at the library later, 4 PM. Bring snacks!',
    date: DateTime(2026, 12, 7, 9, 30),
    numOfLikes: 42,
    numOfComments: 6,
    avatarPath: 'assets/images/avatar_bea.jpg',
  ),
  Post(
    userName: 'Carlo Mendoza',
    content: 'Early paddle before the long drive home. Worth waking up at 5.',
    date: DateTime(2026, 12, 6, 6, 12),
    numOfLikes: 128,
    numOfComments: 14,
    hasImage: true,
    imagePath: 'assets/images/post_lake.jpg',
    avatarPath: 'assets/images/avatar_carlo.jpg',
  ),
  Post(
    userName: 'Mochi the Lab',
    content: 'Tita is making sinigang today. I am supervising.',
    date: DateTime(2026, 12, 5, 11, 45),
    numOfLikes: 305,
    numOfComments: 37,
    hasImage: true,
    imagePath: 'assets/images/post_veggies.jpg',
    avatarPath: 'assets/images/avatar_mochi.jpg',
  ),
  Post(
    userName: CURRENT_USER,
    content: 'Photos from the weekend coming soon!',
    date: DateTime(2026, 12, 4, 20, 5),
    numOfLikes: 7,
    numOfComments: 2,
    hasImage: true, // no file yet -> placeholder
  ),
  Post(
    userName: 'Joaquin Reyes',
    content: 'Finally passed my driving test on the second try. Jeepney drivers, I respect you now.',
    date: DateTime(2026, 12, 3, 15, 20),
    numOfLikes: 89,
    numOfComments: 21,
  ),
  Post(
    userName: 'Lia Santos',
    content: 'New mural going up at the barangay hall. Sneak peek soon.',
    date: DateTime(2026, 12, 1, 13, 0),
    numOfLikes: 56,
    numOfComments: 4,
    hasImage: true, // placeholder
  ),
  Post(
    userName: 'Paolo Cruz',
    content: 'Anyone selling a secondhand calculator for Calculus? Mine took a swim.',
    date: DateTime(2026, 11, 29, 22, 41),
    numOfLikes: 12,
    numOfComments: 9,
  ),
  Post(
    userName: 'Carlo Mendoza',
    content: 'Back on the lake one last time before the semester gets busy.',
    date: DateTime(2026, 11, 27, 7, 3),
    numOfLikes: 74,
    numOfComments: 3,
    hasImage: true,
    imagePath: 'assets/images/post_lake.jpg',
    avatarPath: 'assets/images/avatar_carlo.jpg',
  ),
  Post(
    userName: CURRENT_USER,
    content: 'Lab Activity 2A done. ListView.builder is my new best friend.',
    date: DateTime(2026, 11, 25, 18, 30),
    numOfLikes: 23,
    numOfComments: 5,
  ),
  Post(
    userName: 'Bea Villanueva',
    content: 'Throwback to last year\'s Christmas party!',
    date: DateTime(2025, 12, 20, 19, 0),
    numOfLikes: 150,
    numOfComments: 18,
    hasImage: true, // placeholder
    avatarPath: 'assets/images/avatar_bea.jpg',
  ),
];
