# Flutter Learning Journey: From iOS to Flutter Developer

Welcome to your comprehensive 21-day Flutter learning bootcamp! This project is specifically designed for iOS developers transitioning to Flutter. By the end of this journey, you'll be a confident junior Flutter developer ready to build production apps.

## 🎯 Learning Objectives

By completing this course, you will master:
- Dart programming language fundamentals
- Flutter widget system (Stateless & Stateful)
- State management patterns (setState, InheritedWidget, BLoC)
- Navigation and routing
- Form handling and validation
- Networking and API integration
- Local data persistence
- Material Design principles
- Flutter best practices and patterns

## 📱 For iOS Developers: Key Differences

Before diving in, check out [`IOS_TO_FLUTTER_GUIDE.md`](IOS_TO_FLUTTER_GUIDE.md) for:
- UIKit vs Flutter Widget comparisons
- UIViewController vs StatefulWidget
- AutoLayout vs Flutter layout system
- Storyboards vs declarative UI
- Common iOS patterns in Flutter

## 🗓️ 21-Day Learning Schedule

### **Week 1: Fundamentals (Days 1-7)**

#### **Day 1: Dart Basics**
**Time**: 3-4 hours

**Morning Session (2 hours):**
- Read Dart language tour: https://dart.dev/language
- Complete `exercises/dart_fundamentals.dart`
- Focus on: variables, types, functions, classes

**Afternoon Session (1-2 hours):**
- Study `lessons/week1_fundamentals/day1_dart_basics.dart`
- Complete all TODO exercises in the file
- Run and experiment with code examples

**Key Concepts:**
- Null safety (`?`, `!`, `??`)
- Named parameters and optional parameters
- Arrow functions and anonymous functions
- Classes and constructors
- `const` vs `final` vs `var`

