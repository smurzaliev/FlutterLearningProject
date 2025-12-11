/*
 * DAY 4: STATEFUL WIDGETS & setState()
 * =====================================
 *
 * Welcome to Day 4! Today you'll learn about StatefulWidget - widgets that
 * can change over time. This is where Flutter apps become interactive!
 *
 * WHAT YOU'LL LEARN TODAY:
 * - StatefulWidget vs StatelessWidget
 * - Widget lifecycle methods
 * - setState() and how it works
 * - Managing state
 * - Best practices for state
 *
 * FOR iOS DEVELOPERS:
 * StatefulWidget ≈ UIViewController with properties that trigger UI updates
 * State ≈ View Controller's properties
 * setState() ≈ Manually calling view.setNeedsLayout() or updating UILabel.text
 * But Flutter handles the updates automatically!
 *
 * HOW TO RUN:
 * flutter run lib/lessons/week2_state_management/day4_stateful_widgets.dart
 */

import 'package:flutter/material.dart';

void main() {
  runApp(const Day4App());
}

class Day4App extends StatelessWidget {
  const Day4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 4: Stateful Widgets',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        useMaterial3: true,
      ),
      home: const LessonHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ============================================================================
// HOME PAGE WITH TAB NAVIGATION
// ============================================================================
class LessonHomePage extends StatefulWidget {
  /*
   * ANATOMY OF A STATEFUL WIDGET:
   *
   * A StatefulWidget is actually TWO classes:
   * 1. The widget itself (immutable configuration)
   * 2. A State object (mutable state that can change)
   *
   * Why two classes?
   * - Widget: The immutable configuration (like constructor parameters)
   * - State: The mutable state that changes over time
   *
   * iOS equivalent:
   * - Widget ≈ ViewController class definition
   * - State ≈ ViewController instance with its properties
   */

  const LessonHomePage({super.key});

  @override
  State<LessonHomePage> createState() => _LessonHomePageState();
  // createState() creates the State object
  // Called only once when widget is inserted into the tree
}

class _LessonHomePageState extends State<LessonHomePage> {
  /*
   * STATE CLASS:
   *
   * This is where you store mutable state.
   * When state changes, call setState() to trigger a rebuild.
   *
   * Note the underscore (_) prefix - makes the class private to this file
   */

  // This is STATE - it can change!
  int _currentIndex = 0;

  // List of lessons to display
  final List<Widget> _lessons = const [
    CounterLesson(),
    ToggleLesson(),
    FormLesson(),
    LifecycleLesson(),
  ];

