// LESSON 4: INHERITANCE
// =======================
//
// INHERITANCE allows you to create a NEW class based on an EXISTING class.
// The new class gets all the properties and methods from the existing class!
//
// Think of it like:
// - You inherit traits from your parents (eye color, height, etc.)
// - A car inherits features from a general "Vehicle" (wheels, engine, etc.)
//
// WHY USE INHERITANCE?
// ✅ Reuse code (don't repeat yourself!)
// ✅ Create specialized versions of general things
// ✅ Organize your code better
//
// KEY TERMS:
// - PARENT CLASS (Base/Super class) = The original class
// - CHILD CLASS (Derived/Sub class) = The new class that inherits

// ---------------------------------------------------------
// EXAMPLE 1: Simple Inheritance - Animals
// ---------------------------------------------------------

// PARENT CLASS - The general "Animal"
class Animal {
  String name;
  int age;

  Animal(this.name, this.age) {
    print('🐾 Animal created: $name');
  }

  void eat() {
    print('$name is eating...');
  }

  void sleep() {
    print('$name is sleeping... 💤');
  }
}

// CHILD CLASS - Inherits from Animal
// 'extends' is the keyword that means "inherit from"
class Dog extends Animal {
  String breed;

  // Constructor for Dog
  // 'super' calls the parent (Animal) constructor
  Dog(String name, int age, this.breed) : super(name, age) {
    print('🐕 Dog created: $name is a $breed');
  }

  // Dog has ALL the methods from Animal (eat, sleep)
  // PLUS its own unique method:
  void bark() {
    print('$name says: Woof! Woof! 🐶');
  }
}

// Another CHILD CLASS
class Cat extends Animal {
  String color;

  Cat(String name, int age, this.color) : super(name, age) {
    print('🐱 Cat created: $name is $color');
  }

  // Cat also has eat() and sleep() from Animal
  // PLUS its own unique method:
  void meow() {
    print('$name says: Meow! 🐱');
  }
}

// ---------------------------------------------------------
// EXAMPLE 2: Method Overriding
// ---------------------------------------------------------

class Bird extends Animal {
  String featherColor;

  Bird(String name, int age, this.featherColor) : super(name, age) {
    print('🦜 Bird created: $name with $featherColor feathers');
  }

  // Birds eat differently than other animals
  // We OVERRIDE the parent's eat() method
  // '@override' is optional but recommended
  @override
  void eat() {
    print('$name is pecking at seeds... 🌾');
  }

  void fly() {
    print('$name is flying high! 🦅');
  }
}

// ---------------------------------------------------------
// EXAMPLE 3: Multi-Level Inheritance - Vehicles
// ---------------------------------------------------------

// GRANDPARENT CLASS
class Vehicle {
  String brand;
  int year;

  Vehicle(this.brand, this.year);

  void start() {
    print('$brand vehicle is starting...');
  }

  void stop() {
    print('$brand vehicle is stopping...');
  }
}

// PARENT CLASS (inherits from Vehicle)
class Car extends Vehicle {
  int doors;

  Car(String brand, int year, this.doors) : super(brand, year);

  void drive() {
    print('$brand car is driving... 🚗');
  }
}

// CHILD CLASS (inherits from Car, which inherits from Vehicle!)
// SportsCar has everything from Car AND Vehicle
class SportsCar extends Car {
  int topSpeed;

  SportsCar(String brand, int year, int doors, this.topSpeed)
    : super(brand, year, doors);

  void turboBoost() {
    print('$brand is using turbo boost! Top speed: $topSpeed km/h 🏎️💨');
  }

  // Override the drive method
  @override
  void drive() {
    print('$brand sports car is speeding on the highway! 🏎️');
  }
}

// ---------------------------------------------------------
// EXAMPLE 4: Using 'super' keyword
// ---------------------------------------------------------

class Employee {
  String name;
  double salary;

  Employee(this.name, this.salary);

  void work() {
    print('$name is working...');
  }

  void showInfo() {
    print('Employee: $name, Salary: \$$salary');
  }
}

class Manager extends Employee {
  int teamSize;

  Manager(String name, double salary, this.teamSize) : super(name, salary);

  void manageTea() {
    print('$name is managing a team of $teamSize people');
  }

  // Override showInfo but also use the parent's version!
  @override
  void showInfo() {
    super.showInfo(); // Call parent's showInfo first
    print('Team Size: $teamSize');
    print('Role: Manager 👔');
  }
}

// ---------------------------------------------------------
// KEY POINTS:
// ---------------------------------------------------------
//
// 1. Use 'extends' to inherit from a parent class
// 2. Use 'super' to call the parent's constructor or methods
// 3. Child class gets ALL properties and methods from parent
// 4. Child can add its own unique properties and methods
// 5. Child can override parent's methods with @override
// 6. Use 'super.methodName()' to call parent's version of a method
