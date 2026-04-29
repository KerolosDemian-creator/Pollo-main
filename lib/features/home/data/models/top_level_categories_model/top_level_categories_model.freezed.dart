// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'top_level_categories_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TopLevelCategoriesModel {
  int get id;
  String get image;
  String get name;
  String? get type;

  /// Create a copy of TopLevelCategoriesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TopLevelCategoriesModelCopyWith<TopLevelCategoriesModel> get copyWith =>
      _$TopLevelCategoriesModelCopyWithImpl<TopLevelCategoriesModel>(
          this as TopLevelCategoriesModel, _$identity);

  /// Serializes this TopLevelCategoriesModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TopLevelCategoriesModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, image, name, type);

  @override
  String toString() {
    return 'TopLevelCategoriesModel(id: $id, image: $image, name: $name, type: $type)';
  }
}

/// @nodoc
abstract mixin class $TopLevelCategoriesModelCopyWith<$Res> {
  factory $TopLevelCategoriesModelCopyWith(TopLevelCategoriesModel value,
          $Res Function(TopLevelCategoriesModel) _then) =
      _$TopLevelCategoriesModelCopyWithImpl;
  @useResult
  $Res call({int id, String image, String name, String? type});
}

/// @nodoc
class _$TopLevelCategoriesModelCopyWithImpl<$Res>
    implements $TopLevelCategoriesModelCopyWith<$Res> {
  _$TopLevelCategoriesModelCopyWithImpl(this._self, this._then);

  final TopLevelCategoriesModel _self;
  final $Res Function(TopLevelCategoriesModel) _then;

  /// Create a copy of TopLevelCategoriesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? image = null,
    Object? name = null,
    Object? type = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      image: null == image
          ? _self.image
          : image // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: freezed == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [TopLevelCategoriesModel].
extension TopLevelCategoriesModelPatterns on TopLevelCategoriesModel {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_TopLevelCategoriesModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TopLevelCategoriesModel() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_TopLevelCategoriesModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TopLevelCategoriesModel():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_TopLevelCategoriesModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TopLevelCategoriesModel() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(int id, String image, String name, String? type)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TopLevelCategoriesModel() when $default != null:
        return $default(_that.id, _that.image, _that.name, _that.type);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(int id, String image, String name, String? type) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TopLevelCategoriesModel():
        return $default(_that.id, _that.image, _that.name, _that.type);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(int id, String image, String name, String? type)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TopLevelCategoriesModel() when $default != null:
        return $default(_that.id, _that.image, _that.name, _that.type);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TopLevelCategoriesModel implements TopLevelCategoriesModel {
  const _TopLevelCategoriesModel(
      {required this.id, required this.image, required this.name, this.type});
  factory _TopLevelCategoriesModel.fromJson(Map<String, dynamic> json) =>
      _$TopLevelCategoriesModelFromJson(json);

  @override
  final int id;
  @override
  final String image;
  @override
  final String name;
  @override
  final String? type;

  /// Create a copy of TopLevelCategoriesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TopLevelCategoriesModelCopyWith<_TopLevelCategoriesModel> get copyWith =>
      __$TopLevelCategoriesModelCopyWithImpl<_TopLevelCategoriesModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TopLevelCategoriesModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TopLevelCategoriesModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, image, name, type);

  @override
  String toString() {
    return 'TopLevelCategoriesModel(id: $id, image: $image, name: $name, type: $type)';
  }
}

/// @nodoc
abstract mixin class _$TopLevelCategoriesModelCopyWith<$Res>
    implements $TopLevelCategoriesModelCopyWith<$Res> {
  factory _$TopLevelCategoriesModelCopyWith(_TopLevelCategoriesModel value,
          $Res Function(_TopLevelCategoriesModel) _then) =
      __$TopLevelCategoriesModelCopyWithImpl;
  @override
  @useResult
  $Res call({int id, String image, String name, String? type});
}

/// @nodoc
class __$TopLevelCategoriesModelCopyWithImpl<$Res>
    implements _$TopLevelCategoriesModelCopyWith<$Res> {
  __$TopLevelCategoriesModelCopyWithImpl(this._self, this._then);

  final _TopLevelCategoriesModel _self;
  final $Res Function(_TopLevelCategoriesModel) _then;

  /// Create a copy of TopLevelCategoriesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? image = null,
    Object? name = null,
    Object? type = freezed,
  }) {
    return _then(_TopLevelCategoriesModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      image: null == image
          ? _self.image
          : image // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: freezed == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
