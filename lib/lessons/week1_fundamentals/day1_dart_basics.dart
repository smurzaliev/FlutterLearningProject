/*
 * DAY 1: DART BASICS
 * ===================
 *
 * Welcome to your Flutter journey! Before we dive into Flutter widgets,
 * we need to understand Dart - the language Flutter is built with.
 *
 * WHAT YOU'LL LEARN TODAY:
 * - Dart syntax basics
 * - Variables (var, final, const)
 * - Null safety
 * - Functions and arrow syntax
 * - Classes and constructors
 *
 * FOR iOS DEVELOPERS:
 * Dart is similar to Swift! You'll feel right at home.
 * Main differences:
 * - No 'let', use 'final' or 'const'
 * - No 'guard', use early returns
 * - Null safety with '?' (like Swift optionals)
 *
 * HOW TO USE THIS FILE:
 * 1. Read through all sections
 * 2. Run this file: dart run lib/lessons/week1_fundamentals/day1_dart_basics.dart
 * 3. Complete all TODO exercises
 * 4. Experiment by changing values
 */

void main() {
  print('📚 DAY 1: DART BASICS\n');

  // Run all lessons
  lesson1_variables();
  lesson2_nullSafety();
  lesson3_collections();
  lesson4_functions();
  lesson5_classes();
  lesson6_controlFlow();

  print('\n✨ Day 1 Complete! You learned:');
  print('  ✅ Variables and types');
  print('  ✅ Null safety');
  print('  ✅ Collections');
  print('  ✅ Functions');
  print('  ✅ Classes');
  print('  ✅ Control flow');
  print('\n📖 Next: Complete exercises/dart_fundamentals.dart');
  print('📖 Then: Move to day2_stateless_widgets.dart');
}

// ============================================================================
// LESSON 1: VARIABLES AND TYPES
// ============================================================================
void lesson1_variables() {
  print('\n--- LESSON 1: Variables and Types ---\n');

  // TYPE 1: var - Type inferred, can be reassigned
  var name = 'Alice'; // Dart infers this is a String
  name = 'Bob'; // OK: var variables can be reassigned
  // name = 42;  // ERROR: Can't assign int to String
  print('var example: $name');

  // TYPE 2: final - Set once, cannot be reassigned
  // iOS equivalent: 'let' in Swift
  final age = 25; // Type inferred as int
  // age = 26;  // ERROR: Can't reassign final variables
  print('final example: $age');

  // TYPE 3: const - Compile-time constant
  // Must be known at compile time
  const pi = 3.14159;
  // const now = DateTime.now();  // ERROR: Not a compile-time constant
  print('const example: $pi');

  // EXPLICIT TYPES: You can always specify types explicitly
  String explicitString = 'Hello';
  int explicitInt = 42;
  double explicitDouble = 3.14;
  bool explicitBool = true;
  print('Explicit types: $explicitString, $explicitInt, $explicitDouble, $explicitBool');

  // STRING INTERPOLATION
  // Use $variable or ${expression}
  String firstName = 'John';
  String lastName = 'Doe';
  print('Full name: $firstName $lastName'); // Simple interpolation
  print('Full name uppercase: ${firstName.toUpperCase()} ${lastName.toUpperCase()}'); // Expression interpolation

  // TODO Exercise 1: Create variables
  // Create a var for your favorite color
  // Create a final for your birth year
  // Create a const for the number of days in a week
  // Print all three with string interpolation

  print('\n💡 Key Takeaway: Use final by default, var when you need to reassign, const for compile-time constants');
}

