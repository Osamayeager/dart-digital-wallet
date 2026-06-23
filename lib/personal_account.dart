import 'user_account.dart';

class PersonalAccount extends UserAccount {
  PersonalAccount(super.accountHolder);
  @override
  void withdrawFunds(double amount) {
    if (amount > balance) {
      print("Insufficient Funds");
      print("Transaction declined");
    } else {
      super.withdrawFunds(amount);
    }
  }
}
