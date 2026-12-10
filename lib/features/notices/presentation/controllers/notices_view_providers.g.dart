// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_view_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SelectedFilter)
final selectedFilterProvider = SelectedFilterProvider._();

final class SelectedFilterProvider
    extends $NotifierProvider<SelectedFilter, NoticeFilter> {
  SelectedFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedFilterProvider',
        isAutoDispose: true,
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

String _$selectedFilterHash() => r'56777d7ca3c39f4ab5aa9d5eabd8f9c7c5a91ef0';

abstract class _$SelectedFilter extends $Notifier<NoticeFilter> {
  NoticeFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeFilter, NoticeFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFilter, NoticeFilter>,
              NoticeFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Optional category on top of All / Unread; null shows every category.

@ProviderFor(SelectedCategory)
final selectedCategoryProvider = SelectedCategoryProvider._();

/// Optional category on top of All / Unread; null shows every category.
final class SelectedCategoryProvider
    extends $NotifierProvider<SelectedCategory, NoticeCategory?> {
  /// Optional category on top of All / Unread; null shows every category.
  SelectedCategoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedCategoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedCategoryHash();

  @$internal
  @override
  SelectedCategory create() => SelectedCategory();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeCategory? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeCategory?>(value),
    );
  }
}

String _$selectedCategoryHash() => r'255a7313aa83b183340c2259ae4baa50610f7c87';

/// Optional category on top of All / Unread; null shows every category.

abstract class _$SelectedCategory extends $Notifier<NoticeCategory?> {
  NoticeCategory? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeCategory?, NoticeCategory?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeCategory?, NoticeCategory?>,
              NoticeCategory?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The one notice opened in place, if any.

@ProviderFor(ExpandedNotice)
final expandedNoticeProvider = ExpandedNoticeProvider._();

/// The one notice opened in place, if any.
final class ExpandedNoticeProvider
    extends $NotifierProvider<ExpandedNotice, String?> {
  /// The one notice opened in place, if any.
  ExpandedNoticeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expandedNoticeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expandedNoticeHash();

  @$internal
  @override
  ExpandedNotice create() => ExpandedNotice();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$expandedNoticeHash() => r'031ca5c10f3280546b88c44840296ef4525a814d';

/// The one notice opened in place, if any.

abstract class _$ExpandedNotice extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(unreadCount)
final unreadCountProvider = UnreadCountProvider._();

final class UnreadCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  UnreadCountProvider._()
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

String _$unreadCountHash() => r'fe64cc42468fd72e4401f03df45dcd3b1be78164';

/// Filtered on the device, so switching chips is instant (no 5 s reload).
/// In Unread, the opened notice stays until it is closed.

@ProviderFor(visibleNotices)
final visibleNoticesProvider = VisibleNoticesProvider._();

/// Filtered on the device, so switching chips is instant (no 5 s reload).
/// In Unread, the opened notice stays until it is closed.

final class VisibleNoticesProvider
    extends $FunctionalProvider<List<Notice>, List<Notice>, List<Notice>>
    with $Provider<List<Notice>> {
  /// Filtered on the device, so switching chips is instant (no 5 s reload).
  /// In Unread, the opened notice stays until it is closed.
  VisibleNoticesProvider._()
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

String _$visibleNoticesHash() => r'62f98d857b912f80cfe970ace8e538253e3fa86e';