// ============================================================================
// LESSON 2: NULL SAFETY
// ============================================================================
void lesson2_nullSafety() {
  print('\n--- LESSON 2: Null Safety ---\n');

  /*
   * Dart has sound null safety (introduced in 2020)
   * This is similar to Swift optionals!
   *
   * Non-nullable type: String  (can never be null)
   * Nullable type: String?     (can be null)
   */

  // NON-NULLABLE TYPES (default)
  String name = 'Alice';
  // name = null;  // ERROR: Can't assign null to non-nullable String
  print('Non-nullable: $name');

  // NULLABLE TYPES (add ?)
  String? nickname; // Defaults to null
  nickname = 'Ally';
  nickname = null; // OK: nullable types can be null
  print('Nullable: $nickname');

  // NULL-AWARE OPERATORS

  // 1. ?? (null-coalescing operator)
  // Swift equivalent: ?? operator
  String? nullableValue = null;
  String result = nullableValue ?? 'default value';
  print('?? operator: $result'); // Prints: default value

  // 2. ?. (null-aware access)
  // Swift equivalent: optional chaining (?)
  String? text = null;
  int? length = text?.length; // Returns null if text is null
  print('?. operator: $length'); // Prints: null

  text = 'Hello';
  length = text?.length;
  print('?. operator with value: $length'); // Prints: 5

  // 3. ! (null assertion operator)
  // Swift equivalent: force unwrapping (!)
  // Use ONLY when you're 100% sure value is not null
  String? definitelyNotNull = 'Hello';
  String unwrapped = definitelyNotNull!; // Force unwrap
  print('! operator: $unwrapped');

  // 4. ??= (null-aware assignment)
  // Assign only if current value is null
  String? value = null;
  value ??= 'assigned value';
  print('??= first assignment: $value'); // Prints: assigned value

  value ??= 'won\'t be assigned';
  print('??= second assignment: $value'); // Still prints: assigned value

  // TODO Exercise 2: Null safety practice
  // Create a nullable String variable
  // Use ?? to provide a default value
  // Use ?. to safely get its length
  // Print the results

  print('\n💡 Key Takeaway: Types are non-nullable by default. Use ? for nullables. Use ??, ?., and ! operators carefully.');
}

// ============================================================================
// LESSON 3: COLLECTIONS
// ============================================================================
void lesson3_collections() {
  print('\n--- LESSON 3: Collections ---\n');

  // LIST (Swift: Array)
  // Ordered collection of items
  List<String> fruits = ['apple', 'banana', 'orange'];
  print('List: $fruits');
  print('First item: ${fruits[0]}');
  print('List length: ${fruits.length}');

  // List operations
  fruits.add('grape');
  print('After add: $fruits');

  fruits.remove('banana');
  print('After remove: $fruits');

  // Spread operator (...)
  List<String> moreFruits = ['mango', 'kiwi'];
  List<String> allFruits = [...fruits, ...moreFruits];
  print('Spread operator: $allFruits');

  // SET (unique items only)
  Set<int> numbers = {1, 2, 3, 4, 5};
  numbers.add(5); // Won't add duplicate
  print('Set: $numbers'); // Still prints: {1, 2, 3, 4, 5}

  // MAP (Swift: Dictionary)
  // Key-value pairs
  Map<String, int> ages = {
    'Alice': 25,
    'Bob': 30,
    'Charlie': 35,
  };
  print('Map: $ages');
  print('Alice\'s age: ${ages['Alice']}');

  // Adding to map
  ages['David'] = 40;
  print('After adding: $ages');

  // Iterating over collections
  print('\nIterating over list:');
  for (var fruit in fruits) {
    print('  - $fruit');
  }

  print('\nIterating over map:');
  ages.forEach((name, age) {
    print('  $name is $age years old');
  });

  // Functional methods (very useful!)
  print('\nFunctional methods:');

  // map() - transform each element
  List<int> lengths = fruits.map((fruit) => fruit.length).toList();
  print('Fruit lengths: $lengths');

  // where() - filter elements
  List<String> longFruits = fruits.where((fruit) => fruit.length > 5).toList();
  print('Long fruits: $longFruits');

  // reduce() - combine elements
  List<int> nums = [1, 2, 3, 4, 5];
  int sum = nums.reduce((a, b) => a + b);
  print('Sum: $sum');

  // TODO Exercise 3: Collection practice
  // Create a Map of your favorite movies and their release years
  // Add a new movie
  // Create a List of movies released after 2010
  // Print the results

  print('\n💡 Key Takeaway: Use List for ordered items, Set for unique items, Map for key-value pairs. Master map(), where(), and reduce().');
}

