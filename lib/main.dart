/*
 * FLUTTER LEARNING HUB
 * ====================
 *
 * Welcome to your 21-day Flutter learning journey!
 *
 * This is your central hub for accessing all lessons, exercises, and projects.
 * Follow the schedule in README.md and work through each day systematically.
 *
 * GETTING STARTED:
 * 1. Read README.md for the complete 21-day schedule
 * 2. Read IOS_TO_FLUTTER_GUIDE.md if you're coming from iOS
 * 3. Start with Day 1 exercises
 * 4. Work through lessons day by day
 * 5. Complete the challenges
 *
 * HOW TO RUN:
 * flutter run
 *
 * TIPS:
 * - Use hot reload (press 'r') to see changes instantly
 * - Use hot restart (press 'R') to reset app state
 * - Press 'h' for help in terminal
 * - Press 'q' to quit
 */

import 'package:flutter/material.dart';

// Import lesson files
import 'lessons/week1_fundamentals/day1_dart_basics.dart' as day1;
import 'lessons/week1_fundamentals/day2_stateless_widgets.dart' as day2;
import 'lessons/week2_state_management/day4_stateful_widgets.dart' as day4;

void main() {
  runApp(const FlutterLearningHub());
}

class FlutterLearningHub extends StatelessWidget {
  const FlutterLearningHub({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Learning Hub',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentWeek = 0;

  final List<Week> _weeks = [
    Week(
      title: 'Week 1: Fundamentals',
      description: 'Dart basics, widgets, and layouts',
      color: Colors.blue,
      days: [
        Day(
          number: 1,
          title: 'Dart Basics',
          description: 'Variables, functions, classes, and null safety',
          topics: ['Variables', 'Null Safety', 'Collections', 'Functions', 'Classes'],
          status: DayStatus.available,
          hasRunnable: false, // Pure Dart file
        ),
        Day(
          number: 2,
          title: 'Stateless Widgets',
          description: 'Your first Flutter UI components',
          topics: ['Widget Tree', 'Text', 'Container', 'Row & Column', 'Custom Widgets'],
          status: DayStatus.available,
          hasRunnable: true,
        ),
        Day(
          number: 3,
          title: 'Layout Mastery',
          description: 'Advanced layouts and constraints',
          topics: ['Flex Layouts', 'Stack', 'Constraints', 'Alignment', 'MediaQuery'],
          status: DayStatus.comingSoon,
          hasRunnable: false,
        ),
      ],
    ),
    Week(
      title: 'Week 2: State Management',
      description: 'State, navigation, and architecture',
      color: Colors.purple,
      days: [
        Day(
          number: 4,
          title: 'Stateful Widgets',
          description: 'Interactive widgets and setState',
          topics: ['StatefulWidget', 'setState()', 'Lifecycle', 'TextEditingController'],
          status: DayStatus.available,
          hasRunnable: true,
        ),
        Day(
          number: 5,
          title: 'Forms & Validation',
          description: 'User input and form handling',
          topics: ['Forms', 'Validation', 'Focus', 'Controllers'],
          status: DayStatus.comingSoon,
          hasRunnable: false,
        ),
        Day(
          number: 6,
          title: 'Lists & ListView',
          description: 'Dynamic lists and scrolling',
          topics: ['ListView.builder', 'Dismissible', 'RefreshIndicator'],
          status: DayStatus.comingSoon,
          hasRunnable: false,
        ),
      ],
    ),
    Week(
      title: 'Week 3: Advanced Topics',
      description: 'BLoC, networking, and storage',
      color: Colors.green,
      days: [
        Day(
          number: 11,
          title: 'BLoC Basics',
          description: 'Introduction to BLoC pattern',
          topics: ['Events', 'States', 'BlocProvider', 'BlocBuilder'],
          status: DayStatus.comingSoon,
          hasRunnable: false,
        ),
        Day(
          number: 15,
          title: 'Networking',
          description: 'HTTP requests and APIs',
          topics: ['async/await', 'Future', 'HTTP', 'JSON'],
          status: DayStatus.comingSoon,
          hasRunnable: false,
        ),
        Day(
          number: 21,
          title: 'Final Project',
          description: 'Build a complete app',
          topics: ['Social Feed', 'BLoC', 'API', 'Storage'],
          status: DayStatus.comingSoon,
          hasRunnable: false,
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Learning Hub'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              _showInfoDialog(context);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Welcome banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue[400]!, Colors.blue[600]!],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '👋 Welcome to Flutter!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '21-Day Journey from iOS to Flutter Developer',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildStatCard('Days', '21', Icons.calendar_today),
                    const SizedBox(width: 12),
                    _buildStatCard('Lessons', '15+', Icons.school),
                    const SizedBox(width: 12),
                    _buildStatCard('Projects', '4', Icons.build),
                  ],
                ),
              ],
            ),
          ),

          // Week tabs
          Container(
            color: Colors.grey[200],
            child: Row(
              children: [
                for (int i = 0; i < _weeks.length; i++)
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _currentWeek = i;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: _currentWeek == i ? Colors.white : Colors.transparent,
                          border: Border(
                            bottom: BorderSide(
                              color: _currentWeek == i
                                  ? _weeks[i].color
                                  : Colors.transparent,
                              width: 3,
                            ),
                          ),
                        ),
                        child: Text(
                          'Week ${i + 1}',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: _currentWeek == i
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: _currentWeek == i ? _weeks[i].color : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Week content
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Week title
                Text(
                  _weeks[_currentWeek].title,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: _weeks[_currentWeek].color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _weeks[_currentWeek].description,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 20),

                // Days
                for (var day in _weeks[_currentWeek].days)
                  _buildDayCard(context, day, _weeks[_currentWeek].color),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showQuickStart(context);
        },
        icon: const Icon(Icons.play_arrow),
        label: const Text('Quick Start'),
        backgroundColor: Colors.green,
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayCard(BuildContext context, Day day, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: day.status == DayStatus.available ? 4 : 1,
      child: InkWell(
        onTap: day.status == DayStatus.available && day.hasRunnable
            ? () => _runLesson(context, day.number)
            : null,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        '${day.number}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          day.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          day.description,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildStatusBadge(day.status),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: day.topics.map((topic) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: color.withOpacity(0.3)),
                    ),
                    child: Text(
                      topic,
                      style: TextStyle(
                        fontSize: 12,
                        color: color,
                      ),
                    ),
                  );
                }).toList(),
              ),
              if (day.status == DayStatus.available && day.hasRunnable)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Row(
                    children: [
                      const Icon(Icons.touch_app, size: 16, color: Colors.blue),
                      const SizedBox(width: 4),
                      Text(
                        'Tap to run lesson',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue[700],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(DayStatus status) {
    switch (status) {
      case DayStatus.available:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.green[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, size: 14, color: Colors.green[700]),
              const SizedBox(width: 4),
              Text(
                'Available',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.green[700],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      case DayStatus.comingSoon:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.orange[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.schedule, size: 14, color: Colors.orange[700]),
              const SizedBox(width: 4),
              Text(
                'Coming Soon',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.orange[700],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      case DayStatus.completed:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.blue[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.done_all, size: 14, color: Colors.blue[700]),
              const SizedBox(width: 4),
              Text(
                'Completed',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.blue[700],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
    }
  }

  void _runLesson(BuildContext context, int dayNumber) {
    // Note: We can't directly navigate to lesson files from here
    // because they use different main() functions
    // Instead, show instructions
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Day $dayNumber Lesson'),
        content: Text(
          'To run this lesson, use the terminal:\n\n'
          'flutter run lib/lessons/week${(dayNumber - 1) ~/ 7 + 1}_*/day${dayNumber}_*.dart\n\n'
          'Or check the README.md for the exact path.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }

  void _showInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.info, color: Colors.blue),
            SizedBox(width: 8),
            Text('About This Hub'),
          ],
        ),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Welcome to your Flutter learning journey!',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Text('📖 Resources:'),
              Text('• README.md - Full 21-day schedule'),
              Text('• IOS_TO_FLUTTER_GUIDE.md - iOS to Flutter guide'),
              Text('• exercises/ - Practice problems'),
              Text('• lessons/ - Interactive lessons'),
              SizedBox(height: 12),
              Text('🎯 How to Learn:'),
              Text('1. Follow the day-by-day schedule'),
              Text('2. Read lesson files carefully'),
              Text('3. Complete all TODO exercises'),
              Text('4. Build the daily challenges'),
              Text('5. Experiment and break things!'),
              SizedBox(height: 12),
              Text('💡 Pro Tips:'),
              Text('• Use hot reload (r) constantly'),
              Text('• Type code, don\'t copy-paste'),
              Text('• Read error messages carefully'),
              Text('• Join Flutter Discord for help'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Let\'s Go!'),
          ),
        ],
      ),
    );
  }

