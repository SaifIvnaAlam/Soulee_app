import 'package:flutter/material.dart';

class UpdateInsightSheet extends StatefulWidget {
  final String insight;

  const UpdateInsightSheet({super.key, required this.insight});

  @override
  State<UpdateInsightSheet> createState() => _UpdateInsightSheetState();
}

class _UpdateInsightSheetState extends State<UpdateInsightSheet> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.insight);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateInsight() {
    final updatedText = _controller.text.trim();
    if (updatedText.isNotEmpty) {
      // e.g., InsightRepository.updateInsight(widget.insight.id, updatedText);
      Navigator.pop(context); // Close the sheet
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 16, right: 16, top: 24, bottom: MediaQuery.of(context).viewInsets.bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Update Insight', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            decoration: InputDecoration(labelText: 'Your insight', border: OutlineInputBorder()),
            maxLines: 4,
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _updateInsight, child: Text('Save Changes')),
        ],
      ),
    );
  }
}
