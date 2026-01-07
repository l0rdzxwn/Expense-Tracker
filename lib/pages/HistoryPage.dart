import 'package:expense_tracker/services/TransactionServices.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/model/TransactionLog.dart';

class HistoryPage extends StatelessWidget {
  HistoryPage({super.key, required this.username});
  String username;
  
  
  @override
  Widget build(BuildContext context) {
    // Dummy Data
    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: FutureBuilder(
        future: TransactionLog.fetchTransaction(username),
        builder: (context, snapshot) {
          final transactions = snapshot.data ?? [];

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: transactions.length,
            separatorBuilder: (c, i) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final tx = transactions[index];
              final isExpense = (tx.transaction_type) == 'Expense' ? true : false;
          
              return ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                leading: CircleAvatar(
                  backgroundColor: isExpense ? Colors.red.withOpacity(0.1) : Colors.green.withOpacity(0.1),
                  child: Icon(
                    isExpense ? Icons.arrow_downward : Icons.arrow_upward,
                    color: isExpense ? Colors.red : Colors.green,
                  ),
                ),
                title: Text(tx.description, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(tx.username),
                trailing: Text(
                  "${isExpense ? '-' : '+'}\$${(tx.amount).abs()}",
                  style: TextStyle(
                    color: isExpense ? Colors.red : Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              );
            },
          );
        }
      ),
    );
  }
}