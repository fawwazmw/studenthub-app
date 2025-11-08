// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wellbeing_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$WellbeingState {
  List<WellbeingEntry> get entries => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  Map<String, dynamic>? get stats => throw _privateConstructorUsedError;

  /// Create a copy of WellbeingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WellbeingStateCopyWith<WellbeingState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WellbeingStateCopyWith<$Res> {
  factory $WellbeingStateCopyWith(
    WellbeingState value,
    $Res Function(WellbeingState) then,
  ) = _$WellbeingStateCopyWithImpl<$Res, WellbeingState>;
  @useResult
  $Res call({
    List<WellbeingEntry> entries,
    bool isLoading,
    String? error,
    Map<String, dynamic>? stats,
  });
}

/// @nodoc
class _$WellbeingStateCopyWithImpl<$Res, $Val extends WellbeingState>
    implements $WellbeingStateCopyWith<$Res> {
  _$WellbeingStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WellbeingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? entries = null,
    Object? isLoading = null,
    Object? error = freezed,
    Object? stats = freezed,
  }) {
    return _then(
      _value.copyWith(
            entries: null == entries
                ? _value.entries
                : entries // ignore: cast_nullable_to_non_nullable
                      as List<WellbeingEntry>,
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
            stats: freezed == stats
                ? _value.stats
                : stats // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WellbeingStateImplCopyWith<$Res>
    implements $WellbeingStateCopyWith<$Res> {
  factory _$$WellbeingStateImplCopyWith(
    _$WellbeingStateImpl value,
    $Res Function(_$WellbeingStateImpl) then,
  ) = __$$WellbeingStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<WellbeingEntry> entries,
    bool isLoading,
    String? error,
    Map<String, dynamic>? stats,
  });
}

/// @nodoc
class __$$WellbeingStateImplCopyWithImpl<$Res>
    extends _$WellbeingStateCopyWithImpl<$Res, _$WellbeingStateImpl>
    implements _$$WellbeingStateImplCopyWith<$Res> {
  __$$WellbeingStateImplCopyWithImpl(
    _$WellbeingStateImpl _value,
    $Res Function(_$WellbeingStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WellbeingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? entries = null,
    Object? isLoading = null,
    Object? error = freezed,
    Object? stats = freezed,
  }) {
    return _then(
      _$WellbeingStateImpl(
        entries: null == entries
            ? _value._entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<WellbeingEntry>,
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
        stats: freezed == stats
            ? _value._stats
            : stats // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc

class _$WellbeingStateImpl implements _WellbeingState {
  const _$WellbeingStateImpl({
    final List<WellbeingEntry> entries = const [],
    this.isLoading = false,
    this.error,
    final Map<String, dynamic>? stats,
  }) : _entries = entries,
       _stats = stats;

  final List<WellbeingEntry> _entries;
  @override
  @JsonKey()
  List<WellbeingEntry> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? error;
  final Map<String, dynamic>? _stats;
  @override
  Map<String, dynamic>? get stats {
    final value = _stats;
    if (value == null) return null;
    if (_stats is EqualUnmodifiableMapView) return _stats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'WellbeingState(entries: $entries, isLoading: $isLoading, error: $error, stats: $stats)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WellbeingStateImpl &&
            const DeepCollectionEquality().equals(other._entries, _entries) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality().equals(other._stats, _stats));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_entries),
    isLoading,
    error,
    const DeepCollectionEquality().hash(_stats),
  );

  /// Create a copy of WellbeingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WellbeingStateImplCopyWith<_$WellbeingStateImpl> get copyWith =>
      __$$WellbeingStateImplCopyWithImpl<_$WellbeingStateImpl>(
        this,
        _$identity,
      );
}

abstract class _WellbeingState implements WellbeingState {
  const factory _WellbeingState({
    final List<WellbeingEntry> entries,
    final bool isLoading,
    final String? error,
    final Map<String, dynamic>? stats,
  }) = _$WellbeingStateImpl;

  @override
  List<WellbeingEntry> get entries;
  @override
  bool get isLoading;
  @override
  String? get error;
  @override
  Map<String, dynamic>? get stats;

  /// Create a copy of WellbeingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WellbeingStateImplCopyWith<_$WellbeingStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
