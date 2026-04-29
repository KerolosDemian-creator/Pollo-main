// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sub_ads_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubAdsModel {
  int get id;
  String get image;
  List<dynamic> get gallery;
  String get name;
  CategoryModel get category;
  String get mobile;
  @JsonKey(name: 'country_id')
  int? get countryId;
  @JsonKey(name: 'state_id')
  int? get stateId;
  @JsonKey(name: 'city_id')
  int? get cityId;
  @JsonKey(name: 'likes_count')
  int get likesCount;
  @JsonKey(name: 'created_at')
  String get createdAt;

  /// Create a copy of SubAdsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubAdsModelCopyWith<SubAdsModel> get copyWith =>
      _$SubAdsModelCopyWithImpl<SubAdsModel>(this as SubAdsModel, _$identity);

  /// Serializes this SubAdsModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubAdsModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            const DeepCollectionEquality().equals(other.gallery, gallery) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.mobile, mobile) || other.mobile == mobile) &&
            (identical(other.countryId, countryId) ||
                other.countryId == countryId) &&
            (identical(other.stateId, stateId) || other.stateId == stateId) &&
            (identical(other.cityId, cityId) || other.cityId == cityId) &&
            (identical(other.likesCount, likesCount) ||
                other.likesCount == likesCount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      image,
      const DeepCollectionEquality().hash(gallery),
      name,
      category,
      mobile,
      countryId,
      stateId,
      cityId,
      likesCount,
      createdAt);

  @override
  String toString() {
    return 'SubAdsModel(id: $id, image: $image, gallery: $gallery, name: $name, category: $category, mobile: $mobile, countryId: $countryId, stateId: $stateId, cityId: $cityId, likesCount: $likesCount, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $SubAdsModelCopyWith<$Res> {
  factory $SubAdsModelCopyWith(
          SubAdsModel value, $Res Function(SubAdsModel) _then) =
      _$SubAdsModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String image,
      List<dynamic> gallery,
      String name,
      CategoryModel category,
      String mobile,
      @JsonKey(name: 'country_id') int? countryId,
      @JsonKey(name: 'state_id') int? stateId,
      @JsonKey(name: 'city_id') int? cityId,
      @JsonKey(name: 'likes_count') int likesCount,
      @JsonKey(name: 'created_at') String createdAt});

  $CategoryModelCopyWith<$Res> get category;
}

/// @nodoc
class _$SubAdsModelCopyWithImpl<$Res> implements $SubAdsModelCopyWith<$Res> {
  _$SubAdsModelCopyWithImpl(this._self, this._then);

  final SubAdsModel _self;
  final $Res Function(SubAdsModel) _then;

  /// Create a copy of SubAdsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? image = null,
    Object? gallery = null,
    Object? name = null,
    Object? category = null,
    Object? mobile = null,
    Object? countryId = freezed,
    Object? stateId = freezed,
    Object? cityId = freezed,
    Object? likesCount = null,
    Object? createdAt = null,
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
      gallery: null == gallery
          ? _self.gallery
          : gallery // ignore: cast_nullable_to_non_nullable
              as List<dynamic>,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as CategoryModel,
      mobile: null == mobile
          ? _self.mobile
          : mobile // ignore: cast_nullable_to_non_nullable
              as String,
      countryId: freezed == countryId
          ? _self.countryId
          : countryId // ignore: cast_nullable_to_non_nullable
              as int?,
      stateId: freezed == stateId
          ? _self.stateId
          : stateId // ignore: cast_nullable_to_non_nullable
              as int?,
      cityId: freezed == cityId
          ? _self.cityId
          : cityId // ignore: cast_nullable_to_non_nullable
              as int?,
      likesCount: null == likesCount
          ? _self.likesCount
          : likesCount // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of SubAdsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CategoryModelCopyWith<$Res> get category {
    return $CategoryModelCopyWith<$Res>(_self.category, (value) {
      return _then(_self.copyWith(category: value));
    });
  }
}

