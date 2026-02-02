// LESSON 2: CONSTRUCTORS
// ========================
//
// In Lesson 1, we created robots like this:
//
//   Robot robot1 = Robot();
//   robot1.name = 'Optimuss';
//   robot1.color = 'Red';
//
// That's 3 lines of code just to create one robot! 😓
//
// CONSTRUCTORS let us create objects FASTER and EASIER!
//
// Think of a CONSTRUCTOR as a "Factory Worker" who builds the object for you.
// Instead of building an empty robot and then adding details,
// the constructor builds a complete robot in ONE step!

// ---------------------------------------------------------
// DEFINING THE CLASS WITH A CONSTRUCTOR
// ---------------------------------------------------------

class Car {
  // Properties (data about the car)
  String brand;
  String color;
  int year;

  // THIS IS A CONSTRUCTOR! 🏗️
  // It has the SAME NAME as the class.
  // It runs automatically when you create a new object.
  // The parameters (brand, color, year) are the values you want to set.

  Car(this.brand, this.color, this.year) {
    // The 'this.brand' means "the brand property of THIS car object"
    // Dart automatically assigns the values for us!
    print('🏭 Constructor is building a $color $brand from $year...');
  }

  // Method to display car info
  void displayInfo() {
    print('🚗 This is a $color $brand from $year.');
  }

  void honk() {
    print('$brand goes BEEP BEEP! 🎺');
  }
}