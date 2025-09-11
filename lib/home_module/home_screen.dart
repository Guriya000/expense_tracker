import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:my_expenses/add_transaction_module/add_transaction_screen.dart';
import 'package:my_expenses/theme_controller.dart';
import 'home_controller.dart';

class HomeScreen extends StatelessWidget {
  final HomeController homeController = Get.put(HomeController());
  final ThemeController themeController = Get.put(ThemeController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Theme.of(context).colorScheme.primary, Colors.white],
            transform: GradientRotation(1),
          ),
        ),
        child: Column(
          children: [
            // ✅ Balance Card
            Card(
              color: Colors.white,
              margin: const EdgeInsets.all(16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Text(
                      "Current Balance",
                      style: GoogleFonts.aDLaMDisplay(
                        letterSpacing: 1,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "PKR ${homeController.balance.value.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              "Income",
                              style: GoogleFonts.aDLaMDisplay(
                                color: Colors.green,
                              ),
                            ),
                            Text(
                              "PKR ${homeController.totalIncome.value.toStringAsFixed(2)}",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "Expense",
                              style: GoogleFonts.aDLaMDisplay(
                                color: Colors.red,
                              ),
                            ),
                            Text(
                              "PKR ${homeController.totalExpense.value.toStringAsFixed(2)}",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // ✅ Transactions List
            Expanded(
              child: homeController.transactions.isEmpty
                  ? Center(
                      child: Text(
                        "No transactions yet",
                        style: GoogleFonts.aDLaMDisplay(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: homeController.transactions.length,
                      itemBuilder: (context, index) {
                        final tx = homeController.transactions[index];
                        final DateTime parsedDate = DateTime.parse(tx['date']);
                        final String formattedDate = DateFormat(
                          'yyyy-MMM-dd',
                        ).format(parsedDate);
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: ListTile(
                              tileColor: Colors.white,
                              leading: Icon(
                                tx['type'] == "income"
                                    ? Icons.arrow_downward
                                    : Icons.arrow_upward,
                                color: tx['type'] == "income"
                                    ? Colors.green
                                    : Colors.red,
                              ),

                              title: Text(
                                "${tx['title']}",
                                style: GoogleFonts.aDLaMDisplay(
                                  color: themeController.isDark.value
                                      ? Theme.of(
                                          context,
                                        ).colorScheme.onSecondary
                                      : Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              subtitle: Row(
                                children: [
                                  Text(
                                    tx['amount'].toString(),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue.shade700,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    formattedDate,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      Icons.edit,
                                      color: Colors.blue.shade700,
                                    ),
                                    onPressed: () async {
                                      final result = await Get.to(
                                        () => AddTransactionScreen(
                                          isEdit: true,
                                          transaction: tx,
                                        ),
                                      );
                                      if (result == true) {
                                        homeController.loadTransactions();
                                      }
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                    onPressed: () async {
                                      await homeController.deleteTransaction(
                                        tx['id'],
                                      );
                                      Get.snackbar(
                                        backgroundColor: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                        duration: Duration(seconds: 1),
                                        "Deleted",

                                        "Transaction removed",
                                        colorText: Colors.black,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      );
    });
  }
}