/// Adds pattern-matching-related methods to [SubAdsModel].
extension SubAdsModelPatterns on SubAdsModel {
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
    TResult Function(_SubAdsModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubAdsModel() when $default != null:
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
    TResult Function(_SubAdsModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubAdsModel():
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
    TResult? Function(_SubAdsModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubAdsModel() when $default != null:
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
    TResult Function(
            int id,
            String image,
            List<dynamic> gallery,
            String name,
            CategoryModel category,
            String mobile,
            @JsonKey(name: 'country_id') int? countryId,
            @JsonKey(name: 'state_id') int? stateId,
            @JsonKey(name: 'city_id') int? cityId,
            @JsonKey(name: 'likes_count') int likesCount,
            @JsonKey(name: 'created_at') String createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubAdsModel() when $default != null:
        return $default(
            _that.id,
            _that.image,
            _that.gallery,
            _that.name,
            _that.category,
            _that.mobile,
            _that.countryId,
            _that.stateId,
            _that.cityId,
            _that.likesCount,
            _that.createdAt);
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
    TResult Function(
            int id,
            String image,
            List<dynamic> gallery,
            String name,
            CategoryModel category,
            String mobile,
            @JsonKey(name: 'country_id') int? countryId,
            @JsonKey(name: 'state_id') int? stateId,
            @JsonKey(name: 'city_id') int? cityId,
            @JsonKey(name: 'likes_count') int likesCount,
            @JsonKey(name: 'created_at') String createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubAdsModel():
        return $default(
            _that.id,
            _that.image,
            _that.gallery,
            _that.name,
            _that.category,
            _that.mobile,
            _that.countryId,
            _that.stateId,
            _that.cityId,
            _that.likesCount,
            _that.createdAt);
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
    TResult? Function(
            int id,
            String image,
            List<dynamic> gallery,
            String name,
            CategoryModel category,
            String mobile,
            @JsonKey(name: 'country_id') int? countryId,
            @JsonKey(name: 'state_id') int? stateId,
            @JsonKey(name: 'city_id') int? cityId,
            @JsonKey(name: 'likes_count') int likesCount,
            @JsonKey(name: 'created_at') String createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubAdsModel() when $default != null:
        return $default(
            _that.id,
            _that.image,
            _that.gallery,
            _that.name,
            _that.category,
            _that.mobile,
            _that.countryId,
            _that.stateId,
            _that.cityId,
            _that.likesCount,
            _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SubAdsModel implements SubAdsModel {
  const _SubAdsModel(
      {required this.id,
      required this.image,
      final List<dynamic> gallery = const [],
      required this.name,
      required this.category,
      required this.mobile,
      @JsonKey(name: 'country_id') this.countryId,
      @JsonKey(name: 'state_id') this.stateId,
      @JsonKey(name: 'city_id') this.cityId,
      @JsonKey(name: 'likes_count') required this.likesCount,
      @JsonKey(name: 'created_at') required this.createdAt})
      : _gallery = gallery;
  factory _SubAdsModel.fromJson(Map<String, dynamic> json) =>
      _$SubAdsModelFromJson(json);

  @override
  final int id;
  @override
  final String image;
  final List<dynamic> _gallery;
  @override
  @JsonKey()
  List<dynamic> get gallery {
    if (_gallery is EqualUnmodifiableListView) return _gallery;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_gallery);
  }

  @override
  final String name;
  @override
  final CategoryModel category;
  @override
  final String mobile;
  @override
  @JsonKey(name: 'country_id')
  final int? countryId;
  @override
  @JsonKey(name: 'state_id')
  final int? stateId;
  @override
  @JsonKey(name: 'city_id')
  final int? cityId;
  @override
  @JsonKey(name: 'likes_count')
  final int likesCount;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;

  /// Create a copy of SubAdsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubAdsModelCopyWith<_SubAdsModel> get copyWith =>
      __$SubAdsModelCopyWithImpl<_SubAdsModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubAdsModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubAdsModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            const DeepCollectionEquality().equals(other._gallery, _gallery) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.mobile, mobile) || other.mobile == mobile) &&
            (identical(other.countryId, countryId) ||
                other.countryId == countryId) &&
            (identical(other.stateId, stateId) || other.stateId == stateId) &&
            (identical(other.cityId, cityId) || other.cityId == cityId) &&
            (identical(other.likesCount, likesCount) ||
                other.likesCount == likesCount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      image,
      const DeepCollectionEquality().hash(_gallery),
      name,
      category,
      mobile,
      countryId,
      stateId,
      cityId,
      likesCount,
      createdAt);

  @override
  String toString() {
    return 'SubAdsModel(id: $id, image: $image, gallery: $gallery, name: $name, category: $category, mobile: $mobile, countryId: $countryId, stateId: $stateId, cityId: $cityId, likesCount: $likesCount, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$SubAdsModelCopyWith<$Res>
    implements $SubAdsModelCopyWith<$Res> {
  factory _$SubAdsModelCopyWith(
          _SubAdsModel value, $Res Function(_SubAdsModel) _then) =
      __$SubAdsModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String image,
      List<dynamic> gallery,
      String name,
      CategoryModel category,
      String mobile,
      @JsonKey(name: 'country_id') int? countryId,
      @JsonKey(name: 'state_id') int? stateId,
      @JsonKey(name: 'city_id') int? cityId,
      @JsonKey(name: 'likes_count') int likesCount,
      @JsonKey(name: 'created_at') String createdAt});

  @override
  $CategoryModelCopyWith<$Res> get category;
}

/// @nodoc
class __$SubAdsModelCopyWithImpl<$Res> implements _$SubAdsModelCopyWith<$Res> {
  __$SubAdsModelCopyWithImpl(this._self, this._then);

  final _SubAdsModel _self;
  final $Res Function(_SubAdsModel) _then;

  /// Create a copy of SubAdsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? image = null,
    Object? gallery = null,
    Object? name = null,
    Object? category = null,
    Object? mobile = null,
    Object? countryId = freezed,
    Object? stateId = freezed,
    Object? cityId = freezed,
    Object? likesCount = null,
    Object? createdAt = null,
  }) {
    return _then(_SubAdsModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      image: null == image
          ? _self.image
          : image // ignore: cast_nullable_to_non_nullable
              as String,
      gallery: null == gallery
          ? _self._gallery
          : gallery // ignore: cast_nullable_to_non_nullable
              as List<dynamic>,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as CategoryModel,
      mobile: null == mobile
          ? _self.mobile
          : mobile // ignore: cast_nullable_to_non_nullable
              as String,
      countryId: freezed == countryId
          ? _self.countryId
          : countryId // ignore: cast_nullable_to_non_nullable
              as int?,
      stateId: freezed == stateId
          ? _self.stateId
          : stateId // ignore: cast_nullable_to_non_nullable
              as int?,
      cityId: freezed == cityId
          ? _self.cityId
          : cityId // ignore: cast_nullable_to_non_nullable
              as int?,
      likesCount: null == likesCount
          ? _self.likesCount
          : likesCount // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of SubAdsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CategoryModelCopyWith<$Res> get category {
    return $CategoryModelCopyWith<$Res>(_self.category, (value) {
      return _then(_self.copyWith(category: value));
    });
  }
}

// dart format on
