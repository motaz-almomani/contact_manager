import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'contact/screens/contact_list_screen.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_strings.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appTitle,
      theme: AppTheme.lightTheme,
      home: ContactListScreen(),
    );
  }
}
