import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

/// Utility class for showing toast messages with consistent styling
class AppToast {
  AppToast._();

  /// Show success toast (green)
  static void success(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 2,
      backgroundColor: const Color(0xFF2ECC71),
      textColor: Colors.white,
      fontSize: 14.0,
      webPosition: "top",
      webBgColor: "#2ECC71",
    );
  }

  /// Show error toast (red)
  static void error(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 2,
      backgroundColor: const Color(0xFFFF6B6B),
      textColor: Colors.white,
      fontSize: 14.0,
      webPosition: "top",
      webBgColor: "#FF6B6B",
    );
  }

  /// Show info toast (teal/primary color)
  static void info(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 2,
      backgroundColor: const Color(0xFF4ECDC4),
      textColor: Colors.white,
      fontSize: 14.0,
      webPosition: "top",
      webBgColor: "#4ECDC4",
    );
  }

  /// Show warning toast (yellow/orange)
  static void warning(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 2,
      backgroundColor: const Color(0xFFFFA500),
      textColor: Colors.white,
      fontSize: 14.0,
      webPosition: "top",
      webBgColor: "#FFA500",
    );
  }

  /// Show custom toast with custom background color
  static void custom(String message, Color backgroundColor) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 2,
      backgroundColor: backgroundColor,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }

  /// Show long duration toast (4 seconds)
  static void long(String message, {Color? backgroundColor}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 4,
      backgroundColor: backgroundColor ?? const Color(0xFF2D3748),
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }
}
