import 'package:material_ui/material_ui.dart';
import 'screens/profile/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeMode,
      builder: (context, mode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: Brightness.light,
            colorScheme: .fromSeed(seedColor: Color(0xFFF7F6FB)),
            textTheme: const TextTheme(
              headlineLarge: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF121116),
              ),
              titleLarge: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF121116),
              ),
              bodyMedium: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Color(0xFF121116),
              ),
              bodySmall: TextStyle(
                fontSize: 11,
                height: 1.2,
                color: Color.fromARGB(255, 37, 36, 45),
              ),
            )
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            colorScheme: .fromSeed(seedColor: Color(0xFF121116), brightness: Brightness.dark,),
            textTheme: const TextTheme(
              headlineLarge: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFFF7F6FB),
              ),
              titleLarge: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFFF7F6FB),
              ),
              bodyMedium: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Color(0xFFF7F6FB),
              ),
              bodySmall: TextStyle(
                fontSize: 11,
                height: 1.2,
                color: Color.fromARGB(255, 157, 157, 157),
              ),
            )
          ),
          themeMode: mode,
          home: const ProfileScreen(),
        );
      }
    );
  }
}
