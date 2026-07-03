import 'dart:io';

List<String> accountHolders = [];
List<int> accountNumbers = [];
List<double> accountBalances = [];
int count = 0;
bool isRunning = true;
void main() {
  // print("I am going to be profitable!");
  displayMenu();
}

void displayMenu() {
  while (isRunning) {
    print("=================================");
    print("      BANK MANAGEMENT SYSTEM     ");
    print("=================================");
    String menu = '''
    1. Create Account
    2. View accounts
    3. Deposit Money
    4. Withdraw Money
    5. Transfer Money
    6. Search Account
    7. Delete Account
    8. Bank Statistics
    9. Exit
  ''';
    print(menu);
    print("Choose an option: ");
    int? option = int.tryParse(stdin.readLineSync()!);
    if (option == null) {
      print("Invalid number(must be intenger)!");
      return;
    }
    switch (option) {
      case 1:
        createAccount();
        break;
      case 2:
        viewAccount();
        break;
      case 3:
        depositMoney();
        break;
      case 4:
        withdrawMoney();
        break;
      case 5:
        transferMoney();
        break;
      case 6:
        searchAccount();
        break;
      case 7:
        deleteAccount();
        break;
      case 8:
        showStatistics();
        break;
      case 9:
        print("Thank you for being with us!");
        isRunning = false;
        break;
      default:
        print("Invalid option!");
    }
  }
}

void createAccount() {
  print("Enter account holder name: ");
  String? name = stdin.readLineSync();
  if (name!.trim().isEmpty) {
    print("Name should not be empty!");
    return;
  }

  print("Enter initial balance");
  double? balance = double.tryParse(stdin.readLineSync()!);
  if (balance == null || balance < 0) {
    print("You must have an initial balance.");
    return;
  }

  int id = 1000 + count + 1;
  accountHolders.add(name);
  accountNumbers.add(id);
  accountBalances.add(balance);
  count++;
  print("Account created successfully.");
  print("+-------------+");
  print("| id: $id    |");
  print("+-------------+");
}

void viewAccount() {
  if (accountHolders.isEmpty) {
    print("No accounts available.");
    return;
  }
  for (int i = 0; i < accountHolders.length; i++) {
    print("==========================");
    print("Account #${i + 1}");
    print("Holder: ${accountHolders[i]}");
    print("Account Number: ${accountNumbers[i]}");
    print("Balance: \$${accountBalances[i]}");
  }
}

void depositMoney() {
  print("Enter account number: ");
  int? number = int.tryParse(stdin.readLineSync()!);
  if (number == null) {
    print("Must be a number!");
    return;
  }
  int index = accountNumbers.indexOf(number);
  if (index == -1) {
    print("No account found!");
    return;
  }
  double? amount = 0;
  do {
    print("Enter amount:");
    amount = double.tryParse(stdin.readLineSync()!);
    if (amount == null) {
      print("Invalid number!");
      amount = 0;
    }
  } while (amount <= 0);
  accountBalances[index] += amount;
  print("==========================");
  print("Deposit Successful.");
  print("New Balance : ${accountBalances[index]}");
}

void withdrawMoney() {
  print("Enter account number: ");
  int? number = int.tryParse(stdin.readLineSync()!);
  if (number == null) {
    print("Must be a number!");
    return;
  }
  int index = accountNumbers.indexOf(number);
  if (index == -1) {
    print("No account found!");
    return;
  }
  double? amount = 0;
  do {
    print("Enter amount:");
    amount = double.tryParse(stdin.readLineSync()!);
    if (amount == null) {
      print("Invalid number!");
      amount = 0;
    } else if (amount > accountBalances[index]) {
      print("Insufficient funds.");
      amount = 0;
    }
  } while (amount <= 0);
  accountBalances[index] -= amount;
  print("==========================");
  print("Withdrawal Successful.");
  print("Remaining Balance ${accountBalances[index]}");
}

void transferMoney() {
  int senderIndex = existAccount("Sender Account Number: ");
  int receiverIndex = existAccount("Receiver Account Number: ");
  if (senderIndex == receiverIndex) {
    print("You cannot transfer on the same account.");
    return;
  }
  double? amount = 0;
  int trials = 3;
  do {
    print("Transfer amount:");
    amount = double.tryParse(stdin.readLineSync()!);
    if (amount == null) {
      print("Invalid number(left ${--trials} trials).");
      amount = 0;
    } else if (amount > accountBalances[senderIndex]) {
      print("Insufficient funds(left ${--trials} trials).");
      amount = 0;
    }
    if (trials == 0) {
      print("Try then later!");
      return;
    }
  } while (amount <= 0);
  accountBalances[senderIndex] -= amount;
  accountBalances[receiverIndex] += amount;
  print("=========================");
  print("Transfer Successful.");
  print("Sender balance: ${accountBalances[senderIndex]}");
  print("Receiver balance: ${accountBalances[receiverIndex]}");
}

void searchAccount() {
  int index = existAccount("Enter account number: ");
  if (index != -1) {
    print("==========================");
    print("Account Found");
    print("Holder :${accountHolders[index]}");
    print("Account Number: ${accountNumbers[index]}");
    print("Balance: \$${accountBalances[index]}");
  }
}

void deleteAccount() {
  int index = existAccount("Enter account number: ");
  if (index != -1) {
    print("Are you sure?(Y/N)");
    String? answer = stdin.readLineSync()!.toLowerCase();
    if (answer.isNotEmpty && "y" == answer[0]) {
      accountHolders.removeAt(index);
      accountBalances.removeAt(index);
      accountNumbers.removeAt(index);
      print("Account deleted successfully!");
    } else {
      print("Try later");
      return;
    }
  }
}

void showStatistics() {
  print("==============================");
  print("Total Accounts: ${accountNumbers.length}");
  double max = accountBalances.first;
  double min = accountBalances.first;
  double sum = 0;
  for (double balance in accountBalances) {
    if (balance > max) max = balance;
    if (balance < min) min = balance;
    sum += balance;
  }
  print("Highest Balance: \$$max");
  print("Lowest Balance : \$$min");
  print(
    "Average Balance: \$${(sum / accountBalances.length).toStringAsFixed(2)}",
  );
  print("Total Money In Bank: \$$sum");
  print("==============================");
}

int existAccount(String message) {
  print(message);
  int? number = int.tryParse(stdin.readLineSync()!);
  if (number == null) {
    print("Must be a number!");
    return -1;
  }
  int index = accountNumbers.indexOf(number);
  if (index == -1) {
    print("No account found!");
    return -1;
  }
  return index;
}
