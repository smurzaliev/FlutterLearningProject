/*
 * DART FUNDAMENTALS - Practice Exercises
 * =====================================
 *
 * Welcome to your Dart practice exercises! These problems will help you
 * master Dart basics before diving into Flutter.
 *
 * HOW TO USE:
 * 1. Read each exercise description
 * 2. Write your solution in the function body
 * 3. Run this file: `dart run lib/exercises/dart_fundamentals.dart`
 * 4. Check if tests pass
 * 5. If stuck, check dart_solutions.dart (but try first!)
 *
 * FOR iOS DEVELOPERS:
 * - Dart syntax is similar to Swift
 * - Main differences:
 *   - Use 'final' instead of 'let'
 *   - Use 'var' instead of 'var' (types optional)
 *   - Null safety with '?'  and '!'
 *   - No 'guard' keyword, use early returns
 */

void main() {
  print('🎯 DART FUNDAMENTALS - EXERCISES\n');
  print('Running tests...\n');

  // Run all exercise tests
  testExercise1();
  testExercise2();
  testExercise3();
  testExercise4();
  testExercise5();
  testExercise6();
  testExercise7();
  testExercise8();
  testExercise9();
  testExercise10();
  testExercise11();
  testExercise12();

  print('\n✨ All tests completed! Great job!');
  print('If any tests failed, review the exercise and try again.');
}

// ============================================================================
// EXERCISE 1: Variables and Types
// ============================================================================
/*
 * TODO: Create a function that takes a person's name and age,
 * and returns a greeting message.
 *
 * Example: greet("Alice", 25) → "Hello, Alice! You are 25 years old."
 *
 * LEARNING POINTS:
 * - String interpolation with $variable
 * - Function parameters
 * - Return types
 */
String greet(String name, int age) {
  // TODO: Implement this function
  return ''; // Replace this
}

void testExercise1() {
  final result = greet('Alice', 25);
  final expected = 'Hello, Alice! You are 25 years old.';

  if (result == expected) {
    print('✅ Exercise 1: PASSED');
  } else {
    print('❌ Exercise 1: FAILED');
    print('   Expected: $expected');
    print('   Got: $result');
  }
}

// ============================================================================
// EXERCISE 2: Null Safety
// ============================================================================
/*
 * TODO: Create a function that safely gets the length of a nullable string.
 * Return 0 if the string is null.
 *
 * Example: safeLength("hello") → 5
 *          safeLength(null) → 0
 *
 * LEARNING POINTS:
 * - Null safety with ?
 * - Null-aware operators (??, ?.)
 * - Nullable types (String? vs String)
 *
 * FOR iOS DEVS: Similar to Swift optionals
 */
int safeLength(String? text) {
  // TODO: Implement this function
  return 0; // Replace this
}

void testExercise2() {
  final test1 = safeLength('hello');
  final test2 = safeLength(null);
  final test3 = safeLength('');

  bool passed = test1 == 5 && test2 == 0 && test3 == 0;

  if (passed) {
    print('✅ Exercise 2: PASSED');
  } else {
    print('❌ Exercise 2: FAILED');
    print('   safeLength("hello") = $test1 (expected: 5)');
    print('   safeLength(null) = $test2 (expected: 0)');
    print('   safeLength("") = $test3 (expected: 0)');
  }
}

// ============================================================================
// EXERCISE 3: Collections - Lists
// ============================================================================
/*
 * TODO: Create a function that returns all even numbers from a list.
 *
 * Example: getEvenNumbers([1, 2, 3, 4, 5, 6]) → [2, 4, 6]
 *
 * LEARNING POINTS:
 * - List operations
 * - where() method for filtering
 * - Iterable to List conversion
 *
 * FOR iOS DEVS: Similar to Swift's filter()
 */
List<int> getEvenNumbers(List<int> numbers) {
  // TODO: Implement this function
  return []; // Replace this
}

