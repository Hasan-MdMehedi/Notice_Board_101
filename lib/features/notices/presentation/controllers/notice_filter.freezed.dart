// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFilter {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFilter);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFilter()';
}


}

/// @nodoc
class $NoticeFilterCopyWith<$Res>  {
$NoticeFilterCopyWith(NoticeFilter _, $Res Function(NoticeFilter) __);
}


/// Adds pattern-matching-related methods to [NoticeFilter].
extension NoticeFilterPatterns on NoticeFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AllNoticesFilter value)?  all,TResult Function( UnreadNoticesFilter value)?  unread,TResult Function( CategoryNoticesFilter value)?  category,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AllNoticesFilter() when all != null:
return all(_that);case UnreadNoticesFilter() when unread != null:
return unread(_that);case CategoryNoticesFilter() when category != null:
return category(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AllNoticesFilter value)  all,required TResult Function( UnreadNoticesFilter value)  unread,required TResult Function( CategoryNoticesFilter value)  category,}){
final _that = this;
switch (_that) {
case AllNoticesFilter():
return all(_that);case UnreadNoticesFilter():
return unread(_that);case CategoryNoticesFilter():
return category(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AllNoticesFilter value)?  all,TResult? Function( UnreadNoticesFilter value)?  unread,TResult? Function( CategoryNoticesFilter value)?  category,}){
final _that = this;
switch (_that) {
case AllNoticesFilter() when all != null:
return all(_that);case UnreadNoticesFilter() when unread != null:
return unread(_that);case CategoryNoticesFilter() when category != null:
return category(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  all,TResult Function()?  unread,TResult Function( NoticeCategory category)?  category,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AllNoticesFilter() when all != null:
return all();case UnreadNoticesFilter() when unread != null:
return unread();case CategoryNoticesFilter() when category != null:
return category(_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  all,required TResult Function()  unread,required TResult Function( NoticeCategory category)  category,}) {final _that = this;
switch (_that) {
case AllNoticesFilter():
return all();case UnreadNoticesFilter():
return unread();case CategoryNoticesFilter():
return category(_that.category);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  all,TResult? Function()?  unread,TResult? Function( NoticeCategory category)?  category,}) {final _that = this;
switch (_that) {
case AllNoticesFilter() when all != null:
return all();case UnreadNoticesFilter() when unread != null:
return unread();case CategoryNoticesFilter() when category != null:
return category(_that.category);case _:
  return null;

}
}

}

/// @nodoc


class AllNoticesFilter extends NoticeFilter {
  const AllNoticesFilter(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllNoticesFilter);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFilter.all()';
}


}




/// @nodoc


class UnreadNoticesFilter extends NoticeFilter {
  const UnreadNoticesFilter(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnreadNoticesFilter);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFilter.unread()';
}


}




/// @nodoc


class CategoryNoticesFilter extends NoticeFilter {
  const CategoryNoticesFilter(this.category): super._();
  

 final  NoticeCategory category;

/// Create a copy of NoticeFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryNoticesFilterCopyWith<CategoryNoticesFilter> get copyWith => _$CategoryNoticesFilterCopyWithImpl<CategoryNoticesFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryNoticesFilter&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,category);

@override
String toString() {
  return 'NoticeFilter.category(category: $category)';
}


}

/// @nodoc
abstract mixin class $CategoryNoticesFilterCopyWith<$Res> implements $NoticeFilterCopyWith<$Res> {
  factory $CategoryNoticesFilterCopyWith(CategoryNoticesFilter value, $Res Function(CategoryNoticesFilter) _then) = _$CategoryNoticesFilterCopyWithImpl;
@useResult
$Res call({
 NoticeCategory category
});




}
/// @nodoc
class _$CategoryNoticesFilterCopyWithImpl<$Res>
    implements $CategoryNoticesFilterCopyWith<$Res> {
  _$CategoryNoticesFilterCopyWithImpl(this._self, this._then);

  final CategoryNoticesFilter _self;
  final $Res Function(CategoryNoticesFilter) _then;

/// Create a copy of NoticeFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = null,}) {
  return _then(CategoryNoticesFilter(
null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NoticeCategory,
  ));
}


}

// dart format on
