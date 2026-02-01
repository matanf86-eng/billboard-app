import 'package:flutter/material.dart';
import '../models/billboard_config.dart';

class ScrollingText extends StatefulWidget {
  final BillboardConfig config;

  const ScrollingText({
    super.key,
    required this.config,
  });

  @override
  State<ScrollingText> createState() => _ScrollingTextState();
}

class _ScrollingTextState extends State<ScrollingText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _setupAnimation();
  }

  void _setupAnimation() {
    // Calculate duration based on speed (inverse relationship)
    final duration = Duration(milliseconds: (10000 / widget.config.speed * 100).toInt());

    _controller = AnimationController(
      vsync: this,
      duration: duration,
    );

    _animation = Tween<double>(
      begin: widget.config.scrollDirection == ScrollDirection.rightToLeft ? 1.0 : 0.0,
      end: widget.config.scrollDirection == ScrollDirection.rightToLeft ? 0.0 : 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.linear,
    ));

    _controller.repeat();
  }

  @override
  void didUpdateWidget(ScrollingText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.config.speed != widget.config.speed ||
        oldWidget.config.scrollDirection != widget.config.scrollDirection) {
      _controller.dispose();
      _setupAnimation();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return ClipRect(
          child: AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Stack(
                children: [
                  _buildTextItem(constraints, _animation.value),
                  _buildTextItem(constraints, _animation.value - 1),
                  _buildTextItem(constraints, _animation.value + 1),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildTextItem(BoxConstraints constraints, double position) {
    final screenWidth = constraints.maxWidth;
    
    return Positioned(
      left: position * screenWidth,
      child: SizedBox(
        width: screenWidth,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Text(
              widget.config.fullText,
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: widget.config.textColor,
                fontSize: widget.config.fontSize,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                height: 1.2,
                shadows: [
                  Shadow(
                    offset: const Offset(3, 3),
                    blurRadius: 6,
                    color: Colors.black.withOpacity(0.4),
                  ),
                  Shadow(
                    offset: const Offset(-1, -1),
                    blurRadius: 3,
                    color: Colors.white.withOpacity(0.1),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
