// Stub for stow_plain package

import 'package:flutter/foundation.dart';
import 'package:studenthub_app/features/saber_editor/stubs/stow.dart';

/// PlainStow extends Stow for compatibility with TransformedStow
class PlainStow<T> extends Stow<T, T, dynamic> {
  final String key;
  final bool volatile;
  final T defaultValue;

  PlainStow(this.key, T initialValue, {this.volatile = false, dynamic codec}) 
      : defaultValue = initialValue,
        super(key, initialValue, volatile: volatile);
  
  /// Factory constructor for JSON-serializable values
  PlainStow.json(
    String key,
    T initialValue, {
    required T Function(Object) fromJson,
    bool volatile = false,
  }) : this(key, initialValue, volatile: volatile);
  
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
