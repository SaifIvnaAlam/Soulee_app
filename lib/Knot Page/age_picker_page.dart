import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AgePickerPage extends StatefulWidget {
  const AgePickerPage({super.key});

  @override
  State<AgePickerPage> createState() => _AgePickerPageState();
}

class _AgePickerPageState extends State<AgePickerPage> {
  int selectedMonth = 5; // June
  int selectedDay = 19;  // 20
  int selectedYear = 27; // 1997

  final List<String> months = const [
    "Jan", "Feb", "Mar", "Apr", "May", "Jun",
    "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
  ];

  final List<int> days = List.generate(31, (i) => i + 1);
  final List<int> years = List.generate(100, (i) => 2024 - i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFDFD),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            _buildTopBar(),
            const SizedBox(height: 16),
            const Text(
              "Select your age",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 30),
            Expanded(child: _buildPickers()),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                ),
                onPressed: () {
                  final selectedDate = "${months[selectedMonth]} ${days[selectedDay]}, ${years[selectedYear]}";
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Selected: $selectedDate")),
                  );
                },
                child: const Text("Continue", style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.redAccent),
          onPressed: () => Navigator.pop(context),
        ),
        const Spacer(),
        const Icon(Icons.more_vert, color: Colors.transparent), // for spacing
      ],
    );
  }

  Widget _buildPickers() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildCupertinoPicker<String>(
          items: months,
          selectedIndex: selectedMonth,
          onSelectedItemChanged: (index) => setState(() => selectedMonth = index),
        ),
        _buildCupertinoPicker<int>(
          items: days,
          selectedIndex: selectedDay,
          onSelectedItemChanged: (index) => setState(() => selectedDay = index),
        ),
        _buildCupertinoPicker<int>(
          items: years,
          selectedIndex: selectedYear,
          onSelectedItemChanged: (index) => setState(() => selectedYear = index),
        ),
      ],
    );
  }

  Widget _buildCupertinoPicker<T>({
    required List<T> items,
    required int selectedIndex,
    required void Function(int) onSelectedItemChanged,
  }) {
    return SizedBox(
      height: 160,
      width: 90,
      child: CupertinoPicker(
        scrollController: FixedExtentScrollController(initialItem: selectedIndex),
        itemExtent: 36,
        onSelectedItemChanged: onSelectedItemChanged,
        children: items.map((item) {
          return Center(
            child: Text(
              item.toString(),
              style: const TextStyle(fontSize: 16),
            ),
          );
        }).toList(),
      ),
    );
  }
}
