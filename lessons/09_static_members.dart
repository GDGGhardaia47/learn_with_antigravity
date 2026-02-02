// LESSON 9: STATIC MEMBERS
// =========================
//
// So far, all our variables belonged to OBJECTS (instances).
// - robot1 has a name.
// - robot2 has a different name.
//
// STATIC members belong to the CLASS ITSELF.
// - They are shared by ALL objects.
// - You don't need to create an object to use them.
//
// KEYWORD: `static`
//
// THINK OF IT LIKE:
// - Instance Variable: Your personal bank balance (Unique to you).
// - Static Variable:   The Bank's Interest Rate (Same for everyone).

// ---------------------------------------------------------
// EXAMPLE 1: Static Variables (Shared Memory)
// ---------------------------------------------------------

class Calculator {
  // Static variable: Shared by everyone
  static double pi = 3.14159;

  // Static Constant: Cannot be changed
  static const int maxValue = 1000;
}

class Counter {
  // Instance variable: Each object has its own copy
  int localCount = 0;

  // Static variable: Only ONE copy exists for the whole app
  static int globalCount = 0;

  void increment() {
    localCount++;
    globalCount++;
    print('Local: $localCount, Global: $globalCount');
  }
}

// ---------------------------------------------------------
// EXAMPLE 2: Static Methods (Utility Functions)
// ---------------------------------------------------------
// You call these directly on the Class, not an object.
// Good for helper functions that don't need object data.

class MathHelper {
  // We can call this as MathHelper.square(5)
  // No need to do: MathHelper m = MathHelper(); m.square(5);
  static int square(int number) {
    return number * number;
  }

  static double calculateArea(double radius) {
    return Calculator.pi * radius * radius;
  }
}

// ---------------------------------------------------------
// EXAMPLE 3: Real World Use Case - Configuration/Settings
// ---------------------------------------------------------

class AppConfig {
  static String appName = 'My Awesome App';
  static String version = '1.0.0';
  static bool isDarkMode = false;

  static void printConfig() {
    print('App: $appName (v$version), DarkMode: $isDarkMode');
  }
}

// ---------------------------------------------------------
// RULES OF STATIC
// ---------------------------------------------------------
/*
   1. Static methods can ONLY access other Static variables.
      - They CANNOT access specialized instance variables (like 'this.name').
      - Why? Because 'this' doesn't exist in a static context!
      
   2. Instance methods CAN access Static variables.
      - Regular functions can read global/static data just fine.
*/

class Employee {
  static int totalEmployees = 0; // Static
  String name; // Instance

  Employee(this.name) {
    totalEmployees++; // Increment every time a new Employee is created
    print(' hired! Total employees: $totalEmployees');
  }

  // Static method
  static void showTotal() {
    print('Total Staff: $totalEmployees');
    // print(name); // ❌ ERROR! Static method doesn't know whose name to print!
  }
}
