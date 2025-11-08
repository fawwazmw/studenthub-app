import 'package:flutter/material.dart';

/// Web3/Crypto inspired color palette for StudentHub
/// Mix of modern crypto aesthetics with playful student vibes
class AppColors {
  AppColors._();

  // === PRIMARY COLORS (Web3 Gradients) ===
  
  // Purple gradient (main theme)
  static const primary = Color(0xFF8B5CF6); // Vibrant Purple
  static const primaryDark = Color(0xFF6D28D9); // Deep Purple
  static const primaryLight = Color(0xFFA78BFA); // Light Purple
  
  // Accent gradients
  static const accent = Color(0xFF14F195); // Electric Green
  static const accentPink = Color(0xFFFF61F6); // Neon Pink
  static const accentCyan = Color(0xFF00D4FF); // Cyber Cyan
  static const accentOrange = Color(0xFFFF9500); // Vibrant Orange
  
  // === BACKGROUND COLORS (Dark mode) ===
  
  static const bgDark = Color(0xFF0F0F23); // Deep dark background
  static const bgCard = Color(0xFF1A1B2E); // Card background
  static const bgCardLight = Color(0xFF252640); // Lighter card
  static const bgOverlay = Color(0xFF16172A); // Overlay background
  
  // === TEXT COLORS ===
  
  static const textPrimary = Color(0xFFFFFFFF); // White
  static const textSecondary = Color(0xFFB4B4C8); // Light gray
  static const textTertiary = Color(0xFF7E7E9A); // Medium gray
  static const textDisabled = Color(0xFF52526E); // Dark gray
  
  // === STATUS COLORS (Crypto style) ===
  
  static const success = Color(0xFF14F195); // Green (profit)
  static const error = Color(0xFFFF4757); // Red (loss)
  static const warning = Color(0xFFFFB800); // Yellow
  static const info = Color(0xFF00D4FF); // Cyan
  
  // === SPECIAL COLORS ===
  
  static const glow = Color(0xFF8B5CF6); // Glow effect color
  static const border = Color(0xFF2D2E48); // Border color
  static const borderLight = Color(0xFF3D3E58); // Light border
  
  // === GRADIENT DEFINITIONS ===
  
  // Main gradient (purple to pink)
  static const gradientPurple = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF8B5CF6), // Purple
      Color(0xFFFF61F6), // Pink
    ],
  );
  
  // Success gradient (green to cyan)
  static const gradientSuccess = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF14F195), // Electric Green
      Color(0xFF00D4FF), // Cyber Cyan
    ],
  );
  
  // Warning gradient (orange to yellow)
  static const gradientWarning = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFF9500), // Orange
      Color(0xFFFFB800), // Yellow
    ],
  );
  
  // Cool gradient (cyan to purple)
  static const gradientCool = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF00D4FF), // Cyan
      Color(0xFF8B5CF6), // Purple
    ],
  );
  
  // === GLASSMORPHISM COLORS ===
  
  static final glassLight = Colors.white.withOpacity(0.1);
  static final glassMedium = Colors.white.withOpacity(0.05);
  static final glassDark = Colors.black.withOpacity(0.3);
  
  // === LEGACY COLORS (for backward compatibility) ===
  
  static const secondary = Color(0xFF14F195);
}

