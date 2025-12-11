/*
 * DAY 3: LAYOUT MASTERY
 * =====================
 *
 * Today you'll master Flutter's layout system - the foundation of building
 * beautiful UIs. Understanding constraints and flex layouts is crucial!
 *
 * WHAT YOU'LL LEARN TODAY:
 * - Flutter's layout algorithm
 * - Constraints and sizing
 * - Row and Column in depth
 * - Stack and Positioned
 * - Expanded and Flexible
 * - Common layout patterns
 *
 * FOR iOS DEVELOPERS:
 * Flutter layout ≈ Auto Layout but different philosophy
 * No Interface Builder - everything in code
 * Constraints flow down, sizes flow up
 * Much simpler than Auto Layout once you understand it!
 *
 * HOW TO RUN:
 * flutter run lib/lessons/week1_fundamentals/day3_layouts.dart
 */

import 'package:flutter/material.dart';

void main() {
  runApp(const Day3App());
}

class Day3App extends StatelessWidget {
  const Day3App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 3: Layout Mastery',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      home: const LayoutLessonsPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LayoutLessonsPage extends StatefulWidget {
  const LayoutLessonsPage({super.key});

  @override
  State<LayoutLessonsPage> createState() => _LayoutLessonsPageState();
}

class _LayoutLessonsPageState extends State<LayoutLessonsPage> {
  int _selectedLesson = 0;

