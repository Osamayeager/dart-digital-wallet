import 'package:digital_wallet/subscription.dart';
import 'package:digital_wallet/payment_method.dart'; 
import 'package:uuid/uuid.dart';

class UserAccount {
  final String accountId = const Uuid().v4();
  final String accountHolder;
  
  double _balance;
  List<Subscription> _activeSubscriptions = [];
  
  UserAccount(this.accountHolder) : _balance = 0;
  UserAccount.withBonus(this.accountHolder, double bonus) : _balance = bonus;

  double get balance => _balance;
  List<Subscription> get activeSubscriptions => List.unmodifiable(_activeSubscriptions);

  void depositFunds({double amount = 0}) {
    _balance += amount;
  }

  void withdrawFunds(double amount) => _balance -= amount;

  void addSubscription(Subscription subscription) {
    _activeSubscriptions.add(subscription);
  }

  void processBilling() {
    double totalDue = 0.0;
    for (Subscription sub in _activeSubscriptions) {
      totalDue += sub.monthlyCost;
      print(" ${sub.serviceName}:  \$${sub.monthlyCost}");
    }
    print("Total: \$${totalDue}");
  }


  void fundAccount(PaymentMethod gateway, double amount) {
    print("Initiating deposit via ${gateway.methodName}...");
    
    bool success = gateway.processPayment(amount);
    
    if (success) {
      depositFunds(amount: amount);
      print("Deposit successful. New balance: \$$_balance\n");
    } else {
      print("Transaction failed.\n");
    }
  }
}