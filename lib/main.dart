import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_expenses/database_helper.dart';
import 'package:my_expenses/splash_module/splash_screen.dart';
import 'package:my_expenses/theme_controller.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // ✅ Flutter binding init

  // ✅ Desktop ke liye
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ThemeController themeController = Get.put(ThemeController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return GetMaterialApp(
        // ✅ return add kiya
        title: 'Expense Tracker',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            primary: const Color.fromARGB(255, 25, 161, 179),
            tertiary: Colors.blue.shade700,
            secondary: Colors.white,
            onSecondary: Colors.black,
          ),
        ),
        darkTheme: ThemeData.dark(), // ✅ dark mode support
        themeMode: themeController.theme,
        home: SplashScreen(),
      );
    });
  }
}
