import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_expenses/add_transaction_module/add_transaction_screen.dart';
import 'package:my_expenses/home_module/home_screen.dart';
import 'package:my_expenses/statistic_module/stats_screen.dart';
import 'package:my_expenses/theme_controller.dart';

class MainScreen extends StatefulWidget {
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final ThemeController themeController = Get.find<ThemeController>();

  final List<Widget> _screens = [
    HomeScreen(),
    AddTransactionScreen(),
    StatisticsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.primary,
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset("assets/budget.png"),
          ),
          backgroundColor: Colors.transparent,
          title: Text(
            "Expense Tracker",
            style: GoogleFonts.aDLaMDisplay(
              color: themeController.isDark.value
                  ? Theme.of(context).colorScheme.onSecondary
                  : Theme.of(context).colorScheme.secondary,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: IconButton(
                icon: Icon(
                  themeController.isDark.value
                      ? Icons.dark_mode
                      : Icons.light_mode,
                  color: themeController.isDark.value
                      ? Theme.of(context).colorScheme.onSecondary
                      : Theme.of(context).colorScheme.secondary,
                ),
                onPressed: () => themeController.toggleTheme(),
              ),
            ),
          ],
        ),
        body: _screens[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Theme.of(context).colorScheme.secondary,

          // ✅ Icon colors
          selectedItemColor: themeController.isDark.value
              ? Theme.of(context).colorScheme.onSecondary
              : Theme.of(context).colorScheme.primary,
          unselectedItemColor: themeController.isDark.value
              ? Theme.of(context).colorScheme.onSecondary
              : Theme.of(context).colorScheme.tertiary,

          // ✅ Label styles
          selectedLabelStyle: GoogleFonts.aDLaMDisplay(
            color: themeController.isDark.value
                ? Theme.of(context).colorScheme.onSecondary
                : Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: GoogleFonts.aDLaMDisplay(
            color: themeController.isDark.value
                ? Theme.of(context).colorScheme.onSecondary
                : Theme.of(context).colorScheme.tertiary,
          ),

          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.add), label: "Add"),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart),
              label: "Stats",
            ),
          ],
        ),
      );
    });
  }
}
