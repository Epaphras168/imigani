import 'package:flutter/material.dart';
import '../theme.dart';
import 'generate_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

/// Hosts the 3 bottom-tab screens: Igitabu (Home), Andika (Generate),
/// Konti (Profile). IndexedStack keeps all three alive so switching tabs
/// doesn't lose scroll position or form input.
class MainTabsScreen extends StatefulWidget {
  const MainTabsScreen({super.key});

  @override
  State<MainTabsScreen> createState() => _MainTabsScreenState();
}

class _MainTabsScreenState extends State<MainTabsScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        onCreateStory: () => setState(() => _index = 1),
        onOpenProfile: () => setState(() => _index = 2),
      ),
      const GenerateScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.duskSurface,
          border: Border(top: BorderSide(color: AppColors.line, width: 1)),
        ),
        child: BottomNavigationBar(
          currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.bone,
          unselectedItemColor: AppColors.boneMuted,
          selectedLabelStyle: AppFont.workSans(size: 11, weight: FontWeight.w600),
          unselectedLabelStyle: AppFont.workSans(size: 11),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.menu_book_outlined), label: 'Igitabu'),
            BottomNavigationBarItem(icon: Icon(Icons.edit_outlined), label: 'Andika'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Konti'),
          ],
        ),
      ),
    );
  }
}
