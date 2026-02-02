// LESSON 6: ABSTRACT CLASSES
// ============================
//
// An ABSTRACT CLASS is a class that:
// ❌ Cannot be instantiated (you can't create objects from it directly)
// ✅ Can have abstract methods (methods with NO body - just the signature)
// ✅ Can have regular methods (with body)
// ✅ Forces child classes to implement abstract methods
//
// Think of it like:
// 📋 A "template" or "contract" that says:
//    "Any class that extends me MUST implement these methods!"
//
// WHY USE ABSTRACT CLASSES?
// ✅ Define a common interface for a group of related classes
// ✅ Force child classes to implement certain methods
// ✅ Prevent creating objects of incomplete/general types
// ✅ Share code between related classes

// ---------------------------------------------------------
// EXAMPLE 1: Basic Abstract Class
// ---------------------------------------------------------

// The 'abstract' keyword makes this class abstract
abstract class Animal {
  String name;

  Animal(this.name);

  // ABSTRACT METHOD - has NO body! Just a signature.
  // Child classes MUST implement this!
  void makeSound();

  // ABSTRACT METHOD - child classes must implement
  void move();

  // REGULAR METHOD - has a body, works normally
  // Child classes inherit this (can override if needed)
  void sleep() {
    print('$name is sleeping... 💤');
  }

  void eat() {
    print('$name is eating... 🍽️');
  }
}

// Dog MUST implement makeSound() and move()
class Dog extends Animal {
  Dog(String name) : super(name);

  @override
  void makeSound() {
    print('$name says: Woof! Woof! 🐕');
  }

  @override
  void move() {
    print('$name is running on four legs! 🏃');
  }
}

// Cat MUST also implement makeSound() and move()
class Cat extends Animal {
  Cat(String name) : super(name);

  @override
  void makeSound() {
    print('$name says: Meow! 🐱');
  }

  @override
  void move() {
    print('$name is sneaking quietly... 🐈');
  }
}

// ---------------------------------------------------------
// EXAMPLE 2: Shape Calculator (Classic Example)
// ---------------------------------------------------------

abstract class Shape {
  String color;

  Shape(this.color);

  // Abstract methods - each shape calculates these differently!
  double getArea();
  double getPerimeter();

  // Regular method - same for all shapes
  void describe() {
    print('A $color shape');
    print('  Area: ${getArea().toStringAsFixed(2)}');
    print('  Perimeter: ${getPerimeter().toStringAsFixed(2)}');
  }
}

class Circle extends Shape {
  double radius;

  Circle(String color, this.radius) : super(color);

  @override
  double getArea() {
    return 3.14159 * radius * radius;
  }

  @override
  double getPerimeter() {
    return 2 * 3.14159 * radius;
  }
}

class Rectangle extends Shape {
  double width;
  double height;

  Rectangle(String color, this.width, this.height) : super(color);

  @override
  double getArea() {
    return width * height;
  }

  @override
  double getPerimeter() {
    return 2 * (width + height);
  }
}

class Square extends Shape {
  double side;

  Square(String color, this.side) : super(color);

  @override
  double getArea() {
    return side * side;
  }

  @override
  double getPerimeter() {
    return 4 * side;
  }
}

// ---------------------------------------------------------
// EXAMPLE 3: Payment System
// ---------------------------------------------------------

abstract class PaymentProcessor {
  String merchantName;

  PaymentProcessor(this.merchantName);

  // Abstract methods - each payment type handles these differently
  bool processPayment(double amount);
  void refund(double amount);
  String getTransactionId();

  // Regular method - same for all
  void printReceipt(double amount) {
    print('=== Receipt ===');
    print('Merchant: $merchantName');
    print('Amount: \$${amount.toStringAsFixed(2)}');
    print('Transaction: ${getTransactionId()}');
    print('===============');
  }
}

class CreditCardProcessor extends PaymentProcessor {
  String cardNumber;

  CreditCardProcessor(String merchantName, this.cardNumber)
    : super(merchantName);

  @override
  bool processPayment(double amount) {
    String last4 = cardNumber.substring(cardNumber.length - 4);
    print('💳 Processing \$$amount on card ending in $last4');
    return true; // Simulate success
  }

  @override
  void refund(double amount) {
    print('💳 Refunding \$$amount to card');
  }

  @override
  String getTransactionId() {
    return 'CC-${DateTime.now().millisecondsSinceEpoch}';
  }
}

class CryptoProcessor extends PaymentProcessor {
  String walletAddress;

  CryptoProcessor(String merchantName, this.walletAddress)
    : super(merchantName);

  @override
  bool processPayment(double amount) {
    print('🪙 Sending $amount crypto to $walletAddress');
    return true;
  }

  @override
  void refund(double amount) {
    print('🪙 Refunding $amount crypto');
  }

  @override
  String getTransactionId() {
    return 'CRYPTO-${DateTime.now().millisecondsSinceEpoch}';
  }
}

// ---------------------------------------------------------
// EXAMPLE 4: Game Character System
// ---------------------------------------------------------

abstract class GameCharacter {
  String name;
  int health;
  int level;

  GameCharacter(this.name, {this.health = 100, this.level = 1});

  // Abstract methods - each character type attacks differently
  void attack();
  void specialAbility();

  // Regular methods - same for all characters
  void takeDamage(int damage) {
    health -= damage;
    print('$name took $damage damage! Health: $health');
    if (health <= 0) {
      print('$name has been defeated! ☠️');
    }
  }

  void levelUp() {
    level++;
    health += 20;
    print('🎉 $name leveled up to level $level!');
  }

  void showStats() {
    print('$name - Level: $level, Health: $health');
  }
}

class Warrior extends GameCharacter {
  int strength;

  Warrior(String name, {this.strength = 15}) : super(name, health: 150);

  @override
  void attack() {
    print('⚔️ $name swings sword for $strength damage!');
  }

  @override
  void specialAbility() {
    print('🛡️ $name uses Shield Bash! Stuns enemy!');
  }
}

class Mage extends GameCharacter {
  int mana;

  Mage(String name, {this.mana = 100}) : super(name, health: 80);

  @override
  void attack() {
    print('🔥 $name casts Fireball for 25 damage!');
    mana -= 10;
  }

  @override
  void specialAbility() {
    print('❄️ $name casts Blizzard! Freezes all enemies!');
    mana -= 30;
  }
}

class Archer extends GameCharacter {
  int arrows;

  Archer(String name, {this.arrows = 20}) : super(name, health: 100);

  @override
  void attack() {
    if (arrows > 0) {
      print('🏹 $name shoots an arrow! Arrows left: ${--arrows}');
    } else {
      print('$name is out of arrows!');
    }
  }

  @override
  void specialAbility() {
    print('🎯 $name uses Multi-Shot! Hits 3 targets!');
    arrows -= 3;
  }
}

// ---------------------------------------------------------
// KEY POINTS:
// ---------------------------------------------------------
//
// 1. Use 'abstract' keyword before 'class'
// 2. Abstract methods have NO body (no curly braces)
// 3. Cannot create objects from abstract class directly
// 4. Child classes MUST implement all abstract methods
// 5. Abstract classes CAN have regular methods with body
// 6. Great for defining a "contract" that children must follow
