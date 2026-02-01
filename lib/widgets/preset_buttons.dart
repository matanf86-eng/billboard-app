import 'package:flutter/material.dart';

class PresetButtons extends StatelessWidget {
  final ValueChanged<String> onPresetSelected;

  const PresetButtons({
    super.key,
    required this.onPresetSelected,
  });

  static const List<Map<String, dynamic>> _presets = [
    {'text': 'אל תפריעו לי', 'icon': Icons.do_not_disturb_rounded, 'color': Colors.red},
    {'text': 'בפגישה', 'icon': Icons.meeting_room_rounded, 'color': Colors.orange},
    {'text': 'חזרה מיד', 'icon': Icons.schedule_rounded, 'color': Colors.blue},
    {'text': 'זמין לשאלות', 'icon': Icons.question_answer_rounded, 'color': Colors.green},
    {'text': 'בהפסקה', 'icon': Icons.coffee_rounded, 'color': Colors.brown},
    {'text': 'עובד מהבית', 'icon': Icons.home_rounded, 'color': Colors.purple},
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _presets.map((preset) {
        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => onPresetSelected(preset['text'] as String),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    (preset['color'] as Color).withOpacity(0.1),
                    (preset['color'] as Color).withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: (preset['color'] as Color).withOpacity(0.3),
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    preset['icon'] as IconData,
                    size: 18,
                    color: preset['color'] as Color,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    preset['text'] as String,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: preset['color'] as Color,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
