// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds the full notice list and every read/unread change.
///
/// All changes are *optimistic*: the UI updates first, then we save.
/// If the save fails we put the old value back (rollback) and return
/// `false`, so the screen can show a friendly snackbar with Retry.

@ProviderFor(NoticesController)
const noticesControllerProvider = NoticesControllerProvider._();

/// Holds the full notice list and every read/unread change.
///
/// All changes are *optimistic*: the UI updates first, then we save.
/// If the save fails we put the old value back (rollback) and return
/// `false`, so the screen can show a friendly snackbar with Retry.
final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, List<Notice>> {
  /// Holds the full notice list and every read/unread change.
  ///
  /// All changes are *optimistic*: the UI updates first, then we save.
  /// If the save fails we put the old value back (rollback) and return
  /// `false`, so the screen can show a friendly snackbar with Retry.
  const NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'0fb4cfb3ed87ba62776586fde9fc085707bc99f7';

/// Holds the full notice list and every read/unread change.
///
/// All changes are *optimistic*: the UI updates first, then we save.
/// If the save fails we put the old value back (rollback) and return
/// `false`, so the screen can show a friendly snackbar with Retry.

abstract class _$NoticesController extends $AsyncNotifier<List<Notice>> {
  FutureOr<List<Notice>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Notice>>, List<Notice>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Notice>>, List<Notice>>,
              AsyncValue<List<Notice>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

/// Number for the unread badge. Updates the moment a notice is opened.

@ProviderFor(unreadCount)
const unreadCountProvider = UnreadCountProvider._();

/// Number for the unread badge. Updates the moment a notice is opened.

final class UnreadCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Number for the unread badge. Updates the moment a notice is opened.
  const UnreadCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unreadCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unreadCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return unreadCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$unreadCountHash() => r'd8785fea621af4d3e956b62b91faa289a83e6d18';
