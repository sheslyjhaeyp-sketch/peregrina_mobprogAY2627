import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:peregrina_mobprog/constants.dart';
import 'package:peregrina_mobprog/main.dart';
import 'package:peregrina_mobprog/models/notification_item.dart';
import 'package:peregrina_mobprog/models/post.dart';
import 'package:peregrina_mobprog/models/profile.dart';
import 'package:peregrina_mobprog/screens/detail_screen.dart';
import 'package:peregrina_mobprog/widgets/app_image.dart';
import 'package:peregrina_mobprog/widgets/custom_info.dart';
import 'package:peregrina_mobprog/widgets/post_card.dart';
import 'package:peregrina_mobprog/widgets/user_avatar.dart';

Future<void> _pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(412, 892);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const TambayanApp());
  await tester.pumpAndSettle();
}

void main() {
  test('there are at least 10 posts and 20 notifications', () {
    expect(samplePosts.length, greaterThanOrEqualTo(10));
    expect(buildSampleNotifications().length, 20);
  });

  test('posts mix photos, placeholders and text-only', () {
    expect(
      samplePosts.where((p) => p.hasImage && hasImageUrl(p.imageUrl)),
      isNotEmpty,
    );
    expect(
      samplePosts.where((p) => p.hasImage && !hasImageUrl(p.imageUrl)),
      isNotEmpty,
    );
    expect(samplePosts.where((p) => !p.hasImage), isNotEmpty);
  });

  test('formatPostDate', () {
    final now = DateTime(2026, 12, 7);
    expect(
      formatPostDate(DateTime(2026, 12, 5, 15, 7), now: now),
      'December 5 at 3:07 PM',
    );
    expect(
      formatPostDate(DateTime(2026, 1, 1, 0, 30), now: now),
      'January 1 at 12:30 AM',
    );
    expect(
      formatPostDate(DateTime(2025, 12, 20, 12, 0), now: now),
      'December 20, 2025 at 12:00 PM',
    );
  });

  testWidgets('AppBar title changes with the selected tab', (tester) async {
    await _pumpApp(tester);
    final appBar = find.byType(AppBar);
    String title() => (tester.widget<Text>(
      find.descendant(of: appBar, matching: find.byType(Text)),
    )).data!;

    expect(title(), APP_NAME);
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    for (final (icon, expected) in [
      (Icons.people, 'Friends'),
      (Icons.notifications, 'Notifications'),
      (Icons.person, CURRENT_USER),
      (Icons.home, APP_NAME),
    ]) {
      await tester.tap(
        find.descendant(
          of: find.byType(BottomNavigationBar),
          matching: find.byIcon(icon),
        ),
      );
      await tester.pumpAndSettle();
      expect(title(), expected);
    }
  });

  testWidgets('newsfeed scrolls to the 10th post', (tester) async {
    await _pumpApp(tester);
    await tester.scrollUntilVisible(
      find.text(samplePosts.last.content),
      300,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text(samplePosts.last.content), findsOneWidget);
  });

  testWidgets(
    'tapping a notification marks it read; mark all clears the count',
    (tester) async {
      await _pumpApp(tester);
      await tester.tap(
        find.descendant(
          of: find.byType(BottomNavigationBar),
          matching: find.byIcon(Icons.notifications),
        ),
      );
      await tester.pumpAndSettle();

      final unread = buildSampleNotifications().where((n) => !n.isRead).length;
      expect(find.text('$unread new'), findsOneWidget);

      // Lab 4A: the tap also opens DetailScreen; go back to the list.
      await tester.tap(find.byType(CustomInformation).first);
      await tester.pumpAndSettle();
      expect(find.byType(DetailScreen), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('${unread - 1} new'), findsOneWidget);

      await tester.tap(find.text('Mark all as read'));
      await tester.pumpAndSettle();
      expect(find.text('All caught up'), findsOneWidget);
    },
  );

  // ------------------------------------------------------------ Lab 3A

  test('asset vs network detection and empty values', () {
    expect(isNetworkUrl('https://picsum.photos/id/0/200/200'), isTrue);
    expect(isNetworkUrl('assets/images/post_lake.jpg'), isFalse);
    expect(hasImageUrl(''), isFalse);
    expect(hasImageUrl('   '), isFalse);
    expect(hasImageUrl(null), isFalse);
    expect(imageProviderFor('https://x.y/a.jpg'), isA<NetworkImage>());
    expect(imageProviderFor('assets/images/post_lake.jpg'), isA<AssetImage>());
    expect(imageProviderFor(''), isNull);
  });

  test('formatCount', () {
    expect(formatCount(312), '312');
    expect(formatCount(1284), '1.3K');
    expect(formatCount(1000), '1K');
    expect(formatCount(2500000), '2.5M');
  });

  test('data uses asset, network and empty image values', () {
    final urls = [
      for (final p in samplePosts) ...[p.imageUrl, p.profileImageUrl],
      for (final n in buildSampleNotifications()) n.imageUrl,
    ];
    expect(urls.whereType<String>().where(isNetworkUrl), isNotEmpty);
    expect(
      urls.whereType<String>().where((u) => u.startsWith('assets/')),
      isNotEmpty,
    );
    expect(urls.where((u) => u == ''), isNotEmpty);
  });

  testWidgets('empty or broken images fall back instead of crashing', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Column(
          children: [
            SizedBox(
              height: 50,
              child: AppImage(url: '', fallback: Text('empty-fallback')),
            ),
            SizedBox(
              height: 50,
              child: AppImage(
                url: 'assets/images/missing.jpg',
                fallback: Text('asset-fallback'),
              ),
            ),
            SizedBox(
              height: 50,
              child: AppImage(
                url: 'https://example.invalid/nope.jpg',
                fallback: Text('network-fallback'),
              ),
            ),
            UserAvatar(name: '', imageUrl: ''),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('empty-fallback'), findsOneWidget);
    expect(find.text('asset-fallback'), findsOneWidget);
    expect(find.text('network-fallback'), findsOneWidget);
    expect(find.text('?'), findsOneWidget); // empty name -> "?"
  });

  testWidgets('profile: name, counts, follow button and three tabs', (
    tester,
  ) async {
    await _pumpApp(tester);
    await tester.tap(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.byIcon(Icons.person),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(CURRENT_USER), findsWidgets);
    expect(find.text(formatCount(NUM_FOLLOWERS)), findsOneWidget);
    expect(find.text(formatCount(NUM_FOLLOWING)), findsOneWidget);

    // Posts tab reuses PostCard with only my posts.
    expect(find.byType(PostCard), findsWidgets);

    // Follow toggles to Following.
    await tester.tap(find.text('Follow'));
    await tester.pumpAndSettle();
    expect(find.text('Following'), findsOneWidget);

    // About tab reuses CustomInformation.
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.text(aboutMe.first.detail), findsOneWidget);
    expect(find.byType(CustomInformation), findsNWidgets(aboutMe.length));

    // Photos tab is a GridView.
    await tester.tap(find.text('Photos'));
    await tester.pumpAndSettle();
    expect(find.byType(GridView), findsOneWidget);
  });

  // ------------------------------------------------------------ Lab 4A

  testWidgets('Enh 1 + 3: tapping a PostCard opens DetailScreen; likes go up', (
    tester,
  ) async {
    await _pumpApp(tester);
    final post = samplePosts.first;

    await tester.tap(find.text(post.content).first);
    await tester.pumpAndSettle();
    final detail = find.byType(DetailScreen);
    expect(detail, findsOneWidget);
    expect(
      find.descendant(of: detail, matching: find.text(post.content)),
      findsOneWidget,
    );

    Finder likes(int n) =>
        find.descendant(of: detail, matching: find.text('$n'));
    expect(likes(post.numOfLikes), findsOneWidget);
    for (var i = 1; i <= 3; i++) {
      await tester.tap(likes(post.numOfLikes + i - 1));
      await tester.pump();
      expect(likes(post.numOfLikes + i), findsOneWidget);
    }

    // Back button returns to the newsfeed.
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(DetailScreen), findsNothing);
  });

  testWidgets('Enh 2: notifications show the photo, or a person icon', (
    tester,
  ) async {
    await _pumpApp(tester);
    await tester.tap(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.byIcon(Icons.notifications),
      ),
    );
    await tester.pumpAndSettle();

    final avatars = tester.widgetList<UserAvatar>(
      find.descendant(
        of: find.byType(CustomInformation),
        matching: find.byType(UserAvatar),
      ),
    );
    expect(avatars.every((a) => a.fallbackIcon == Icons.person), isTrue);
    expect(avatars.where((a) => hasImageUrl(a.imageUrl)), isNotEmpty);
    // Paolo Cruz has no photo -> person icon instead of initials.
    expect(
      find.descendant(
        of: find.byType(CustomInformation),
        matching: find.byIcon(Icons.person),
      ),
      findsWidgets,
    );
  });

  testWidgets('DetailScreen with no photo and 0 likes shows "Like"', (
    tester,
  ) async {
    await _pumpApp(tester);
    final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
    nav.push(
      MaterialPageRoute(
        builder: (_) => const DetailScreen(
          userName: 'Paolo Cruz',
          postContent: 'Text only',
          date: '3h',
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Like'), findsOneWidget);
    expect(find.byType(Image), findsNothing);
    await tester.tap(find.text('Like'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });
}
