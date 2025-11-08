// Stub for yaru package (Ubuntu theming)

import 'package:flutter/material.dart';

/// Yaru color variants for Ubuntu theming
enum YaruVariant {
  orange(Colors.orange),
  bark(Color(0xFF787859)),
  sage(Color(0xFF657B69)),
  olive(Color(0xFF4B8501)),
  viridian(Color(0xFF03875B)),
  prussianGreen(Color(0xFF308280)),
  blue(Colors.blue),
  purple(Colors.purple),
  magenta(Colors.pink),
  red(Colors.red);

  const YaruVariant(this.color);
  final Color color;
}

class YaruTheme extends StatelessWidget {
  final YaruThemeData? data;
  final Widget Function(BuildContext, YaruThemeData, Widget?) builder;
  final Widget? child;
  
  const YaruTheme({
    super.key,
    this.data,
    required this.builder,
    this.child,
  });
  
  static ThemeData of(BuildContext context) {
    return Theme.of(context);
  }
  
  @override
  Widget build(BuildContext context) {
    final themeData = data ?? YaruThemeData();
    return builder(context, themeData, child);
  }
}

class YaruBuilder extends StatelessWidget {
  final Widget Function(BuildContext, YaruThemeData?, YaruThemeData?) builder;
  final Widget? child;
  final bool enabled;
  final Color? primary;
  
  const YaruBuilder({
    super.key,
    required this.builder,
    this.child,
    this.enabled = true,
    this.primary,
  });
  
  @override
  Widget build(BuildContext context) {
    // If not enabled (not on Linux), return without Yaru theming
    if (!enabled) {
      return builder(context, null, null);
    }
    
    // Create Yaru theme data with the primary color
    final yaruTheme = YaruThemeData(primary: primary);
    return builder(context, yaruTheme, yaruTheme);
  }
}

class YaruThemeData {
  final Color? primary;
  final ThemeData? theme;
  final ThemeData? darkTheme;
  final YaruVariant? variant;
  final bool? useMaterial3;
  final bool? highContrast;
  
  YaruThemeData({
    this.primary,
    this.theme,
    this.darkTheme,
    this.variant,
    this.useMaterial3,
    this.highContrast,
  });
  
  /// Create a copy with modified properties
  YaruThemeData copyWith({
    Color? primary,
    ThemeData? theme,
    ThemeData? darkTheme,
    YaruVariant? variant,
    bool? useMaterial3,
    bool? highContrast,
  }) {
    return YaruThemeData(
      primary: primary ?? this.primary,
      theme: theme ?? this.theme,
      darkTheme: darkTheme ?? this.darkTheme,
      variant: variant ?? this.variant,
      useMaterial3: useMaterial3 ?? this.useMaterial3,
      highContrast: highContrast ?? this.highContrast,
    );
  }
}