  final List<LessonItem> _lessons = [
    LessonItem(
      title: 'Layout Algorithm',
      icon: Icons.architecture,
      page: const LayoutAlgorithmLesson(),
    ),
    LessonItem(
      title: 'Row & Column Deep Dive',
      icon: Icons.view_column,
      page: const FlexLayoutLesson(),
    ),
    LessonItem(
      title: 'Stack & Positioned',
      icon: Icons.layers,
      page: const StackLesson(),
    ),
    LessonItem(
      title: 'Responsive Design',
      icon: Icons.devices,
      page: const ResponsiveLesson(),
    ),
    LessonItem(
      title: 'Common Patterns',
      icon: Icons.dashboard,
      page: const CommonPatternsLesson(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Day 3: Layout Mastery'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Row(
        children: [
          // Side navigation
          Container(
            width: 200,
            color: Colors.grey[100],
            child: ListView.builder(
              itemCount: _lessons.length,
              itemBuilder: (context, index) {
                final lesson = _lessons[index];
                final isSelected = index == _selectedLesson;

                return ListTile(
                  leading: Icon(
                    lesson.icon,
                    color: isSelected ? Colors.orange : Colors.grey,
                  ),
                  title: Text(
                    lesson.title,
                    style: TextStyle(
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? Colors.orange : Colors.black,
                    ),
                  ),
                  selected: isSelected,
                  selectedTileColor: Colors.orange.withOpacity(0.1),
                  onTap: () {
                    setState(() {
                      _selectedLesson = index;
                    });
                  },
                );
              },
            ),
          ),
          // Main content
          Expanded(
            child: _lessons[_selectedLesson].page,
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// LESSON 1: FLUTTER'S LAYOUT ALGORITHM
// ============================================================================
class LayoutAlgorithmLesson extends StatelessWidget {
  const LayoutAlgorithmLesson({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Flutter\'s Layout Algorithm',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'The Golden Rule: "Constraints go down. Sizes go up. Parent sets position."',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // Visual demonstration
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '📐 The Layout Process:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                _buildStep('1️⃣', 'Parent passes constraints DOWN to child'),
                _buildStep('2️⃣', 'Child decides its size within constraints'),
                _buildStep('3️⃣', 'Child returns its size UP to parent'),
                _buildStep('4️⃣', 'Parent positions the child'),
              ],
            ),
          ),

          const SizedBox(height: 24),
          const Text(
            'Understanding Constraints',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          // Constraint examples
          _buildConstraintExample(
            'Tight Constraints',
            'Width and height are fixed',
            Container(
              width: 150,
              height: 100,
              color: Colors.purple,
              child: const Center(
                child: Text(
                  'Fixed Size\n150x100',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),

          _buildConstraintExample(
            'Loose Constraints',
            'Child can be any size up to maximum',
            Container(
              constraints: const BoxConstraints(
                maxWidth: 200,
                maxHeight: 100,
              ),
              color: Colors.green,
              padding: const EdgeInsets.all(16),
              child: const Text(
                'I size myself!',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),

          _buildConstraintExample(
            'Unbounded Constraints',
            'No maximum (careful - can cause errors!)',
            Container(
              color: Colors.orange,
              padding: const EdgeInsets.all(16),
              child: const Text(
                'Unbounded in scrollable',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Common errors section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.red),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.warning, color: Colors.red),
                    SizedBox(width: 8),
                    Text(
                      'Common Layout Errors',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildErrorExample(
                  'RenderFlex overflowed',
                  'Content exceeds available space',
                  'Use Expanded, Flexible, or scroll widgets',
                ),
                _buildErrorExample(
                  'Unbounded height/width',
                  'Column in Column, Row in Row without bounds',
                  'Wrap inner flex widget with Expanded',
                ),
                _buildErrorExample(
                  'Incorrect parent usage',
                  'Expanded outside Row/Column',
                  'Expanded only works inside Flex widgets',
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // iOS comparison
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '🍎 iOS Comparison',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                _buildComparison('Auto Layout', 'Flutter Layout'),
                _buildComparison('Constraints are complex', 'Constraints are simple'),
                _buildComparison('Visual editor', 'Code only'),
                _buildComparison('Priority system', 'Widget hierarchy'),
                _buildComparison('Intrinsic content size', 'Child reports size'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep(String number, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(number, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 14)),
          ),
        ],
      ),
    );
  }

  Widget _buildConstraintExample(String title, String description, Widget demo) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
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
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          demo,
        ],
      ),
    );
  }

  Widget _buildErrorExample(String error, String cause, String solution) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '❌ $error',
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
          ),
          Text('Cause: $cause', style: const TextStyle(fontSize: 12)),
          Text(
            'Solution: $solution',
            style: const TextStyle(fontSize: 12, color: Colors.green),
          ),
        ],
      ),
    );
  }

  Widget _buildComparison(String ios, String flutter) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(ios, style: const TextStyle(fontSize: 12)),
          ),
          const Icon(Icons.arrow_forward, size: 16),
          Expanded(
            child: Text(flutter, style: const TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// LESSON 2: ROW & COLUMN DEEP DIVE
// ============================================================================
class FlexLayoutLesson extends StatefulWidget {
  const FlexLayoutLesson({super.key});

  @override
  State<FlexLayoutLesson> createState() => _FlexLayoutLessonState();
}

class _FlexLayoutLessonState extends State<FlexLayoutLesson> {
  MainAxisAlignment _mainAxisAlignment = MainAxisAlignment.start;
  CrossAxisAlignment _crossAxisAlignment = CrossAxisAlignment.center;
  MainAxisSize _mainAxisSize = MainAxisSize.max;
  bool _isRow = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Row & Column Deep Dive',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          // Interactive controls
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Interactive Flex Layout',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),

                  // Direction toggle
                  Row(
                    children: [
                      const Text('Direction:'),
                      const SizedBox(width: 16),
                      SegmentedButton<bool>(
                        segments: const [
                          ButtonSegment(value: true, label: Text('Row')),
                          ButtonSegment(value: false, label: Text('Column')),
                        ],
                        selected: {_isRow},
                        onSelectionChanged: (Set<bool> selection) {
                          setState(() {
                            _isRow = selection.first;
                          });
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Main axis alignment
                  const Text('Main Axis Alignment:'),
                  Wrap(
                    spacing: 8,
                    children: MainAxisAlignment.values.map((alignment) {
                      return ChoiceChip(
                        label: Text(alignment.name),
                        selected: _mainAxisAlignment == alignment,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() {
                              _mainAxisAlignment = alignment;
                            });
                          }
                        },
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 16),

                  // Cross axis alignment
                  const Text('Cross Axis Alignment:'),
                  Wrap(
                    spacing: 8,
                    children: CrossAxisAlignment.values.map((alignment) {
                      return ChoiceChip(
                        label: Text(alignment.name),
                        selected: _crossAxisAlignment == alignment,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() {
                              _crossAxisAlignment = alignment;
                            });
                          }
                        },
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 16),

                  // Main axis size
                  const Text('Main Axis Size:'),
                  Wrap(
                    spacing: 8,
                    children: MainAxisSize.values.map((size) {
                      return ChoiceChip(
                        label: Text(size.name),
                        selected: _mainAxisSize == size,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() {
                              _mainAxisSize = size;
                            });
                          }
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Visual demonstration
          Container(
            height: 300,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 2),
              color: Colors.grey[100],
            ),
            child: _isRow
                ? Row(
                    mainAxisAlignment: _mainAxisAlignment,
                    crossAxisAlignment: _crossAxisAlignment,
                    mainAxisSize: _mainAxisSize,
                    children: _buildDemoWidgets(),
                  )
                : Column(
                    mainAxisAlignment: _mainAxisAlignment,
                    crossAxisAlignment: _crossAxisAlignment,
                    mainAxisSize: _mainAxisSize,
                    children: _buildDemoWidgets(),
                  ),
          ),

          const SizedBox(height: 24),

          // Expanded and Flexible examples
          const Text(
            'Expanded vs Flexible',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          _buildExpandedExample(),

          const SizedBox(height: 24),

          // Tips section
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
                  '💡 Pro Tips',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                Text('• Use Expanded to fill available space'),
                Text('• Use Flexible to take up to available space'),
                Text('• Spacer() = Expanded(child: Container())'),
                Text('• MainAxis = direction of the flex widget'),
                Text('• CrossAxis = perpendicular to main axis'),
                Text('• Use mainAxisSize: MainAxisSize.min to shrink wrap'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildDemoWidgets() {
    return [
      Container(
        width: 60,
        height: 60,
        color: Colors.red,
        child: const Center(
          child: Text('1', style: TextStyle(color: Colors.white)),
        ),
      ),
      Container(
        width: 80,
        height: 40,
        color: Colors.green,
        child: const Center(
          child: Text('2', style: TextStyle(color: Colors.white)),
        ),
      ),
      Container(
        width: 50,
        height: 80,
        color: Colors.blue,
        child: const Center(
          child: Text('3', style: TextStyle(color: Colors.white)),
        ),
      ),
    ];
  }

  Widget _buildExpandedExample() {
    return Column(
      children: [
        // Expanded example
        Container(
          height: 60,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                color: Colors.purple,
                child: const Center(
                  child: Text('Fixed', style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
              ),
              Expanded(
                child: Container(
                  color: Colors.purple[300],
                  child: const Center(
                    child: Text('Expanded', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),
              Container(
                width: 60,
                color: Colors.purple,
                child: const Center(
                  child: Text('Fixed', style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Flexible example
        Container(
          height: 60,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                color: Colors.orange,
                child: const Center(
                  child: Text('Fixed', style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
              ),
              Flexible(
                child: Container(
                  color: Colors.orange[300],
                  padding: const EdgeInsets.all(8),
                  child: const Text('Flexible takes only needed space', style: TextStyle(fontSize: 12)),
                ),
              ),
              Container(
                width: 60,
                color: Colors.orange,
                child: const Center(
                  child: Text('Fixed', style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Flex example
        Container(
          height: 60,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
          ),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  color: Colors.teal[700],
                  child: const Center(
                    child: Text('flex: 2', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  color: Colors.teal[500],
                  child: const Center(
                    child: Text('flex: 1', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Container(
                  color: Colors.teal[300],
                  child: const Center(
                    child: Text('flex: 3', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// LESSON 3: STACK & POSITIONED
// ============================================================================
class StackLesson extends StatelessWidget {
  const StackLesson({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Stack & Positioned',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Overlay widgets on top of each other',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // Basic Stack example
          const Text(
            'Basic Stack',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Container(
            height: 250,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 2),
              color: Colors.grey[100],
            ),
            child: Stack(
              children: [
                // Background
                Container(
                  color: Colors.blue[100],
                ),
                // Positioned widgets
                const Positioned(
                  top: 20,
                  left: 20,
                  child: _StackItem(
                    color: Colors.red,
                    text: 'Top Left',
                  ),
                ),
                const Positioned(
                  top: 20,
                  right: 20,
                  child: _StackItem(
                    color: Colors.green,
                    text: 'Top Right',
                  ),
                ),
                const Positioned(
                  bottom: 20,
                  left: 20,
                  child: _StackItem(
                    color: Colors.orange,
                    text: 'Bottom Left',
                  ),
                ),
                const Positioned(
                  bottom: 20,
                  right: 20,
                  child: _StackItem(
                    color: Colors.purple,
                    text: 'Bottom Right',
                  ),
                ),
                // Center widget
                const Center(
                  child: _StackItem(
                    color: Colors.blue,
                    text: 'Center',
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Profile Card Example
          const Text(
            'Practical Example: Profile Card',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Center(
            child: SizedBox(
              width: 300,
              height: 200,
              child: Stack(
                children: [
                  // Background card
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Colors.blue[400]!, Colors.purple[600]!],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                  ),
                  // Profile info
                  const Positioned(
                    left: 20,
                    bottom: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'John Doe',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Flutter Developer',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Avatar
                  Positioned(
                    right: 20,
                    top: 20,
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 38,
                        backgroundColor: Colors.orange[300],
                        child: const Text(
                          'JD',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Badge
                  Positioned(
                    right: 15,
                    top: 15,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Alignment example
          const Text(
            'Stack Alignment',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildAlignmentExample('topLeft', Alignment.topLeft),
              _buildAlignmentExample('center', Alignment.center),
              _buildAlignmentExample('bottomRight', Alignment.bottomRight),
            ],
          ),

          const SizedBox(height: 24),

          // iOS comparison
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
                  '🍎 iOS Comparison',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                Text('• Stack ≈ UIView with subviews + z-index'),
                Text('• Positioned ≈ Absolute positioning with frame'),
                Text('• alignment ≈ Content alignment'),
                Text('• Stack respects widget order (last = on top)'),
                Text('• Use for overlays, badges, floating buttons'),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Common use cases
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
                  '✨ Common Use Cases',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                Text('• Profile cards with overlays'),
                Text('• Notification badges on icons'),
                Text('• Floating action buttons'),
                Text('• Loading overlays'),
                Text('• Custom app bars'),
                Text('• Image with gradient overlay'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlignmentExample(String label, AlignmentGeometry alignment) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            color: Colors.grey[200],
          ),
          child: Stack(
            alignment: alignment,
            children: [
              Container(
                width: 40,
                height: 40,
                color: Colors.orange,
                child: const Center(
                  child: Text(
                    'A',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

// Helper widget for Stack examples
class _StackItem extends StatelessWidget {
  final Color color;
  final String text;

  const _StackItem({
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// ============================================================================
// LESSON 4: RESPONSIVE DESIGN
// ============================================================================
class ResponsiveLesson extends StatelessWidget {
  const ResponsiveLesson({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Responsive Design',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          // MediaQuery info
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Current Device Info',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text('Width: ${MediaQuery.of(context).size.width.toStringAsFixed(0)} px'),
                  Text('Height: ${MediaQuery.of(context).size.height.toStringAsFixed(0)} px'),
                  Text('Pixel Ratio: ${MediaQuery.of(context).devicePixelRatio}'),
                  Text('Orientation: ${MediaQuery.of(context).orientation.name}'),
                  Text('Platform Brightness: ${MediaQuery.of(context).platformBrightness.name}'),
                  const SizedBox(height: 12),
                  Text(
                    _getDeviceType(context),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Responsive grid example
          const Text(
            'Responsive Grid',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = 2;
              if (constraints.maxWidth > 600) crossAxisCount = 3;
              if (constraints.maxWidth > 900) crossAxisCount = 4;
              if (constraints.maxWidth > 1200) crossAxisCount = 5;

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1,
                ),
                itemCount: 12,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.primaries[index % Colors.primaries.length],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),

          const SizedBox(height: 24),

          // Breakpoints guide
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
                  '📱 Common Breakpoints',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                Text('• Mobile: < 600px'),
                Text('• Tablet: 600px - 900px'),
                Text('• Desktop: > 900px'),
                Text('• Large Desktop: > 1200px'),
                SizedBox(height: 12),
                Text(
                  'Use LayoutBuilder or MediaQuery to adapt your UI!',
                  style: TextStyle(fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Responsive text
          const Text(
            'Responsive Text',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Text(
            'This text scales with screen width',
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.width * 0.04,
            ),
          ),

          const SizedBox(height: 24),

          // Tips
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
                  '💡 Responsive Tips',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                Text('• Use MediaQuery for device info'),
                Text('• Use LayoutBuilder for parent constraints'),
                Text('• Use Flexible/Expanded for fluid layouts'),
                Text('• Test on different screen sizes'),
                Text('• Consider orientation changes'),
                Text('• Use AspectRatio for consistent sizing'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getDeviceType(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return '📱 Mobile Device';
    if (width < 900) return '📱 Tablet';
    if (width < 1200) return '💻 Desktop';
    return '🖥️ Large Desktop';
  }
}

// ============================================================================
// LESSON 5: COMMON LAYOUT PATTERNS
// ============================================================================
class CommonPatternsLesson extends StatelessWidget {
  const CommonPatternsLesson({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Common Layout Patterns',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          // Pattern 1: Header-Body-Footer
          _buildPatternSection(
            'Header-Body-Footer',
            'Classic app layout structure',
            Container(
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
              ),
              child: Column(
                children: [
                  // Header
                  Container(
                    height: 60,
                    color: Colors.blue,
                    child: const Center(
                      child: Text(
                        'Header',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  // Body
                  Expanded(
                    child: Container(
                      color: Colors.grey[100],
                      child: const Center(child: Text('Body Content')),
                    ),
                  ),
                  // Footer
                  Container(
                    height: 60,
                    color: Colors.grey[800],
                    child: const Center(
                      child: Text(
                        'Footer',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Pattern 2: Sidebar Layout
          _buildPatternSection(
            'Sidebar Layout',
            'Navigation sidebar with content',
            Container(
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
              ),
              child: Row(
                children: [
                  // Sidebar
                  Container(
                    width: 200,
                    color: Colors.indigo,
                    child: const Center(
                      child: Text(
                        'Sidebar',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  // Content
                  Expanded(
                    child: Container(
                      color: Colors.white,
                      child: const Center(child: Text('Main Content')),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Pattern 3: Card Grid
          _buildPatternSection(
            'Card Grid',
            'Responsive card layout',
            Container(
              height: 300,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                color: Colors.grey[50],
              ),
              child: GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: List.generate(6, (index) {
                  return Card(
                    child: Center(
                      child: Text('Card ${index + 1}'),
                    ),
                  );
                }),
              ),
            ),
          ),

          // Pattern 4: List with FAB
          _buildPatternSection(
            'List with Floating Action Button',
            'Common mobile pattern',
            Container(
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
              ),
              child: Stack(
                children: [
                  // List
                  ListView.builder(
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: CircleAvatar(child: Text('$index')),
                        title: Text('Item $index'),
                        subtitle: Text('Subtitle for item $index'),
                      );
                    },
                  ),
                  // FAB
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: FloatingActionButton(
                      onPressed: () {},
                      child: const Icon(Icons.add),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Summary tips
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
                  '🎯 Layout Best Practices',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                Text('• Start simple, add complexity gradually'),
                Text('• Use Container for styling single widgets'),
                Text('• Use Padding instead of Container when only padding needed'),
                Text('• Prefer const widgets for performance'),
                Text('• Break complex layouts into smaller widgets'),
                Text('• Test on different screen sizes'),
                Text('• Use debug tools (Widget Inspector)'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatternSection(String title, String description, Widget demo) {
    return Container(
      margin: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(
            description,
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 12),
          demo,
        ],
      ),
    );
  }
}

// Data model
class LessonItem {
  final String title;
  final IconData icon;
  final Widget page;

  LessonItem({
    required this.title,
    required this.icon,
    required this.page,
  });
}

// ============================================================================
// 💡 KEY TAKEAWAYS FOR DAY 3
// ============================================================================
/*
 * 1. FLUTTER'S LAYOUT RULE:
 *    "Constraints go down. Sizes go up. Parent sets position."
 *
 * 2. ROW AND COLUMN:
 *    - MainAxis: Direction of the widget (horizontal for Row, vertical for Column)
 *    - CrossAxis: Perpendicular to main axis
 *    - Use Expanded/Flexible for flexible layouts
 *
 * 3. STACK:
 *    - Overlay widgets on top of each other
 *    - Use Positioned for absolute positioning
 *    - Great for badges, overlays, custom designs
 *
 * 4. RESPONSIVE DESIGN:
 *    - Use MediaQuery for device info
 *    - Use LayoutBuilder for parent constraints
 *    - Define breakpoints for different screen sizes
 *
 * 5. COMMON ERRORS:
 *    - RenderFlex overflow: Use Expanded or scroll widgets
 *    - Unbounded height: Wrap with container or use shrinkWrap
 *    - Wrong parent: Expanded only in Row/Column
 *
 * FOR iOS DEVELOPERS:
 * - Simpler than Auto Layout once you understand it
 * - No visual editor but hot reload is faster
 * - Think in terms of composition, not constraints
 * - Debug with Widget Inspector
 *
 * TOMORROW:
 * Day 4: Stateful Widgets & setState()
 * Learn to make your UI interactive!
 */