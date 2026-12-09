// ignore_for_file: constant_identifier_names

import 'package:material_ui/material_ui.dart';

/// Lab 3A Enhancement 2: follower and following counts.
const int NUM_FOLLOWERS = 1284;
const int NUM_FOLLOWING = 312;

/// 1284 -> "1.2K", 2500000 -> "2.5M", 312 -> "312".
String formatCount(int n) {
  String short(double v, String unit) {
    final s = v.toStringAsFixed(1);
    return '${s.endsWith('.0') ? s.substring(0, s.length - 2) : s}$unit';
  }

  if (n >= 1000000) return short(n / 1000000, 'M');
  if (n >= 1000) return short(n / 1000, 'K');
  return '$n';
}

/// One row of the About tab, shown with the CustomInformation widget.
class AboutItem {
  const AboutItem(this.title, this.detail, this.note, this.icon);
  final String title; // e.g. "Studies at"
  final String detail; // e.g. "National University"
  final String note; // smaller italic line under it
  final IconData icon;
}

/// Lab 3A Enhancement 4: About tab. Edit this list to change it.
const List<AboutItem> aboutMe = [
  AboutItem(
    'Studies at',
    'National University',
    'College of Computing and Information Technologies',
    Icons.school,
  ),
  AboutItem('Section', 'INF 243', 'AY 2026-2027', Icons.groups),
  AboutItem(
    'Taking',
    'Mobile Programming',
    'Building "tambayan" in Flutter',
    Icons.phone_android,
  ),
];

/// Lab 3A Enhancement 5: photos shown in the Photos tab's GridView.
/// Assets and network URLs mixed; the empty entry shows the fallback tile.
const List<String> myPhotos = [
  'https://picsum.photos/id/0/400/400',
  'https://picsum.photos/id/1015/400/400',
  'assets/images/post_lake.jpg',
  'https://picsum.photos/id/1025/400/400',
  'https://picsum.photos/id/1043/400/400',
  'assets/images/post_veggies.jpg',
  'https://picsum.photos/id/1060/400/400',
  'https://picsum.photos/id/1074/400/400',
  '',
];
