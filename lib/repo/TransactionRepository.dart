import 'package:expense_tracker/model/TransactionLog.dart';
import 'package:expense_tracker/services/DatabaseService.dart';

class TransactionRepository {

  static Future<void> insertTransaction(TransactionLog transaction) async{
  final db = await DatabaseService.instance.database;
    await db.insert(
      transactionTbl,
      {
        'username': transaction.username,
        'transaction_type':transaction.transaction_type,
        'amount':transaction.amount,
        'description':transaction.description
      }
    );
  }
  
  static Future<void> updateBalance(int amount, String user, String type, int balance) async{
    final db = await DatabaseService.instance.database;
    String operation;
    if(type == 'Expense'){
      operation = 'balance - $amount';
    }else{
      operation = 'balance + $amount';
    }

    db.rawUpdate('''
      UPDATE users
      SET balance = $operation
      WHERE username = ?
    ''', [user]
    );
  } 
}