void testExercise3() {
  final result = getEvenNumbers([1, 2, 3, 4, 5, 6]);
  final expected = [2, 4, 6];

  bool passed = result.length == expected.length &&
      result.every((element) => expected.contains(element));

  if (passed) {
    print('✅ Exercise 3: PASSED');
  } else {
    print('❌ Exercise 3: FAILED');
    print('   Expected: $expected');
    print('   Got: $result');
  }
}

// ============================================================================
// EXERCISE 4: Collections - Maps
// ============================================================================
/*
 * TODO: Create a function that counts the occurrences of each character in a string.
 *
 * Example: countCharacters("hello") → {"h": 1, "e": 1, "l": 2, "o": 1}
 *
 * LEARNING POINTS:
 * - Map data structure
 * - String iteration
 * - Map operations ([], containsKey)
 *
 * FOR iOS DEVS: Map = Dictionary in Swift
 */
Map<String, int> countCharacters(String text) {
  // TODO: Implement this function
  return {}; // Replace this
}

void testExercise4() {
  final result = countCharacters('hello');
  final expected = {'h': 1, 'e': 1, 'l': 2, 'o': 1};

  bool passed = result.length == expected.length &&
      result.entries.every((entry) => expected[entry.key] == entry.value);

  if (passed) {
    print('✅ Exercise 4: PASSED');
  } else {
    print('❌ Exercise 4: FAILED');
    print('   Expected: $expected');
    print('   Got: $result');
  }
}

// ============================================================================
// EXERCISE 5: Functions - Named Parameters
// ============================================================================
/*
 * TODO: Create a function that creates a user profile with named parameters.
 * Only name is required, age and email are optional.
 * Return a formatted string.
 *
 * Example: createProfile(name: "Alice", age: 25, email: "alice@example.com")
 *          → "Name: Alice, Age: 25, Email: alice@example.com"
 *
 *          createProfile(name: "Bob")
 *          → "Name: Bob, Age: Unknown, Email: Unknown"
 *
 * LEARNING POINTS:
 * - Named parameters with {}
 * - Required keyword
 * - Optional parameters with default values
 */
String createProfile({
  required String name,
  int? age,
  String? email,
}) {
  // TODO: Implement this function
  return ''; // Replace this
}

void testExercise5() {
  final test1 = createProfile(
    name: 'Alice',
    age: 25,
    email: 'alice@example.com',
  );
  final test2 = createProfile(name: 'Bob');

  final expected1 = 'Name: Alice, Age: 25, Email: alice@example.com';
  final expected2 = 'Name: Bob, Age: Unknown, Email: Unknown';

  bool passed = test1 == expected1 && test2 == expected2;

  if (passed) {
    print('✅ Exercise 5: PASSED');
  } else {
    print('❌ Exercise 5: FAILED');
    print('   Test 1 Expected: $expected1');
    print('   Test 1 Got: $test1');
    print('   Test 2 Expected: $expected2');
    print('   Test 2 Got: $test2');
  }
}

// ============================================================================
// EXERCISE 6: Classes and Objects
// ============================================================================
/*
 * TODO: Create a Rectangle class with width and height properties.
 * Add a method to calculate area.
 * Add a getter for perimeter.
 *
 * LEARNING POINTS:
 * - Class definition
 * - Constructors
 * - Methods
 * - Getters
 *
 * FOR iOS DEVS:
 * - Use 'this' keyword (like 'self' in Swift)
 * - Getters use 'get' keyword or =>
 */
class Rectangle {
  // TODO: Add properties for width and height

  // TODO: Add constructor

  // TODO: Add area() method

  // TODO: Add perimeter getter
}

void testExercise6() {
  try {
    final rect = Rectangle(width: 10, height: 5);
    final area = rect.area();
    final perimeter = rect.perimeter;

    bool passed = area == 50 && perimeter == 30;

    if (passed) {
      print('✅ Exercise 6: PASSED');
    } else {
      print('❌ Exercise 6: FAILED');
      print('   area() = $area (expected: 50)');
      print('   perimeter = $perimeter (expected: 30)');
    }
  } catch (e) {
    print('❌ Exercise 6: FAILED (Error: $e)');
    print('   Make sure to implement the Rectangle class!');
  }
}

