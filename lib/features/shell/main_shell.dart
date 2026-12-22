import 'package:flutter/material.dart';
import '../home/home_screen.dart';
import '../prayer_times/prayer_times_screen.dart';
import '../adhan/adhan_screen.dart';
import '../adhkar/adhkar_screen.dart';
import '../hadith/hadith_screen.dart';
import '../qibla/qibla_screen.dart';
import '../calendar/calendar_screen.dart';
import '../settings/permissions_screen.dart';

class MainShell extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const MainShell({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  void _openPage(Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onNavigateTab: (i) => setState(() => _selectedIndex = i)),
      const PrayerTimesScreen(),
      const AdhanScreen(),
      const AdhkarScreen(),
      PermissionsScreen(
        isDark: widget.isDark,
        onToggleTheme: widget.onToggleTheme,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'مِيقَات | MIQAT PRO',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'تبديل المظهر',
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1D513C), Color(0xFF071C15)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('☾ مِيقَات',
                      style: TextStyle(
                          fontSize: 28,
                          color: Color(0xFFF0D99F),
                          fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('MIQAT PRO · تطبيق أندرويد متكامل',
                      style: TextStyle(color: Color(0xFFA4B6AA))),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.menu_book),
              title: const Text('الأحاديث النبوية'),
              onTap: () {
                Navigator.pop(context);
                _openPage(const HadithScreen());
              },
            ),
            ListTile(
              leading: const Icon(Icons.explore),
              title: const Text('اتجاه القبلة'),
              onTap: () {
                Navigator.pop(context);
                _openPage(const QiblaScreen());
              },
            ),
            ListTile(
              leading: const Icon(Icons.calendar_month),
              title: const Text('التقويم الهجري والميلادي'),
              onTap: () {
                Navigator.pop(context);
                _openPage(const CalendarScreen());
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.security),
              title: const Text('مركز الأذونات (فوق التطبيقات)'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _selectedIndex = 4);
              },
            ),
          ],
        ),
      ),
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'الرئيسية'),
          NavigationDestination(
              icon: Icon(Icons.access_time),
              selectedIcon: Icon(Icons.access_time_filled),
              label: 'المواقيت'),
          NavigationDestination(
              icon: Icon(Icons.volume_up_outlined),
              selectedIcon: Icon(Icons.volume_up),
              label: 'الأذان'),
          NavigationDestination(
              icon: Icon(Icons.auto_stories_outlined),
              selectedIcon: Icon(Icons.auto_stories),
              label: 'الأذكار'),
          NavigationDestination(
              icon: Icon(Icons.shield_outlined),
              selectedIcon: Icon(Icons.shield),
              label: 'الأذونات'),
        ],
      ),
    );
  }
}
