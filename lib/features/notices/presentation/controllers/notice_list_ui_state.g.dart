// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_list_ui_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Which filter chip is selected.

@ProviderFor(SelectedFilter)
const selectedFilterProvider = SelectedFilterProvider._();

/// Which filter chip is selected.
final class SelectedFilterProvider
    extends $NotifierProvider<SelectedFilter, NoticeFilter> {
  /// Which filter chip is selected.
  const SelectedFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedFilterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedFilterHash();

  @$internal
  @override
  SelectedFilter create() => SelectedFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFilter>(value),
    );
  }
}

String _$selectedFilterHash() => r'fc303d41979d5c675fd07d956edf97e37e57f366';

/// Which filter chip is selected.

abstract class _$SelectedFilter extends $Notifier<NoticeFilter> {
  NoticeFilter build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<NoticeFilter, NoticeFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFilter, NoticeFilter>,
              NoticeFilter,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

/// Id of the notice that is currently open (expanded in place).
/// Only one notice is open at a time, like an accordion.

@ProviderFor(ExpandedNoticeId)
const expandedNoticeIdProvider = ExpandedNoticeIdProvider._();

/// Id of the notice that is currently open (expanded in place).
/// Only one notice is open at a time, like an accordion.
final class ExpandedNoticeIdProvider
    extends $NotifierProvider<ExpandedNoticeId, String?> {
  /// Id of the notice that is currently open (expanded in place).
  /// Only one notice is open at a time, like an accordion.
  const ExpandedNoticeIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expandedNoticeIdProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expandedNoticeIdHash();

  @$internal
  @override
  ExpandedNoticeId create() => ExpandedNoticeId();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$expandedNoticeIdHash() => r'635d2fd04408b2c02bf819151f54957376dfff3f';

/// Id of the notice that is currently open (expanded in place).
/// Only one notice is open at a time, like an accordion.

abstract class _$ExpandedNoticeId extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

/// The list the screen shows, after applying the selected filter.
///
/// The open notice always stays visible. Without this, opening a notice in
/// the "Unread" tab would mark it read and make it disappear right away.

@ProviderFor(visibleNotices)
const visibleNoticesProvider = VisibleNoticesProvider._();

/// The list the screen shows, after applying the selected filter.
///
/// The open notice always stays visible. Without this, opening a notice in
/// the "Unread" tab would mark it read and make it disappear right away.

final class VisibleNoticesProvider
    extends $FunctionalProvider<List<Notice>, List<Notice>, List<Notice>>
    with $Provider<List<Notice>> {
  /// The list the screen shows, after applying the selected filter.
  ///
  /// The open notice always stays visible. Without this, opening a notice in
  /// the "Unread" tab would mark it read and make it disappear right away.
  const VisibleNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visibleNoticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visibleNoticesHash();

  @$internal
  @override
  $ProviderElement<List<Notice>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Notice> create(Ref ref) {
    return visibleNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Notice> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Notice>>(value),
    );
  }
}

String _$visibleNoticesHash() => r'493d764f50f9ae5a1a209aa402c9be527a6731b5';
