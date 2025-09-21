import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'fitness_app/fitness_app_theme.dart';
import 'fitness_app/auth/fitness_auth_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(<DeviceOrientation>[
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) => runApp(const FitnessApp()));
}

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
    return MaterialApp(
      title: 'Fitness App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: FitnessAppTheme.nearlyDarkBlue,
        scaffoldBackgroundColor: FitnessAppTheme.background,
        fontFamily: FitnessAppTheme.fontName,
        textTheme: FitnessAppTheme.textTheme,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: FitnessAppTheme.nearlyBlue,
        ),
        dividerColor: FitnessAppTheme.spacer,
      ),
      home: const FitnessAuthScreen(),
    );
  }
}
