import 'package:digital_wallet/user_account.dart';
import 'package:digital_wallet/payment_method.dart';

void main() {
  // 1. Create the account
  var myAccount = UserAccount("Osama");
  print("Initial Balance: \$${myAccount.balance}\n");
  
  // 2. Instantiate the specific payment objects
  var myVisa = CreditCard("4111222233334444");
  var myPayPal = PayPal("osama.dev@example.com");

  // 3. Test Polymorphism
  // The exact same method handles both objects seamlessly
  myAccount.fundAccount(myVisa, 50.0);
  myAccount.fundAccount(myPayPal, 150.0);
}