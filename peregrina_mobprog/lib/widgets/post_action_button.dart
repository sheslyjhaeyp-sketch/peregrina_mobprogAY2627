import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

/// Enhancement 3: one widget for every action under a post.
/// Like, Comment and Share all use this instead of three copies of
/// TextButton.icon.
class PostActionButton extends StatelessWidget {
  const PostActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.highlighted = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final color = highlighted ? APP_ACCENT : Colors.black54;
    return Expanded(
      child: TextButton.icon(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(4)),
        ),
        icon: Icon(icon, color: color, size: ScreenUtil().setSp(18)),
        // scaleDown: a long label like "Comment (37)" shrinks a little
        // instead of wrapping onto a second line.
        label: FittedBox(
          fit: BoxFit.scaleDown,
          child: CustomText(
            text: label,
            fontSize: ScreenUtil().setSp(12),
            color: color,
            fontWeight: highlighted ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

/// The Like button needs to remember whether it was tapped,
/// so it is a StatefulWidget built on top of PostActionButton.
class LikeButton extends StatefulWidget {
  const LikeButton({super.key, required this.likes});

  final int likes;

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    final total = widget.likes + (_liked ? 1 : 0);
    return PostActionButton(
      icon: _liked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
      label: _liked ? 'Liked ($total)' : 'Like ($total)',
      highlighted: _liked,
      onPressed: () => setState(() => _liked = !_liked),
    );
  }
}

/// Shows a short message for buttons that don't have a screen yet.
void showComingSoon(BuildContext context, String feature) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('$feature is coming soon.')));
}
