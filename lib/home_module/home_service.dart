class HomeService {
  // abhi dummy data return karenge (later DB attach karenge)
  List<Map<String, dynamic>> getDummyTransactions() {
    return [
      {
        'title': 'Salary',
        'amount': 50000.0,
        'type': 'income',
        'date': '2025-09-01',
      },
      {
        'title': 'Groceries',
        'amount': 8000.0,
        'type': 'expense',
        'date': '2025-09-02',
      },
      {
        'title': 'Electric Bill',
        'amount': 3000.0,
        'type': 'expense',
        'date': '2025-09-04',
      },
    ];
  }
}
