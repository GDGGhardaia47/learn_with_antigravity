// LESSON 5: POLYMORPHISM
// =======================
//
// POLYMORPHISM means "many forms" - one thing can take different forms!
//
// In OOP, it means:
// - A variable of parent type can hold objects of child types
// - The same method name can behave differently for different classes
//
// Think of it like:
// 🎮 A "play" button - but what happens depends on what's playing:
//    - On music app → plays music
//    - On video app → plays video
//    - On game → starts the game
//
// WHY USE POLYMORPHISM?
// ✅ Write flexible, reusable code
// ✅ Handle different objects in a uniform way
// ✅ Easily add new types without changing existing code

// ---------------------------------------------------------
// EXAMPLE 1: Basic Polymorphism - Same Method, Different Behavior
// ---------------------------------------------------------

class Animal {
  String name;

  Animal(this.name);

  // This method will be OVERRIDDEN by each animal type
  void makeSound() {
    print('$name makes a sound...');
  }

  void move() {
    print('$name is moving...');
  }
}

class Dog extends Animal {
  Dog(String name) : super(name);

  @override
  void makeSound() {
    print('$name says: Woof! Woof! 🐕');
  }

  @override
  void move() {
    print('$name is running on 4 legs! 🏃');
  }
}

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

class Bird extends Animal {
  Bird(String name) : super(name);

  @override
  void makeSound() {
    print('$name says: Tweet! Tweet! 🐦');
  }

  @override
  void move() {
    print('$name is flying in the sky! 🦅');
  }
}

// ---------------------------------------------------------
// EXAMPLE 2: Using Parent Type to Hold Child Objects
// ---------------------------------------------------------

// This function accepts ANY Animal - Dog, Cat, Bird, etc.!
void performAction(Animal animal) {
  print('\n--- ${animal.name}\'s Turn ---');
  animal.makeSound(); // Calls the CORRECT version for each animal!
  animal.move();
}

// ---------------------------------------------------------
// EXAMPLE 3: List of Different Types
// ---------------------------------------------------------

// You can put Dogs, Cats, and Birds all in ONE list!
// Because they're all Animals!
List<Animal> createZoo() {
  return [
    Dog('Buddy'),
    Cat('Whiskers'),
    Bird('Tweety'),
    Dog('Max'),
    Cat('Luna'),
  ];
}

// ---------------------------------------------------------
// EXAMPLE 4: Shapes - Another Classic Example
// ---------------------------------------------------------

class Shape {
  String color;

  Shape(this.color);

  double getArea() {
    return 0; // Base class - no specific shape
  }

  void describe() {
    print('A $color shape with area: ${getArea()}');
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
  void describe() {
    print(
      '🔵 A $color circle with radius $radius and area: ${getArea().toStringAsFixed(2)}',
    );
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
  void describe() {
    print('🟩 A $color rectangle (${width}x$height) with area: ${getArea()}');
  }
}

class Triangle extends Shape {
  double base;
  double height;

  Triangle(String color, this.base, this.height) : super(color);

  @override
  double getArea() {
    return 0.5 * base * height;
  }

  @override
  void describe() {
    print(
      '🔺 A $color triangle (base: $base, height: $height) with area: ${getArea()}',
    );
  }
}

// Function that works with ANY shape!
double calculateTotalArea(List<Shape> shapes) {
  double total = 0;
  for (Shape shape in shapes) {
    total += shape.getArea(); // Each shape calculates its own area!
  }
  return total;
}

// ---------------------------------------------------------
// EXAMPLE 5: Payment Methods
// ---------------------------------------------------------

class PaymentMethod {
  String ownerName;

  PaymentMethod(this.ownerName);

  void pay(double amount) {
    print('Processing payment of \$$amount for $ownerName...');
  }
}

class CreditCard extends PaymentMethod {
  String cardNumber;

  CreditCard(String ownerName, this.cardNumber) : super(ownerName);

  @override
  void pay(double amount) {
    String last4 = cardNumber.substring(cardNumber.length - 4);
    print('💳 Charging \$$amount to Credit Card ending in $last4');
  }
}

class PayPal extends PaymentMethod {
  String email;

  PayPal(String ownerName, this.email) : super(ownerName);

  @override
  void pay(double amount) {
    print('📧 Sending \$$amount via PayPal to $email');
  }
}

class BankTransfer extends PaymentMethod {
  String bankAccount;

  BankTransfer(String ownerName, this.bankAccount) : super(ownerName);

  @override
  void pay(double amount) {
    print('🏦 Transferring \$$amount to bank account $bankAccount');
  }
}

// Function that works with ANY payment method!
void processPayment(PaymentMethod method, double amount) {
  print('\n--- Processing Payment ---');
  method.pay(amount); // Calls the correct pay() for each type!
  print('✅ Payment completed!');
}

// ---------------------------------------------------------
// KEY POINTS:
// ---------------------------------------------------------
//
// 1. POLYMORPHISM = "Many Forms" - same method, different behavior
// 2. Parent type variable can hold child objects
// 3. When you call a method, the CHILD's version runs (if overridden)
// 4. You can put different child types in ONE list if they share a parent
// 5. Functions can accept a parent type and work with ALL child types
// 6. This makes your code flexible and easy to extend!
