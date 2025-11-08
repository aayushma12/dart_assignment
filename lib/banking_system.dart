// Banking System OOP Challenge
// Demonstrates all four OOP principles: Encapsulation, Inheritance, Polymorphism, Abstraction

// ----------------------------------------------------------
// 1. Abstract class - common structure for all account types
// ----------------------------------------------------------
abstract class BankAccount {
  // Private fields (Encapsulation)
  int _accountNumber;
  String _holderName;
  double _balance;

  // Constructor
  BankAccount(this._accountNumber, this._holderName, this._balance);

  // Getters and Setters (Encapsulation)
  int get accountNumber => _accountNumber;
  String get holderName => _holderName;
  double get balance => _balance;

  set balance(double value) {
    if (value >= 0) {
      _balance = value;
    } else {
      print("Balance cannot be negative!");
    }
  }

  // Abstract methods - must be implemented by subclasses
  void deposit(double amount);
  void withdraw(double amount);

  // Common method to display account info
  void displayInfo() {
    print("Account No: $_accountNumber | Holder: $_holderName | Balance: \$$_balance");
  }
}

// ----------------------------------------------------------
// 2. Interface for interest-bearing accounts
// ----------------------------------------------------------
abstract class InterestBearing {
  void calculateInterest();
}

// ----------------------------------------------------------
// 3. SavingsAccount class
// Minimum balance: $500, 2% interest, 3 withdrawals/month
// ----------------------------------------------------------
class SavingsAccount extends BankAccount implements InterestBearing {
  int _withdrawCount = 0;

  SavingsAccount(int accNo, String name, double balance)
      : super(accNo, name, balance);

  @override
  void deposit(double amount) {
    balance += amount;
    print("Deposited \$${amount}. New balance: \$${balance}");
  }

  @override
  void withdraw(double amount) {
    if (_withdrawCount >= 3) {
      print("Withdrawal limit reached for this month!");
      return;
    }
    if (balance - amount < 500) {
      print("Cannot withdraw! Minimum balance of \$500 required.");
      return;
    }
    balance -= amount;
    _withdrawCount++;
    print("Withdrawn \$${amount}. Remaining balance: \$${balance}");
  }

  @override
  void calculateInterest() {
    double interest = balance * 0.02;
    balance += interest;
    print("2% interest added: \$${interest}. New balance: \$${balance}");
  }
}

// ----------------------------------------------------------
// 4. CheckingAccount class
// No minimum balance, $35 overdraft fee if balance < 0
// ----------------------------------------------------------
class CheckingAccount extends BankAccount {
  CheckingAccount(int accNo, String name, double balance)
      : super(accNo, name, balance);

  @override
  void deposit(double amount) {
    balance += amount;
    print("Deposited \$${amount}. New balance: \$${balance}");
  }

  @override
  void withdraw(double amount) {
    balance -= amount;
    if (balance < 0) {
      balance -= 35; // Overdraft fee
      print("Overdraft! \$35 fee applied. Current balance: \$${balance}");
    } else {
      print("Withdrawn \$${amount}. Remaining balance: \$${balance}");
    }
  }
}

// ----------------------------------------------------------
// 5. PremiumAccount class
// Minimum balance: $10,000, 5% interest, unlimited withdrawals
// ----------------------------------------------------------
class PremiumAccount extends BankAccount implements InterestBearing {
  PremiumAccount(int accNo, String name, double balance)
      : super(accNo, name, balance);

  @override
  void deposit(double amount) {
    balance += amount;
    print("Deposited \$${amount}. New balance: \$${balance}");
  }

  @override
  void withdraw(double amount) {
    if (balance - amount < 10000) {
      print("Cannot go below minimum balance of \$10,000!");
    } else {
      balance -= amount;
      print("Withdrawn \$${amount}. Remaining balance: \$${balance}");
    }
  }

  @override
  void calculateInterest() {
    double interest = balance * 0.05;
    balance += interest;
    print("5% interest added: \$${interest}. New balance: \$${balance}");
  }
}

// ----------------------------------------------------------
// 6. Bank class to manage all accounts
// Handles creation, search, transfers, and reporting
// ----------------------------------------------------------
class Bank {
  List<BankAccount> accounts = [];

  // Add a new account to the bank
  void createAccount(BankAccount account) {
    accounts.add(account);
    print("Account created for ${account.holderName}");
  }

  // Find an account by account number
  BankAccount? findAccount(int accNo) {
    for (var acc in accounts) {
      if (acc.accountNumber == accNo) return acc;
    }
    print("Account not found!");
    return null;
  }

  // Transfer funds between two accounts
  void transfer(int from, int to, double amount) {
    var sender = findAccount(from);
    var receiver = findAccount(to);
    if (sender != null && receiver != null) {
      sender.withdraw(amount);
      receiver.deposit(amount);
      print("Transferred \$${amount} from ${sender.holderName} to ${receiver.holderName}");
    }
  }

  // Display all accounts in the bank
  void showAllAccounts() {
    print("\nAll Bank Accounts:");
    for (var acc in accounts) {
      acc.displayInfo();
    }
  }
}

// ----------------------------------------------------------
// 7. Main function to test all functionality
// ----------------------------------------------------------
void main() {
  Bank bank = Bank();

  // Create accounts
  var s1 = SavingsAccount(101, "Aayushma", 1000);
  var c1 = CheckingAccount(102, "Ayush", 200);
  var p1 = PremiumAccount(103, "Dipa", 15000);

  // Register accounts in bank
  bank.createAccount(s1);
  bank.createAccount(c1);
  bank.createAccount(p1);

  // Test Savings Account
  print("\n--- Savings Account ---");
  s1.deposit(500);
  s1.withdraw(200);
  s1.calculateInterest();

  // Test Checking Account
  print("\n--- Checking Account ---");
  c1.withdraw(300);
  c1.deposit(1000);

  // Test Premium Account
  print("\n--- Premium Account ---");
  p1.calculateInterest();

  // Transfer funds between accounts
  bank.transfer(101, 103, 300);

  // Display summary of all accounts
  bank.showAllAccounts();
}
