import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../application/providers.dart';
import '../data/services/home_widget_service.dart';
import '../data/services/notification_service.dart';
import 'screens/calendar_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/planner_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/subjects_screen.dart';
import 'screens/today_screen.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  int _selectedIndex = 0;
  int? _syncedSemesterId;

  static const _titles = ['Today', 'Subjects', 'Calendar', 'Planner', 'Settings'];

  @override
  Widget build(BuildContext context) {
    final semesterAsync = ref.watch(activeSemesterProvider);

    return semesterAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Scaffold(
        body: Center(child: Text('Error loading semester: $err')),
      ),
      data: (sem) {
        if (sem == null) {
          return const OnboardingScreen();
        }

        if (Platform.isAndroid && _syncedSemesterId != sem.id) {
          _syncedSemesterId = sem.id;
          final repo = ref.read(repositoryProvider);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            NotificationService.rescheduleAll(repo);
            HomeWidgetService.syncFromRepo(repo);
          });
        }

        const screens = [
          TodayScreen(),
          SubjectsScreen(),
          CalendarScreen(),
          PlannerScreen(),
          SettingsScreen(),
        ];

        return Scaffold(
          appBar: AppBar(
            title: Text(_titles[_selectedIndex]),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Chip(label: Text(sem.name)),
              ),
            ],
          ),
          body: IndexedStack(
            index: _selectedIndex,
            children: screens,
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (idx) =>
                setState(() => _selectedIndex = idx),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.today_outlined),
                selectedIcon: Icon(Icons.today),
                label: 'Today',
              ),
              NavigationDestination(
                icon: Icon(Icons.book_outlined),
                selectedIcon: Icon(Icons.book),
                label: 'Subjects',
              ),
              NavigationDestination(
                icon: Icon(Icons.calendar_month_outlined),
                selectedIcon: Icon(Icons.calendar_month),
                label: 'Calendar',
              ),
              NavigationDestination(
                icon: Icon(Icons.assignment_outlined),
                selectedIcon: Icon(Icons.assignment),
                label: 'Planner',
              ),
              NavigationDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: 'Settings',
              ),
            ],
          ),
        );
      },
    );
  }
}
