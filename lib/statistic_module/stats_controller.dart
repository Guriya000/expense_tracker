import 'package:get/get.dart';
import 'package:my_expenses/database_helper.dart';

class StatisticsController extends GetxController {
  var totalIncome = 0.0.obs;
  var totalExpense = 0.0.obs;
  var monthlyData = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchStatistics();
  }

  Future<void> fetchStatistics() async {
    final db = await DatabaseHelper().database;
    final transactions = await db.query("transactions");

    double income = 0;
    double expense = 0;
    final Map<String, double> monthlyBalance = {};

    for (var tx in transactions) {
      // ✅ amount ko safe double me convert karo
      final amount = double.tryParse(tx["amount"].toString()) ?? 0.0;

      // ✅ date ko safe parse karo
      final dateString = tx["date"]?.toString() ?? "";
      if (dateString.isEmpty) continue;
      final date = DateTime.tryParse(dateString);
      if (date == null) continue;

      final monthKey = "${date.year}-${date.month.toString().padLeft(2, '0')}";

      if (tx["type"] == "income") {
        income += amount;
        monthlyBalance[monthKey] = (monthlyBalance[monthKey] ?? 0) + amount;
      } else {
        expense += amount;
        monthlyBalance[monthKey] = (monthlyBalance[monthKey] ?? 0) - amount;
      }
    }

    totalIncome.value = income;
    totalExpense.value = expense;

    monthlyData.value = monthlyBalance.entries.map((entry) {
      return {"month": entry.key.toString(), "balance": entry.value};
    }).toList();
  }
}
