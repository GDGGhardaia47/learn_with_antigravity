// LESSON 1: CLASSES AND OBJECTS
// =============================
//
// Think of a CLASS as a "Blueprint" or a "Template".
// It describes what something looks like and what it can do.
//
// Think of an OBJECT as the actual "Thing" built from that blueprint.
//
// Example:
// 1. The Blueprint (Class) is the design of a Robot.
// 2. The Object is the actual Robot we build (e.g., "Bender" or "Wall-E").
//
// ---------------------------------------------------------
// DEFINING THE CLASS
// ---------------------------------------------------------

class Robot {
  // 1. PROPERTIES (also called Fields or Instance Variables)
  // These are the "data" that describe the robot.
  // The '?' means variables can be empty (null) initially.
  String? name;
  String? color;

  // 2. METHODS (Functions inside a class)
  // These are the "actions" the robot can perform.
  
  void sayHello() {
    // We use '$' to insert variables into strings.
    print('Hello! I am $name and I am $color.');
  }

  void transform() {
    print('$name is transforming into a car! Vroom vroom!');
  }
}
