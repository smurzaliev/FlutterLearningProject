/*
 * DAY 6: LISTS & LISTVIEW
 * ========================
 *
 * Today you'll master displaying dynamic content with ListView - one of
 * Flutter's most important widgets. Learn efficient scrolling, item builders,
 * and advanced list features.
 *
 * WHAT YOU'LL LEARN TODAY:
 * - ListView vs ListView.builder
 * - Performance optimization
 * - Different list types
 * - Pull to refresh
 * - Swipe to dismiss
 * - Infinite scrolling
 *
 * FOR iOS DEVELOPERS:
 * ListView ≈ UITableView / UICollectionView
 * ListView.builder ≈ UITableView with cell reuse
 * Dismissible ≈ UITableViewRowAction
 * RefreshIndicator ≈ UIRefreshControl
 *
 * HOW TO RUN:
 * flutter run lib/lessons/week2_state_management/day6_lists.dart
 */

import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const Day6App());
}

class Day6App extends StatelessWidget {
  const Day6App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 6: Lists & ListView',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const ListLessonsPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ListLessonsPage extends StatefulWidget {
  const ListLessonsPage({super.key});

  @override
  State<ListLessonsPage> createState() => _ListLessonsPageState();
}

class _ListLessonsPageState extends State<ListLessonsPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const BasicListViewLesson(),
    const ListBuilderLesson(),
    const AdvancedListLesson(),
    const TodoListExample(),
    const InfiniteListExample(),
  ];

  final List<NavigationItem> _navigationItems = [
    NavigationItem('Basic', Icons.list),
    NavigationItem('Builder', Icons.build),
    NavigationItem('Advanced', Icons.star),
    NavigationItem('Todo', Icons.check_box),
    NavigationItem('Infinite', Icons.all_inclusive),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Day 6: Lists & ListView'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Row(
        children: [
          // Navigation rail
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            labelType: NavigationRailLabelType.all,
            backgroundColor: Colors.grey[100],
            destinations: _navigationItems.map((item) {
              return NavigationRailDestination(
                icon: Icon(item.icon),
                label: Text(item.label),
              );
            }).toList(),
          ),
          const VerticalDivider(thickness: 1, width: 1),
          // Content
          Expanded(
            child: _pages[_selectedIndex],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// LESSON 1: BASIC LISTVIEW
// ============================================================================
class BasicListViewLesson extends StatelessWidget {
  const BasicListViewLesson({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Basic ListView',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          // Basic ListView with children
          const Text(
            '1. ListView with Children',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Container(
            height: 200,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListView(
              padding: const EdgeInsets.all(8),
              children: [
                _buildListItem('Item 1', Colors.red),
                _buildListItem('Item 2', Colors.green),
                _buildListItem('Item 3', Colors.blue),
                _buildListItem('Item 4', Colors.orange),
                _buildListItem('Item 5', Colors.purple),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Horizontal ListView
          const Text(
            '2. Horizontal ListView',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Container(
            height: 120,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(8),
              children: [
                _buildHorizontalItem('Card 1', Colors.red),
                _buildHorizontalItem('Card 2', Colors.green),
                _buildHorizontalItem('Card 3', Colors.blue),
                _buildHorizontalItem('Card 4', Colors.orange),
                _buildHorizontalItem('Card 5', Colors.purple),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ListView.separated
          const Text(
            '3. ListView.separated',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Container(
            height: 300,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListView.separated(
              padding: const EdgeInsets.all(8),
              itemCount: 10,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.primaries[index % Colors.primaries.length],
                    child: Text('${index + 1}'),
                  ),
                  title: Text('List Item ${index + 1}'),
                  subtitle: Text('Subtitle for item ${index + 1}'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Tapped item ${index + 1}')),
                    );
                  },
                );
              },
              separatorBuilder: (context, index) {
                return const Divider();
              },
            ),
          ),

          const SizedBox(height: 24),

          // Key concepts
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
                  '💡 ListView Types',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                Text('• ListView() - Fixed list of widgets'),
                Text('• ListView.builder() - Build items on demand'),
                Text('• ListView.separated() - With separators'),
                Text('• ListView.custom() - Full control'),
                SizedBox(height: 12),
                Text(
                  '⚠️ Use ListView() only for small, fixed lists!',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListItem(String title, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color),
      ),
      child: Text(
        title,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildHorizontalItem(String title, Color color) {
    return Container(
      width: 150,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// ============================================================================
// LESSON 2: LISTVIEW.BUILDER (PERFORMANCE)
// ============================================================================
class ListBuilderLesson extends StatefulWidget {
  const ListBuilderLesson({super.key});

  @override
  State<ListBuilderLesson> createState() => _ListBuilderLessonState();
}

class _ListBuilderLessonState extends State<ListBuilderLesson> {
  final List<String> _items = List.generate(100, (index) => 'Item ${index + 1}');
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.offset >= _scrollController.position.maxScrollExtent &&
        !_scrollController.position.outOfRange) {
      // Reached the bottom
      print('Reached the bottom!');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ListView.builder Performance',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Efficiently renders ${_items.length} items',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
            ],
          ),
        ),

        // Performance comparison
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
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
                '🚀 Why use ListView.builder?',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('• Only builds visible items (lazy loading)'),
              Text('• Reuses widgets as you scroll (like UITableView)'),
              Text('• Memory efficient for large lists'),
              Text('• Perfect for dynamic or infinite lists'),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Scroll to top button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  _scrollController.animateTo(
                    0,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                },
                icon: const Icon(Icons.arrow_upward),
                label: const Text('Scroll to Top'),
              ),
              const SizedBox(width: 12),
              ElevatedButton.icon(
                onPressed: () {
                  _scrollController.animateTo(
                    _scrollController.position.maxScrollExtent,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                },
                icon: const Icon(Icons.arrow_downward),
                label: const Text('Scroll to Bottom'),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // ListView.builder
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: _items.length,
            itemBuilder: (context, index) {
              // This function is called only for visible items
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 4),
                child: ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.primaries[index % Colors.primaries.length],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  title: Text(_items[index]),
                  subtitle: Text('This is item number ${index + 1}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () {
                      setState(() {
                        _items.removeAt(index);
                      });
                    },
                  ),
                ),
              );
            },
          ),
        ),

        // Footer with item count
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.grey[200],
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.info_outline, size: 16),
              const SizedBox(width: 8),
              Text('Total items: ${_items.length}'),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// LESSON 3: ADVANCED LIST FEATURES
// ============================================================================
class AdvancedListLesson extends StatefulWidget {
  const AdvancedListLesson({super.key});

  @override
  State<AdvancedListLesson> createState() => _AdvancedListLessonState();
}

class _AdvancedListLessonState extends State<AdvancedListLesson> {
  List<String> _items = List.generate(20, (index) => 'Item ${index + 1}');
  bool _isLoading = false;

  Future<void> _refresh() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate network request
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _items = List.generate(20, (index) => 'Refreshed Item ${index + 1}');
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _refresh,
      child: CustomScrollView(
        slivers: [
          // Sliver app bar
          SliverAppBar(
            expandedHeight: 200,
            floating: true,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Advanced List Features'),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.indigo[400]!, Colors.purple[600]!],
                  ),
                ),
                child: const Center(
                  child: Icon(
                    Icons.list_alt,
                    size: 80,
                    color: Colors.white30,
                  ),
                ),
              ),
            ),
          ),

          // Loading indicator
          if (_isLoading)
            const SliverToBoxAdapter(
              child: LinearProgressIndicator(),
            ),

          // List header
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(16),
              color: Colors.grey[100],
              child: const Text(
                'Swipe down to refresh • Swipe items to dismiss',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // Dismissible list
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final item = _items[index];
                return Dismissible(
                  key: Key(item),
                  background: Container(
                    color: Colors.green,
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 20),
                    child: const Icon(Icons.check, color: Colors.white),
                  ),
                  secondaryBackground: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  confirmDismiss: (direction) async {
                    if (direction == DismissDirection.endToStart) {
                      // Delete confirmation
                      return await showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Delete Item?'),
                          content: Text('Are you sure you want to delete $item?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('Delete', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    }
                    return true;
                  },
                  onDismissed: (direction) {
                    setState(() {
                      _items.removeAt(index);
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          direction == DismissDirection.endToStart
                              ? '$item deleted'
                              : '$item completed',
                        ),
                        action: SnackBarAction(
                          label: 'Undo',
                          onPressed: () {
                            setState(() {
                              _items.insert(index, item);
                            });
                          },
                        ),
                      ),
                    );
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.primaries[index % Colors.primaries.length],
                        child: Text('${index + 1}'),
                      ),
                      title: Text(item),
                      subtitle: const Text('Swipe left to delete, right to complete'),
                      trailing: const Icon(Icons.drag_handle),
                    ),
                  ),
                );
              },
              childCount: _items.length,
            ),
          ),

          // Grid section
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Grid View Example',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // Sliver grid
          SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: Colors.primaries[index % Colors.primaries.length],
                    borderRadius: BorderRadius.circular(8),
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
              childCount: 12,
            ),
          ),

          // Spacer at bottom
          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// EXAMPLE 1: TODO LIST
