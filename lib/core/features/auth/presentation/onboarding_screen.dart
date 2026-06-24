import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../storage/local_storage.dart';
import '../../home/presentation/home_shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _step = 0;
  String? _sport;
  String? _level;
  final Set<String> _goals = {};

  final _sports = const ['Track & Field', 'Basketball', 'Soccer', 'Swimming', 'Weightlifting', 'Other'];
  final _levels = const ['Beginner', 'Intermediate', 'Advanced', 'Pro'];
  final _goalOptions = const [
    'Improve performance',
    'Stay injury-free',
    'Build strength',
    'Improve mental focus',
    'Recover faster',
    'Have fun & stay motivated',
  ];

  void _next() {
    if (_step < 2) {
      setState(() => _step++);
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    await LocalStorage.instance.setOnboardingComplete(true);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HomeShell()));
  }

  bool get _canProceed {
    if (_step == 0) return _sport != null;
    if (_step == 1) return _level != null;
    return _goals.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: List.generate(3, (i) => Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(right: 6),
                        height: 4,
                        decoration: BoxDecoration(
                          color: i <= _step ? AppColors.accent : AppColors.lightGrey,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    )),
              ),
              const SizedBox(height: 28),
              Expanded(child: _buildStep()),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _canProceed ? _next : null,
                  child: Text(_step == 2 ? 'Get Started' : 'Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 0:
        return _OptionStep(
          title: 'What\'s your primary sport?',
          subtitle: 'We\'ll tailor your training library to match.',
          options: _sports,
          selected: _sport == null ? const {} : {_sport!},
          onTap: (s) => setState(() => _sport = s),
        );
      case 1:
        return _OptionStep(
          title: 'What\'s your experience level?',
          subtitle: 'This shapes your starting program intensity.',
          options: _levels,
          selected: _level == null ? const {} : {_level!},
          onTap: (s) => setState(() => _level = s),
        );
      default:
        return _OptionStep(
          title: 'What matters most to you?',
          subtitle: 'Choose as many as apply — you can change this anytime.',
          options: _goalOptions,
          selected: _goals,
          multi: true,
          onTap: (s) => setState(() => _goals.contains(s) ? _goals.remove(s) : _goals.add(s)),
        );
    }
  }
}

class _OptionStep extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<String> options;
  final Set<String> selected;
  final bool multi;
  final void Function(String) onTap;

  const _OptionStep({
    required this.title,
    required this.subtitle,
    required this.options,
    required this.selected,
    required this.onTap,
    this.multi = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.navy)),
        const SizedBox(height: 8),
        Text(subtitle, style: const TextStyle(color: AppColors.slate)),
        const SizedBox(height: 24),
        ...options.map((o) {
          final isSelected = selected.contains(o);
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => onTap(o),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.accentLight : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: isSelected ? AppColors.accent : AppColors.midGrey, width: isSelected ? 1.5 : 1),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(o, style: TextStyle(fontWeight: FontWeight.w600, color: isSelected ? AppColors.accent : AppColors.navy)),
                    ),
                    Icon(
                      multi ? (isSelected ? Icons.check_box : Icons.check_box_outline_blank) : (isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked),
                      color: isSelected ? AppColors.accent : AppColors.midGrey,
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
