import 'dart:io';

void main() {
  Map<String, int> menu = {
    'Koshary large': 40,
    'Rice pudding': 20,
    'Pepsi': 15,
    'Hummus extra': 5,
  };

  List<String> orderedItems = [];

  int total = 0;

  String? mostExpensiveItem;
  int highestPrice = 0;

  for (var entry in menu.entries) {
    stdout.write('${entry.key} (${entry.value} EGP) - qty? ');

    int quantity = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    if (quantity > 0) {
      orderedItems.add('${entry.key} x$quantity');

      total += entry.value * quantity;

      if (entry.value > highestPrice) {
        highestPrice = entry.value;
        mostExpensiveItem = entry.key;
      }
    }
  }

  if (total > 200) {
    total = (total * 0.9).round();
  }

  print('----- RECEIPT -----');
  print('Items: $orderedItems');
  print('Total: $total EGP');

  stdout.write('Paid: ');
  int paid = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  if (paid < total) {
    print('Insufficient payment!');
    return;
  }

  int change = paid - total;

  print('Paid: $paid -> Change: $change');

  int notes50 = change ~/ 50;
  change %= 50;

  int notes10 = change ~/ 10;
  change %= 10;

  int notes5 = change ~/ 5;
  change %= 5;

  int notes1 = change;

  print(
    'Change in notes: 50 x $notes50, '
    '10 x $notes10, 5 x $notes5, 1 x $notes1',
  );

  if (mostExpensiveItem != null) {
    print('Most expensive ordered item: $mostExpensiveItem');
  }
}
