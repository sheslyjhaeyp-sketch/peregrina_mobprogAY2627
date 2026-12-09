# peregrina_mobprogAY2627

Flutter social media app for Mobile Programming AY 2026-2027.
The app is called **tambayan** and lives in `peregrina_mobprog/`.

## Project structure

```
peregrina_mobprog/
├── assets/images/            post photos and avatars (credits in CREDITS.md)
├── lib/
│   ├── models/
│   │   ├── post.dart                 Post data + sample posts + date formatter
│   │   ├── notification_item.dart    Notification data + 20 sample notifications
│   │   └── profile.dart              followers/following, About entries, photos
│   ├── screens/
│   │   ├── home_screen.dart          AppBar, PageView and BottomNavigationBar
│   │   ├── newsfeed_screen.dart      ListView.builder of PostCards
│   │   ├── friends_screen.dart       list of people in the feed
│   │   ├── notification_screen.dart  list of CustomInformation rows
│   │   └── profile_screen.dart       cover, profile picture, Posts/About/Photos tabs
│   ├── widgets/
│   │   ├── app_image.dart            asset or network image, with fallback
│   │   ├── custom_button.dart        elevated / outlined / text button
│   │   ├── custom_info.dart          CustomInformation (was notification.dart)
│   │   ├── custom_text.dart
│   │   ├── post_action_button.dart
│   │   ├── post_card.dart            PostCard (was newsfeed_card.dart)
│   │   └── user_avatar.dart
│   ├── constants.dart                app name, colors, profile/cover photo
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

---

## Lab Activity 3: discussion

**Lab Activity 3A: Layout Widgets**

### What was added

| Requirement | How it was done |
|---|---|
| New files | `screens/profile_screen.dart` (rebuilt) and `widgets/custom_button.dart` |
| Renames | `newsfeed_card.dart` → `post_card.dart` (`PostCard`), `notification.dart` → `custom_info.dart` (`CustomInformation`) |
| Enhancement 1: my name + asset/network images with fallback | The profile name and the Profile tab's AppBar title are my name. A new `AppImage` widget loads `https://...` values with `Image.network` and anything else with `Image.asset`. An empty value or a failed load shows a fallback: a placeholder for post photos and initials for profile pictures. The newsfeed and notifications use all three cases |
| Enhancement 2: followers and following | `NUM_FOLLOWERS` and `NUM_FOLLOWING` in `models/profile.dart`, shown as "1.3K followers • 312 following" by `formatCount()`. Tapping Follow adds one follower |
| Enhancement 3: wall posts | The Posts tab reuses `PostCard` (the former newsfeed card) with only my posts |
| Enhancement 4: About tab | Reuses `CustomInformation` (the former notification row) with an icon instead of a photo. The entries live in `aboutMe` in `models/profile.dart` |
| Enhancement 5: Photos tab | `GridView.builder` with 3 columns, mixing asset and network photos, plus one empty entry that shows the fallback tile |

### How I integrated the widgets into another screen

The main idea was to make each widget depend only on the data passed into it,
not on the screen it sits in. Then the same widget can be dropped into a new
screen.

- **PostCard** takes a post's values (name, text, date, likes, image), so the
  Profile screen's Posts tab filters `samplePosts` to my posts and builds the
  same cards the newsfeed does. Nothing in the card had to change.
- **CustomInformation** was the notification row. I made its extra parts
  optional: `type` (the badge), `time` and `isRead` only show when given, and
  `icon` can replace the photo. The About tab passes an icon and three lines of
  text, and the notifications keep the badge and the unread dot.
- **CustomButton** puts the button styling in one place. The Follow button
  switches from `elevated` to `outlined` when you tap it, and Message is
  `outlined`.
- **AppImage** is used by PostCard, UserAvatar, the cover photo and the Photos
  grid, so every screen loads asset and network images the same way and gets
  the same fallback.

### Challenges and how I addressed them

- **Renaming without breaking the app.** I used `git mv` so Git keeps the
  history of `post_card.dart` and `custom_info.dart`. Then I let
  `flutter analyze` list every place still using `NewsFeedCard`, `notif.` or
  the old `imagePath` / `avatarPath` fields, and fixed each one.
- **The `Notification` name clash went away.** In Lab 2A I had to import the
  widget `as notif` because Flutter already has a `Notification` class. The new
  name `CustomInformation` doesn't clash, so the prefix is gone.
- **Asset vs network, and empty values.** Without an `errorBuilder`, a missing
  asset or a failed network image shows a red error box and logs an
  exception, and `Image.network` can fail on a bad URL or no internet. `AppImage` checks for empty values first and gives
  both kinds an `errorBuilder`. For profile pictures, `CircleAvatar` draws the
  photo over the initials, so if the photo fails the initials show. My profile
  photo (`assets/images/me.jpg`) uses the same fallback until the file is added.
- **The tabs needed a height.** The lab sample put `TabBarView` in a
  `SizedBox(height: 2000)` inside a `SingleChildScrollView`, which leaves empty
  space or cuts content off. I used `NestedScrollView`: the header scrolls
  away, the Posts/About/Photos bar sticks to the top, and each tab scrolls on
  its own.
- **CustomButton without `must_be_immutable`.** The sample changed
  `widget.buttonType` inside `build()`, which needs `late` fields and an
  `ignore` comment. I used an enum (`ButtonType.elevated / outlined / text`)
  and a `StatelessWidget` with `final` fields, so there is no warning to hide.
- **Overflow with long text.** "1.3K followers • 312 following" and the two
  buttons overflowed on narrow screens with large text. Using `Wrap` instead
  of `Row` moves them to a second line instead.
- **Testing.** `test/app_test.dart` now has 11 tests. The new ones check
  asset/network detection, that empty and broken images fall back instead of
  crashing, `formatCount`, and that the profile shows my name, the counts, a
  working Follow button, the About entries and the GridView.