// ============================================================================
// EXERCISE 7: Enums and Switch
// ============================================================================
/*
 * TODO: Create an enum for traffic light colors (Red, Yellow, Green).
 * Create a function that returns what action to take for each color.
 *
 * Red → "Stop"
 * Yellow → "Slow down"
 * Green → "Go"
 *
 * LEARNING POINTS:
 * - Enum declaration
 * - Switch statements
 * - Pattern matching
 */
enum TrafficLight {
  // TODO: Add enum values
}

String getTrafficLightAction(TrafficLight light) {
  // TODO: Implement switch statement
  return ''; // Replace this
}

void testExercise7() {
  try {
    final red = getTrafficLightAction(TrafficLight.red);
    final yellow = getTrafficLightAction(TrafficLight.yellow);
    final green = getTrafficLightAction(TrafficLight.green);

    bool passed = red == 'Stop' && yellow == 'Slow down' && green == 'Go';

    if (passed) {
      print('✅ Exercise 7: PASSED');
    } else {
      print('❌ Exercise 7: FAILED');
      print('   Red = $red (expected: Stop)');
      print('   Yellow = $yellow (expected: Slow down)');
      print('   Green = $green (expected: Go)');
    }
  } catch (e) {
    print('❌ Exercise 7: FAILED (Error: $e)');
    print('   Make sure to implement the TrafficLight enum!');
  }
}

// ============================================================================
// EXERCISE 8: Higher-Order Functions
// ============================================================================
/*
 * TODO: Create a function that takes a list of numbers and a transformation function.
 * Apply the transformation to each number and return the result.
 *
 * Example: transformNumbers([1, 2, 3], (x) => x * 2) → [2, 4, 6]
 *
 * LEARNING POINTS:
 * - Functions as parameters
 * - map() method
 * - Lambda expressions
 *
 * FOR iOS DEVS: Similar to Swift's map with closures
 */
List<int> transformNumbers(List<int> numbers, int Function(int) transform) {
  // TODO: Implement this function
  return []; // Replace this
}

void testExercise8() {
  final result = transformNumbers([1, 2, 3], (x) => x * 2);
  final expected = [2, 4, 6];

  bool passed = result.length == expected.length &&
      result.every((element) => expected.contains(element));

  if (passed) {
    print('✅ Exercise 8: PASSED');
  } else {
    print('❌ Exercise 8: FAILED');
    print('   Expected: $expected');
    print('   Got: $result');
  }
}

// ============================================================================
// EXERCISE 9: Exception Handling
// ============================================================================
/*
 * TODO: Create a function that safely divides two numbers.
 * Return null if division by zero occurs.
 *
 * Example: safeDivide(10, 2) → 5.0
 *          safeDivide(10, 0) → null
 *
 * LEARNING POINTS:
 * - try-catch blocks
 * - Exception handling
 * - Returning nullable types
 */
double? safeDivide(int a, int b) {
  // TODO: Implement this function with try-catch
  return null; // Replace this
}

void testExercise9() {
  final test1 = safeDivide(10, 2);
  final test2 = safeDivide(10, 0);
  final test3 = safeDivide(15, 3);

  bool passed = test1 == 5.0 && test2 == null && test3 == 5.0;

  if (passed) {
    print('✅ Exercise 9: PASSED');
  } else {
    print('❌ Exercise 9: FAILED');
    print('   safeDivide(10, 2) = $test1 (expected: 5.0)');
    print('   safeDivide(10, 0) = $test2 (expected: null)');
    print('   safeDivide(15, 3) = $test3 (expected: 5.0)');
  }
}

// ============================================================================
// EXERCISE 10: Extension Methods
// ============================================================================
/*
 * TODO: Create an extension on String that checks if it's a valid email.
 * A simple check: contains '@' and at least one '.' after '@'
 *
 * Example: "test@example.com".isValidEmail() → true
 *          "invalid".isValidEmail() → false
 *
 * LEARNING POINTS:
 * - Extension methods
 * - String operations
 *
 * FOR iOS DEVS: Similar to Swift extensions
 */
