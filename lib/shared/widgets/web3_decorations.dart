import 'dart:ui';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Web3/Crypto style decorations and effects
class Web3Decorations {
  Web3Decorations._();

  /// Glassmorphism card decoration
  static BoxDecoration glass({
    Color? color,
    double borderRadius = 16,
    Color? borderColor,
  }) {
    return BoxDecoration(
      color: color ?? AppColors.glassLight,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: borderColor ?? AppColors.border,
        width: 1,
      ),
    );
  }

  /// Card with glow effect
  static BoxDecoration glowCard({
    Color? glowColor,
    double borderRadius = 16,
    double blurRadius = 20,
  }) {
    return BoxDecoration(
      color: AppColors.bgCard,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: AppColors.border,
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: (glowColor ?? AppColors.glow).withOpacity(0.3),
          blurRadius: blurRadius,
          spreadRadius: 0,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  /// Gradient card decoration
  static BoxDecoration gradientCard({
    required Gradient gradient,
    double borderRadius = 16,
    double blurRadius = 20,
  }) {
    return BoxDecoration(
      gradient: gradient,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withOpacity(0.3),
          blurRadius: blurRadius,
          spreadRadius: 0,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }

  /// Neumorphic card decoration
  static BoxDecoration neumorphic({
    Color? color,
    double borderRadius = 16,
  }) {
    return BoxDecoration(
      color: color ?? AppColors.bgCard,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.3),
          blurRadius: 12,
          spreadRadius: 1,
          offset: const Offset(4, 4),
        ),
        BoxShadow(
          color: AppColors.bgCardLight.withOpacity(0.1),
          blurRadius: 12,
          spreadRadius: 1,
          offset: const Offset(-4, -4),
        ),
      ],
    );
  }

  /// Standard card with border
  static BoxDecoration card({
    Color? color,
    double borderRadius = 16,
    Color? borderColor,
  }) {
    return BoxDecoration(
      color: color ?? AppColors.bgCard,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: borderColor ?? AppColors.border,
        width: 1,
      ),
    );
  }

  /// Subtle shadow for cards
  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 12,
          spreadRadius: 0,
          offset: const Offset(0, 4),
        ),
      ];

  /// Glow shadow effect
  static List<BoxShadow> glowShadow(Color color, {double intensity = 0.4}) => [
        BoxShadow(
          color: color.withOpacity(intensity),
          blurRadius: 24,
          spreadRadius: 0,
          offset: const Offset(0, 4),
        ),
      ];
}

/// Glassmorphism Container Widget
class GlassContainer extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final Color? color;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final double blur;

  const GlassContainer({
    super.key,
    required this.child,
    this.borderRadius = 16,
    this.color,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.blur = 10,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: color ?? (isDark 
                ? AppColors.glassLight 
                : Colors.white.withOpacity(0.9)),
              borderRadius: BorderRadius.circular(borderRadius),
              boxShadow: isDark ? null : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  spreadRadius: 0,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Gradient Text Widget
class GradientText extends StatelessWidget {
  final String text;
  final Gradient gradient;
  final TextStyle? style;

  const GradientText({
    super.key,
    required this.text,
    required this.gradient,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(
        text,
        style: style,
      ),
    );
  }
}
