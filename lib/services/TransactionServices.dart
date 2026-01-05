import 'package:expense_tracker/model/TransactionLog.dart';
import 'package:expense_tracker/repo/TransactionRepository.dart';

class TransactionServices {
  static Future<void> insertTransaction(String username, String type, int amount, String description,int userBalance) async{
    final trans = TransactionLog(
      username: username, 
      transaction_type: type, 
      amount: amount, 
      description: description
    );
    TransactionRepository.insertTransaction(trans);
    TransactionRepository.updateBalance(amount, username, type, userBalance);
  }
}