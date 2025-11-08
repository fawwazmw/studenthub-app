// Stub for stow package (key-value storage)
// This is a minimal implementation for compatibility

import 'package:flutter/foundation.dart';

/// Base Stow class with 3 type parameters for compatibility with TransformedStow
/// TWrite: type when writing, TRead: type when reading, TCodec: codec type
class Stow<TWrite, TRead, TCodec> extends ChangeNotifier implements ValueListenable<TRead> {
  final String key;
  final TRead defaultValue;
  TRead _value;
  final bool volatile;

  Stow(this.key, this.defaultValue, {this.volatile = false}) 
      : _value = defaultValue;

  TRead get value => _value;
  
  set value(TRead newValue) {
    if (_value != newValue) {
      _value = newValue;
      notifyListeners();
    }
  }
  
  Stream<TRead> watch() async* {
    yield _value;
  }
  
  Future<TWrite?> protectedRead() async => null;
  
  Future<void> protectedWrite(TWrite value) async {}
  
  /// Add listener for value changes
  void addListener(VoidCallback listener) {
    super.addListener(listener);
  }
  
  /// Remove listener
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
  }
}

/// TransformedStow transforms values between two types
/// TOriginal: the original type stored in the base stow
/// TTransformed: the transformed type used externally
class TransformedStow<TOriginal, TTransformed> extends Stow<dynamic, TTransformed, dynamic> {
  final Stow<dynamic, TOriginal, dynamic> _baseStow;
  final TOriginal Function(TTransformed) _toOriginal;
  final TTransformed Function(TOriginal) _fromOriginal;

  /// Constructor: TransformedStow(baseStow, toOriginal, fromOriginal)
  /// - baseStow: the base stow to transform
  /// - toOriginal: function to convert TTransformed -> TOriginal (for writing)
  /// - fromOriginal: function to convert TOriginal -> TTransformed (for reading)
  TransformedStow(
    this._baseStow,
    this._toOriginal,
    this._fromOriginal,
  ) : super(_baseStow.key, _fromOriginal(_baseStow.defaultValue), volatile: true) {
    // Listen to base stow changes
    _baseStow.addListener(_onBaseStowChanged);
  }

  void _onBaseStowChanged() {
    notifyListeners();
  }

  /// Get the transformed value
  @override
  TTransformed get value => _fromOriginal(_baseStow.value);

  /// Set the transformed value (converts back to original type)
  @override
  set value(TTransformed newValue) {
    _baseStow.value = _toOriginal(newValue);
    notifyListeners();
  }

  /// Get the key from the base stow
  @override
  String get key => _baseStow.key;

  /// Get the default value (transformed)
  @override
  TTransformed get defaultValue => _fromOriginal(_baseStow.defaultValue);

  /// Watch for value changes
  @override
  Stream<TTransformed> watch() async* {
    await for (final originalValue in _baseStow.watch()) {
      yield _fromOriginal(originalValue);
    }
  }

  @override
  Future<dynamic> protectedRead() async => null;

  @override
  Future<void> protectedWrite(dynamic value) async {}

  @override
  void dispose() {
    _baseStow.removeListener(_onBaseStowChanged);
    super.dispose();
  }

  @override
  String toString() {
    return 'TransformedStow<$TOriginal, $TTransformed>(from ${_baseStow.key}, $value)';
  }
}
