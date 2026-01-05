

final String tblName = 'users';

class DatabaseFields{
  static final List<String> fieldNames = [
    id,username,password,balance
  ];

  static final String id = 'id';
  static final String username = 'username';
  static final String password = 'password';
  static final String balance = 'balance';
}

class Account {
  final int? id;
  final String username;
  final String password;
  final int? balance;

  const Account({
    required this.id,
    required this.username,
    required this.password,
    required this.balance
  });

}