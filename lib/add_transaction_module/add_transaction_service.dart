import 'package:my_expenses/database_helper.dart';

class AddTransactionService {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  Future<int> insertTransaction(Map<String, dynamic> transaction) async {
    final db = await _dbHelper.database;
    return await db.insert('transactions', transaction);
  }
}
