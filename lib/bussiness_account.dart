import 'user_account.dart';

class BussinessAccount extends UserAccount {
  final String taxId;
  BussinessAccount(this.taxId, super.accountHolder);
  @override
  void withdrawFunds(double amount) {
    // TODO: implement withdrawFunds
    super.withdrawFunds(amount);
    if (balance < 0) {
      super.withdrawFunds(35);
      print("Warning: \$35 Overdraft penalty applied. Current balance: \$$balance");
    }
  }
}
