class Subscription {
  final String serviceName;
  final double monthlyCost;
  final DateTime nextBillingDate;

  Subscription(this.serviceName, this.monthlyCost, this.nextBillingDate);
}