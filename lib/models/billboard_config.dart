import 'package:flutter/material.dart';

enum ScrollDirection {
  rightToLeft,
  leftToRight,
  static,
}

class BillboardConfig {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final double fontSize;
  final double speed;
  final ScrollDirection scrollDirection;
  final List<String> emojis;

  const BillboardConfig({
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    required this.fontSize,
    required this.speed,
    required this.scrollDirection,
    this.emojis = const [],
  });

  BillboardConfig copyWith({
    String? text,
    Color? backgroundColor,
    Color? textColor,
    double? fontSize,
    double? speed,
    ScrollDirection? scrollDirection,
    List<String>? emojis,
  }) {
    return BillboardConfig(
      text: text ?? this.text,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textColor: textColor ?? this.textColor,
      fontSize: fontSize ?? this.fontSize,
      speed: speed ?? this.speed,
      scrollDirection: scrollDirection ?? this.scrollDirection,
      emojis: emojis ?? this.emojis,
    );
  }

  static BillboardConfig get defaultConfig => BillboardConfig(
        text: 'אל תפריעו לי',
        backgroundColor: Colors.black,
        textColor: Colors.white,
        fontSize: 48.0,
        speed: 50.0,
        scrollDirection: ScrollDirection.rightToLeft,
      );

  String get fullText {
    if (emojis.isEmpty) return text;
    return '${emojis.join(' ')} $text ${emojis.join(' ')}';
  }
}
