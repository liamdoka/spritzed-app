// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fragrance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FragranceModel {

 String get id; String get name; String get house; FragranceNotesModel get notes; FragranceConcentration get concentration; String? get imagePath; String? get imageUrl;
/// Create a copy of FragranceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FragranceModelCopyWith<FragranceModel> get copyWith => _$FragranceModelCopyWithImpl<FragranceModel>(this as FragranceModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FragranceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.house, house) || other.house == house)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.concentration, concentration) || other.concentration == concentration)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,house,notes,concentration,imagePath,imageUrl);

@override
String toString() {
  return 'FragranceModel(id: $id, name: $name, house: $house, notes: $notes, concentration: $concentration, imagePath: $imagePath, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class $FragranceModelCopyWith<$Res>  {
  factory $FragranceModelCopyWith(FragranceModel value, $Res Function(FragranceModel) _then) = _$FragranceModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String house, FragranceNotesModel notes, FragranceConcentration concentration, String? imagePath, String? imageUrl
});


$FragranceNotesModelCopyWith<$Res> get notes;

}
/// @nodoc
class _$FragranceModelCopyWithImpl<$Res>
    implements $FragranceModelCopyWith<$Res> {
  _$FragranceModelCopyWithImpl(this._self, this._then);

  final FragranceModel _self;
  final $Res Function(FragranceModel) _then;

/// Create a copy of FragranceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? house = null,Object? notes = null,Object? concentration = null,Object? imagePath = freezed,Object? imageUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,house: null == house ? _self.house : house // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as FragranceNotesModel,concentration: null == concentration ? _self.concentration : concentration // ignore: cast_nullable_to_non_nullable
as FragranceConcentration,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of FragranceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FragranceNotesModelCopyWith<$Res> get notes {
  
  return $FragranceNotesModelCopyWith<$Res>(_self.notes, (value) {
    return _then(_self.copyWith(notes: value));
  });
}
}


