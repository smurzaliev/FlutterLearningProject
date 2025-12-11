/*
 * DAY 2: YOUR FIRST WIDGET - STATELESS WIDGETS
 * =============================================
 *
 * Today you'll build your first Flutter UI! Everything in Flutter is a widget,
 * and we'll start with the simplest kind: StatelessWidget.
 *
 * WHAT YOU'LL LEARN TODAY:
 * - What is a Widget?
 * - StatelessWidget basics
 * - Common Flutter widgets (Text, Container, Column, Row)
 * - Building custom widgets
 * - Composition over inheritance
 *
 * FOR iOS DEVELOPERS:
 * StatelessWidget ≈ UIView that never changes
 * Think of it as a function that returns UI: (data) => View
 * Unlike UIView, widgets are immutable and lightweight.
 *
 * HOW TO RUN THIS:
 * flutter run lib/lessons/week1_fundamentals/day2_stateless_widgets.dart
 */

import 'package:flutter/material.dart';

void main() {
  // This is the entry point of every Flutter app
  // runApp() takes a Widget and makes it the root of your app
  runApp(const MyLearningApp());
}

// ============================================================================
// ROOT WIDGET: MaterialApp
// ============================================================================
/*
 * MaterialApp is a convenience widget that wraps your app with Material Design.
 * It provides:
 * - Theme configuration
 * - Navigation
 * - Localization
 * - And more!
 *
 * iOS equivalent: Similar to setting up your app's window and root view controller
 */
class MyLearningApp extends StatelessWidget {
  const MyLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp is the root of your widget tree
    return MaterialApp(
      title: 'Day 2: Stateless Widgets',

      // Theme defines the overall look
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),

      // home is the first screen users see
      home: const LessonHomePage(),

      // Turn off the debug banner in the corner
      debugShowCheckedModeBanner: false,
    );
  }
}

// ============================================================================
// LESSON 1: BASIC STATELESS WIDGET
// ============================================================================
/*
 * A StatelessWidget is a widget that doesn't have any mutable state.
 * It only depends on:
 * 1. Its configuration (constructor parameters)
 * 2. Its BuildContext
 *
 * Once built, it never changes. To change, you rebuild it with new parameters.
 *
 * KEY CONCEPT: Widgets are descriptions of UI, not the actual UI itself!
 * Flutter builds a tree of widgets, then renders them efficiently.
 */
class LessonHomePage extends StatelessWidget {
  const LessonHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    /*
     * build() is called whenever Flutter needs to render this widget.
     * It returns a widget tree that describes what should be displayed.
     *
     * context: Contains info about this widget's location in the widget tree
     */

