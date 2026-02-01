import 'package:flutter/material.dart';

class EmojiSelector extends StatelessWidget {
  final List<String> selectedEmojis;
  final ValueChanged<List<String>> onEmojisChanged;

  const EmojiSelector({
    super.key,
    required this.selectedEmojis,
    required this.onEmojisChanged,
  });

  static const List<String> _emojis = [
    '🚫', '⛔', '🛑', '📵', '🔇',
    '💤', '😴', '🤫', '🙏', '⏰',
    '📞', '💼', '💻', '📝', '✍️',
    '🔥', '⚡', '💪', '✨', '⭐',
    '❤️', '💯', '👍', '🎯', '🎉',
    '⚠️', '🚨', '📣', '📢', '🔔',
    '👀', '🙈', '🙉', '🙊', '👻',
    '😎', '🤓', '🧐', '🤔', '💭',
    '📚', '🎓', '🏆', '🎪', '🎭',
    '☕', '🍕', '🍔', '🍰', '🎂',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (selectedEmojis.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'נבחרו: ${selectedEmojis.join(' ')}',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
                TextButton.icon(
                  onPressed: () => onEmojisChanged([]),
                  icon: const Icon(Icons.clear_rounded, size: 18),
                  label: const Text('נקה'),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
          
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _emojis.map((emoji) {
              final isSelected = selectedEmojis.contains(emoji);
              return GestureDetector(
                onTap: () {
                  final newEmojis = List<String>.from(selectedEmojis);
                  if (isSelected) {
                    newEmojis.remove(emoji);
                  } else {
                    if (newEmojis.length < 5) {
                      newEmojis.add(emoji);
                    }
                  }
                  onEmojisChanged(newEmojis);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Theme.of(context).colorScheme.primaryContainer
                        : Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : Colors.grey.shade300,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      emoji,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          
          const SizedBox(height: 8),
          Text(
            'בחר עד 5 אימוג\'ים',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                ),
          ),
        ],
      ),
    );
  }
}
