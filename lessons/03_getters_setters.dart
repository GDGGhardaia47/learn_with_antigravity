// LESSON 3: GETTERS AND SETTERS
// ================================
//
// In previous lessons, we could directly access and change properties:
//   car.price = 999;
//   car.price = -50;  // Oops! Negative price? That's a problem! 😱
//
// GETTERS and SETTERS let you CONTROL how properties are accessed and changed.
//
// Think of them as:
// - GETTER = A "security guard" who lets you READ a value
// - SETTER = A "security guard" who lets you WRITE a value (with rules!)
//
// They act like doors with guards who check things before letting you in/out!

// ---------------------------------------------------------
// EXAMPLE 1: Basic Getters and Setters
// ---------------------------------------------------------

class BankAccount {
  String ownerName;
  double
  _balance; // The underscore '_' makes it PRIVATE (can't access directly)

  BankAccount(this.ownerName, this._balance) {
    print('🏦 Account created for $ownerName with \$${_balance}');
  }

  // GETTER - Lets you READ the balance
  // You use it like a property: account.balance
  double get balance {
    print('🔍 Checking balance...');
    return _balance;
  }

  // SETTER - Lets you CHANGE the balance (with validation!)
  // You use it like a property: account.balance = 100
  set balance(double newBalance) {
    if (newBalance < 0) {
      print('❌ Error: Balance cannot be negative!');
      return; // Don't change the balance
    }
    print('✅ Balance updated from \$$_balance to \$$newBalance');
    _balance = newBalance;
  }

  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print('💰 Deposited \$$amount. New balance: \$$_balance');
    }
  }
}

// ---------------------------------------------------------
// EXAMPLE 2: Calculated Getters
// ---------------------------------------------------------

class Rectangle {
  double width;
  double height;

  Rectangle(this.width, this.height);

  // GETTER that CALCULATES a value on the fly!
  // You don't store 'area', you calculate it when someone asks for it
  double get area {
    return width * height;
  }

  // Another calculated getter
  double get perimeter {
    return 2 * (width + height);
  }

  // You can even have a getter that returns a description
  String get description {
    return 'Rectangle: ${width}x${height}, Area: $area';
  }
}

// ---------------------------------------------------------
// EXAMPLE 3: Smart Setters with Validation
// ---------------------------------------------------------

class Person {
  String _name;
  int _age;
  String _email;

  Person(this._name, this._age, this._email);

  // GETTER for name
  String get name => _name; // Short syntax!

  // SETTER for name (with validation)
  set name(String newName) {
    if (newName.isEmpty) {
      print('❌ Name cannot be empty!');
      return;
    }
    _name = newName;
    print('✅ Name updated to: $_name');
  }

  // GETTER for age
  int get age => _age;

  // SETTER for age (with validation)
  set age(int newAge) {
    if (newAge < 0 || newAge > 150) {
      print('❌ Invalid age! Must be between 0 and 150');
      return;
    }
    _age = newAge;
    print('✅ Age updated to: $_age');
  }

  // GETTER for email
  String get email => _email;

  // SETTER for email (with validation)
  set email(String newEmail) {
    if (!newEmail.contains('@')) {
      print('❌ Invalid email! Must contain @');
      return;
    }
    _email = newEmail;
    print('✅ Email updated to: $_email');
  }

  // Calculated getter - returns if person is an adult
  bool get isAdult {
    return _age >= 18;
  }

  // Calculated getter - returns a greeting
  String get greeting {
    return isAdult ? 'Hello Mr./Ms. $_name' : 'Hi $_name!';
  }
}

// ---------------------------------------------------------
// EXAMPLE 4: Temperature Converter
// ---------------------------------------------------------

class Temperature {
  double _celsius;

  Temperature(this._celsius);

  // GETTER for Celsius
  double get celsius => _celsius;

  // SETTER for Celsius
  set celsius(double value) {
    _celsius = value;
  }

  // GETTER for Fahrenheit (calculated from Celsius)
  double get fahrenheit {
    return (_celsius * 9 / 5) + 32;
  }

  // SETTER for Fahrenheit (converts to Celsius for storage)
  set fahrenheit(double value) {
    _celsius = (value - 32) * 5 / 9;
  }

  void display() {
    print('🌡️ Temperature: ${_celsius}°C = ${fahrenheit}°F');
  }
}