  void _showQuickStart(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.rocket_launch, color: Colors.green),
            SizedBox(width: 8),
            Text('Quick Start Guide'),
          ],
        ),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '🚀 Ready to start learning?',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 12),
              Text('DAY 1: Dart Basics'),
              Text('Run: dart run lib/exercises/dart_fundamentals.dart'),
              SizedBox(height: 8),
              Text('DAY 2: Stateless Widgets'),
              Text('Run: flutter run lib/lessons/week1_fundamentals/day2_stateless_widgets.dart'),
              SizedBox(height: 8),
              Text('DAY 4: Stateful Widgets'),
              Text('Run: flutter run lib/lessons/week2_state_management/day4_stateful_widgets.dart'),
              SizedBox(height: 16),
              Text(
                '📚 Each lesson file contains:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('• Detailed explanations'),
              Text('• Code examples'),
              Text('• Interactive demos'),
              Text('• Exercises and challenges'),
              Text('• iOS developer comparisons'),
              SizedBox(height: 12),
              Text(
                '💪 You\'ve got this!',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Start Learning!'),
          ),
        ],
      ),
    );
  }
}

// Data models
class Week {
  final String title;
  final String description;
  final Color color;
  final List<Day> days;

  Week({
    required this.title,
    required this.description,
    required this.color,
    required this.days,
  });
}

class Day {
  final int number;
  final String title;
  final String description;
  final List<String> topics;
  final DayStatus status;
  final bool hasRunnable;

  Day({
    required this.number,
    required this.title,
    required this.description,
    required this.topics,
    required this.status,
    required this.hasRunnable,
  });
}

enum DayStatus {
  available,
  comingSoon,
  completed,
}
