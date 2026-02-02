// LESSON 12: EXTENSIONS
// ======================
//
// PROBLEM: You want to add a method to a class you don't own. 🔒
// - You want to add a `.capitalize()` method to Dart's `String` class.
// - You want to add a `.format()` method to Dart's `DateTime` class.
//
// BUT: You can't edit the `String` class file. It belongs to Dart!
//
// SOLUTION: EXTENSIONS! ✨
// Extensions let you "extend" existing classes with new functionality
// WITHOUT using inheritance or modifying the original class.
//
// SYNTAX:
// extension [Name] on [Type] {
//   // Your new methods here
// }

// ---------------------------------------------------------
// EXAMPLE 1: String Extension (Adding methods to 'String')
// ---------------------------------------------------------

extension StringManipulation on String {
  // Now every String in your app has this method!
  String capitalize() {
    if (this.isEmpty) return this;
    // 'this' refers to the string instance itself ("hello")
    return this[0].toUpperCase() + this.substring(1);
  }

  // Another useful helper
  bool get isEmail {
    return this.contains('@') && this.contains('.');
  }
}

// ---------------------------------------------------------
// EXAMPLE 2: Integer Extension (Adding methods to 'int')
// ---------------------------------------------------------

extension NumberHelpers on int {
  // Get the squared value
  int get squared => this * this;

  // Repeat a string N times
  String repeat(String text) {
    return text * this;
  }

  // Format as duration (e.g., 90 minutes -> "1h 30m")
  String toDurationString() {
    int hours = this ~/ 60;
    int minutes = this % 60;
    return '${hours}h ${minutes}m';
  }
}

// ---------------------------------------------------------
// EXAMPLE 3: List Extension (Adding methods to 'List')
// ---------------------------------------------------------

// Generic extension (works on ANY list type T)
extension ListHelpers<T> on List<T> {
  // Get the middle item safely
  T? get middleItem {
    if (this.isEmpty) return null;
    return this[this.length ~/ 2];
  }

  // Swap first and last items
  void swapEnds() {
    if (this.length < 2) return;
    T first = this.first;
    this.first = this.last;
    this.last = first;
  }
}

// ---------------------------------------------------------
// FLUTTER PREVIEW: Extensions are HUGE in Flutter!
// ---------------------------------------------------------
/*
   In Flutter, you'll see extensions used often for layout:
   
   extension PaddingHelper on Widget {
     Widget paddingAll(double value) {
       return Padding(padding: EdgeInsets.all(value), child: this);
     }
   }
   
   Usage: Text('Hello').paddingAll(16.0);  <-- So clean! ✨
*/
