// Stub for sentry_flutter package

import 'dart:async';
import 'package:flutter/widgets.dart';

/// Sentry Flutter SDK main class
class SentryFlutter {
  static Future<void> init(
    void Function(SentryFlutterOptions) optionsConfiguration, {
    FutureOr<void> Function()? appRunner,
  }) async {
    // Stub: Skip Sentry initialization
    if (appRunner != null) await appRunner();
  }
}

/// Sentry Widgets Flutter Binding
class SentryWidgetsFlutterBinding {
  /// Ensure the binding is initialized
  static void ensureInitialized() {
    // Stub: Use standard Flutter binding
    WidgetsFlutterBinding.ensureInitialized();
  }
}

/// Sentry Flutter options configuration
class SentryFlutterOptions extends SentryOptions {
  // Additional Flutter-specific options
  bool? enableAutoPerformanceTracing;
  bool? enableUserInteractionTracing;
  bool? enableAutoSessionTracking;
  bool? reportViewHierarchyIdentifiers;
  bool? enableAppLifecycleBreadcrumbs;
  bool? enableBrightnessChangeBreadcrumbs;
  bool? enableUserInteractionBreadcrumbs;
  String? environment;
  
  /// Add an integration
  void addIntegration(dynamic integration) {
    // Stub: do nothing
  }
  
  /// Use Flutter breadcrumb tracking
  void useFlutterBreadcrumbTracking() {
    // Stub: do nothing
  }
}

/// Sentry Widget for error boundary
class SentryWidget extends StatelessWidget {
  final Widget child;
  
  const SentryWidget({Key? key, required this.child}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    // Stub: Just return the child widget
    return child;
  }
}

/// Logging integration for Sentry
class LoggingIntegration {
  LoggingIntegration({
    int? minBreadcrumbLevel,
    int? minEventLevel,
  });
}

class SentryMessage {
  final String formatted;
  
  SentryMessage(this.formatted);
}

class SentryEvent {
  final dynamic throwable;
  final dynamic stackTrace;
  SentryMessage? message;
  
  SentryEvent({this.throwable, this.stackTrace, this.message});
}

class Hint {
  const Hint();
}

class SentryOptions {
  String? dsn;
  double? tracesSampleRate;
  bool? sendDefaultPii;
  List<dynamic>? eventProcessors;
  FutureOr<SentryEvent?> Function(SentryEvent, Hint)? beforeSend;
}
