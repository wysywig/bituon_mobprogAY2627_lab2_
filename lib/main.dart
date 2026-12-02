import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'constants.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 850),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Bituon Profile',
        theme: ThemeData(
          useMaterial3: false,
          brightness: Brightness.light,
          primaryColor: accentColor,
          colorScheme: const ColorScheme.light(
            primary: accentColor,
            secondary: accentColor,
            surface: backgroundColor,
            onSurface: primaryColor,
          ),
          scaffoldBackgroundColor: backgroundColor,
          dividerColor: dividerColor,
          appBarTheme: const AppBarTheme(
            backgroundColor: lightColor,
            foregroundColor: accentColor,
            elevation: 0,
            centerTitle: false,
            titleTextStyle: TextStyle(
              color: accentColor,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        initialRoute: '/home',
        routes: {
          '/home': (context) => const HomeScreen(),
          '/profile': (context) => const HomeScreen(),
          '/newsfeed': (context) => const HomeScreen(initialIndex: 0),
          '/notifications': (context) => const HomeScreen(initialIndex: 1),
        },
      ),
    );
  }
}
