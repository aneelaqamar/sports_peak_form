import 'package:flutter/material.dart';
import '../../training/presentation/training_home_screen.dart';
import '../../injury_prevention/presentation/readiness_screen.dart';
import '../../gallery/presentation/gallery_feed_screen.dart';
import '../../challenges/presentation/challenges_screen.dart';
import '../../mental_coach/presentation/chat_screen.dart';
import '../../profile/presentation/profile_screen.dart';

/// Root navigation shell. Hosts the five primary tabs described in the
/// proposal: Train, Readiness (biometrics + AI injury prevention),
/// Gallery (social community), Challenges (gamification), and Profile.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  final _screens = const [
    TrainingHomeScreen(),
    ReadinessScreen(),
    GalleryFeedScreen(),
    ChallengesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: List<Widget>.from(_screens)),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => const ChatScreen()));
        },
        backgroundColor: Colors.white,
        elevation: 4,
        child: const Icon(Icons.smart_toy_rounded,
            color: Color(0xFF3B82F6), size: 28),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.fitness_center_outlined),
              selectedIcon: Icon(Icons.fitness_center),
              label: 'Train'),
          NavigationDestination(
              icon: Icon(Icons.favorite_border),
              selectedIcon: Icon(Icons.favorite),
              label: 'Readiness'),
          NavigationDestination(
              icon: Icon(Icons.video_collection_outlined),
              selectedIcon: Icon(Icons.video_collection),
              label: 'Gallery'),
          NavigationDestination(
              icon: Icon(Icons.emoji_events_outlined),
              selectedIcon: Icon(Icons.emoji_events),
              label: 'Challenges'),
          NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile'),
        ],
      ),
    );
  }
}
