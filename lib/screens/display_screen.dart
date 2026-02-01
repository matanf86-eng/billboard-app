import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/billboard_config.dart';
import '../widgets/scrolling_text.dart';

class DisplayScreen extends StatefulWidget {
  final BillboardConfig config;

  const DisplayScreen({
    super.key,
    required this.config,
  });

  @override
  State<DisplayScreen> createState() => _DisplayScreenState();
}

class _DisplayScreenState extends State<DisplayScreen> {
  bool _showExitHint = true;

  @override
  void initState() {
    super.initState();
    // Hide system UI for fullscreen
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    
    // Keep screen on
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);

    // Hide hint after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showExitHint = false;
        });
      }
    });
  }

  @override
  void dispose() {
    // Restore system UI
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  void _exit() {
    HapticFeedback.lightImpact();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _exit,
      onVerticalDragEnd: (details) {
        if (details.primaryVelocity! > 100) {
          _exit();
        }
      },
      child: Scaffold(
        body: Container(
          color: widget.config.backgroundColor,
          child: Stack(
            children: [
              // Main content
              Center(
                child: widget.config.scrollDirection == ScrollDirection.static
                    ? _buildStaticText()
                    : ScrollingText(config: widget.config),
              ),

              // Exit hint
              AnimatedOpacity(
                opacity: _showExitHint ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 500),
                child: Positioned(
                  top: 40,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.touch_app_rounded,
                            color: Colors.white.withOpacity(0.9),
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'גע בכל מקום כדי לצאת',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Hidden exit button in corner
              Positioned(
                top: 20,
                right: 20,
                child: SafeArea(
                  child: IconButton(
                    onPressed: _exit,
                    icon: Icon(
                      Icons.close_rounded,
                      color: widget.config.textColor.withOpacity(0.3),
                      size: 32,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStaticText() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          widget.config.fullText,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: widget.config.textColor,
            fontSize: widget.config.fontSize,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            shadows: [
              Shadow(
                offset: const Offset(2, 2),
                blurRadius: 4,
                color: Colors.black.withOpacity(0.3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
