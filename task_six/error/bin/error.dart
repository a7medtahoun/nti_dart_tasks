void main() {
  var prices = [50, 30, 20];

  var total = 0;

  for (int i = 0; i < prices.length; i++) {
    total += prices[i];
  }

  print('Total: $total');

  dynamic count = 5;
  count = 'five';

  print(count);

  print(prices[2]);
  String? coupon;
  print(coupon?.length);
  print(coupon ?? 'No coupon');

  double avg = total / prices.length;
  if (avg > 30 && avg < 40) {
    print('medium price');
  }
}
