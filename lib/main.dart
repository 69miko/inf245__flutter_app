import 'package:material_ui/material_ui.dart';

import 'constants.dart';
import 'screens/home_screen.dart';
import 'screens/notification_screen.dart';

void main() {
  runApp(const ConnectApp());
}

class ConnectApp extends StatelessWidget {
  const ConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
  debugShowCheckedModeBanner: false,
  title: appName,

  builder: (BuildContext context, Widget? child) {
  // ignore: deprecated_member_use
  return MaterialUiCompatibilityBridge(child: child!);
},

  // Material localization setup
  localizationsDelegates: GlobalMaterialLocalizations.delegates,
  supportedLocales: const [
    Locale('en'),
  ],

  theme: ThemeData(

        primaryColor: fbPrimary,
        scaffoldBackgroundColor: fbBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: fbPrimary,
        ),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState
    extends State<MainNavigationScreen> {

  int selectedIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    NotificationScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,
        backgroundColor: fbWhite,
        selectedItemColor: fbPrimary,
        unselectedItemColor: fbLightText,
        elevation: 8,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            activeIcon: Icon(Icons.notifications),
            label: 'Notifications',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// Profile Screen
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fbBackground,

      appBar: AppBar(
        backgroundColor: fbWhite,
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: fbPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: fbSecondary,
              child: Icon(
                Icons.person,
                size: 55,
                color: fbPrimary,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Sample User',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: fbText,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Welcome to Connect!',
              style: TextStyle(
                color: fbLightText,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 25,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: fbSecondary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Member of Connect',
                style: TextStyle(
                  color: fbPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}