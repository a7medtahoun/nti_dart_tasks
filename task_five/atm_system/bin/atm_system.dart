import 'dart:io';

double balance = 1000;

List<String> history = [];

void deposit(double amount) {
  if (amount <= 0) {
    print('Invalid amount!');
    return;
  }

  balance += amount;

  history.add('Deposit: $amount');

  print('Deposit successful. Balance: $balance');
}

bool withdraw(double amount) {
  if (amount <= 0) {
    print('Invalid amount!');
    return false;
  }

  if (amount > balance) {
    print('Insufficient balance. Your balance is $balance');
    return false;
  }

  balance -= amount;

  history.add('Withdraw: $amount');

  print('Withdrawal successful. Balance: $balance');

  return true;
}

double fee(double amount) => amount * 0.01;

void transfer({
  required String toAccount,
  required double amount,
  String? note,
}) {
  if (amount <= 0) {
    print('Invalid amount!');
    return;
  }

  double transferFee = fee(amount);

  double totalAmount = amount + transferFee;

  if (totalAmount > balance) {
    print('Insufficient balance!');
    return;
  }

  balance -= totalAmount;

  String operation =
      'Transfer $amount to $toAccount (fee $transferFee)';

  if (note != null) {
    operation += ' - note: $note';
  }

  history.add(operation);

  print('Transferred $amount to $toAccount (fee $transferFee)');

  if (note != null) {
    print('Note: $note');
  }
}

void main() {
  int choice;

  do {
    print('''
1 Deposit
2 Withdraw
3 Transfer
4 Balance
5 History
0 Exit
''');

    stdout.write('> ');

    choice = int.tryParse(stdin.readLineSync() ?? '') ?? -1;

    switch (choice) {
      case 1:
        try {
          stdout.write('Amount: ');
          double amount = double.parse(stdin.readLineSync() ?? '');

          deposit(amount);
        } catch (e) {
          print('Please enter a number');
        }
        break;

      case 2:
        try {
          stdout.write('Amount: ');
          double amount = double.parse(stdin.readLineSync() ?? '');

          withdraw(amount);
        } catch (e) {
          print('Please enter a number');
        }
        break;

      case 3:
        try {
          stdout.write('To account: ');
          String account = stdin.readLineSync() ?? '';

          stdout.write('Amount: ');
          double amount = double.parse(stdin.readLineSync() ?? '');

          stdout.write('Note (optional): ');
          String noteInput = stdin.readLineSync() ?? '';

          transfer(
            toAccount: account,
            amount: amount,
            note: noteInput.isEmpty ? null : noteInput,
          );
        } catch (e) {
          print('Please enter a number');
        }
        break;

      case 4:
        print('Your balance: $balance');
        break;

      case 5:
        print('----- HISTORY -----');

        for (var operation in history) {
          print(operation);
        }
        break;

      case 0:
        print('Bye');
        break;

      default:
        print('Invalid choice!');
    }
  } while (choice != 0);
}