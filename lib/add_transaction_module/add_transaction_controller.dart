import 'package:get/get.dart';
import 'package:my_expenses/database_helper.dart';

class AddTransactionController extends GetxController {
  var title = ''.obs;
  var amount = 0.0.obs;
  var type = 'expense'.obs;

  Future<void> saveTransaction() async {
    if (title.value.isEmpty || amount.value <= 0) {
      Get.snackbar("Error", "Please enter valid data");
      return;
    }

    final tx = {
      'title': title.value,
      'amount': amount.value,
      'type': type.value,
      'date': DateTime.now().toIso8601String(),
    };

    final db = await DatabaseHelper().database;
    await db.insert("transactions", tx);

    // ✅ Pehle snackbar show karo
    Get.snackbar(
      "Added",
      "Transaction added successfully",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.colorScheme.primary.withOpacity(0.2),
      colorText: Get.theme.colorScheme.onPrimary,
      duration: const Duration(seconds: 2),
    );

    // ✅ Thoda delay dekar screen band karo
    Future.delayed(const Duration(milliseconds: 500), () {
      Get.back(result: true);
    });
  }

  Future<void> updateTransaction(Map<String, dynamic> updatedTx) async {
    final db = await DatabaseHelper().database;
    await db.update(
      "transactions",
      updatedTx,
      where: "id = ?",
      whereArgs: [updatedTx['id']],
    );

    // ✅ Snackbar for update
    Get.snackbar(
      "Updated",
      "Transaction updated successfully",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.colorScheme.primary.withOpacity(0.2),
      colorText: Get.theme.colorScheme.onPrimary,
      duration: const Duration(seconds: 2),
    );

    Future.delayed(const Duration(milliseconds: 500), () {
      Get.back(result: true);
    });
  }
}