// ============================================================================
// LESSON 4: FUNCTIONS
// ============================================================================
void lesson4_functions() {
  print('\n--- LESSON 4: Functions ---\n');

  // BASIC FUNCTION
  String greet(String name) {
    return 'Hello, $name!';
  }

  print(greet('Alice'));

  // ARROW FUNCTION (single expression)
  // iOS equivalent: Short closure syntax
  String greetArrow(String name) => 'Hello, $name!';
  print(greetArrow('Bob'));

  // OPTIONAL POSITIONAL PARAMETERS [param]
  String greetOptional(String name, [String? greeting]) {
    return '${greeting ?? 'Hello'}, $name!';
  }

  print(greetOptional('Charlie')); // Uses default
  print(greetOptional('David', 'Hi')); // Uses provided

  // NAMED PARAMETERS {param}
  // This is the Flutter standard!
  String greetNamed({required String name, String greeting = 'Hello'}) {
    return '$greeting, $name!';
  }

  print(greetNamed(name: 'Eve'));
  print(greetNamed(name: 'Frank', greeting: 'Howdy'));

  // FUNCTIONS AS PARAMETERS (Higher-order functions)
  List<int> processNumbers(List<int> numbers, int Function(int) processor) {
    return numbers.map((n) => processor(n)).toList();
  }

  List<int> numbers = [1, 2, 3, 4, 5];
  List<int> doubled = processNumbers(numbers, (n) => n * 2);
  print('Doubled: $doubled');

  // ANONYMOUS FUNCTIONS (lambdas)
  var multiply = (int a, int b) => a * b;
  print('Multiply: ${multiply(4, 5)}');

  // FUNCTION EXAMPLES FOR FLUTTER
  // You'll use this pattern A LOT in Flutter!
  void onButtonPressed() {
    print('Button pressed!');
  }

  // Simulating a button press
  void simulateButton(void Function() onPressed) {
    print('Button widget created');
    onPressed(); // Call the callback
  }

  simulateButton(onButtonPressed);
  simulateButton(() => print('Anonymous callback!'));

  // TODO Exercise 4: Function practice
  // Create a function that takes a list of numbers and a callback
  // The callback should transform each number
  // Return the transformed list
  // Test with doubling and tripling

  print('\n💡 Key Takeaway: Use named parameters for clarity. Arrow functions for short expressions. Functions are first-class citizens.');
}

// ============================================================================
// LESSON 5: CLASSES AND OBJECTS
// ============================================================================
void lesson5_classes() {
  print('\n--- LESSON 5: Classes and Objects ---\n');

  /*
   * Classes in Dart are similar to Swift classes
   * Key differences:
   * - Use 'this' instead of 'self'
   * - Constructor syntax is different
   * - Getters/setters syntax is different
   */

  // BASIC CLASS
  class Person {
    String name;
    int age;

    // Constructor
    Person(this.name, this.age);

    // Method
    void introduce() {
      print('Hi, I\'m $name and I\'m $age years old.');
    }
  }

  Person person = Person('Alice', 25);
  person.introduce();

  // NAMED CONSTRUCTOR
  class Point {
    double x;
    double y;

    Point(this.x, this.y);

    // Named constructor
    Point.origin()
        : x = 0,
          y = 0;

    Point.fromCoordinates(double x, double y)
        : x = x,
          y = y;

    @override
    String toString() => 'Point($x, $y)';
  }

  Point p1 = Point(10, 20);
  Point p2 = Point.origin();
  print('Points: $p1, $p2');

  // GETTERS AND SETTERS
  class Rectangle {
    double width;
    double height;

    Rectangle(this.width, this.height);

    // Getter
    double get area => width * height;

    // Getter with logic
    bool get isSquare => width == height;

    // Setter
    set scale(double factor) {
      width *= factor;
      height *= factor;
    }
  }

  Rectangle rect = Rectangle(10, 5);
  print('Area: ${rect.area}'); // Call getter without ()
  print('Is square: ${rect.isSquare}');

  rect.scale = 2; // Call setter like property
  print('After scaling: ${rect.area}');

  // PRIVATE MEMBERS (use _ prefix)
  class BankAccount {
    String _accountNumber; // Private field
    double _balance;

    BankAccount(this._accountNumber, this._balance);

    // Public getter
    double get balance => _balance;

    void deposit(double amount) {
      _balance += amount;
    }

    bool withdraw(double amount) {
      if (amount <= _balance) {
        _balance -= amount;
        return true;
      }
      return false;
    }
  }

  BankAccount account = BankAccount('12345', 1000);
  print('Balance: ${account.balance}');
  account.deposit(500);
  print('After deposit: ${account.balance}');

  // TODO Exercise 5: Class practice
  // Create a Car class with make, model, and year
  // Add a getter for a description
  // Add a method to calculate car age
  // Create an instance and test it

  print('\n💡 Key Takeaway: Classes use "this" keyword. Private members start with "_". Use getters for computed properties.');
}

