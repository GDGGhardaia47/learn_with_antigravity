// LESSON 10: ENUMS
// ==================
//
// ENUM (Enumeration) is a special way to define a FIXED LIST of underlying values.
//
// PROBLEM: using strings or numbers for options is dangerous.
// - user.gender = "Male"; user.gender = "male"; user.gender = "M";  <-- Messy! 🤮
// - status = 1 (Active); status = 2 (Inactive); status = 99 (??);   <-- Confusing! 😵
//
// SOLUTION: Enums!
// - user.gender = Gender.male;
// - status = Status.active;
//
// BENEFITS:
// ✅ Strict Type Safety (No typos possible like "maile").
// ✅ Readable Code (Words instead of magic numbers).
// ✅ Auto-complete support in editors.

// ---------------------------------------------------------
// EXAMPLE 1: Basic Enum
// ---------------------------------------------------------

enum Day { monday, tuesday, wednesday, thursday, friday, saturday, sunday }

void checkDay(Day today) {
  if (today == Day.saturday || today == Day.sunday) {
    print('Let\'s relax! It is the weekend. 🏖️');
  } else {
    print('Time to work! 💼');
  }
}

// ---------------------------------------------------------
// EXAMPLE 2: Enums in Switch Statements (Best Friends!)
// ---------------------------------------------------------

enum TrafficLight { red, yellow, green }

String getAction(TrafficLight light) {
  switch (light) {
    case TrafficLight.red:
      return 'STOP! 🛑';
    case TrafficLight.yellow:
      return 'Get Ready... ⚠️';
    case TrafficLight.green:
      return 'GO! 🟢';
    // No need for 'default' if you cover all cases! Dart checks this for you!
  }
}

// ---------------------------------------------------------
// EXAMPLE 3: Enhanced Enums (Advanced - Dart 2.17+)
// ---------------------------------------------------------
// Enums can now have Fields, Methods, and Constructors! 🤯

enum Planet {
  mercury(planetType: 'Terrestrial', moons: 0),
  earth(planetType: 'Terrestrial', moons: 1),
  mars(planetType: 'Terrestrial', moons: 2),
  jupiter(planetType: 'Gas Giant', moons: 79); // Semicolon needed here

  // Enum properties (Must be final)
  final String planetType;
  final int moons;

  // Enum Constructor (Must be const)
  const Planet({required this.planetType, required this.moons});

  // Enum Method
  bool hasLife() {
    return this == Planet.earth;
  }
}

void showPlanetInfo(Planet planet) {
  print('${planet.name.toUpperCase()} is a ${planet.planetType} planet with ${planet.moons} moons.');
  print('Does it have life? ${planet.hasLife() ? "Yes! 🌏" : "No. 🛰️"}');
}
