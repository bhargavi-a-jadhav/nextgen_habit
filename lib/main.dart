import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NextGenHabitApp());
}

class NextGenHabitApp extends StatelessWidget {
  const NextGenHabitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quantum Habit Engine',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      home: const ZeroResetDashboard(),
    );
  }
}

class HabitItem {
  String id;
  String title;
  String area; // e.g., Mind, Body, Career
  bool isCompleted;
  int streak;

  HabitItem({
    required this.id,
    required this.title,
    required this.area,
    this.isCompleted = false,
    this.streak = 0,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'area': area, 'isCompleted': isCompleted, 'streak': streak};
  }

  factory HabitItem.fromMap(Map<String, dynamic> map) {
    return HabitItem(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      area: map['area'] ?? 'Mind',
      isCompleted: map['isCompleted'] ?? false,
      streak: map['streak'] ?? 0,
    );
  }
}

class ZeroResetDashboard extends StatefulWidget {
  const ZeroResetDashboard({super.key});

  @override
  State<ZeroResetDashboard> createState() => _ZeroResetDashboardState();
}

class _ZeroResetDashboardState extends State<ZeroResetDashboard> {
  List<HabitItem> _habits = [
    HabitItem(id: '1', title: 'Morning Meditation', area: '🧘 Mind', streak: 12),
    HabitItem(id: '2', title: 'Weight Training Workout', area: '💪 Body', streak: 5),
    HabitItem(id: '3', title: 'Core Architecture Review', area: '🚀 Career', streak: 24),
  ];

  final TextEditingController _inputController = TextEditingController();
  String _activeArea = '🧘 Mind';

  @override
  void initState() {
    super.initState();
    _loadStateData();
  }

  Future<void> _loadStateData() async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString('nextgen_cache');
    if (cached != null) {
      final List<dynamic> decoded = jsonDecode(cached);
      setState(() {
        _habits = decoded.map((h) => HabitItem.fromMap(h)).toList();
      });
    }
  }

  Future<void> _saveStateData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('nextgen_cache', jsonEncode(_habits.map((h) => h.toMap()).toList()));
  }

  void _addCustomHabit() {
    if (_inputController.text.trim().isEmpty) return;
    setState(() {
      _habits.add(HabitItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _inputController.text.trim(),
        area: _activeArea,
      ));
      _inputController.clear();
    });
    _saveStateData();
  }
  void _openDeepDiveModal(BuildContext context, HabitItem habit) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.grey.shade900,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20, right: 20, top: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(habit.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                      Text(habit.area, style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('Commitment Heatmap Grid', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  // Immersive Simulated GitHub Contribution Heat Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7, crossAxisSpacing: 4, mainAxisSpacing: 4,
                    ),
                    itemCount: 28,
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          color: index % 3 == 0 ? Colors.purple.shade700 : Colors.purple.shade900.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  // Deep-Dive Looped Step Navigation Trigger
                  ElevatedButton.icon(
                    onPressed: () => _openAICoachBubble(context, habit),
                    icon: const Icon(Icons.psychology, color: Colors.black),
                    label: const Text('Ask AI Coach About This Day', style: TextStyle(color: Colors.black)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyanAccent,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _openAICoachBubble(BuildContext context, HabitItem habit) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              const Icon(Icons.android, color: Colors.cyanAccent),
              const SizedBox(width: 8),
              Text('AI Persona Engine', style: TextStyle(color: Colors.cyanAccent.shade100, fontSize: 18)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Analyzing trend matrix for "${habit.title}"...', style: const TextStyle(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Colors.grey.shade900, borderRadius: BorderRadius.circular(12)),
                child: const Text(
                  '⚡ Adaptive Insight:\n"You complete this 80% more often on clear mornings. Let\'s queue a indoor core routine alternate scenario if it rains tomorrow!"',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Sync Back To Loop', style: TextStyle(color: Colors.cyanAccent)),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Quantum Habit System', style: TextStyle(fontWeight: FontWeight.w900)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Dynamic Selector Stepper Panel
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ['🧘 Mind', '💪 Body', '🚀 Career'].map((area) {
                final isSelected = _activeArea == area;
                return ChoiceChip(
                  label: Text(area),
                  selected: isSelected,
                  onSelected: (val) {
                    if (val) setState(() => _activeArea = area);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            // Text Entry Field Module
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _inputController,
                    decoration: InputDecoration(
                      hintText: 'Link new chain objective...',
                      filled: true,
                      fillColor: Colors.grey.shade900,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.filled(onPressed: _addCustomHabit, icon: const Icon(Icons.add_link)),
              ],
            ),
            const SizedBox(height: 24),
            // Tactile Loop Item Render Engine
            Expanded(
              child: ListView.builder(
                itemCount: _habits.length,
                itemBuilder: (context, index) {
                  final habit = _habits[index];
                  return Card(
                    color: Colors.grey.shade900,
                    margin: const EdgeInsets.only(bottom: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: ListTile(
                      onLongPress: () => _openDeepDiveModal(context, habit),
                      leading: IconButton(
                        icon: Icon(
                          habit.isCompleted ? Icons.lens : Icons.radio_button_off,
                          color: habit.isCompleted ? Colors.purpleAccent : Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            habit.isCompleted = !habit.isCompleted;
                            habit.streak = habit.isCompleted ? habit.streak + 1 : habit.streak - 1;
                          });
                          _saveStateData();
                        },
                      ),
                      title: Text(habit.title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                      subtitle: Text('${habit.area} • 🎯 Streak: ${habit.streak}d', style: const TextStyle(color: Colors.white60)),
                      trailing: const Icon(Icons.ads_click, color: Colors.white24),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
