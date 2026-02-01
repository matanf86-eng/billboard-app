import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/billboard_config.dart';
import '../widgets/color_picker_button.dart';
import '../widgets/emoji_selector.dart';
import '../widgets/preview_widget.dart';
import '../widgets/preset_buttons.dart';
import 'display_screen.dart';

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen>
    with SingleTickerProviderStateMixin {
  late TextEditingController _textController;
  late BillboardConfig _config;
  late AnimationController _playButtonController;

  @override
  void initState() {
    super.initState();
    _config = BillboardConfig.defaultConfig;
    _textController = TextEditingController(text: _config.text);
    _playButtonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    _playButtonController.dispose();
    super.dispose();
  }

  void _updateConfig(BillboardConfig newConfig) {
    setState(() {
      _config = newConfig;
    });
  }

  void _goToDisplay() {
    HapticFeedback.mediumImpact();
    _playButtonController.forward().then((_) {
      _playButtonController.reverse();
    });

    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            DisplayScreen(config: _config),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.0, 1.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;
          var tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);
          return SlideTransition(position: offsetAnimation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Billboard',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        'עצב את השלט שלך',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[600],
                            ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.campaign_rounded,
                      color: Theme.of(context).colorScheme.primary,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),

            // Preview
            PreviewWidget(config: _config),

            // Editor Controls
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Text Input
                    _buildSectionTitle('הטקסט שלך'),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _textController,
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(fontSize: 18),
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'הקלד הודעה...',
                        hintTextDirection: TextDirection.rtl,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        filled: true,
                        fillColor: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                      ),
                      onChanged: (value) {
                        _updateConfig(_config.copyWith(text: value));
                      },
                    ),

                    const SizedBox(height: 24),

                    // Preset Messages
                    _buildSectionTitle('הודעות מהירות'),
                    const SizedBox(height: 12),
                    PresetButtons(
                      onPresetSelected: (text) {
                        _textController.text = text;
                        _updateConfig(_config.copyWith(text: text));
                      },
                    ),

                    const SizedBox(height: 24),

                    // Emojis
                    _buildSectionTitle('הוסף אימוג\'ים'),
                    const SizedBox(height: 12),
                    EmojiSelector(
                      selectedEmojis: _config.emojis,
                      onEmojisChanged: (emojis) {
                        _updateConfig(_config.copyWith(emojis: emojis));
                      },
                    ),

                    const SizedBox(height: 24),

                    // Colors
                    _buildSectionTitle('צבעים'),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ColorPickerButton(
                            label: 'רקע',
                            color: _config.backgroundColor,
                            onColorChanged: (color) {
                              _updateConfig(
                                  _config.copyWith(backgroundColor: color));
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ColorPickerButton(
                            label: 'טקסט',
                            color: _config.textColor,
                            onColorChanged: (color) {
                              _updateConfig(_config.copyWith(textColor: color));
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Font Size
                    _buildSectionTitle(
                        'גודל טקסט: ${_config.fontSize.toInt()}'),
                    Slider(
                      value: _config.fontSize,
                      min: 24,
                      max: 120,
                      divisions: 24,
                      label: _config.fontSize.toInt().toString(),
                      onChanged: (value) {
                        _updateConfig(_config.copyWith(fontSize: value));
                      },
                    ),

                    const SizedBox(height: 16),

                    // Speed
                    _buildSectionTitle('מהירות: ${_config.speed.toInt()}'),
                    Slider(
                      value: _config.speed,
                      min: 10,
                      max: 100,
                      divisions: 18,
                      label: _config.speed.toInt().toString(),
                      onChanged: (value) {
                        _updateConfig(_config.copyWith(speed: value));
                      },
                    ),

                    const SizedBox(height: 16),

                    // Direction
                    _buildSectionTitle('כיוון'),
                    const SizedBox(height: 12),
                    SegmentedButton<ScrollDirection>(
                      segments: const [
                        ButtonSegment(
                          value: ScrollDirection.rightToLeft,
                          label: Text('→'),
                          icon: Icon(Icons.arrow_forward),
                        ),
                        ButtonSegment(
                          value: ScrollDirection.static,
                          label: Text('סטטי'),
                          icon: Icon(Icons.crop_square),
                        ),
                        ButtonSegment(
                          value: ScrollDirection.leftToRight,
                          label: Text('←'),
                          icon: Icon(Icons.arrow_back),
                        ),
                      ],
                      selected: {_config.scrollDirection},
                      onSelectionChanged: (Set<ScrollDirection> newSelection) {
                        _updateConfig(_config.copyWith(
                            scrollDirection: newSelection.first));
                      },
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),

            // Play Button
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: ScaleTransition(
                scale: Tween<double>(begin: 1.0, end: 0.95).animate(
                  CurvedAnimation(
                    parent: _playButtonController,
                    curve: Curves.easeInOut,
                  ),
                ),
                child: FilledButton.icon(
                  onPressed: _goToDisplay,
                  icon: const Icon(Icons.play_arrow_rounded, size: 32),
                  label: const Text(
                    'הצג',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 48, vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      textDirection: TextDirection.rtl,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
    );
  }
}
