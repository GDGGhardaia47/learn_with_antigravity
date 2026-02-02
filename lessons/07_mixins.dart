// LESSON 7: MIXINS
// ==================
//
// PROBLEM: Dart only allows single inheritance.
// Allowed: class Duck extends Bird
// BANNED:  class Duck extends Bird, Swimmer, Flyer  <-- ❌ Multiple Inheritance not allowed!
//
// SOLUTION: MIXINS! 🪄
// Mixins let you reuse a class's code in multiple class hierarchies.
// Think of them as "Abilities" or "Skills" you can stick onto ANY class.
//
// KEYWORDS:
// - `mixin`: Defines the mixin (instead of `class`)
// - `with`:  Applies the mixin to a class
// - `on`:    (Optional) Restricts which classes can use the mixin

// ---------------------------------------------------------
// EXAMPLE 1: Basic Mixins (The "Abilities" System)
// ---------------------------------------------------------

// 1. Define the Mixins (The Skills)
mixin CanFly {
  void fly() {
    print('🦅 Flying high in the sky!');
  }
}

mixin CanSwim {
  void swim() {
    print('🐟 Swimming in the water!');
  }
}

mixin CanRun {
  void run() {
    print('🏃 Running fast on the ground!');
  }
}

// 2. Define a Base Class
class Animal {
  String name;
  Animal(this.name);
}

// 3. create Classes that "Equip" these skills

// A Duck is an Animal that can Swim AND Fly
class Duck extends Animal with CanSwim, CanFly {
  Duck(String name) : super(name);
}

// A Fish is an Animal that can only Swim
class Fish extends Animal with CanSwim {
  Fish(String name) : super(name);
}

// A Human is an Animal that can Run and Swim
class Human extends Animal with CanRun, CanSwim {
  Human(String name) : super(name);
}

// ---------------------------------------------------------
// EXAMPLE 2: Properties in Mixins
// ---------------------------------------------------------

mixin SolarPowered {
  int chargeLevel = 0;

  void charge() {
    chargeLevel = 100;
    print('☀️ Charged deeply by the sun. Level: $chargeLevel%');
  }
}

class Robot with SolarPowered {
  void operate() {
    if (chargeLevel > 0) {
      print('🤖 Robot is working...');
      chargeLevel -= 10;
    } else {
      print('🪫 Robot needs charging!');
    }
  }
}

// ---------------------------------------------------------
// EXAMPLE 3: The "on" Keyword (Restrictions)
// ---------------------------------------------------------

// This mixin can ONLY be used by classes that extend 'Musician'
mixin Pianist on Musician {
  void playPiano() {
    print('🎹 Playing a customized masterpiece ($name is playing)');
  }
}

class Musician {
  String name;
  Musician(this.name);
}

// ✅ Valid: Virtuoso extends Musician, so it can be a Pianist
class Virtuoso extends Musician with Pianist {
  Virtuoso(String name) : super(name);
}

// ❌ Invalid:
// class Programmer with Pianist {}
// Error: Programmer doesn't extend Musician!

// ---------------------------------------------------------
// EXAMPLE 4: Conflict Resolution (The Diamond Problem)
// ---------------------------------------------------------

mixin A {
  void sayHello() => print('Hello from A');
}

mixin B {
  void sayHello() => print('Hello from B');
}

// If both mixins have the same method, the LAST one in the list wins!
class ClassAB with A, B {} // B wins

class ClassBA with B, A {} // A wins

void checkConflict() {
  print('\n--- Conflict Resolution ---');
  ClassAB().sayHello(); // Output: Hello from B
  ClassBA().sayHello(); // Output: Hello from A
}
