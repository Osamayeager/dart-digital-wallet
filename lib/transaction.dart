import 'package:uuid/uuid.dart';

class Transaction {
  final String transactionId = Uuid().v4();
  final double amount;
  final DateTime timestamp = DateTime.now();
  final String description;

  Transaction.deposit(this.amount, this.description);
  Transaction.withdrawal(double withdrawalAmount, this.description)
    : amount = -withdrawalAmount;
}
