import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class NutritionLogScreen extends StatefulWidget {
  const NutritionLogScreen({super.key});

  @override
  State<NutritionLogScreen> createState() => _NutritionLogScreenState();
}

class _NutritionLogScreenState extends State<NutritionLogScreen> {
  final List<Map<String, dynamic>> _meals = [
    {'name': 'Oatmeal & Protein Shake', 'calories': 450, 'time': '08:00 AM', 'type': 'Breakfast'},
    {'name': 'Grilled Chicken Salad', 'calories': 650, 'time': '01:30 PM', 'type': 'Lunch'},
  ];

  void _showAddMealDialog() {
    final nameCtrl = TextEditingController();
    final calCtrl = TextEditingController();
    String type = 'Snack';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 24,
              right: 24,
              top: 24,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Log Meal', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.navy)),
                const SizedBox(height: 16),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Meal Name', hintText: 'e.g. Banana & Peanut Butter'),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: calCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Calories (kcal)', hintText: 'e.g. 250'),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: type,
                  decoration: const InputDecoration(labelText: 'Meal Type'),
                  items: ['Breakfast', 'Lunch', 'Dinner', 'Snack']
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setModalState(() => type = val);
                  },
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (nameCtrl.text.trim().isEmpty || calCtrl.text.trim().isEmpty) return;
                      setState(() {
                        _meals.insert(0, {
                          'name': nameCtrl.text.trim(),
                          'calories': int.tryParse(calCtrl.text.trim()) ?? 0,
                          'time': TimeOfDay.now().format(context),
                          'type': type,
                        });
                      });
                      Navigator.pop(context);
                    },
                    child: const Text('Save Meal'),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalCalories = _meals.fold<int>(0, (sum, meal) => sum + (meal['calories'] as int));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nutrition Log'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddMealDialog,
        backgroundColor: AppColors.accent,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppColors.navy, AppColors.navyLight]),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const Text('Today\'s Intake', style: TextStyle(color: Colors.white70, fontSize: 16)),
                const SizedBox(height: 8),
                Text('$totalCalories kcal', style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _MacroItem(label: 'Protein', value: '${(totalCalories * 0.3 / 4).round()}g'),
                    _MacroItem(label: 'Carbs', value: '${(totalCalories * 0.4 / 4).round()}g'),
                    _MacroItem(label: 'Fat', value: '${(totalCalories * 0.3 / 9).round()}g'),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Meals', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.navy)),
          const SizedBox(height: 12),
          if (_meals.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(child: Text('No meals logged today.', style: TextStyle(color: AppColors.slate))),
            ),
          ..._meals.map(
            (m) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(color: AppColors.accentLight, shape: BoxShape.circle),
                  child: const Icon(Icons.restaurant, color: AppColors.accent, size: 20),
                ),
                title: Text(m['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${m['type']} · ${m['time']}'),
                trailing: Text('${m['calories']} kcal', style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.navy, fontSize: 15)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MacroItem extends StatelessWidget {
  final String label;
  final String value;
  const _MacroItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}
