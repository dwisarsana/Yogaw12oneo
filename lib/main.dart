import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'screens/home_screen.dart';
import 'screens/production_screen.dart';
import 'screens/history_screen.dart';
import 'screens/settings_screen.dart';
import 'mock/mock_data.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const YogaRoomAIApp());
}

class YogaRoomAIApp extends StatelessWidget {
  const YogaRoomAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'Yoga Room AI',
      theme: CupertinoThemeData(
        primaryColor: YogaColors.sageGreen,
        scaffoldBackgroundColor: YogaColors.softSand,
        textTheme: CupertinoTextThemeData(
          primaryColor: YogaColors.deepCharcoal,
        ),
      ),
      home: AppRoot(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  int currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ProductionScreen(),
    const HistoryScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        backgroundColor: YogaColors.warmLinen.withOpacity(0.95),
        activeColor: YogaColors.sageGreen,
        inactiveColor: YogaColors.earthClay,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.house_fill),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.plus_circle_fill),
            label: 'Create',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.time_solid),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.settings_solid),
            label: 'Settings',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        return _screens[index];
      },
    );
  }
}
