import 'package:expense_tracker/model/Account.dart';
import 'package:expense_tracker/repo/AccountRepository.dart';

class AccountServices {
  static Future<bool> verifyCredentials(String user, String pass) async{
    final acc = Account(
      id: 0, 
      username: user, 
      password: pass, 
      balance: 0
    );
    bool isVerified = await AccountRepository.findAcc(acc);
    return isVerified;
  }

  static Future<int> getBalance(String user) async{
    final acc = Account(
      id: 0, 
      username: user, 
      password: "", 
      balance: 0
    );
    int balance = await AccountRepository.getBalance(acc);
    return balance;
  }
}
