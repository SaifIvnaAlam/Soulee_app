// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'videos_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$VideosEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() fetchVideos,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? fetchVideos,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? fetchVideos,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_FetchVideos value) fetchVideos,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_FetchVideos value)? fetchVideos,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_FetchVideos value)? fetchVideos,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VideosEventCopyWith<$Res> {
  factory $VideosEventCopyWith(
          VideosEvent value, $Res Function(VideosEvent) then) =
      _$VideosEventCopyWithImpl<$Res, VideosEvent>;
}

/// @nodoc
class _$VideosEventCopyWithImpl<$Res, $Val extends VideosEvent>
    implements $VideosEventCopyWith<$Res> {
  _$VideosEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VideosEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
          _$StartedImpl value, $Res Function(_$StartedImpl) then) =
      __$$StartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$VideosEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
      _$StartedImpl _value, $Res Function(_$StartedImpl) _then)
      : super(_value, _then);

  /// Create a copy of VideosEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'VideosEvent.started()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() fetchVideos,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? fetchVideos,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? fetchVideos,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_FetchVideos value) fetchVideos,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_FetchVideos value)? fetchVideos,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_FetchVideos value)? fetchVideos,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements VideosEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$FetchVideosImplCopyWith<$Res> {
  factory _$$FetchVideosImplCopyWith(
          _$FetchVideosImpl value, $Res Function(_$FetchVideosImpl) then) =
      __$$FetchVideosImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FetchVideosImplCopyWithImpl<$Res>
    extends _$VideosEventCopyWithImpl<$Res, _$FetchVideosImpl>
    implements _$$FetchVideosImplCopyWith<$Res> {
  __$$FetchVideosImplCopyWithImpl(
      _$FetchVideosImpl _value, $Res Function(_$FetchVideosImpl) _then)
      : super(_value, _then);

  /// Create a copy of VideosEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$FetchVideosImpl implements _FetchVideos {
  const _$FetchVideosImpl();

  @override
  String toString() {
    return 'VideosEvent.fetchVideos()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$FetchVideosImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() fetchVideos,
  }) {
    return fetchVideos();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? fetchVideos,
  }) {
    return fetchVideos?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? fetchVideos,
    required TResult orElse(),
  }) {
    if (fetchVideos != null) {
      return fetchVideos();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_FetchVideos value) fetchVideos,
  }) {
    return fetchVideos(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_FetchVideos value)? fetchVideos,
  }) {
    return fetchVideos?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_FetchVideos value)? fetchVideos,
    required TResult orElse(),
  }) {
    if (fetchVideos != null) {
      return fetchVideos(this);
    }
    return orElse();
  }
}

abstract class _FetchVideos implements VideosEvent {
  const factory _FetchVideos() = _$FetchVideosImpl;
}

/// @nodoc
mixin _$VideosState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() videosLoading,
    required TResult Function(List<VideoModel> videos) videosLoaded,
    required TResult Function() videosError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? videosLoading,
    TResult? Function(List<VideoModel> videos)? videosLoaded,
    TResult? Function()? videosError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? videosLoading,
    TResult Function(List<VideoModel> videos)? videosLoaded,
    TResult Function()? videosError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_VideosLoading value) videosLoading,
    required TResult Function(_VideosLoaded value) videosLoaded,
    required TResult Function(_VideosError value) videosError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_VideosLoading value)? videosLoading,
    TResult? Function(_VideosLoaded value)? videosLoaded,
    TResult? Function(_VideosError value)? videosError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_VideosLoading value)? videosLoading,
    TResult Function(_VideosLoaded value)? videosLoaded,
    TResult Function(_VideosError value)? videosError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VideosStateCopyWith<$Res> {
  factory $VideosStateCopyWith(
          VideosState value, $Res Function(VideosState) then) =
      _$VideosStateCopyWithImpl<$Res, VideosState>;
}