**Resources:**
- [Dart Language Tour](https://dart.dev/language)
- [Dart Null Safety](https://dart.dev/null-safety)
- [DartPad Online Editor](https://dartpad.dev/)

---

#### **Day 2: Your First Widget - Stateless Widgets**
**Time**: 3-4 hours

**Morning Session (1.5 hours):**
- Read: [Introduction to Widgets](https://docs.flutter.dev/ui/widgets-intro)
- Understand the widget tree concept
- Learn about `build()` method and immutability

**Hands-On Session (2 hours):**
- Study `lessons/week1_fundamentals/day2_stateless_widgets.dart`
- Build 3 custom stateless widgets
- Experiment with different Material widgets

**Key Concepts:**
- Everything is a widget
- Composition over inheritance
- Immutability and `const` constructors
- The widget tree and element tree
- Hot reload vs hot restart

**Challenge:**
Create a personal profile card widget with your photo, name, title, and bio.

**Resources:**
- [Flutter Widget Catalog](https://docs.flutter.dev/ui/widgets)
- [Layout Widgets](https://docs.flutter.dev/ui/widgets/layout)

---

#### **Day 3: Layout Mastery**
**Time**: 3-4 hours

**Morning Session (2 hours):**
- Study `lessons/week1_fundamentals/day3_layouts.dart`
- Master: Column, Row, Stack, Container, Padding
- Understand MainAxisAlignment and CrossAxisAlignment
- Learn constraints: "Constraints go down. Sizes go up. Parent sets position."

**Afternoon Session (1-2 hours):**
- Complete layout challenges in the lesson file
- Build complex nested layouts
- Experiment with Expanded, Flexible, Spacer

**Key Concepts:**
- Flex layouts (Row/Column)
- Stack and Positioned widgets
- Constraints and sizing
- Alignment and spacing
- MediaQuery for responsive design

**Challenge:**
Recreate a screen from your favorite iOS app using Flutter layouts.

**Resources:**
- [Understanding Constraints](https://docs.flutter.dev/ui/layout/constraints)
- [Layout Cheat Sheet](https://medium.com/flutter-community/flutter-layout-cheat-sheet-5363348d037e)

---

#### **Day 4: Stateful Widgets & setState**
**Time**: 3-4 hours

**Morning Session (2 hours):**
- Study `lessons/week2_state_management/day4_stateful_widgets.dart`
- Understand the difference between StatelessWidget and StatefulWidget
- Learn the widget lifecycle
- Master `setState()` method

**Afternoon Session (1-2 hours):**
- Build interactive widgets
- Create a counter, toggle switches, and form inputs
- Debug state changes

**Key Concepts:**
- StatefulWidget vs StatelessWidget
- State lifecycle: initState, build, dispose
- `setState()` and when to use it
- `widget.property` to access widget config from State
- Performance considerations

**iOS Comparison:**
- State ≈ UIViewController properties that trigger UI updates
- setState() ≈ Manually updating UILabel.text or view.setNeedsLayout()
- Build method ≈ viewDidLoad + continuous re-rendering

**Challenge:**
Build a temperature converter (Celsius ↔ Fahrenheit) with input validation.

**Resources:**
- [StatefulWidget Documentation](https://api.flutter.dev/flutter/widgets/StatefulWidget-class.html)
- [State Management Intro](https://docs.flutter.dev/data-and-backend/state-mgmt/intro)

---

#### **Day 5: User Input & Forms**
**Time**: 3-4 hours

**Morning Session (1.5 hours):**
- Study `lessons/week2_state_management/day5_forms.dart`
- Learn TextEditingController
- Understand Form and TextFormField
- Focus management and keyboard handling

**Afternoon Session (2 hours):**
- Build a registration form
- Implement validation
- Handle form submission

**Key Concepts:**
- TextEditingController lifecycle
- Form widget and GlobalKey
- Built-in validators
- Focus nodes and keyboard dismissal
- Text input formatters

**Challenge:**
Create a multi-step registration form with validation:
1. Personal info (name, email)
2. Password creation (with confirmation)
3. Summary and submit

**Resources:**
- [Form Validation](https://docs.flutter.dev/cookbook/forms/validation)
- [TextFormField Class](https://api.flutter.dev/flutter/material/TextFormField-class.html)

---

#### **Day 6: Lists & ListView**
**Time**: 3-4 hours

**Morning Session (2 hours):**
- Study `lessons/week2_state_management/day6_lists.dart`
- Master ListView, ListView.builder, ListView.separated
- Understand lazy loading and performance
- Learn GridView

**Afternoon Session (1-2 hours):**
- Build dynamic lists
- Implement add/remove items
- Create pull-to-refresh
- Build infinite scroll

**Key Concepts:**
- ListView vs ListView.builder (performance!)
- IndexedWidgetBuilder
- Dismissible widget
- RefreshIndicator
- ScrollController

**iOS Comparison:**
- ListView.builder ≈ UITableView with cell reuse
- GridView ≈ UICollectionView
- Dismissible ≈ UITableViewRowAction/swipe actions

**Challenge:**
Build a task list app where you can:
- Add tasks
- Mark as complete
- Swipe to delete
- Pull to refresh

**Resources:**
- [ListView Documentation](https://api.flutter.dev/flutter/widgets/ListView-class.html)
- [Lists Cookbook](https://docs.flutter.dev/cookbook/lists)

---

#### **Day 7: Review & Mini Project**
**Time**: 4-5 hours

**Task:**
Build a **Personal Expense Tracker** combining everything from Week 1:
- Stateless widgets for displaying expense items
- Stateful widget for adding expenses
- Form validation
- ListView to display expenses
- Calculate and display total

**Requirements:**
1. Add expense with title, amount, date
2. Display list of expenses
3. Show total at the top
4. Delete expenses (swipe or button)
5. At least 3 expense categories with icons

**Bonus Challenges:**
- Add filtering by category
- Sort by date or amount
- Persist data using setState (Week 3 will cover real persistence)

**Reflection:**
Write comments in your code explaining:
- Why you chose stateless vs stateful widgets
- How data flows through your app
- What challenges you faced

---

### **Week 2: State Management & Navigation (Days 8-14)**

#### **Day 8: Navigation Basics**
**Time**: 3-4 hours

**Morning Session (2 hours):**
- Study `lessons/week2_state_management/day7_navigation.dart`
- Learn Navigator.push and Navigator.pop
- Understand MaterialPageRoute
- Pass data between screens

**Afternoon Session (1-2 hours):**
- Build multi-screen app
- Implement navigation patterns
- Return data from screens

**Key Concepts:**
- Navigation stack (push/pop)
- Routes and MaterialPageRoute
- Passing arguments to routes
- Returning data with pop()
- Named routes

**iOS Comparison:**
- Navigator ≈ UINavigationController
- push/pop ≈ pushViewController/popViewController
- MaterialPageRoute ≈ Transition animation
- Named routes ≈ Storyboard segues

**Challenge:**
Build a multi-page form wizard with forward/back navigation and data passing.

**Resources:**
- [Navigation Cookbook](https://docs.flutter.dev/cookbook/navigation)
- [Navigator Class](https://api.flutter.dev/flutter/widgets/Navigator-class.html)

---

#### **Day 9: Advanced Navigation (Named Routes & Deep Linking)**
**Time**: 3-4 hours

**Morning Session (2 hours):**
- Study `lessons/week2_state_management/day8_named_routes.dart`
- Set up named routes in MaterialApp
- Learn onGenerateRoute
- Handle route arguments

**Afternoon Session (1-2 hours):**
- Introduction to go_router package
- Set up declarative routing
- Implement nested navigation

**Key Concepts:**
- Named routes map
- RouteSettings and arguments
- Route guards
- Nested navigation
- Deep linking basics

**Challenge:**
Refactor Day 8 challenge to use named routes.

**Resources:**
- [Named Routes](https://docs.flutter.dev/cookbook/navigation/named-routes)
- [go_router Package](https://pub.dev/packages/go_router)

---

#### **Day 10: InheritedWidget & Provider Basics**
**Time**: 3-4 hours

**Morning Session (2 hours):**
- Study `lessons/week2_state_management/day9_inherited_widget.dart`
- Understand prop drilling problem
- Learn InheritedWidget pattern
- Introduction to Provider package

**Afternoon Session (1-2 hours):**
- Refactor previous apps with Provider
- Implement ChangeNotifier
- Use Consumer and Selector

**Key Concepts:**
- Widget tree and context
- InheritedWidget.of(context)
- ChangeNotifier pattern
- Provider vs Consumer
- Listening to changes

**iOS Comparison:**
- Provider ≈ Dependency injection / passing delegates
- ChangeNotifier ≈ NotificationCenter + KVO
- Context ≈ Finding view controller in hierarchy

**Challenge:**
Build a shopping cart with Provider:
- Product list screen
- Add to cart from any screen
- Cart badge showing count
- Cart screen with total

**Resources:**
- [Provider Package](https://pub.dev/packages/provider)
- [Simple State Management](https://docs.flutter.dev/data-and-backend/state-mgmt/simple)

---

#### **Day 11-12: Introduction to BLoC Pattern**
**Time**: 6-7 hours (2 days)

**Day 11 Morning (2 hours):**
- Read BLoC pattern philosophy: https://bloclibrary.dev/
- Study `lessons/week3_advanced/day11_bloc_basics.dart`
- Understand Events, States, and Blocs
- Learn flutter_bloc widgets

**Day 11 Afternoon (2 hours):**
- Build your first BLoC (Counter)
- Implement BlocProvider
- Use BlocBuilder and BlocListener

**Day 12 Morning (2 hours):**
- Study `lessons/week3_advanced/day12_bloc_advanced.dart`
- Learn Equatable for state comparison
- Handle multiple states (loading, success, error)
- Implement proper error handling

**Day 12 Afternoon (1-2 hours):**
- Refactor an existing app to use BLoC
- Practice separation of concerns
- Write unit tests for BLoC

**Key Concepts:**
- Unidirectional data flow
- Events trigger state changes
- BLoC contains business logic only
- UI reacts to state changes
- Testing business logic

**iOS Comparison:**
- BLoC ≈ MVVM ViewModel or Redux
- Events ≈ User actions/intents
- States ≈ Model changes that trigger UI updates
- Separation of UI and business logic

**Challenge:**
Build a **Todo App with BLoC:**
- Add, edit, delete todos
- Filter (all, active, completed)
- Loading and error states
- Persist changes (combine with Day 19-20)

**Resources:**
- [BLoC Library](https://bloclibrary.dev/)
- [BLoC Architecture](https://www.youtube.com/watch?v=THCkkQ-V1-8)
- [Flutter BLoC Package](https://pub.dev/packages/flutter_bloc)

---

#### **Day 13: BLoC Practice Day**
**Time**: 4-5 hours

**All Day:**
- Complete advanced challenges in `lessons/week3_advanced/day13_bloc_practice.dart`
- Build a weather app with BLoC:
  - Search for city
  - Display current weather
  - Handle loading/error states
  - Cache last search

**Focus Areas:**
- Complex state management
- Multiple BLoCs coordination
- Error handling patterns
- Loading indicators
- Optimistic updates

---

#### **Day 14: Week 2 Review & Project**
**Time**: 4-5 hours

**Task:**
Build a **Note-Taking App** combining Week 1 & 2 concepts:

**Features:**
1. List all notes (ListView)
2. Add new note (Form + validation)
3. Edit existing note (Navigation)
4. Delete note (Dismissible)
5. State management with BLoC or Provider
6. Categories/tags for notes
7. Search functionality

**Requirements:**
- Use BLoC for state management
- Implement proper navigation
- Form validation
- Beautiful UI with proper layouts

**Bonus:**
- Rich text editing
- Color coding notes
- Sort/filter options

---

### **Week 3: Advanced Topics & Real-World Skills (Days 15-21)**

#### **Day 15-16: Networking & HTTP**
**Time**: 6-7 hours (2 days)

**Day 15 Morning (2 hours):**
- Study `lessons/week3_advanced/day15_networking.dart`
- Learn async/await (crucial!)
- Understand Future and FutureBuilder
- HTTP package basics

**Day 15 Afternoon (2 hours):**
- Make GET requests
- Parse JSON with jsonDecode
- Create model classes
- Error handling with try/catch

**Day 16 Morning (2 hours):**
- Study `lessons/week3_advanced/day16_api_integration.dart`
- POST, PUT, DELETE requests
- Authentication headers
- API service layer pattern

**Day 16 Afternoon (1-2 hours):**
- Integrate with real API (JSONPlaceholder)
- Combine with BLoC
- Handle loading states
- Implement retry logic

**Key Concepts:**
- async/await keywords
- Future<T> type
- FutureBuilder widget
- Stream and StreamBuilder
- Error handling strategies
- Repository pattern

**iOS Comparison:**
- Future ≈ Completion handlers / Promises
- async/await ≈ Swift async/await
- FutureBuilder ≈ Setting UI after async completion
- http package ≈ URLSession

**Challenge:**
Build a **Rick & Morty Character Browser:**
- Fetch from: https://rickandmortyapi.com/
- Display character list
- Show character details
- Search functionality
- Handle loading/errors
- Use BLoC for state

**Resources:**
- [Networking Flutter](https://docs.flutter.dev/data-and-backend/networking)
- [JSONPlaceholder API](https://jsonplaceholder.typicode.com/)
- [Rick and Morty API](https://rickandmortyapi.com/)

---

#### **Day 17: Streams & Reactive Programming**
**Time**: 3-4 hours

**Morning Session (2 hours):**
- Study `lessons/week3_advanced/day17_streams.dart`
- Understand Stream vs Future
- Learn StreamBuilder
- Create custom streams
- Stream transformations (map, where, etc.)

**Afternoon Session (1-2 hours):**
- Build real-time features
- Implement search with debouncing
- Create live data dashboard

**Key Concepts:**
- Stream<T> type
- StreamController
- StreamBuilder widget
- Stream transformations
- Subscription management

**Challenge:**
Build a real-time search that:
- Debounces input (500ms)
- Shows loading indicator
- Displays results
- Handles empty results

**Resources:**
- [Asynchronous Programming](https://dart.dev/codelabs/async-await)
- [Streams Dart](https://dart.dev/tutorials/language/streams)

---

#### **Day 18-19: Local Storage**
**Time**: 5-6 hours (2 days)

**Day 18 (3 hours):**
- Study `lessons/week3_advanced/day18_shared_preferences.dart`
- Learn SharedPreferences for simple data
- Save user preferences
- Implement settings screen

**Key Concepts:**
- Key-value storage
- Primitive types only
- Async read/write
- Common use cases (theme, settings)

**Day 19 (3 hours):**
- Study `lessons/week3_advanced/day19_local_database.dart`
- Introduction to sqflite or hive
- CRUD operations
- Data modeling

**Key Concepts:**
- SQLite basics
- Database versioning
- Transactions
- Migration strategies

**iOS Comparison:**
- SharedPreferences ≈ UserDefaults
- sqflite ≈ Core Data / SQLite
- Hive ≈ Realm / NSCoding

**Challenge:**
Add persistence to your Note-Taking App from Day 14:
- Save notes to local database
- Load on app start
- Sync with BLoC
- Implement data migration

**Resources:**
- [SharedPreferences Package](https://pub.dev/packages/shared_preferences)
- [Persist Data SQLite](https://docs.flutter.dev/cookbook/persistence/sqlite)

---

#### **Day 20: Animations Basics**
**Time**: 3-4 hours

**Morning Session (2 hours):**
- Study `lessons/week3_advanced/day20_animations.dart`
- Implicit animations (AnimatedContainer, etc.)
- Hero animations
- Page transitions

**Afternoon Session (1-2 hours):**
- Add animations to existing apps
- Create smooth transitions
- Implement animated lists

**Key Concepts:**
- Implicit vs Explicit animations
- AnimationController
- Tween
- Curves
- Hero widget

**iOS Comparison:**
- AnimationController ≈ CABasicAnimation
- Tween ≈ Animation keyframes
- Hero ≈ Shared element transitions
- Curves ≈ UIView animation curves

**Challenge:**
Add beautiful animations to your apps:
- Animated page transitions
- Hero animation for images
- Animated list items
- Loading animations

**Resources:**
- [Animations Tutorial](https://docs.flutter.dev/ui/animations/tutorial)
- [Implicit Animations](https://docs.flutter.dev/codelabs/implicit-animations)

---

#### **Day 21: Final Project**
**Time**: 6-8 hours

**Build a Complete Social Media Feed App:**

**Core Features:**
1. User authentication (mock)
2. Feed screen (ListView with posts)
3. Post creation screen (Form + image)
4. Post detail screen (Navigation)
5. Like/comment functionality (State management)
6. User profile screen
7. Settings screen (SharedPreferences)

**Technical Requirements:**
- Use BLoC for state management
- Implement proper navigation (go_router or named routes)
- Network calls to JSONPlaceholder API
- Local storage for user preferences
- Forms with validation
- Animations and transitions
- Error handling throughout
- Loading states

**Bonus Features:**
- Pull to refresh
- Infinite scroll
- Search users/posts
- Dark mode toggle
- Offline support
- Unit tests for BLoCs

**Architecture:**
```
lib/
├── main.dart
├── features/
│   ├── auth/
│   │   ├── bloc/
│   │   ├── models/
│   │   ├── repositories/
│   │   └── screens/
│   ├── feed/
│   │   ├── bloc/
│   │   ├── models/
│   │   ├── repositories/
│   │   └── screens/
│   └── profile/
│       ├── bloc/
│       ├── models/
│       ├── repositories/
│       └── screens/
├── shared/
│   ├── widgets/
│   ├── utils/
│   └── services/
└── config/
    ├── routes/
    └── theme/
```

---

## 📚 Additional Learning Resources

### **Official Documentation**
- [Flutter Docs](https://docs.flutter.dev/)
- [Dart Language](https://dart.dev/)
- [Flutter Widget Catalog](https://docs.flutter.dev/ui/widgets)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)

### **Video Courses**
- [Flutter & Dart - The Complete Guide](https://www.udemy.com/course/learn-flutter-dart-to-build-ios-android-apps/)
- [Flutter Forward 2024](https://www.youtube.com/watch?v=zKQYGKAe5W8)
- [Robert Brunhage YouTube Channel](https://www.youtube.com/@RobertBrunhage)
- [Reso Coder YouTube Channel](https://www.youtube.com/@ResoCoder)

### **Interactive Practice**
- [DartPad](https://dartpad.dev/) - Online Dart/Flutter editor
- [Flutter Codelabs](https://docs.flutter.dev/codelabs)
- [Dart Language Tour](https://dart.dev/language)

### **Communities**
- [Flutter Discord](https://discord.gg/flutter)
- [r/FlutterDev](https://www.reddit.com/r/FlutterDev/)
- [Flutter Community Medium](https://medium.com/flutter-community)
- [Stack Overflow [flutter] tag](https://stackoverflow.com/questions/tagged/flutter)

### **Recommended Packages**
- State Management: `flutter_bloc`, `provider`, `riverpod`
- Networking: `http`, `dio`
- Local Storage: `shared_preferences`, `hive`, `sqflite`
- Navigation: `go_router`
- JSON: `json_serializable`, `freezed`
- Testing: `mocktail`, `bloc_test`

---

## 🎯 Daily Learning Tips

### **For iOS Developers:**
1. **Forget UIKit patterns initially** - Flutter's declarative UI is fundamentally different
2. **Embrace immutability** - Widgets are immutable, unlike UIView
3. **Think in composition** - Build complex UIs from simple widgets
4. **Hot reload is your friend** - Use it constantly, unlike iOS build times
5. **State flows down, events flow up** - Like SwiftUI, not UIKit

### **General Study Tips:**
1. **Code every day** - Even 1 hour is better than 7 hours once a week
2. **Type code, don't copy-paste** - Muscle memory matters
3. **Break things intentionally** - Remove code to understand what it does
4. **Read error messages carefully** - Flutter errors are usually helpful
5. **Use hot reload constantly** - See changes instantly
6. **Comment your learning** - Explain concepts in comments
7. **Build before tutorials** - Try solving problems before watching solutions
8. **Refactor regularly** - Come back and improve old code

### **Debugging Tips:**
1. Use `print()` for quick debugging
2. Use `debugPrint()` for production code
3. Use Flutter DevTools (Inspector, Timeline, Memory)
4. Add `const` keywords for better performance
5. Use `flutter analyze` to find issues
6. Read the stack trace from bottom to top

### **Performance Tips:**
1. Use `const` constructors when possible
2. Use `ListView.builder` for long lists
3. Avoid rebuilding entire widget trees
4. Use `keys` when reordering lists
5. Profile with Flutter DevTools

---

## 🏆 Assessment Checklist

After 21 days, you should be able to:

### **Week 1 Skills:**
- [ ] Write basic Dart code with null safety
- [ ] Create stateless and stateful widgets
- [ ] Build complex layouts with Row, Column, Stack
- [ ] Handle user input with forms
- [ ] Display dynamic lists efficiently
- [ ] Understand widget lifecycle

### **Week 2 Skills:**
- [ ] Navigate between screens
- [ ] Pass data between screens
- [ ] Implement state management with Provider
- [ ] Understand and use BLoC pattern
- [ ] Structure apps with proper architecture
- [ ] Separate UI from business logic

### **Week 3 Skills:**
- [ ] Make HTTP requests and parse JSON
- [ ] Handle async operations with Future/Stream
- [ ] Persist data locally
- [ ] Implement authentication flows
- [ ] Add animations and transitions
- [ ] Build a complete app from scratch

### **Professional Skills:**
- [ ] Debug Flutter apps effectively
- [ ] Read and understand Flutter documentation
- [ ] Use pub.dev to find packages
- [ ] Structure projects properly
- [ ] Write clean, maintainable code
- [ ] Handle errors gracefully

---

## 🚀 What's Next?

After completing this 21-day bootcamp:

1. **Build More Apps** - Practice is key
   - Clone existing apps (Instagram, Twitter, etc.)
   - Build your own ideas
   - Contribute to open source

2. **Advanced Topics to Explore:**
   - Advanced animations (AnimationController, custom painters)
   - Testing (Unit, Widget, Integration)
   - CI/CD setup
   - Platform-specific code (Platform channels)
   - Advanced state management (Riverpod, Redux)
   - Firebase integration
   - App deployment

3. **Join the Community:**
   - Attend Flutter meetups
   - Contribute to open source
   - Share your apps
   - Help others learn

4. **Keep Learning:**
   - Follow Flutter release notes
   - Watch Flutter Engage/Forward events
   - Read Flutter best practices
   - Explore new packages

---

## 📝 Project Structure

```
learning_flutter_project/
├── lib/
│   ├── main.dart                          # Learning hub entry point
│   ├── lessons/
│   │   ├── week1_fundamentals/
│   │   │   ├── day1_dart_basics.dart      # Day 1 lesson
│   │   │   ├── day2_stateless_widgets.dart # Day 2 lesson
│   │   │   └── day3_layouts.dart          # Day 3 lesson
│   │   ├── week2_state_management/
│   │   │   ├── day4_stateful_widgets.dart
│   │   │   ├── day5_forms.dart
│   │   │   ├── day6_lists.dart
│   │   │   ├── day7_navigation.dart
│   │   │   ├── day8_named_routes.dart
│   │   │   └── day9_inherited_widget.dart
│   │   └── week3_advanced/
│   │       ├── day11_bloc_basics.dart
│   │       ├── day12_bloc_advanced.dart
│   │       ├── day13_bloc_practice.dart
│   │       ├── day15_networking.dart
│   │       ├── day16_api_integration.dart
│   │       ├── day17_streams.dart
│   │       ├── day18_shared_preferences.dart
│   │       ├── day19_local_database.dart
│   │       └── day20_animations.dart
│   ├── exercises/
│   │   ├── dart_fundamentals.dart         # Dart practice problems
│   │   └── dart_solutions.dart            # Solutions (try first!)
│   └── final_project/
│       └── social_feed_app/               # Day 21 final project
├── IOS_TO_FLUTTER_GUIDE.md               # iOS developer's guide
└── README.md                              # This file
```

---

## 🎓 How to Use This Project

1. **Start with Day 1** - Don't skip ahead
2. **Read the lesson file** - Open the `.dart` file for that day
3. **Follow inline comments** - They explain concepts and provide tasks
4. **Complete all TODOs** - They're marked in the code
5. **Run and experiment** - Change values, break things, learn
6. **Build the daily challenge** - Apply what you learned
7. **Review before moving on** - Make sure you understand

### **Running Lessons:**

```bash
# Run the learning hub
flutter run lib/main.dart

# Run a specific lesson
flutter run lib/lessons/week1_fundamentals/day1_dart_basics.dart

# Run Dart exercises (no Flutter needed)
dart run lib/exercises/dart_fundamentals.dart
```

---

## 🐛 Troubleshooting

### **Common Issues:**

**"Target of URI doesn't exist"**
- Run `flutter pub get`

**"The getter 'context' isn't defined"**
- Make sure you're inside a build method or State class

**"setState() called after dispose()"**
- Check widget lifecycle, dispose controllers properly

**"A RenderFlex overflowed"**
- Use Expanded/Flexible widgets or SingleChildScrollView

**"dependOnInheritedWidgetOfExactType() called with null context"**
- Make sure context is below the provider in the widget tree

---

## 💪 You've Got This!

Flutter development is a rewarding journey. Coming from iOS, you already understand mobile development concepts - you're just learning a new way to express them.

**Remember:**
- Everyone struggles at first
- Errors are learning opportunities
- The community is here to help
- Practice makes perfect

**Let's build something amazing! 🚀**

---

## 📧 Feedback & Questions

As you progress:
- Comment questions in your code
- Mark confusing parts
- Suggest improvements
- Track your progress

Good luck on your Flutter journey!
