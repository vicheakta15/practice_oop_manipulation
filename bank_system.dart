class BankAccount {
  int id;
  String owner;
  double balance;

  BankAccount(this.id, this.owner, [this.balance = 0]);

  void credit(double amount) {
    balance += amount;
  }

  void withdraw(double amount) {
    if (balance - amount < 0) {
      print('Not enough money!');
    } else {
      balance -= amount;
    }
  }
}

class Bank {
  List<BankAccount> accounts = [];

  BankAccount createAccount(int id, String owner) {
    for (var acc in accounts) {
      if (acc.id == id) {
        print('Account ID already exists!');
        return acc;
      }
    }
    var newAcc = BankAccount(id, owner);
    accounts.add(newAcc);
    return newAcc;
  }
}

void main() {
  var bank = Bank();
  var a1 = bank.createAccount(1, 'Bob');
  a1.credit(500);
  a1.withdraw(200);
  print(a1.balance);
}
