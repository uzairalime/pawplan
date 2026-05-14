// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cloudflare_upload_url.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CloudflareUploadUrl {

 String get key; String get url;
/// Create a copy of CloudflareUploadUrl
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CloudflareUploadUrlCopyWith<CloudflareUploadUrl> get copyWith => _$CloudflareUploadUrlCopyWithImpl<CloudflareUploadUrl>(this as CloudflareUploadUrl, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CloudflareUploadUrl&&(identical(other.key, key) || other.key == key)&&(identical(other.url, url) || other.url == url));
}


@override
int get hashCode => Object.hash(runtimeType,key,url);

@override
String toString() {
  return 'CloudflareUploadUrl(key: $key, url: $url)';
}


}

/// @nodoc
abstract mixin class $CloudflareUploadUrlCopyWith<$Res>  {
  factory $CloudflareUploadUrlCopyWith(CloudflareUploadUrl value, $Res Function(CloudflareUploadUrl) _then) = _$CloudflareUploadUrlCopyWithImpl;
@useResult
$Res call({
 String key, String url
});




}
/// @nodoc
class _$CloudflareUploadUrlCopyWithImpl<$Res>
    implements $CloudflareUploadUrlCopyWith<$Res> {
  _$CloudflareUploadUrlCopyWithImpl(this._self, this._then);

  final CloudflareUploadUrl _self;
  final $Res Function(CloudflareUploadUrl) _then;

/// Create a copy of CloudflareUploadUrl
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? url = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CloudflareUploadUrl].
extension CloudflareUploadUrlPatterns on CloudflareUploadUrl {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CloudflareUploadUrl value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CloudflareUploadUrl() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CloudflareUploadUrl value)  $default,){
final _that = this;
switch (_that) {
case _CloudflareUploadUrl():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CloudflareUploadUrl value)?  $default,){
final _that = this;
switch (_that) {
case _CloudflareUploadUrl() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CloudflareUploadUrl() when $default != null:
return $default(_that.key,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String url)  $default,) {final _that = this;
switch (_that) {
case _CloudflareUploadUrl():
return $default(_that.key,_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String url)?  $default,) {final _that = this;
switch (_that) {
case _CloudflareUploadUrl() when $default != null:
return $default(_that.key,_that.url);case _:
  return null;

}
}

}

/// @nodoc


class _CloudflareUploadUrl implements CloudflareUploadUrl {
  const _CloudflareUploadUrl({required this.key, required this.url});
  

@override final  String key;
@override final  String url;

/// Create a copy of CloudflareUploadUrl
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CloudflareUploadUrlCopyWith<_CloudflareUploadUrl> get copyWith => __$CloudflareUploadUrlCopyWithImpl<_CloudflareUploadUrl>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CloudflareUploadUrl&&(identical(other.key, key) || other.key == key)&&(identical(other.url, url) || other.url == url));
}


@override
int get hashCode => Object.hash(runtimeType,key,url);

@override
String toString() {
  return 'CloudflareUploadUrl(key: $key, url: $url)';
}


}

/// @nodoc
abstract mixin class _$CloudflareUploadUrlCopyWith<$Res> implements $CloudflareUploadUrlCopyWith<$Res> {
  factory _$CloudflareUploadUrlCopyWith(_CloudflareUploadUrl value, $Res Function(_CloudflareUploadUrl) _then) = __$CloudflareUploadUrlCopyWithImpl;
@override @useResult
$Res call({
 String key, String url
});




}
/// @nodoc
class __$CloudflareUploadUrlCopyWithImpl<$Res>
    implements _$CloudflareUploadUrlCopyWith<$Res> {
  __$CloudflareUploadUrlCopyWithImpl(this._self, this._then);

  final _CloudflareUploadUrl _self;
  final $Res Function(_CloudflareUploadUrl) _then;

/// Create a copy of CloudflareUploadUrl
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? url = null,}) {
  return _then(_CloudflareUploadUrl(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