/// @nodoc
class _$VideosStateCopyWithImpl<$Res, $Val extends VideosState>
    implements $VideosStateCopyWith<$Res> {
  _$VideosStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VideosState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$VideosStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of VideosState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'VideosState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() videosLoading,
    required TResult Function(List<VideoModel> videos) videosLoaded,
    required TResult Function() videosError,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? videosLoading,
    TResult? Function(List<VideoModel> videos)? videosLoaded,
    TResult? Function()? videosError,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? videosLoading,
    TResult Function(List<VideoModel> videos)? videosLoaded,
    TResult Function()? videosError,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_VideosLoading value) videosLoading,
    required TResult Function(_VideosLoaded value) videosLoaded,
    required TResult Function(_VideosError value) videosError,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_VideosLoading value)? videosLoading,
    TResult? Function(_VideosLoaded value)? videosLoaded,
    TResult? Function(_VideosError value)? videosError,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_VideosLoading value)? videosLoading,
    TResult Function(_VideosLoaded value)? videosLoaded,
    TResult Function(_VideosError value)? videosError,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements VideosState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$VideosLoadingImplCopyWith<$Res> {
  factory _$$VideosLoadingImplCopyWith(
          _$VideosLoadingImpl value, $Res Function(_$VideosLoadingImpl) then) =
      __$$VideosLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$VideosLoadingImplCopyWithImpl<$Res>
    extends _$VideosStateCopyWithImpl<$Res, _$VideosLoadingImpl>
    implements _$$VideosLoadingImplCopyWith<$Res> {
  __$$VideosLoadingImplCopyWithImpl(
      _$VideosLoadingImpl _value, $Res Function(_$VideosLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of VideosState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$VideosLoadingImpl implements _VideosLoading {
  const _$VideosLoadingImpl();

  @override
  String toString() {
    return 'VideosState.videosLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$VideosLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() videosLoading,
    required TResult Function(List<VideoModel> videos) videosLoaded,
    required TResult Function() videosError,
  }) {
    return videosLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? videosLoading,
    TResult? Function(List<VideoModel> videos)? videosLoaded,
    TResult? Function()? videosError,
  }) {
    return videosLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? videosLoading,
    TResult Function(List<VideoModel> videos)? videosLoaded,
    TResult Function()? videosError,
    required TResult orElse(),
  }) {
    if (videosLoading != null) {
      return videosLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_VideosLoading value) videosLoading,
    required TResult Function(_VideosLoaded value) videosLoaded,
    required TResult Function(_VideosError value) videosError,
  }) {
    return videosLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_VideosLoading value)? videosLoading,
    TResult? Function(_VideosLoaded value)? videosLoaded,
    TResult? Function(_VideosError value)? videosError,
  }) {
    return videosLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_VideosLoading value)? videosLoading,
    TResult Function(_VideosLoaded value)? videosLoaded,
    TResult Function(_VideosError value)? videosError,
    required TResult orElse(),
  }) {
    if (videosLoading != null) {
      return videosLoading(this);
    }
    return orElse();
  }
}

abstract class _VideosLoading implements VideosState {
  const factory _VideosLoading() = _$VideosLoadingImpl;
}

/// @nodoc
abstract class _$$VideosLoadedImplCopyWith<$Res> {
  factory _$$VideosLoadedImplCopyWith(
          _$VideosLoadedImpl value, $Res Function(_$VideosLoadedImpl) then) =
      __$$VideosLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<VideoModel> videos});
}

/// @nodoc
class __$$VideosLoadedImplCopyWithImpl<$Res>
    extends _$VideosStateCopyWithImpl<$Res, _$VideosLoadedImpl>
    implements _$$VideosLoadedImplCopyWith<$Res> {
  __$$VideosLoadedImplCopyWithImpl(
      _$VideosLoadedImpl _value, $Res Function(_$VideosLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of VideosState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? videos = null,
  }) {
    return _then(_$VideosLoadedImpl(
      null == videos
          ? _value._videos
          : videos // ignore: cast_nullable_to_non_nullable
              as List<VideoModel>,
    ));
  }
}

/// @nodoc

class _$VideosLoadedImpl implements _VideosLoaded {
  const _$VideosLoadedImpl(final List<VideoModel> videos) : _videos = videos;