  @override
  Widget build(BuildContext context) {
    /*
     * build() is called:
     * - Initially when widget is created
     * - Every time setState() is called
     * - When parent widget rebuilds
     * - When dependencies change
     *
     * IMPORTANT: Keep build() pure and fast!
     * - No API calls
     * - No expensive computations
     * - No side effects
     */

    return Scaffold(
      appBar: AppBar(
        title: const Text('Day 4: Stateful Widgets'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: _lessons[_currentIndex], // Display current lesson

      // Bottom navigation bar to switch lessons
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          // When user taps, update state
          setState(() {
            /*
             * setState() tells Flutter:
             * "Hey, something changed! Please rebuild this widget."
             *
             * Flutter will call build() again with the new state.
             *
             * iOS equivalent: Like calling view.setNeedsLayout()
             * but Flutter handles the actual update automatically.
             */
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'Counter',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.toggle_on),
            label: 'Toggle',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.edit),
            label: 'Form',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: 'Lifecycle',
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// LESSON 1: SIMPLE COUNTER
// ============================================================================
/*
 * The classic counter example. This demonstrates:
 * - Basic StatefulWidget structure
 * - setState() usage
 * - State mutation
 */
class CounterLesson extends StatefulWidget {
  const CounterLesson({super.key});

  @override
  State<CounterLesson> createState() => _CounterLessonState();
}

class _CounterLessonState extends State<CounterLesson> {
  // STATE VARIABLE
  int _counter = 0;

  // METHOD TO CHANGE STATE
  void _incrementCounter() {
    setState(() {
      /*
       * IMPORTANT: Always wrap state changes in setState()!
       *
       * ❌ Wrong:
       * _counter++;
       *
       * ✅ Correct:
       * setState(() {
       *   _counter++;
       * });
       *
       * setState() does two things:
       * 1. Executes the callback (your state changes)
       * 2. Marks the widget as dirty (needs rebuild)
       */
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _counter--;
      }
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'LESSON 1: Counter',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            const Text(
              'You have pushed the button this many times:',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 12),

            Text(
              '$_counter',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    color: Colors.purple,
                    fontWeight: FontWeight.bold,
                  ),
            ),

            const SizedBox(height: 40),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Decrement button
                ElevatedButton.icon(
                  onPressed: _decrementCounter,
                  icon: const Icon(Icons.remove),
                  label: const Text('Decrease'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),

                const SizedBox(width: 12),

                // Increment button
                ElevatedButton.icon(
                  onPressed: _incrementCounter,
                  icon: const Icon(Icons.add),
                  label: const Text('Increase'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Reset button
            OutlinedButton.icon(
              onPressed: _resetCounter,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset'),
            ),

            const SizedBox(height: 40),

            // Info box
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '💡 Key Concepts:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text('• State variable: int _counter = 0'),
                  Text('• setState() triggers rebuild'),
                  Text('• build() displays current state'),
                  Text('• State persists between rebuilds'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// LESSON 2: TOGGLE AND CONDITIONAL RENDERING
// ============================================================================
/*
 * This lesson shows:
 * - Boolean state
 * - Conditional rendering
 * - Multiple state variables
 */
class ToggleLesson extends StatefulWidget {
  const ToggleLesson({super.key});

  @override
  State<ToggleLesson> createState() => _ToggleLessonState();
}

class _ToggleLessonState extends State<ToggleLesson> {
  // MULTIPLE STATE VARIABLES
  bool _isVisible = true;
  bool _isDarkMode = false;
  String _selectedOption = 'Option 1';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'LESSON 2: Toggle & Conditional Rendering',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 24),

          // Example 1: Toggle visibility
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Toggle Visibility',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),

                  // Conditional rendering with if statement
                  if (_isVisible)
                    Container(
                      padding: const EdgeInsets.all(12),
                      color: Colors.purple[100],
                      child: const Text('🎉 I am visible!'),
                    ),

                  const SizedBox(height: 12),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _isVisible = !_isVisible; // Toggle boolean
                      });
                    },
                    child: Text(_isVisible ? 'Hide' : 'Show'),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Example 2: Theme toggle
          Card(
            color: _isDarkMode ? Colors.grey[900] : Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dark Mode',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Text(
                        _isDarkMode ? '🌙 Dark' : '☀️ Light',
                        style: TextStyle(
                          color: _isDarkMode ? Colors.white : Colors.black,
                        ),
                      ),
                      const Spacer(),
                      Switch(
                        value: _isDarkMode,
                        onChanged: (value) {
                          setState(() {
                            _isDarkMode = value;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Example 3: Radio buttons
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Radio Selection',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  RadioListTile<String>(
                    title: const Text('Option 1'),
                    value: 'Option 1',
                    groupValue: _selectedOption,
                    onChanged: (value) {
                      setState(() {
                        _selectedOption = value!;
                      });
                    },
                  ),

                  RadioListTile<String>(
                    title: const Text('Option 2'),
                    value: 'Option 2',
                    groupValue: _selectedOption,
                    onChanged: (value) {
                      setState(() {
                        _selectedOption = value!;
                      });
                    },
                  ),

                  RadioListTile<String>(
                    title: const Text('Option 3'),
                    value: 'Option 3',
                    groupValue: _selectedOption,
                    onChanged: (value) {
                      setState(() {
                        _selectedOption = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Selected: $_selectedOption',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Info box
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.orange[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.orange),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '💡 Conditional Rendering:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text('• Use if/else in widget lists'),
                Text('• Use ternary operator for simple cases'),
                Text('• State changes trigger rebuild'),
                Text('• Flutter only updates what changed'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// LESSON 3: TEXT INPUT AND FORMS
// ============================================================================
/*
 * This lesson demonstrates:
 * - TextEditingController
 * - Listening to text changes
 * - Form validation
 */
class FormLesson extends StatefulWidget {
  const FormLesson({super.key});

  @override
  State<FormLesson> createState() => _FormLessonState();
}

class _FormLessonState extends State<FormLesson> {
  // TextEditingController manages the text in a TextField
  // iOS equivalent: UITextField's text property
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  String _displayText = 'Type something...';
  int _characterCount = 0;

  @override
  void initState() {
    super.initState();

    // Listen to text changes
    _nameController.addListener(() {
      setState(() {
        _characterCount = _nameController.text.length;
      });
    });
  }

  @override
  void dispose() {
    // IMPORTANT: Always dispose controllers!
    // Prevents memory leaks
    // iOS equivalent: Removing observers in deinit
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _submitForm() {
    setState(() {
      _displayText =
          'Name: ${_nameController.text}\nEmail: ${_emailController.text}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'LESSON 3: Text Input & Forms',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 24),

          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Name',
              hintText: 'Enter your name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
          ),

          const SizedBox(height: 8),

          Text('Characters: $_characterCount'),

          const SizedBox(height: 16),

          TextField(
            controller: _emailController,
            decoration: const InputDecoration(
              labelText: 'Email',
              hintText: 'Enter your email',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.email),
            ),
            keyboardType: TextInputType.emailAddress,
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submitForm,
              child: const Text('Submit'),
            ),
          ),

          const SizedBox(height: 24),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(_displayText),
          ),

          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '💡 TextEditingController:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text('• Create controller in State class'),
                Text('• Attach to TextField with controller property'),
                Text('• Read value with controller.text'),
                Text('• Listen to changes with addListener()'),
                Text('• ALWAYS dispose() in dispose() method!'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// LESSON 4: WIDGET LIFECYCLE
// ============================================================================
/*
 * Understanding the StatefulWidget lifecycle is crucial!
 */
class LifecycleLesson extends StatefulWidget {
  const LifecycleLesson({super.key});

  @override
  State<LifecycleLesson> createState() => _LifecycleLessonState();
}

class _LifecycleLessonState extends State<LifecycleLesson> {
  List<String> _lifecycleLog = [];
  int _buildCount = 0;

  void _log(String message) {
    setState(() {
      _lifecycleLog.add('${DateTime.now().second}s: $message');
      if (_lifecycleLog.length > 10) {
        _lifecycleLog.removeAt(0);
      }
    });
    print(message);
  }

  @override
  void initState() {
    /*
     * initState() - Called once when State object is created
     *
     * Use for:
     * - Initializing state variables
     * - Setting up listeners
     * - Starting animations
     * - Making initial API calls
     *
     * iOS equivalent: viewDidLoad()
     *
     * IMPORTANT: Cannot access BuildContext here!
     */
    super.initState();
    _log('initState() called');
  }

  @override
  void didChangeDependencies() {
    /*
     * didChangeDependencies() - Called after initState() and when dependencies change
     *
     * Use for:
     * - Accessing inherited widgets
     * - Responding to theme changes
     *
     * iOS equivalent: viewWillAppear() (but not exactly)
     */
    super.didChangeDependencies();
    _log('didChangeDependencies() called');
  }

  @override
  Widget build(BuildContext context) {
    /*
     * build() - Called whenever widget needs to be rendered
     *
     * Called:
     * - After initState() and didChangeDependencies()
     * - After setState()
     * - When parent rebuilds
     *
     * Should be FAST and PURE!
     */
    _buildCount++;
    print('build() called (count: $_buildCount)');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'LESSON 4: Widget Lifecycle',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),

          Text(
            'Build count: $_buildCount',
            style: const TextStyle(fontSize: 18),
          ),

          const SizedBox(height: 24),

          ElevatedButton(
            onPressed: () {
              _log('Button pressed - calling setState()');
            },
            child: const Text('Trigger setState()'),
          ),

          const SizedBox(height: 24),

          Container(
            height: 300,
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(12),
            child: ListView.builder(
              itemCount: _lifecycleLog.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    _lifecycleLog[index],
                    style: const TextStyle(
                      color: Colors.greenAccent,
                      fontFamily: 'monospace',
                      fontSize: 12,
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          _buildLifecycleInfo(),
        ],
      ),
    );
  }

  @override
  void dispose() {
    /*
     * dispose() - Called when State object is removed permanently
     *
     * Use for:
     * - Disposing controllers
     * - Canceling subscriptions
     * - Stopping animations
     * - Cleaning up resources
     *
     * iOS equivalent: deinit or viewDidDisappear(true)
     *
     * CRITICAL: Always call super.dispose() LAST!
     */
    _log('dispose() called');
    super.dispose();
  }

  Widget _buildLifecycleInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📚 Lifecycle Methods Order:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 12),
          Text('1️⃣ createState() - Create State object'),
          Text('2️⃣ initState() - Initialize state'),
          Text('3️⃣ didChangeDependencies() - Resolve dependencies'),
          Text('4️⃣ build() - Build widget tree'),
          Text('5️⃣ ... (widget is alive) ...'),
          Text('6️⃣ setState() → build() - When state changes'),
          Text('7️⃣ deactivate() - Widget removed from tree'),
          Text('8️⃣ dispose() - Clean up resources'),
        ],
      ),
    );
  }
}

// ============================================================================
// 🎯 DAY 4 CHALLENGES
// ============================================================================
/*
 * CHALLENGE 1: Temperature Converter
 * Create a StatefulWidget that:
 * - Has two TextFields (Celsius and Fahrenheit)
 * - Converts between them in real-time
 * - Updates as user types
 *
 * CHALLENGE 2: Todo List
 * Create a simple todo list that:
 * - Has a TextField to add items
 * - Displays list of todos
 * - Can mark todos as complete (toggle)
 * - Can delete todos
 * - Shows count of completed vs total
 *
 * CHALLENGE 3: Timer App
 * Create a timer that:
 * - Shows elapsed seconds
 * - Has Start, Stop, and Reset buttons
 * - Updates every second
 * - Hint: Use Timer.periodic() in initState()
 * - Don't forget to cancel timer in dispose()!
 */

// ============================================================================
// 💡 KEY TAKEAWAYS FOR DAY 4
// ============================================================================
/*
 * 1. STATEFULWIDGET = WIDGET + STATE
 *    - Widget: Immutable configuration
 *    - State: Mutable state that can change
 *
 * 2. setState() IS REQUIRED FOR UI UPDATES
 *    - Wrap all state changes in setState()
 *    - Flutter rebuilds the widget tree
 *    - Only changed widgets are updated
 *
 * 3. LIFECYCLE MATTERS
 *    - initState(): Setup
 *    - build(): Render UI
 *    - dispose(): Cleanup
 *    - Always dispose controllers!
 *
 * 4. KEEP STATE MINIMAL
 *    - Only store what changes
 *    - Derive other values in build()
 *    - Don't duplicate data
 *
 * 5. BUILD() SHOULD BE PURE
 *    - No API calls
 *    - No side effects
 *    - Fast and deterministic
 *
 * FOR iOS DEVELOPERS:
 * - State ≈ ViewController properties that trigger UI updates
 * - setState() ≈ setNeedsLayout() + automatic redraw
 * - Lifecycle ≈ ViewController lifecycle (but different!)
 * - Controllers ≈ Need disposal like observers
 *
 * TOMORROW:
 * Day 5: User Input & Forms
 * Deep dive into form handling and validation!
 */
