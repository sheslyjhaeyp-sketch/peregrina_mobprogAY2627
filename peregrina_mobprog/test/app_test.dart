import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:peregrina_mobprog/constants.dart';
import 'package:peregrina_mobprog/main.dart';
import 'package:peregrina_mobprog/models/notification_item.dart';
import 'package:peregrina_mobprog/models/post.dart';
import 'package:peregrina_mobprog/widgets/notification.dart' as notif;

Future<void> _pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(412, 892);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const TambayanApp());
  await tester.pumpAndSettle();
}

void main() {
  test('there are 10 posts and 20 notifications', () {
    expect(samplePosts.length, 10);
    expect(buildSampleNotifications().length, 20);
  });

  test('posts mix photos, placeholders and text-only', () {
    expect(
      samplePosts.where((p) => p.hasImage && p.imagePath != null),
      isNotEmpty,
    );
    expect(
      samplePosts.where((p) => p.hasImage && p.imagePath == null),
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
      (Icons.person, 'Profile'),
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

      await tester.tap(find.byType(notif.Notification).first);
      await tester.pumpAndSettle();
      expect(find.text('${unread - 1} new'), findsOneWidget);

      await tester.tap(find.text('Mark all as read'));
      await tester.pumpAndSettle();
      expect(find.text('All caught up'), findsOneWidget);
    },
  );
}
