
import 'dart:ffi';

import 'package:expense_tracker/services/AccountServices.dart';
import 'package:expense_tracker/services/TransactionServices.dart';

final String transactionTbl = 'transaction_history';

class TransactionDatabaseFields{
  static final List<String> fieldNamesTH = [
    transaction_id,username,transaction_type,amount,description
  ];
  static final String transaction_id = 'transaction_id';
  static final String username = 'username';
  static final String transaction_type = 'transaction_type';
  static final String amount = 'amount';
  static final String description = 'description';
}

class TransactionLog {
  String username;
  String transaction_type;
  int amount;
  String description;

  TransactionLog({
    required this.username,
    required this.transaction_type,
    required this.amount,
    required this.description
  });

  static Future<List<TransactionLog>> fetchTransaction(String user) async{
    List<TransactionLog> transactions = [];
    List<Map<String,dynamic>> res = await TransactionServices.fetchTransactions(user);
    for(var row in res){
      transactions.add(
        TransactionLog(
          username: row['username'] as String, 
          transaction_type: row['transaction_type'] as String, 
          amount: row['amount'] as int, 
          description: row['description'] as String
        )
      );
    }
      return transactions;
  }
}
