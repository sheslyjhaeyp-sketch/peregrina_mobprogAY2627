# peregrina_mobprogAY2627

Flutter social media app for Mobile Programming AY 2026-2027.
The app is called **tambayan** and lives in `peregrina_mobprog/`.

## Project structure

```
peregrina_mobprog/
├── assets/images/            post photos and avatars (credits in CREDITS.md)
├── lib/
│   ├── models/
│   │   ├── post.dart                 Post data + 10 sample posts + date formatter
│   │   └── notification_item.dart    Notification data + 20 sample notifications
│   ├── screens/
│   │   ├── home_screen.dart          AppBar, PageView and BottomNavigationBar
│   │   ├── newsfeed_screen.dart      ListView.builder of posts
│   │   ├── friends_screen.dart       list of people in the feed
│   │   ├── notification_screen.dart  ListView of notifications
│   │   └── profile_screen.dart       the signed-in user's posts
│   ├── widgets/
│   │   ├── custom_text.dart
│   │   ├── newsfeed_card.dart
│   │   ├── notification.dart
│   │   ├── post_action_button.dart
│   │   └── user_avatar.dart
│   ├── constants.dart                app name + color palette
│   └── main.dart
└── test/app_test.dart                checks the lab requirements
```

## Running

```
cd peregrina_mobprog
flutter pub get
flutter run -d chrome
flutter test
```

---

## Lab Activity 1A: File Structuring | Design Pattern

A Facebook-style newsfeed split into screens and reusable widgets, with
post photos, profile pictures (or initials when there is no photo) and
reusable Like / Comment / Share buttons.

---

## Lab Activity 2: discussion

**Lab Activity 2A: List Widgets**

### What was added

| Requirement | How it was done |
|---|---|
| 10 posts, 20 notifications | `lib/models/post.dart` and `lib/models/notification_item.dart` hold the data; the screens build from those lists |
| Enhancement 1: dynamic posts | Each `Post` has its own likes, comments, a real `DateTime`, and `hasImage`. Posts can have a photo, a placeholder (photo expected but missing), or no image |
| Enhancement 2: dynamic AppBar title | The title comes from the selected tab: the app name on Home, then "Friends", "Notifications", "Profile" |
| Enhancement 3: more BottomNavigationBarItems | Home, Friends, Notifications, Profile (2 new screens) |
| Enhancement 4: app name | Renamed to **tambayan** (Filipino for a hangout spot) in `APP_NAME`, the Android label and the web title |
| Enhancement 5: color palette | Teal and coral palette in `constants.dart` (`APP_PRIMARY`, `APP_ACCENT`, ...) replacing the old `FB_` colors |

### How I made the posts and notifications efficient

In Lab 1A every post was typed out as its own `NewsFeedCard` inside a
`ListView(children: [...])`. That works for 4 posts but not for 10 posts
and 20 notifications: it's a lot of repeated code, and a plain `ListView`
builds every child up front, even the ones off screen.

So I split **data** from **design**:

1. I made a `Post` class and a `NotificationItem` class that only hold
   data (name, content, date, likes, whether it has an image, etc.).
2. The sample data lives in one list per type (`samplePosts`,
   `buildSampleNotifications()`).
3. The screens use `ListView.builder` / `ListView.separated`. They only
   build the rows that are visible and build new ones as you scroll, so
   adding more posts is just adding another `Post(...)` to the list, with
   no new widget code.

Because the data is separate, I could reuse it. The Profile tab reuses
`NewsFeedScreen` with only my own posts, and the Friends tab builds its
list from the people who posted.

For notifications I kept the lab's `Notification` widget (name, post,
description) and added the time, a type (like, comment, share, tag, friend
request, birthday) shown as a small colored badge on the avatar, and a
read/unread state. `NotificationScreen` is a `StatefulWidget`, so tapping a
notification marks it as read and "Mark all as read" clears them all.

### Challenges and how I solved them

- **The name `Notification` clashes with Flutter.** Flutter already has a
  class called `Notification`. Like the lab sample, I imported my widget
  with a prefix (`import '../widgets/notification.dart' as notif;`) and
  used `notif.Notification(...)`.
- **Dates.** Typing dates as strings made them easy to get wrong. I stored
  them as `DateTime` and wrote `formatPostDate()`, which shows
  "December 5 at 3:15 PM" and adds the year only for older posts.
- **Long dates overflowed.** With the year added, the date row overflowed
  by 23 pixels on narrow screens (yellow-and-black stripes). I wrapped the
  date text in `Flexible` so it wraps instead.
- **"Comment (14)" wrapped onto two lines.** The buttons had too much
  padding. I reduced it and put the label in a `FittedBox` so it shrinks
  slightly instead of wrapping.
- **4 nav items change the bar's behavior.** With more than 3 items,
  `BottomNavigationBar` switches to "shifting" mode by default, where the
  icons are white and hard to see on a white bar. Setting
  `type: BottomNavigationBarType.fixed` keeps all 4 icons visible.
- **Dynamic AppBar title.** Instead of a long `if/else`, each tab is a
  small `_Tab(title, icon, page)` object in one list. The AppBar title,
  the nav items and the `PageView` pages all come from that list, so adding
  a tab is one line and they can't get out of sync.
- **Changing the palette everywhere.** The old colors were named `FB_...`
  and used across several files. I renamed them to `APP_...` in
  `constants.dart` and updated every widget, so the whole theme now comes
  from one file.
- **Testing.** I added `test/app_test.dart`, which checks that there are
  10 posts and 20 notifications, that the AppBar title changes for every
  tab, that the feed scrolls to the 10th post, and that notifications get
  marked as read.
