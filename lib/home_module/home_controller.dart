import 'package:get/get.dart';
import 'package:my_expenses/database_helper.dart';
import 'package:my_expenses/statistic_module/stats_controller.dart';

class HomeController extends GetxController {
  var transactions = [].obs;
  var balance = 0.0.obs;
  var totalIncome = 0.0.obs;
  var totalExpense = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    loadTransactions();
  }

  // ✅ Saare transactions load karo
  Future<void> loadTransactions() async {
    final db = await DatabaseHelper().database;
    final data = await db.query("transactions", orderBy: "date DESC");
    transactions.value = data;

    // ✅ Balance, Income, Expense calculate
    double income = 0.0;
    double expense = 0.0;

    for (var tx in data) {
      final amount = (tx['amount'] is int)
          ? (tx['amount'] as int).toDouble()
          : double.tryParse(tx['amount'].toString()) ?? 0.0;

      if (tx['type'] == "income") {
        income += amount;
      } else {
        expense += amount;
      }
    }

    totalIncome.value = income;
    totalExpense.value = expense;
    balance.value = income - expense;
  }

  // ✅ Naya transaction add karo
  Future<void> addTransaction(Map<String, dynamic> tx) async {
    final db = await DatabaseHelper().database;
    await db.insert("transactions", tx);
    await loadTransactions(); // turant refresh hoga
    Get.find<StatisticsController>().fetchStatistics();
  }

  // ✅ Transaction delete karo
  Future<void> deleteTransaction(int id) async {
    final db = await DatabaseHelper().database;
    await db.delete("transactions", where: "id = ?", whereArgs: [id]);
    await loadTransactions(); // refresh list
    Get.find<StatisticsController>().fetchStatistics();
  }

  // ✅ Transaction update karo
  Future<void> updateTransaction(Map<String, dynamic> updatedTx) async {
    final db = await DatabaseHelper().database;
    await db.update(
      "transactions",
      updatedTx,
      where: "id = ?",
      whereArgs: [updatedTx['id']],
    );
    await loadTransactions();
    Get.find<StatisticsController>().fetchStatistics();
  }
}
