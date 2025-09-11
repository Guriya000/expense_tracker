import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_expenses/home_module/home_controller.dart';
import 'package:my_expenses/theme_controller.dart';

class AddTransactionScreen extends StatefulWidget {
  final bool isEdit;
  final Map<String, dynamic>? transaction;

  const AddTransactionScreen({this.isEdit = false, this.transaction, Key? key})
    : super(key: key);

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  String _type = "income";

  final HomeController homeController = Get.find<HomeController>();
  final ThemeController themeController = Get.put(ThemeController());

  @override
  void initState() {
    super.initState();
    if (widget.isEdit && widget.transaction != null) {
      _titleController.text = widget.transaction!['title'] ?? '';
      _amountController.text =
          widget.transaction!['amount']?.toString() ?? ''; // ✅ safe parse
      _type = widget.transaction!['type'] ?? 'income';
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _showCustomSnackbar(
    String title,
    String message,
    IconData icon,
    Color bgColor,
    SnackPosition position,
  ) {
    Get.snackbar(
      title,
      message,
      icon: Icon(icon, color: Colors.white),
      snackPosition: position,
      backgroundColor: bgColor,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(12),
      borderRadius: 10,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(
          widget.isEdit ? "Edit Transaction" : "Add Transactions",
          style: GoogleFonts.aDLaMDisplay(
            color: themeController.isDark.value
                ? Theme.of(context).colorScheme.onSecondary
                : Theme.of(context).colorScheme.secondary,
            fontSize: 18,
          ),
        ),
        leading: widget.isEdit
            ? IconButton(
                onPressed: () => Get.back(result: false),
                icon: const Icon(Icons.arrow_back),
              )
            : null,
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Theme.of(context).colorScheme.primary, Colors.white],
            transform: GradientRotation(0.5),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _titleController,
                    enabled: true,
                    cursorColor: Colors.black,
                    cursorHeight: 15,
                    decoration: const InputDecoration(
                      labelText: "Title",

                      labelStyle: TextStyle(color: Colors.black),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                    ),
                    validator: (value) =>
                        value!.isEmpty ? "Please enter a title" : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _amountController,
                    enabled: true,
                    cursorColor: Colors.black,
                    cursorHeight: 15,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Amount",
                      labelStyle: TextStyle(color: Colors.black),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                    ),
                    validator: (value) =>
                        value!.isEmpty ? "Please enter an amount" : null,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _type,
                    decoration: const InputDecoration(
                      labelText: "Type",
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(value: "income", child: Text("Income")),
                      DropdownMenuItem(
                        value: "expense",
                        child: Text("Expense"),
                      ),
                    ],
                    onChanged: (value) => setState(() => _type = value!),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    height: 45,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: const LinearGradient(
                        colors: [Colors.blue, Colors.pink],
                      ),
                    ),
                    child: TextButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          final newTx = {
                            'title': _titleController.text,
                            'amount':
                                double.tryParse(_amountController.text) ?? 0.0,
                            'type': _type,
                            'date': DateTime.now().toIso8601String(),
                          };

                          if (widget.isEdit) {
                            newTx['id'] = widget.transaction!['id'];
                            await homeController.updateTransaction(newTx);

                            _showCustomSnackbar(
                              "Updated",
                              "Transaction updated successfully",
                              Icons.check_circle,
                              Colors.green,
                              SnackPosition.BOTTOM,
                            );

                            Future.delayed(const Duration(seconds: 1), () {
                              Get.back(result: true);
                            });
                          } else {
                            await homeController.addTransaction(newTx);

                            _showCustomSnackbar(
                              "Added",
                              "Transaction added successfully",
                              Icons.add_circle,
                              Colors.blue,
                              SnackPosition.TOP,
                            );

                            _titleController.clear();
                            _amountController.clear();
                            setState(() => _type = "income");

                            Future.delayed(const Duration(seconds: 1), () {
                              Get.back(result: true);
                            });
                          }
                        }
                      },
                      child: Text(
                        widget.isEdit ? "Update" : "Add",
                        style: GoogleFonts.aDLaMDisplay(
                          color: themeController.isDark.value
                              ? Theme.of(context).colorScheme.onSecondary
                              : Theme.of(context).colorScheme.secondary,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