/// Adds pattern-matching-related methods to [FragranceModel].
extension FragranceModelPatterns on FragranceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FragranceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FragranceModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FragranceModel value)  $default,){
final _that = this;
switch (_that) {
case _FragranceModel():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FragranceModel value)?  $default,){
final _that = this;
switch (_that) {
case _FragranceModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String house,  FragranceNotesModel notes,  FragranceConcentration concentration,  String? imagePath,  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FragranceModel() when $default != null:
return $default(_that.id,_that.name,_that.house,_that.notes,_that.concentration,_that.imagePath,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String house,  FragranceNotesModel notes,  FragranceConcentration concentration,  String? imagePath,  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _FragranceModel():
return $default(_that.id,_that.name,_that.house,_that.notes,_that.concentration,_that.imagePath,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String house,  FragranceNotesModel notes,  FragranceConcentration concentration,  String? imagePath,  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _FragranceModel() when $default != null:
return $default(_that.id,_that.name,_that.house,_that.notes,_that.concentration,_that.imagePath,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc


class _FragranceModel extends FragranceModel {
  const _FragranceModel({required this.id, required this.name, required this.house, required this.notes, required this.concentration, this.imagePath, this.imageUrl}): super._();
  

@override final  String id;
@override final  String name;
@override final  String house;
@override final  FragranceNotesModel notes;
@override final  FragranceConcentration concentration;
@override final  String? imagePath;
@override final  String? imageUrl;

/// Create a copy of FragranceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FragranceModelCopyWith<_FragranceModel> get copyWith => __$FragranceModelCopyWithImpl<_FragranceModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FragranceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.house, house) || other.house == house)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.concentration, concentration) || other.concentration == concentration)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,house,notes,concentration,imagePath,imageUrl);

@override
String toString() {
  return 'FragranceModel(id: $id, name: $name, house: $house, notes: $notes, concentration: $concentration, imagePath: $imagePath, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$FragranceModelCopyWith<$Res> implements $FragranceModelCopyWith<$Res> {
  factory _$FragranceModelCopyWith(_FragranceModel value, $Res Function(_FragranceModel) _then) = __$FragranceModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String house, FragranceNotesModel notes, FragranceConcentration concentration, String? imagePath, String? imageUrl
});


@override $FragranceNotesModelCopyWith<$Res> get notes;

}
/// @nodoc
class __$FragranceModelCopyWithImpl<$Res>
    implements _$FragranceModelCopyWith<$Res> {
  __$FragranceModelCopyWithImpl(this._self, this._then);

  final _FragranceModel _self;
  final $Res Function(_FragranceModel) _then;

/// Create a copy of FragranceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? house = null,Object? notes = null,Object? concentration = null,Object? imagePath = freezed,Object? imageUrl = freezed,}) {
  return _then(_FragranceModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,house: null == house ? _self.house : house // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as FragranceNotesModel,concentration: null == concentration ? _self.concentration : concentration // ignore: cast_nullable_to_non_nullable
as FragranceConcentration,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of FragranceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FragranceNotesModelCopyWith<$Res> get notes {
  
  return $FragranceNotesModelCopyWith<$Res>(_self.notes, (value) {
    return _then(_self.copyWith(notes: value));
  });
}
}

/// @nodoc
mixin _$FragranceNotesModel {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FragranceNotesModel);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FragranceNotesModel()';
}


}

/// @nodoc
class $FragranceNotesModelCopyWith<$Res>  {
$FragranceNotesModelCopyWith(FragranceNotesModel _, $Res Function(FragranceNotesModel) __);
}


/// Adds pattern-matching-related methods to [FragranceNotesModel].
extension FragranceNotesModelPatterns on FragranceNotesModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SimpleFragranceNotesModel value)?  simple,TResult Function( ComplexFragranceNotesModel value)?  complex,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SimpleFragranceNotesModel() when simple != null:
return simple(_that);case ComplexFragranceNotesModel() when complex != null:
return complex(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SimpleFragranceNotesModel value)  simple,required TResult Function( ComplexFragranceNotesModel value)  complex,}){
final _that = this;
switch (_that) {
case SimpleFragranceNotesModel():
return simple(_that);case ComplexFragranceNotesModel():
return complex(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SimpleFragranceNotesModel value)?  simple,TResult? Function( ComplexFragranceNotesModel value)?  complex,}){
final _that = this;
switch (_that) {
case SimpleFragranceNotesModel() when simple != null:
return simple(_that);case ComplexFragranceNotesModel() when complex != null:
return complex(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<FragranceNote> notes)?  simple,TResult Function( List<FragranceNote> topNotes,  List<FragranceNote> middleNotes,  List<FragranceNote> baseNotes)?  complex,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SimpleFragranceNotesModel() when simple != null:
return simple(_that.notes);case ComplexFragranceNotesModel() when complex != null:
return complex(_that.topNotes,_that.middleNotes,_that.baseNotes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<FragranceNote> notes)  simple,required TResult Function( List<FragranceNote> topNotes,  List<FragranceNote> middleNotes,  List<FragranceNote> baseNotes)  complex,}) {final _that = this;
switch (_that) {
case SimpleFragranceNotesModel():
return simple(_that.notes);case ComplexFragranceNotesModel():
return complex(_that.topNotes,_that.middleNotes,_that.baseNotes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<FragranceNote> notes)?  simple,TResult? Function( List<FragranceNote> topNotes,  List<FragranceNote> middleNotes,  List<FragranceNote> baseNotes)?  complex,}) {final _that = this;
switch (_that) {
case SimpleFragranceNotesModel() when simple != null:
return simple(_that.notes);case ComplexFragranceNotesModel() when complex != null:
return complex(_that.topNotes,_that.middleNotes,_that.baseNotes);case _:
  return null;

}
}

}

/// @nodoc


class SimpleFragranceNotesModel extends FragranceNotesModel {
  const SimpleFragranceNotesModel({final  List<FragranceNote> notes = const []}): _notes = notes,super._();
  

 final  List<FragranceNote> _notes;
@JsonKey() List<FragranceNote> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}


/// Create a copy of FragranceNotesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SimpleFragranceNotesModelCopyWith<SimpleFragranceNotesModel> get copyWith => _$SimpleFragranceNotesModelCopyWithImpl<SimpleFragranceNotesModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SimpleFragranceNotesModel&&const DeepCollectionEquality().equals(other._notes, _notes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notes));

@override
String toString() {
  return 'FragranceNotesModel.simple(notes: $notes)';
}


}