// ============================================================================
// LESSON 6: CONTROL FLOW
// ============================================================================
void lesson6_controlFlow() {
  print('\n--- LESSON 6: Control Flow ---\n');

  // IF-ELSE (same as most languages)
  int age = 20;
  if (age >= 18) {
    print('Adult');
  } else {
    print('Minor');
  }

  // TERNARY OPERATOR
  String status = age >= 18 ? 'Adult' : 'Minor';
  print('Status: $status');

  // FOR LOOP
  print('\nFor loop:');
  for (int i = 0; i < 5; i++) {
    print('  Count: $i');
  }

  // FOR-IN LOOP
  print('\nFor-in loop:');
  List<String> colors = ['red', 'green', 'blue'];
  for (var color in colors) {
    print('  Color: $color');
  }

  // WHILE LOOP
  print('\nWhile loop:');
  int count = 0;
  while (count < 3) {
    print('  Count: $count');
    count++;
  }

  // SWITCH STATEMENT (enhanced in Dart)
  String color = 'red';
  switch (color) {
    case 'red':
      print('Color is red');
      break;
    case 'green':
      print('Color is green');
      break;
    case 'blue':
      print('Color is blue');
      break;
    default:
      print('Unknown color');
  }

  // ENUMS (great for type-safe values)
  enum Status { pending, inProgress, completed }

  Status currentStatus = Status.inProgress;

  switch (currentStatus) {
    case Status.pending:
      print('Task is pending');
      break;
    case Status.inProgress:
      print('Task is in progress');
      break;
    case Status.completed:
      print('Task is completed');
      break;
  }

  // TODO Exercise 6: Control flow practice
  // Create an enum for days of the week
  // Write a switch statement that prints different messages for weekdays vs weekend
  // Test it with different day values

  print('\n💡 Key Takeaway: Control flow is similar to other languages. Use enums for type safety. Switch statements require break or return.');
}

// ============================================================================
// 🎯 DAY 1 CHALLENGES
// ============================================================================
/*
 * CHALLENGE 1: User Profile
 * Create a User class with:
 * - name (String)
 * - age (int)
 * - email (String?)
 * - Constructor with named parameters
 * - A method to print user info
 * - A getter to check if user is an adult (age >= 18)
 *
 * Create 3 users and print their info.
 */

// TODO: Implement User class here

/*
 * CHALLENGE 2: Shopping Cart
 * Create a ShoppingCart class that:
 * - Stores items in a List<String>
 * - Has methods to: add item, remove item, get count
 * - Has a method to print all items
 *
 * Create a cart, add items, remove one, and print the final list.
 */

// TODO: Implement ShoppingCart class here

/*
 * CHALLENGE 3: Temperature Converter
 * Create functions to:
 * - Convert Celsius to Fahrenheit
 * - Convert Fahrenheit to Celsius
 * - Both should use arrow syntax
 *
 * Formula: F = C * 9/5 + 32
 * Formula: C = (F - 32) * 5/9
 *
 * Test with a few values.
 */

// TODO: Implement temperature converter functions here

// ============================================================================
// 📚 FURTHER READING
// ============================================================================
/*
 * Want to learn more? Check out:
 *
 * 1. Dart Language Tour: https://dart.dev/language
 * 2. Dart Null Safety: https://dart.dev/null-safety
 * 3. Effective Dart: https://dart.dev/guides/language/effective-dart
 * 4. DartPad (online editor): https://dartpad.dev/
 *
 * TOMORROW:
 * Day 2: Your First Widget - Stateless Widgets
 * You'll learn how to build UI components with Flutter!
 */
