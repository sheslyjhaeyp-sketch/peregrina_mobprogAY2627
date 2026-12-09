import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_image.dart';

/// Profile picture.
/// Shows the user's photo when [imageUrl] is set (an asset path or a network
/// URL). If it is empty or fails to load, the user's initials show instead,
/// on a color picked from their name so each person keeps the same color.
class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    required this.name,
    this.imageUrl,
    this.size = 40,
  });

  final String name;
  final String? imageUrl;
  final double size; // diameter

  static const List<Color> _palette = [
    Color(0xFF0F766E),
    Color(0xFF42B72A),
    Color(0xFFF7B928),
    Color(0xFFE4405F),
    Color(0xFF8B5CF6),
    Color(0xFF14B8A6),
  ];

  String get _initials {
    final words = name
        .trim()
        .split(RegExp(r'[\s-]+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return '?'; // fallback for an empty name
    final first = words.first[0];
    final last = words.length > 1 ? words.last[0] : '';
    return (first + last).toUpperCase();
  }

  Color get _color =>
      _palette[name.codeUnits.fold(0, (a, b) => a + b) % _palette.length];

  @override
  Widget build(BuildContext context) {
    final d = ScreenUtil().setSp(size);
    return CircleAvatar(
      radius: d / 2,
      backgroundColor: _color,
      // Painted over the initials; if it fails to load, the initials show.
      foregroundImage: imageProviderFor(imageUrl),
      onForegroundImageError: hasImageUrl(imageUrl) ? (_, _) {} : null,
      child: Text(
        _initials,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: d * 0.38,
        ),
      ),
    );
  }
}