/// @nodoc
abstract mixin class $SimpleFragranceNotesModelCopyWith<$Res> implements $FragranceNotesModelCopyWith<$Res> {
  factory $SimpleFragranceNotesModelCopyWith(SimpleFragranceNotesModel value, $Res Function(SimpleFragranceNotesModel) _then) = _$SimpleFragranceNotesModelCopyWithImpl;
@useResult
$Res call({
 List<FragranceNote> notes
});




}
/// @nodoc
class _$SimpleFragranceNotesModelCopyWithImpl<$Res>
    implements $SimpleFragranceNotesModelCopyWith<$Res> {
  _$SimpleFragranceNotesModelCopyWithImpl(this._self, this._then);

  final SimpleFragranceNotesModel _self;
  final $Res Function(SimpleFragranceNotesModel) _then;

/// Create a copy of FragranceNotesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notes = null,}) {
  return _then(SimpleFragranceNotesModel(
notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<FragranceNote>,
  ));
}


}

/// @nodoc


class ComplexFragranceNotesModel extends FragranceNotesModel {
  const ComplexFragranceNotesModel({final  List<FragranceNote> topNotes = const [], final  List<FragranceNote> middleNotes = const [], final  List<FragranceNote> baseNotes = const []}): _topNotes = topNotes,_middleNotes = middleNotes,_baseNotes = baseNotes,super._();
  

 final  List<FragranceNote> _topNotes;
@JsonKey() List<FragranceNote> get topNotes {
  if (_topNotes is EqualUnmodifiableListView) return _topNotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topNotes);
}

 final  List<FragranceNote> _middleNotes;
@JsonKey() List<FragranceNote> get middleNotes {
  if (_middleNotes is EqualUnmodifiableListView) return _middleNotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_middleNotes);
}

 final  List<FragranceNote> _baseNotes;
@JsonKey() List<FragranceNote> get baseNotes {
  if (_baseNotes is EqualUnmodifiableListView) return _baseNotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_baseNotes);
}


/// Create a copy of FragranceNotesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplexFragranceNotesModelCopyWith<ComplexFragranceNotesModel> get copyWith => _$ComplexFragranceNotesModelCopyWithImpl<ComplexFragranceNotesModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplexFragranceNotesModel&&const DeepCollectionEquality().equals(other._topNotes, _topNotes)&&const DeepCollectionEquality().equals(other._middleNotes, _middleNotes)&&const DeepCollectionEquality().equals(other._baseNotes, _baseNotes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_topNotes),const DeepCollectionEquality().hash(_middleNotes),const DeepCollectionEquality().hash(_baseNotes));

@override
String toString() {
  return 'FragranceNotesModel.complex(topNotes: $topNotes, middleNotes: $middleNotes, baseNotes: $baseNotes)';
}


}

/// @nodoc
abstract mixin class $ComplexFragranceNotesModelCopyWith<$Res> implements $FragranceNotesModelCopyWith<$Res> {
  factory $ComplexFragranceNotesModelCopyWith(ComplexFragranceNotesModel value, $Res Function(ComplexFragranceNotesModel) _then) = _$ComplexFragranceNotesModelCopyWithImpl;
@useResult
$Res call({
 List<FragranceNote> topNotes, List<FragranceNote> middleNotes, List<FragranceNote> baseNotes
});




}
/// @nodoc
class _$ComplexFragranceNotesModelCopyWithImpl<$Res>
    implements $ComplexFragranceNotesModelCopyWith<$Res> {
  _$ComplexFragranceNotesModelCopyWithImpl(this._self, this._then);

  final ComplexFragranceNotesModel _self;
  final $Res Function(ComplexFragranceNotesModel) _then;

/// Create a copy of FragranceNotesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? topNotes = null,Object? middleNotes = null,Object? baseNotes = null,}) {
  return _then(ComplexFragranceNotesModel(
topNotes: null == topNotes ? _self._topNotes : topNotes // ignore: cast_nullable_to_non_nullable
as List<FragranceNote>,middleNotes: null == middleNotes ? _self._middleNotes : middleNotes // ignore: cast_nullable_to_non_nullable
as List<FragranceNote>,baseNotes: null == baseNotes ? _self._baseNotes : baseNotes // ignore: cast_nullable_to_non_nullable
as List<FragranceNote>,
  ));
}


}

// dart format on
