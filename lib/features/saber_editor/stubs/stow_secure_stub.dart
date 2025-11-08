// Stub for stow_secure package

import 'package:flutter/foundation.dart';
import 'package:studenthub_app/features/saber_editor/stubs/stow.dart';

/// SecureStow extends Stow for compatibility with TransformedStow
class SecureStow<T> extends Stow<T, T, dynamic> {
  SecureStow(String key, T initialValue, {bool volatile = false, dynamic codec}) 
      : super(key, initialValue, volatile: volatile);

  /// Whether the value has been loaded from storage
  /// In this stub implementation, it's always true since we use default values
  bool get loaded => true;

  @override
  Stream<T> watch() async* {
    yield value;
  }
  
  /// Wait until the value has been read from storage
  /// In this stub implementation, it completes immediately
  Future<void> waitUntilRead() async {
    return Future.value();
  }
}
