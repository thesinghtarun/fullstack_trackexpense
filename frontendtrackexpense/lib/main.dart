import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:frontendtrackexpense/const/app_theme.dart';
import 'package:frontendtrackexpense/firebase_options.dart';
import 'package:frontendtrackexpense/pages/auth/provider/firebase_auth_controller.dart';
import 'package:frontendtrackexpense/pages/bottom_navigation/provider/bottom_navigation_provider.dart';
import 'package:frontendtrackexpense/pages/splash_screen.dart';
import 'package:frontendtrackexpense/provider/main_controller.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => MainController()),
        ChangeNotifierProvider(create: (context) => BottomNavigationProvider()),
        ChangeNotifierProvider(create: (context) => FirebaseAuthController()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
