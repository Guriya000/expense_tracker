import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'splash_controller.dart';

class SplashScreen extends StatelessWidget {
  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 200,
              width: 300,
              child: Center(child: Image.asset("assets/budget.png")),
            ),

            const SizedBox(height: 20),
            Text(
              "Expense Tracker",
              style: GoogleFonts.aDLaMDisplay(
                fontSize: 26,
                letterSpacing: 1.5,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 20),
            CircularProgressIndicator(
              color: Colors.greenAccent,
            ),
          ],
        ),
      ),
    );
  }
}
