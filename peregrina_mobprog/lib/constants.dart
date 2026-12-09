// ignore_for_file: constant_identifier_names

import 'package:material_ui/material_ui.dart';

// Enhancement 4: the app's own name. Change it here and it updates the
// AppBar logo and the MaterialApp title.
const String APP_NAME = 'tambayan';

// Enhancement 5: color palette (teal + coral).
// Picked from a sample palette site; swap any hex value to restyle the app.
const Color APP_PRIMARY = Color(0xFF0F766E); // teal - logo, selected tab, links
const Color APP_SECONDARY = Color(
  0xFF115E59,
); // darker teal - pressed/active text
const Color APP_DARK_PRIMARY = Color(0xFF042F2E); // near-black teal - headings
const Color APP_LIGHT_PRIMARY = Color(
  0xFF99E2D8,
); // mint - placeholders, unread tint
const Color APP_ACCENT = Color(0xFFF97360); // coral - like button, unread dot
const Color APP_BACKGROUND = Color(0xFFF1F6F5); // page background behind cards
const Color APP_TEXT_COLOR_WHITE = Color(
  0xFFF0FDFA,
); // text on dark/teal surfaces

// The signed-in user (shown in the "Write a comment..." row and Profile tab).
const String CURRENT_USER = 'Shesly-Jhaey Peregrina';

// Lab 3A: the signed-in user's profile pictures. Each accepts an asset path or
// a network URL. If the file/URL is missing or empty, the app falls back to
// the user's initials (profile photo) or a plain teal banner (cover photo).
const String PROFILE_PHOTO = 'assets/images/me.jpg';
const String COVER_PHOTO = 'https://picsum.photos/id/1015/1000/500';
