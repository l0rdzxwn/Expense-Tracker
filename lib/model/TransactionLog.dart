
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
  final String username;
  final String transaction_type;
  final int amount;
  final String description;

  const TransactionLog({
    required this.username,
    required this.transaction_type,
    required this.amount,
    required this.description
  });
}