// ============================================================================
class TodoListExample extends StatefulWidget {
  const TodoListExample({super.key});

  @override
  State<TodoListExample> createState() => _TodoListExampleState();
}

class _TodoListExampleState extends State<TodoListExample> {
  final List<TodoItem> _todos = [
    TodoItem('Learn Flutter basics', false),
    TodoItem('Master stateful widgets', false),
    TodoItem('Build a todo app', false),
    TodoItem('Study BLoC pattern', false),
  ];

  final TextEditingController _controller = TextEditingController();
  String _filter = 'all'; // all, active, completed

  List<TodoItem> get _filteredTodos {
    switch (_filter) {
      case 'active':
        return _todos.where((todo) => !todo.isCompleted).toList();
      case 'completed':
        return _todos.where((todo) => todo.isCompleted).toList();
      default:
        return _todos;
    }
  }

  void _addTodo() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _todos.add(TodoItem(_controller.text, false));
        _controller.clear();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.all(24),
          color: Colors.indigo,
          child: Column(
            children: [
              const Text(
                'Todo List',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              // Add todo field
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        hintText: 'Add a new todo...',
                        hintStyle: TextStyle(color: Colors.white54),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white54),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                      ),
                      onSubmitted: (_) => _addTodo(),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle, color: Colors.white),
                    onPressed: _addTodo,
                  ),
                ],
              ),
            ],
          ),
        ),

        // Filter chips
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilterChip(
                label: const Text('All'),
                selected: _filter == 'all',
                onSelected: (selected) {
                  setState(() {
                    _filter = 'all';
                  });
                },
              ),
              const SizedBox(width: 8),
              FilterChip(
                label: const Text('Active'),
                selected: _filter == 'active',
                onSelected: (selected) {
                  setState(() {
                    _filter = 'active';
                  });
                },
              ),
              const SizedBox(width: 8),
              FilterChip(
                label: const Text('Completed'),
                selected: _filter == 'completed',
                onSelected: (selected) {
                  setState(() {
                    _filter = 'completed';
                  });
                },
              ),
            ],
          ),
        ),

        // Todo list
        Expanded(
          child: _filteredTodos.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.inbox, size: 64, color: Colors.grey[400]),
                      const SizedBox(height: 16),
                      Text(
                        _filter == 'all'
                            ? 'No todos yet'
                            : 'No $_filter todos',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: _filteredTodos.length,
                  itemBuilder: (context, index) {
                    final todo = _filteredTodos[index];
                    final originalIndex = _todos.indexOf(todo);

                    return Dismissible(
                      key: Key(todo.title),
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      direction: DismissDirection.endToStart,
                      onDismissed: (_) {
                        setState(() {
                          _todos.removeAt(originalIndex);
                        });
                      },
                      child: CheckboxListTile(
                        title: Text(
                          todo.title,
                          style: TextStyle(
                            decoration: todo.isCompleted
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: todo.isCompleted ? Colors.grey : null,
                          ),
                        ),
                        value: todo.isCompleted,
                        onChanged: (value) {
                          setState(() {
                            todo.isCompleted = value!;
                          });
                        },
                      ),
                    );
                  },
                ),
        ),

        // Status bar
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.grey[200],
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_todos.where((t) => !t.isCompleted).length} active',
                style: TextStyle(color: Colors.grey[700]),
              ),
              Text(
                '${_todos.length} total',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                '${_todos.where((t) => t.isCompleted).length} completed',
                style: TextStyle(color: Colors.grey[700]),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// EXAMPLE 2: INFINITE SCROLLING LIST
// ============================================================================
class InfiniteListExample extends StatefulWidget {
  const InfiniteListExample({super.key});

  @override
  State<InfiniteListExample> createState() => _InfiniteListExampleState();
}

class _InfiniteListExampleState extends State<InfiniteListExample> {
  final ScrollController _scrollController = ScrollController();
  final List<int> _items = List.generate(20, (index) => index);
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isLoading) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    final delta = MediaQuery.of(context).size.height * 0.20;

    if (maxScroll - currentScroll <= delta) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate network request
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      final nextItems = List.generate(
        20,
        (index) => _items.length + index,
      );
      _items.addAll(nextItems);
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Text(
                'Infinite Scrolling',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Loaded ${_items.length} items',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
            ],
          ),
        ),

        // List
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            itemCount: _items.length + (_isLoading ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == _items.length) {
                // Loading indicator at the bottom
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              // Regular item
              final item = _items[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: ListTile(
                  leading: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.primaries[item % Colors.primaries.length],
                          Colors.primaries[(item + 1) % Colors.primaries.length],
                        ],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        '${item + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  title: Text('Item ${item + 1}'),
                  subtitle: Text('Loaded from batch ${(item ~/ 20) + 1}'),
                  trailing: Text(
                    _getTimeAgo(item),
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  String _getTimeAgo(int item) {
    final random = math.Random(item);
    final minutes = random.nextInt(60);
    if (minutes == 0) return 'Just now';
    if (minutes == 1) return '1 minute ago';
    return '$minutes minutes ago';
  }
}

// Data models
class NavigationItem {
  final String label;
  final IconData icon;

  NavigationItem(this.label, this.icon);
}

class TodoItem {
  final String title;
  bool isCompleted;

  TodoItem(this.title, this.isCompleted);
}

// ============================================================================
// 💡 KEY TAKEAWAYS FOR DAY 6
// ============================================================================
/*
 * 1. LISTVIEW TYPES:
 *    - ListView() - Small, fixed lists
 *    - ListView.builder() - Large or dynamic lists
 *    - ListView.separated() - With separators
 *    - ListView.custom() - Full control
 *
 * 2. PERFORMANCE:
 *    - Always use ListView.builder for large lists
 *    - Item builder only builds visible items
 *    - Automatic widget recycling
 *    - Add keys to items when reordering
 *
 * 3. SCROLL CONTROL:
 *    - ScrollController for programmatic scrolling
 *    - Listen to scroll events
 *    - Animate to positions
 *    - Detect when reaching edges
 *
 * 4. ADVANCED FEATURES:
 *    - RefreshIndicator for pull-to-refresh
 *    - Dismissible for swipe actions
 *    - Slivers for custom scroll effects
 *    - GridView for grid layouts
 *
 * 5. INFINITE SCROLLING:
 *    - Detect when near bottom
 *    - Load more data
 *    - Show loading indicator
 *    - Handle errors gracefully
 *
 * FOR iOS DEVELOPERS:
 * - ListView.builder ≈ UITableView with dequeueReusableCell
 * - RefreshIndicator ≈ UIRefreshControl
 * - Dismissible ≈ UITableView swipe actions
 * - ScrollController ≈ UIScrollViewDelegate
 *
 * COMMON MISTAKES:
 * - Using ListView() for long lists (performance!)
 * - Forgetting to dispose ScrollController
 * - Not using keys for reorderable lists
 * - Building expensive widgets in itemBuilder
 *
 * TOMORROW:
 * Day 7: Navigation & Routing
 * Learn to navigate between screens!
 */