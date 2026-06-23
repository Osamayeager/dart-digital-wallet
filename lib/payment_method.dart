abstract class PaymentMethod {
  final String methodName;

  PaymentMethod(this.methodName);

  bool processPayment(double amount); 
}

// 2. Concrete Implementation A
class CreditCard extends PaymentMethod {
  final String cardNumber;

  // Passes the name "Credit Card" up to the parent
  CreditCard(this.cardNumber) : super("Credit Card");

  @override
  bool processPayment(double amount) {
    String last4 = cardNumber.length >= 4 
        ? cardNumber.substring(cardNumber.length - 4) 
        : cardNumber;
        
    print("Processing \$$amount on Visa ending in $last4...");
    
    // Simulate a successful network request
    return true; 
  }
}

class PayPal extends PaymentMethod {
  final String emailAddress;

  // Passes the name "PayPal" up to the parent
  PayPal(this.emailAddress) : super("PayPal");

  @override
  bool processPayment(double amount) {
    print("Routing \$$amount to PayPal server for account: $emailAddress...");
    
    return true; 
  }
}