  final List<VideoModel> _videos;
  @override
  List<VideoModel> get videos {
    if (_videos is EqualUnmodifiableListView) return _videos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_videos);
  }

  @override
  String toString() {
    return 'VideosState.videosLoaded(videos: $videos)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VideosLoadedImpl &&
            const DeepCollectionEquality().equals(other._videos, _videos));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_videos));

  /// Create a copy of VideosState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VideosLoadedImplCopyWith<_$VideosLoadedImpl> get copyWith =>
      __$$VideosLoadedImplCopyWithImpl<_$VideosLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() videosLoading,
    required TResult Function(List<VideoModel> videos) videosLoaded,
    required TResult Function() videosError,
  }) {
    return videosLoaded(videos);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? videosLoading,
    TResult? Function(List<VideoModel> videos)? videosLoaded,
    TResult? Function()? videosError,
  }) {
    return videosLoaded?.call(videos);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? videosLoading,
    TResult Function(List<VideoModel> videos)? videosLoaded,
    TResult Function()? videosError,
    required TResult orElse(),
  }) {
    if (videosLoaded != null) {
      return videosLoaded(videos);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_VideosLoading value) videosLoading,
    required TResult Function(_VideosLoaded value) videosLoaded,
    required TResult Function(_VideosError value) videosError,
  }) {
    return videosLoaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_VideosLoading value)? videosLoading,
    TResult? Function(_VideosLoaded value)? videosLoaded,
    TResult? Function(_VideosError value)? videosError,
  }) {
    return videosLoaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_VideosLoading value)? videosLoading,
    TResult Function(_VideosLoaded value)? videosLoaded,
    TResult Function(_VideosError value)? videosError,
    required TResult orElse(),
  }) {
    if (videosLoaded != null) {
      return videosLoaded(this);
    }
    return orElse();
  }
}

abstract class _VideosLoaded implements VideosState {
  const factory _VideosLoaded(final List<VideoModel> videos) =
      _$VideosLoadedImpl;

  List<VideoModel> get videos;

  /// Create a copy of VideosState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VideosLoadedImplCopyWith<_$VideosLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VideosErrorImplCopyWith<$Res> {
  factory _$$VideosErrorImplCopyWith(
          _$VideosErrorImpl value, $Res Function(_$VideosErrorImpl) then) =
      __$$VideosErrorImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$VideosErrorImplCopyWithImpl<$Res>
    extends _$VideosStateCopyWithImpl<$Res, _$VideosErrorImpl>
    implements _$$VideosErrorImplCopyWith<$Res> {
  __$$VideosErrorImplCopyWithImpl(
      _$VideosErrorImpl _value, $Res Function(_$VideosErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of VideosState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$VideosErrorImpl implements _VideosError {
  const _$VideosErrorImpl();

  @override
  String toString() {
    return 'VideosState.videosError()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$VideosErrorImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() videosLoading,
    required TResult Function(List<VideoModel> videos) videosLoaded,
    required TResult Function() videosError,
  }) {
    return videosError();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? videosLoading,
    TResult? Function(List<VideoModel> videos)? videosLoaded,
    TResult? Function()? videosError,
  }) {
    return videosError?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? videosLoading,
    TResult Function(List<VideoModel> videos)? videosLoaded,
    TResult Function()? videosError,
    required TResult orElse(),
  }) {
    if (videosError != null) {
      return videosError();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_VideosLoading value) videosLoading,
    required TResult Function(_VideosLoaded value) videosLoaded,
    required TResult Function(_VideosError value) videosError,
  }) {
    return videosError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_VideosLoading value)? videosLoading,
    TResult? Function(_VideosLoaded value)? videosLoaded,
    TResult? Function(_VideosError value)? videosError,
  }) {
    return videosError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_VideosLoading value)? videosLoading,
    TResult Function(_VideosLoaded value)? videosLoaded,
    TResult Function(_VideosError value)? videosError,
    required TResult orElse(),
  }) {
    if (videosError != null) {
      return videosError(this);
    }
    return orElse();
  }
}

abstract class _VideosError implements VideosState {
  const factory _VideosError() = _$VideosErrorImpl;
}
