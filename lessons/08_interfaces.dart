// LESSON 8: INTERFACES
// ======================
//
// In many languages (Java, C#), there is a special keyword 'interface'.
// In Dart, EVERY CLASS IS AN INTERFACE! 🤯
//
// WHAT IS AN INTERFACE?
// It's a "Contract" or "Blueprint" that defines HOW a class should look.
// When you IMPLEMENT an interface, you promise to rewrite ALL its methods/variables.
//
// KEYWORDS:
// - `implements`: Use this instead of `extends` to treat a class as an interface.
//
// DIFFERENCE: 'EXTENDS' VS 'IMPLEMENTS'
// -----------------------------------------------------
// | Feature        | extends (Inheritance) | implements (Interface) |
// |----------------|-----------------------|------------------------|
// | Reuse Code?    | ✅ YES (Inherits code)| ❌ NO (Must rewrite)   |
// | Multiple?      | ❌ NO (Single only)   | ✅ YES (Multiple!)     |
// | Use it for...  | "Is a..." relationship| "Acts like..." traits  |
// -----------------------------------------------------

// ---------------------------------------------------------
// EXAMPLE 1: Basic Interface (The Contract)
// ---------------------------------------------------------

// We usually use abstract classes as interfaces, but regular classes work too.
abstract class RemoteControl {
  void volumeUp();
  void volumeDown();
}

// TVRemote MUST write its own version of volumeUp and volumeDown
class TVRemote implements RemoteControl {
  @override
  void volumeUp() {
    print('📺 TV Volume: +1');
  }

  @override
  void volumeDown() {
    print('📺 TV Volume: -1');
  }
}

// SpeakerRemote does it differently, but follows the same rules
class SpeakerRemote implements RemoteControl {
  @override
  void volumeUp() {
    print('🔊 BOOM! Speaker gets LOUDER!');
  }

  @override
  void volumeDown() {
    print('🔊 Shhh... Speaker gets quieter.');
  }
}

// ---------------------------------------------------------
// EXAMPLE 2: Multiple Interfaces (The Super Power!)
// ---------------------------------------------------------
// Unlike 'extends', you can 'implement' MANY things!

class Printer {
  void printData(String text) => print('🖨️ Printing: $text');
}

class Scanner {
  void scanData() =>
      print('📄 Scanning document...'); // Body ignored by interface
}

// This machine is BOTH a Printer AND a Scanner
class SmartMachine implements Printer, Scanner {
  // We MUST rewrite (implement) EVERY method from Printer
  @override
  void printData(String text) {
    print('🤖 SmartMachine Printing: $text');
  }

  // We MUST rewrite (implement) EVERY method from Scanner
  @override
  void scanData() {
    print('🤖 SmartMachine Scanning digitized content...');
  }
}

// ---------------------------------------------------------
// EXAMPLE 3: Variables in Interfaces
// ---------------------------------------------------------
// Interfaces force you to override VARIABLES too!

class Car {
  String brand = 'Generic'; // Code ignored when used as interface
  void drive() {}
}

class Ferrari implements Car {
  // We must re-declare the variable
  @override
  String brand = 'Ferrari';

  @override
  void drive() {
    print('🏎️ Vroom! Driving a $brand');
  }
}

// ---------------------------------------------------------
// EXAMPLE 4: Mixing Abstract Class & Interfaces
// ---------------------------------------------------------
// Commonly, we use an Abstract class to define the interface.

abstract class Database {
  void connect();
  void save(String data);
}

class MySQLDatabase implements Database {
  @override
  void connect() => print('🐬 Connected to MySQL');

  @override
  void save(String data) => print('🐬 Saved "$data" to MySQL tables');
}

class FirebaseDatabase implements Database {
  @override
  void connect() => print('🔥 Connected to Firebase');

  @override
  void save(String data) => print('🔥 Saved "$data" to Firebase Cloud');
}

/*
   SUMMARY TRICK:
   - Use `extends` if you want to reuse the parent's code.
   - Use `mixins` (`with`) if you want to reuse code across different families.
   - Use `implements` if you just want to enforce a structural rule (contract).
*/
