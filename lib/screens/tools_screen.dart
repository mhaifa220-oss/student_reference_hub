import 'dart:async';
import 'package:flutter/material.dart';

class ToolsScreen extends StatefulWidget {
  const ToolsScreen({super.key});

  @override
  State<ToolsScreen> createState() => _ToolsScreenState();
}

class _ToolsScreenState extends State<ToolsScreen> {
  // متغيرات المؤقت
  int _seconds = 1500;
  Timer? _timer;
  bool _isRunning = false;

  // متغيرات حاسبة المعدل
  final List<TextEditingController> _gradeControllers = [TextEditingController()];
  final List<TextEditingController> _creditControllers = [TextEditingController()];
  double _gpaResult = 0.0;

  void _toggleTimer() {
    if (_isRunning) {
      _timer?.cancel();
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          if (_seconds > 0) _seconds--;
          else _timer?.cancel();
        });
      });
    }
    setState(() => _isRunning = !_isRunning);
  }
  void _calculateGPA() {
    double totalPoints = 0;
    double totalCredits = 0;
    for (int i = 0; i < _gradeControllers.length; i++) {
      double g = double.tryParse(_gradeControllers[i].text) ?? 0;
      double c = double.tryParse(_creditControllers[i].text) ?? 0;
      totalPoints += (g * c);
      totalCredits += c;
    }
    setState(() => _gpaResult = totalCredits > 0 ? totalPoints / totalCredits : 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الأدوات الدراسية")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            // قسم المؤقت
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(children: [
                  const ListTile(leading: Icon(Icons.timer), title: Text("مؤقت المذاكرة (بومودورو)")),
                  Text("${(_seconds ~/ 60).toString().padLeft(2, '0')}:${(_seconds % 60).toString().padLeft(2, '0')}",
                      style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold)),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    ElevatedButton(onPressed: _toggleTimer, child: Text(_isRunning ? "إيقاف" : "ابدأ")),
                    const SizedBox(width: 10),
                    IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(() => _seconds = 1500)),
                  ]),
                ]),
              ),
            ),
            const SizedBox(height: 20),
            // قسم الحاسبة
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(children: [
                  const ListTile(leading: Icon(Icons.calculate), title: Text("حاسبة المعدل GPA")),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _gradeControllers.length,
                    itemBuilder: (c, i) => Row(children: [
                      Expanded(child: TextField(controller: _gradeControllers[i], decoration: const InputDecoration(hintText: "الدرجة"))),
                      const SizedBox(width: 10),
                      Expanded(child: TextField(controller: _creditControllers[i], decoration: const InputDecoration(hintText: "الساعات"))),
                    ]),
                  ),
                  const SizedBox(height: 10),
                  Text("المعدل: ${_gpaResult.toStringAsFixed(2)}", style: const TextStyle(fontSize: 22, color: Colors.blue)),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                    TextButton(onPressed: () => setState(() { _gradeControllers.add(TextEditingController()); _creditControllers.add(TextEditingController()); }), child: const Text("إضافة مادة")),
                    ElevatedButton(onPressed: _calculateGPA, child: const Text("احسب")),
                  ]),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}