extension StringExtension on String {
  // TODO: Implement isValidEmail() method
}

void testExercise10() {
  try {
    final test1 = 'test@example.com'.isValidEmail();
    final test2 = 'invalid'.isValidEmail();
    final test3 = 'test@domain'.isValidEmail();

    bool passed = test1 == true && test2 == false && test3 == false;

    if (passed) {
      print('✅ Exercise 10: PASSED');
    } else {
      print('❌ Exercise 10: FAILED');
      print('   "test@example.com".isValidEmail() = $test1 (expected: true)');
      print('   "invalid".isValidEmail() = $test2 (expected: false)');
      print('   "test@domain".isValidEmail() = $test3 (expected: false)');
    }
  } catch (e) {
    print('❌ Exercise 10: FAILED (Error: $e)');
    print('   Make sure to implement the isValidEmail() extension!');
  }
}

// ============================================================================
// EXERCISE 11: Cascade Notation
// ============================================================================
/*
 * TODO: Create a Person class with name, age, and email properties.
 * Use cascade notation (..) to set all properties in one statement.
 *
 * LEARNING POINTS:
 * - Cascade notation (..)
 * - Method chaining
 * - Object initialization
 *
 * FOR iOS DEVS: This is unique to Dart, makes object setup cleaner
 */
class Person {
  String? name;
  int? age;
  String? email;

  @override
  String toString() {
    return 'Person(name: $name, age: $age, email: $email)';
  }
}

Person createPersonWithCascade() {
  // TODO: Create and return a Person using cascade notation
  // Set name="John", age=30, email="john@example.com"
  return Person(); // Replace this
}

void testExercise11() {
  final person = createPersonWithCascade();

  bool passed = person.name == 'John' &&
      person.age == 30 &&
      person.email == 'john@example.com';

  if (passed) {
    print('✅ Exercise 11: PASSED');
  } else {
    print('❌ Exercise 11: FAILED');
    print('   Expected: Person(name: John, age: 30, email: john@example.com)');
    print('   Got: $person');
  }
}

// ============================================================================
// EXERCISE 12: Const and Final
// ============================================================================
/*
 * TODO: Understand the difference between const and final.
 * Fix the code below by choosing the right keyword.
 *
 * LEARNING POINTS:
 * - const: Compile-time constant
 * - final: Runtime constant
 * - When to use each
 *
 * FOR iOS DEVS:
 * - const ≈ static let with literal value in Swift
 * - final ≈ let in Swift
 */

// TODO: Fix these declarations by choosing const or final
// Hint: Can you determine the value at compile time?

// This is a compile-time constant (known before running)
const String appName = 'My Flutter App';

// This is calculated at runtime (not known until running)
final DateTime appStartTime = DateTime.now();

void testExercise12() {
  // This test just checks if the constants exist
  try {
    print('✅ Exercise 12: PASSED');
    print('   appName = $appName');
    print('   appStartTime = $appStartTime');
    print('   Remember: const = compile-time, final = runtime');
  } catch (e) {
    print('❌ Exercise 12: FAILED (Error: $e)');
  }
}

// ============================================================================
// 🎓 CONGRATULATIONS!
// ============================================================================
/*
 * If you completed all exercises, you now understand:
 * ✅ Variables and types
 * ✅ Null safety
 * ✅ Collections (List, Map)
 * ✅ Functions and named parameters
 * ✅ Classes and objects
 * ✅ Enums and switch
 * ✅ Higher-order functions
 * ✅ Exception handling
 * ✅ Extensions
 * ✅ Cascade notation
 * ✅ Const vs final
 *
 * You're ready for Day 1 lesson files!
 *
 * NEXT STEPS:
 * 1. Review any exercises that failed
 * 2. Try modifying the exercises with different inputs
 * 3. Move on to lessons/week1_fundamentals/day1_dart_basics.dart
 * 4. Keep this file for reference!
 *
 * BONUS CHALLENGES:
 * - Rewrite some of these in different ways
 * - Add error handling to more functions
 * - Create your own practice problems
 * - Compare with Swift/Objective-C equivalents
 */