    return Scaffold(
      /*
       * Scaffold provides a basic Material Design layout structure:
       * - AppBar at the top
       * - Body in the middle
       * - BottomNavigationBar at the bottom
       * - FloatingActionButton
       * - Drawer (side menu)
       *
       * iOS equivalent: Like a UIViewController with navigation bar and content
       */

      appBar: AppBar(
        // AppBar ≈ UINavigationBar in iOS
        title: const Text('Day 2: Stateless Widgets'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        // Allows scrolling if content exceeds screen height
        // iOS equivalent: UIScrollView
        padding: const EdgeInsets.all(16),
        child: Column(
          // Column arranges children vertically
          // iOS equivalent: UIStackView with vertical axis
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Each widget in the list is a "child"
            const LessonSection(
              title: '1. Text Widget',
              description: 'Display text on screen',
            ),
            const TextExamples(),

            const SizedBox(height: 24), // Spacer

            const LessonSection(
              title: '2. Container Widget',
              description: 'Layout, padding, margins, decoration',
            ),
            const ContainerExamples(),

            const SizedBox(height: 24),

            const LessonSection(
              title: '3. Row and Column',
              description: 'Arrange widgets horizontally and vertically',
            ),
            const LayoutExamples(),

            const SizedBox(height: 24),

            const LessonSection(
              title: '4. Custom Widgets',
              description: 'Build reusable components',
            ),
            const CustomWidgetExamples(),

            const SizedBox(height: 24),

            // TODO Exercise Section
            const TodoExerciseSection(),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// HELPER: LESSON SECTION TITLE
// ============================================================================
class LessonSection extends StatelessWidget {
  final String title;
  final String description;

  // Constructor with named parameters
  // 'required' means this parameter must be provided
  const LessonSection({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

// ============================================================================
// EXAMPLES: TEXT WIDGET
// ============================================================================
/*
 * Text widget displays a string of text with a single style.
 * iOS equivalent: UILabel
 */
class TextExamples extends StatelessWidget {
  const TextExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Basic text
          const Text('Basic text'),

          const SizedBox(height: 8),

          // Styled text
          const Text(
            'Styled text',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.purple,
            ),
          ),

          const SizedBox(height: 8),

          // Text with multiple styles
          Text.rich(
            TextSpan(
              text: 'Text with ',
              style: const TextStyle(color: Colors.black),
              children: [
                TextSpan(
                  text: 'multiple ',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                TextSpan(
                  text: 'styles',
                  style: const TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Text alignment
          const Text(
            'Centered text',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 8),

          // Text overflow
          const Text(
            'This is a very long text that will overflow if it exceeds the available space',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// EXAMPLES: CONTAINER WIDGET
// ============================================================================
/*
 * Container is a convenience widget for common layout needs:
 * - Padding
 * - Margin
 * - Decoration (background, border, shadow)
 * - Sizing
 *
 * iOS equivalent: UIView with constraints and background
 */
class ContainerExamples extends StatelessWidget {
  const ContainerExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Basic container with color
        Container(
          width: double.infinity, // Take full width
          height: 60,
          color: Colors.blue,
          child: const Center(
            child: Text(
              'Basic Container',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Container with padding and decoration
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const Text(
            'Container with padding and border radius',
            style: TextStyle(color: Colors.white),
          ),
        ),

        const SizedBox(height: 12),

        // Container with border
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.purple, width: 3),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text('Container with border'),
        ),
      ],
    );
  }
}

// ============================================================================
// EXAMPLES: ROW AND COLUMN LAYOUTS
// ============================================================================
/*
 * Row: Arranges children horizontally
 * Column: Arranges children vertically
 *
 * iOS equivalent: UIStackView with horizontal/vertical axis
 *
 * KEY PROPERTIES:
 * - mainAxisAlignment: How to arrange children along the main axis
 * - crossAxisAlignment: How to arrange children along the cross axis
 * - mainAxisSize: How much space to take on main axis
 */
class LayoutExamples extends StatelessWidget {
  const LayoutExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ROW EXAMPLE
        Container(
          color: Colors.grey[200],
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Row (Horizontal):'),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildColorBox(Colors.red, '1'),
                  _buildColorBox(Colors.green, '2'),
                  _buildColorBox(Colors.blue, '3'),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // COLUMN EXAMPLE
        Container(
          color: Colors.grey[200],
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Column (Vertical):'),
              const SizedBox(height: 8),
              _buildColorBox(Colors.red, 'First'),
              const SizedBox(height: 4),
              _buildColorBox(Colors.green, 'Second'),
              const SizedBox(height: 4),
              _buildColorBox(Colors.blue, 'Third'),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // NESTED ROW AND COLUMN
        Container(
          color: Colors.grey[200],
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Nested (Row inside Column):'),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      _buildColorBox(Colors.red, 'A1'),
                      const SizedBox(height: 4),
                      _buildColorBox(Colors.red, 'A2'),
                    ],
                  ),
                  Column(
                    children: [
                      _buildColorBox(Colors.green, 'B1'),
                      const SizedBox(height: 4),
                      _buildColorBox(Colors.green, 'B2'),
                    ],
                  ),
                  Column(
                    children: [
                      _buildColorBox(Colors.blue, 'C1'),
                      const SizedBox(height: 4),
                      _buildColorBox(Colors.blue, 'C2'),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildColorBox(Color color, String label) {
    return Container(
      width: 60,
      height: 60,
      color: color,
      child: Center(
        child: Text(
          label,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

// ============================================================================
// EXAMPLES: CUSTOM WIDGETS
// ============================================================================
/*
 * IMPORTANT FLUTTER PRINCIPLE:
 * Build complex UIs by composing simple widgets!
 *
 * Instead of creating complex widgets, break them into smaller,
 * reusable pieces. This makes your code:
 * - Easier to read
 * - Easier to test
 * - Easier to reuse
 *
 * iOS equivalent: Creating custom UIView subclasses, but lighter!
 */
class CustomWidgetExamples extends StatelessWidget {
  const CustomWidgetExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Using custom widgets
        const ProfileCard(
          name: 'Alice Johnson',
          title: 'Flutter Developer',
          avatarColor: Colors.purple,
        ),

        const SizedBox(height: 12),

        const ProfileCard(
          name: 'Bob Smith',
          title: 'iOS Developer learning Flutter',
          avatarColor: Colors.teal,
        ),

        const SizedBox(height: 12),

        const InfoBadge(
          icon: Icons.star,
          label: 'Beginner',
          color: Colors.orange,
        ),

        const SizedBox(height: 8),

        const InfoBadge(
          icon: Icons.code,
          label: 'Learning Dart',
          color: Colors.blue,
        ),
      ],
    );
  }
}

// CUSTOM WIDGET: Profile Card
class ProfileCard extends StatelessWidget {
  final String name;
  final String title;
  final Color avatarColor;

  const ProfileCard({
    super.key,
    required this.name,
    required this.title,
    required this.avatarColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 30,
            backgroundColor: avatarColor,
            child: Text(
              name[0],
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Text info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// CUSTOM WIDGET: Info Badge
class InfoBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const InfoBadge({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// TODO EXERCISES
// ============================================================================
class TodoExerciseSection extends StatelessWidget {
  const TodoExerciseSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.yellow[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.assignment, color: Colors.orange),
              const SizedBox(width: 8),
              Text(
                'YOUR TURN: Exercises',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange[800],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildExercise(
            '1. Create a MovieCard widget',
            'Make a custom widget that displays movie info (title, year, rating)',
          ),
          _buildExercise(
            '2. Create a WeatherWidget',
            'Show temperature, weather icon, and location using Row and Column',
          ),
          _buildExercise(
            '3. Create a SocialMediaPost',
            'Display user avatar, name, post text, and action buttons',
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              children: [
                Icon(Icons.lightbulb, color: Colors.blue),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Tip: Start by sketching the layout on paper, then break it into smaller widgets!',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExercise(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('□ ', style: TextStyle(fontSize: 20)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  description,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// 💡 KEY TAKEAWAYS FOR DAY 2
// ============================================================================
/*
 * 1. EVERYTHING IS A WIDGET
 *    - Text, Container, Row, Column, even your app itself
 *    - Widgets are descriptions of UI, not the actual UI
 *
 * 2. STATELESS WIDGETS ARE IMMUTABLE
 *    - Once created, they never change
 *    - To "change", you rebuild with new parameters
 *
 * 3. COMPOSITION OVER INHERITANCE
 *    - Build complex UIs by combining simple widgets
 *    - Don't create huge widgets - break them down!
 *
 * 4. THE BUILD METHOD
 *    - Called whenever Flutter needs to render your widget
 *    - Should be fast and pure (no side effects)
 *    - Returns a widget tree
 *
 * 5. CONST CONSTRUCTORS
 *    - Use 'const' when possible for better performance
 *    - Flutter can reuse const widgets
 *
 * FOR iOS DEVELOPERS:
 * - StatelessWidget ≈ UIView that renders once
 * - build() ≈ drawRect() but called more often
 * - Widget tree ≈ View hierarchy but rebuilt frequently
 * - Composition ≈ Using multiple subviews, but more lightweight
 *
 * TOMORROW:
 * Day 3: Layout Mastery
 * Learn advanced layout techniques and constraints!
 */
