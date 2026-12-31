import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../exam_bank/exam_bank_screen.dart';
import '../lessons/lessons_list_screen.dart';
import '../more/more_screen.dart';
import '../quizzes/quizzes_screen.dart';
import 'home_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    LessonsListScreen(),
    QuizzesScreen(),
    ExamBankScreen(),
    MoreScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        backgroundColor: AppTheme.cardWhite,
        indicatorColor: AppTheme.accentSand,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            label: 'الدروس',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            label: 'الاختبارات',
          ),
          NavigationDestination(
            icon: Icon(Icons.library_books_outlined),
            label: 'بنك الأسئلة',
          ),
          NavigationDestination(
            icon: Icon(Icons.more_horiz),
            label: 'المزيد',
          ),
        ],
      ),
    );
  }
}
