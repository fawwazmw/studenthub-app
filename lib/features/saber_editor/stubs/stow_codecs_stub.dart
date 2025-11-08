// Stub for stow_codecs package

import 'dart:convert';
import 'package:flutter/material.dart';

/// Abstract base codec for encoding/decoding values
abstract class AbstractCodec<TInput, TOutput> {
  const AbstractCodec();
  
  TOutput encode(TInput input);
  TInput decode(TOutput output);
}

/// Codec for encoding/decoding enum values
class EnumCodec<T extends Enum> {
  final List<T> values;
  
  const EnumCodec(this.values);
  
  String encode(T value) => value.name;
  
  T decode(String value) {
    return values.firstWhere(
      (e) => e.name == value,
      orElse: () => values.first,
    );
  }
}

/// Codec for encoding/decoding Color values
class ColorCodec {
  const ColorCodec();
  
  String encode(Color? value) {
    if (value == null) return '';
    // Use toARGB32 to avoid deprecated .value
    return value.toARGB32().toString();
  }
  
  Color? decode(String value) {
    if (value.isEmpty) return null;
    final intValue = int.tryParse(value);
    if (intValue == null) return null;
    return Color(intValue);
  }
}

/// Codec for encoding/decoding values using Base64
class Base64PlusCodec<T> {
  const Base64PlusCodec();
  
  String encode(T value) => '';
  T decode(String value) => throw UnimplementedError();
}

class DateTimeCodec {
  const DateTimeCodec();
  
  String encode(DateTime value) => value.toIso8601String();
  DateTime decode(String value) => DateTime.parse(value);
}
