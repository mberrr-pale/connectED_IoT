import 'package:connected_iot/services/learning_progress_storage.dart';
import 'package:flutter/material.dart';
import 'package:connected_iot/models/learning_progress.dart';

import '../features/home/presentation/home_page.dart';
import '../features/home/presentation/meeting_detail_page.dart';
import '../features/materials/presentation/materials_page.dart';
import '../features/profile/presentation/profile_page.dart';
import '../features/results/presentation/results_page.dart';
import '../features/simulation/presentation/simulation_page.dart';
import '../l10n/app_localizations.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  late LearningProgress _progress;
  bool _isLoadingProgress = true;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    try {
      final savedProgress = await LearningProgressStorage.load();

      if (!mounted) return;

      setState(() {
        _progress = savedProgress;
        _isLoadingProgress = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _progress = LearningProgress.initial();
        _isLoadingProgress = false;
      });
    }
  }

  void _handleProgressChanged() {
    if (!mounted) return;

    setState(() {});
    _saveProgress();
  }

  Future<void> _saveProgress() async {
    try {
      await LearningProgressStorage.save(_progress);
    } catch (error) {
      debugPrint('Gagal menyimpan progres belajar: $error');
    }
  }

  bool get _isSimulationUnlocked {
    final meeting = _progress.meetings[1]!;

    return meeting.passedPostTest &&
        LearningStage.values.every((stage) => meeting.isStageCompleted(stage));
  }

  void _openSimulation() {
    if (!_isSimulationUnlocked) return;

    setState(() {
      _selectedIndex = 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoadingProgress) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final l10n = AppLocalizations.of(context)!;

    final pages = <Widget>[
      HomePage(
        progress: _progress,
        onProgressChanged: _handleProgressChanged,
        onOpenSimulation: _openSimulation,
        onOpenResult: () {
          setState(() {
            _selectedIndex = 3;
          });
        },
      ),
      MaterialsPage(
        progress: _progress,
        onOpenMeeting: (meetingNumber) {
          final meeting = _progress.meetings[meetingNumber]!;

          // Judul pertemuan tetap mengikuti data materi.
          final meetingTitles = <int, String>{
            1: 'Pertemuan 1 - Konsep IoT & Mikrokontroler',
            2: 'Pertemuan 2 - Sensor & IoT Protocol',
            3: 'Pertemuan 3 - Cloud IoT Integration',
            4: 'Pertemuan 4 - Dashboard Monitoring',
          };

          if (!_progress.isMeetingUnlocked(meetingNumber)) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.completePreviousPostTest)),
            );
            return;
          }

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MeetingDetailPage(
                meetingNumber: meetingNumber,
                meetingTitle: meetingTitles[meetingNumber]!,
                progress: meeting,
                isUnlocked: true,
                onProgressChanged: _handleProgressChanged,
                onOpenSimulation: _openSimulation,
              ),
            ),
          ).then((_) {
            if (mounted) setState(() {});
          });
        },
      ),
      SimulationPage(progress: _progress),
      ResultsPage(progress: _progress),
      const ProfilePage(),
    ];

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _selectedIndex, children: pages),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          if (index == 2 && !_isSimulationUnlocked) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.completeMeetingOneForSimulation)),
            );
            return;
          }

          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: l10n.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book_rounded),
            label: l10n.navMaterials,
          ),
          NavigationDestination(
            icon: const Icon(Icons.memory_outlined),
            selectedIcon: const Icon(Icons.memory_rounded),
            label: l10n.navSimulation,
          ),
          NavigationDestination(
            icon: const Icon(Icons.bar_chart_outlined),
            selectedIcon: const Icon(Icons.bar_chart_rounded),
            label: l10n.navResults,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            selectedIcon: const Icon(Icons.person_rounded),
            label: l10n.navProfile,
          ),
        ],
      ),
    );
  }
}
