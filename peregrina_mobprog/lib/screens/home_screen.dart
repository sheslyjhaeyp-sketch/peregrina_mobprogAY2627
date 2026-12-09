import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';
import 'friends_screen.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

/// One tab: its AppBar title, its nav label, its icon and its page.
class _Tab {
  const _Tab(this.title, this.label, this.icon, this.page);
  final String title;
  final String label;
  final IconData icon;
  final Widget page;
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  // Enhancement 3: more BottomNavigationBarItems. Adding a tab is one line.
  static const List<_Tab> _tabs = [
    _Tab(APP_NAME, 'Home', Icons.home, NewsFeedScreen()),
    _Tab('Friends', 'Friends', Icons.people, FriendsScreen()),
    _Tab(
      'Notifications',
      'Notifications',
      Icons.notifications,
      NotificationScreen(),
    ),
    // Lab 3A Enhancement 1: the Profile tab's AppBar shows my name.
    _Tab(CURRENT_USER, 'Profile', Icons.person, ProfileScreen()),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onTappedBar(int index) {
    setState(() => _selectedIndex = index);
    _pageController.jumpToPage(index);
  }

  /// Enhancement 2: dynamic AppBar title.
  /// Home shows the app logo text; the other tabs show their page name.
  Widget _appBarTitle() {
    final isHome = _selectedIndex == 0;
    return CustomText(
      text: _tabs[_selectedIndex].title,
      fontSize: ScreenUtil().setSp(isHome ? 26 : 22),
      color: isHome ? APP_PRIMARY : APP_DARK_PRIMARY,
      fontFamily: 'Klavika',
      fontWeight: FontWeight.bold,
      letterSpacing: isHome ? -0.5 : 0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: APP_BACKGROUND,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shadowColor: APP_LIGHT_PRIMARY,
        elevation: 2,
        title: _appBarTitle(),
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (page) => setState(() => _selectedIndex = page),
        children: [for (final t in _tabs) t.page],
      ),
      bottomNavigationBar: BottomNavigationBar(
        // With 4+ items the default "shifting" type hides the bar's
        // background, so force "fixed".
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        currentIndex: _selectedIndex,
        selectedItemColor: APP_PRIMARY,
        unselectedItemColor: Colors.black45,
        onTap: _onTappedBar,
        items: [
          for (final t in _tabs)
            BottomNavigationBarItem(icon: Icon(t.icon), label: t.label),
        ],
      ),
    );
  }
}
