import 'package:material_ui/material_ui.dart';

/// What happened, so each notification gets its own small badge icon.
enum NotificationType { like, comment, share, tag, friendRequest, birthday }

extension NotificationTypeStyle on NotificationType {
  IconData get icon => switch (this) {
    NotificationType.like => Icons.thumb_up,
    NotificationType.comment => Icons.chat_bubble,
    NotificationType.share => Icons.reply,
    NotificationType.tag => Icons.local_offer,
    NotificationType.friendRequest => Icons.person_add,
    NotificationType.birthday => Icons.cake,
  };

  Color get color => switch (this) {
    NotificationType.like => const Color(0xFFF97360),
    NotificationType.comment => const Color(0xFF0F766E),
    NotificationType.share => const Color(0xFF6366F1),
    NotificationType.tag => const Color(0xFFEAB308),
    NotificationType.friendRequest => const Color(0xFF0EA5E9),
    NotificationType.birthday => const Color(0xFFEC4899),
  };
}

/// One notification's data (name / post / description like the lab's
/// sample, plus the time, type and whether it has been read).
class NotificationItem {
  NotificationItem({
    required this.name,
    required this.post,
    required this.description,
    required this.time,
    required this.type,
    this.imageUrl,
    this.isRead = false,
    this.numOfLikes = 0,
  });

  final String name;
  final String post;
  final String description;
  final String time;
  final NotificationType type;
  final String? imageUrl;
  bool isRead; // changes when the user taps it
  final int numOfLikes; // Lab 4A: shown on the DetailScreen
}

/// General Enhancement: 20 notifications.
List<NotificationItem> buildSampleNotifications() => [
  NotificationItem(
    name: 'Bea Villanueva',
    post: 'Group study at the library',
    description: 'reacted to your comment on',
    time: '5m',
    numOfLikes: 12,
    type: NotificationType.like,
    imageUrl: 'assets/images/avatar_bea.jpg',
  ),
  NotificationItem(
    name: 'Carlo Mendoza',
    post: 'Photos from the weekend',
    description: 'commented on your post',
    time: '18m',
    numOfLikes: 34,
    type: NotificationType.comment,
    imageUrl: 'assets/images/avatar_carlo.jpg',
  ),
  NotificationItem(
    name: 'Mochi the Lab',
    post: 'Lab Activity 2A done',
    description: 'liked your post',
    time: '42m',
    numOfLikes: 8,
    type: NotificationType.like,
    imageUrl: 'assets/images/avatar_mochi.jpg',
  ),
  NotificationItem(
    name: 'Joaquin Reyes',
    imageUrl: 'https://picsum.photos/id/237/200/200',
    post: 'Driving test',
    description: 'tagged you in a post',
    time: '1h',
    numOfLikes: 57,
    type: NotificationType.tag,
  ),
  NotificationItem(
    name: 'Lia Santos',
    imageUrl: 'https://picsum.photos/id/broken.jpg',
    post: 'Friend request',
    description: 'sent you a friend request',
    time: '2h',
    type: NotificationType.friendRequest,
  ),
  NotificationItem(
    name: 'Paolo Cruz',
    post: 'Lab Activity 2A done',
    description: 'shared your post',
    time: '3h',
    type: NotificationType.share,
  ),
  NotificationItem(
    name: 'Bea Villanueva',
    post: 'Photos from the weekend',
    description: 'liked your post',
    time: '4h',
    type: NotificationType.like,
    imageUrl: 'assets/images/avatar_bea.jpg',
  ),
  NotificationItem(
    name: 'Andrea Lim',
    post: 'Birthday',
    description: 'has a birthday today. Say hi!',
    time: '6h',
    type: NotificationType.birthday,
  ),
  NotificationItem(
    name: 'Carlo Mendoza',
    post: 'Lab Activity 2A done',
    description: 'commented: "Teach me pls"',
    time: '8h',
    type: NotificationType.comment,
    imageUrl: 'assets/images/avatar_carlo.jpg',
    isRead: true,
  ),
  NotificationItem(
    name: 'Miguel Torres',
    post: 'Friend request',
    description: 'accepted your friend request',
    time: '10h',
    type: NotificationType.friendRequest,
    isRead: true,
  ),
  NotificationItem(
    name: 'Lia Santos',
    imageUrl: 'https://picsum.photos/id/broken.jpg',
    post: 'New mural at the barangay hall',
    description: 'tagged you in a photo',
    time: '1d',
    type: NotificationType.tag,
    isRead: true,
  ),
  NotificationItem(
    name: 'Joaquin Reyes',
    imageUrl: 'https://picsum.photos/id/237/200/200',
    post: 'Photos from the weekend',
    description: 'liked your post',
    time: '1d',
    type: NotificationType.like,
    isRead: true,
  ),
  NotificationItem(
    name: 'Paolo Cruz',
    post: 'Secondhand calculator',
    description: 'mentioned you in a comment',
    time: '2d',
    type: NotificationType.comment,
    isRead: true,
  ),
  NotificationItem(
    name: 'Mochi the Lab',
    post: 'Sinigang day',
    description: 'shared a post you might like',
    time: '2d',
    type: NotificationType.share,
    imageUrl: 'assets/images/avatar_mochi.jpg',
    isRead: true,
  ),
  NotificationItem(
    name: 'Bea Villanueva',
    post: 'Christmas party throwback',
    description: 'tagged you in a memory',
    time: '3d',
    type: NotificationType.tag,
    imageUrl: 'assets/images/avatar_bea.jpg',
    isRead: true,
  ),
  NotificationItem(
    name: 'Rica Domingo',
    post: 'Birthday',
    description: 'had a birthday yesterday',
    time: '3d',
    type: NotificationType.birthday,
    isRead: true,
  ),
  NotificationItem(
    name: 'Carlo Mendoza',
    post: 'Early paddle',
    description: 'replied to your comment on',
    time: '4d',
    type: NotificationType.comment,
    imageUrl: 'assets/images/avatar_carlo.jpg',
    isRead: true,
  ),
  NotificationItem(
    name: 'Joaquin Reyes',
    imageUrl: 'https://picsum.photos/id/237/200/200',
    post: 'Lab Activity 2A done',
    description: 'reacted to your post',
    time: '5d',
    type: NotificationType.like,
    isRead: true,
  ),
  NotificationItem(
    name: 'Lia Santos',
    imageUrl: 'https://picsum.photos/id/broken.jpg',
    post: 'Photos from the weekend',
    description: 'shared your post',
    time: '6d',
    type: NotificationType.share,
    isRead: true,
  ),
  NotificationItem(
    name: 'Paolo Cruz',
    post: 'Friend request',
    description: 'sent you a friend request',
    time: '1w',
    type: NotificationType.friendRequest,
    isRead: true,
  ),
];
