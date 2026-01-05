import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy Data
    final List<Map<String, dynamic>> transactions = [
      {"title": "Groceries", "amount": -45.00, "date": "Today"},
      {"title": "Freelance Work", "amount": 150.00, "date": "Today"},
      {"title": "Coffee", "amount": -4.50, "date": "Yesterday"},
      {"title": "Gym Membership", "amount": -30.00, "date": "Yesterday"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: transactions.length,
        separatorBuilder: (c, i) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final tx = transactions[index];
          final isExpense = (tx['amount'] as double) < 0;

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            leading: CircleAvatar(
              backgroundColor: isExpense ? Colors.red.withOpacity(0.1) : Colors.green.withOpacity(0.1),
              child: Icon(
                isExpense ? Icons.arrow_downward : Icons.arrow_upward,
                color: isExpense ? Colors.red : Colors.green,
              ),
            ),
            title: Text(tx['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(tx['date']),
            trailing: Text(
              "${isExpense ? '' : '+'}\$${(tx['amount'] as double).abs()}",
              style: TextStyle(
                color: isExpense ? Colors.red : Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          );
        },
      ),
    );
  }
}