import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:expense_tracker/model/Account.dart';
import 'package:expense_tracker/services/DatabaseService.dart';

class AccountRepository {

static Future<bool> findAcc(Account acc) async{
    final db = await DatabaseService.instance.database;
    final List<Map<String,dynamic>> data = await db.query(
      tblName,
      columns: DatabaseFields.fieldNames,
      where: '${DatabaseFields.username} = ? AND ${DatabaseFields.password} = ?',
      whereArgs: [acc.username,acc.password] 
    );

    if(data.isNotEmpty){
      return true;
    }else {
      return false;
    }
}

static Future<int> getBalance(Account acc) async{
  int balance = 0;
  final db = await DatabaseService.instance.database;
  final List<Map<String,dynamic>> res = await db.query(
    tblName,
    columns: DatabaseFields.fieldNames,
    where: '${DatabaseFields.username} = ?',
    whereArgs: [acc.username]
  );

  if(res.isNotEmpty){
    balance = res.first['balance'] as int;
  }
  return balance;
}



}