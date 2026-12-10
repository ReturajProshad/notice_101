// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noticesMockApi)
final noticesMockApiProvider = NoticesMockApiProvider._();

final class NoticesMockApiProvider
    extends $FunctionalProvider<NoticesMockApi, NoticesMockApi, NoticesMockApi>
    with $Provider<NoticesMockApi> {
  NoticesMockApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesMockApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesMockApiHash();

  @$internal
  @override
  $ProviderElement<NoticesMockApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticesMockApi create(Ref ref) {
    return noticesMockApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesMockApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesMockApi>(value),
    );
  }
}

String _$noticesMockApiHash() => r'1c2353d96c4ec22f858a67711c746041160570ba';

@ProviderFor(noticesDio)
final noticesDioProvider = NoticesDioProvider._();

final class NoticesDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  NoticesDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesDioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return noticesDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$noticesDioHash() => r'96825106dd76ba335412da93a75349af09a88e29';

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'2d285fc39dd48b9d3d224e8685cfb5a904f4f822';

@ProviderFor(getNotices)
final getNoticesProvider = GetNoticesProvider._();

final class GetNoticesProvider
    extends $FunctionalProvider<GetNotices, GetNotices, GetNotices>
    with $Provider<GetNotices> {
  GetNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getNoticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getNoticesHash();

  @$internal
  @override
  $ProviderElement<GetNotices> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetNotices create(Ref ref) {
    return getNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetNotices value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetNotices>(value),
    );
  }
}

String _$getNoticesHash() => r'de2b97d671274c54a8873ca2916db429e70ad5ac';

@ProviderFor(markNoticeAsRead)
final markNoticeAsReadProvider = MarkNoticeAsReadProvider._();

final class MarkNoticeAsReadProvider
    extends
        $FunctionalProvider<
          MarkNoticeAsRead,
          MarkNoticeAsRead,
          MarkNoticeAsRead
        >
    with $Provider<MarkNoticeAsRead> {
  MarkNoticeAsReadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markNoticeAsReadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markNoticeAsReadHash();

  @$internal
  @override
  $ProviderElement<MarkNoticeAsRead> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MarkNoticeAsRead create(Ref ref) {
    return markNoticeAsRead(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkNoticeAsRead value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkNoticeAsRead>(value),
    );
  }
}

String _$markNoticeAsReadHash() => r'0ac4c0014ae3f0f4660d6bea2e33579ac86685db';

@ProviderFor(markNoticeAsUnread)
final markNoticeAsUnreadProvider = MarkNoticeAsUnreadProvider._();

final class MarkNoticeAsUnreadProvider
    extends
        $FunctionalProvider<
          MarkNoticeAsUnread,
          MarkNoticeAsUnread,
          MarkNoticeAsUnread
        >
    with $Provider<MarkNoticeAsUnread> {
  MarkNoticeAsUnreadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markNoticeAsUnreadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markNoticeAsUnreadHash();

  @$internal
  @override
  $ProviderElement<MarkNoticeAsUnread> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkNoticeAsUnread create(Ref ref) {
    return markNoticeAsUnread(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkNoticeAsUnread value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkNoticeAsUnread>(value),
    );
  }
}

String _$markNoticeAsUnreadHash() =>
    r'931a78d5d8a5562f4ba59a27aa9321b858699213';

@ProviderFor(markAllNoticesAsRead)
final markAllNoticesAsReadProvider = MarkAllNoticesAsReadProvider._();

final class MarkAllNoticesAsReadProvider
    extends
        $FunctionalProvider<
          MarkAllNoticesAsRead,
          MarkAllNoticesAsRead,
          MarkAllNoticesAsRead
        >
    with $Provider<MarkAllNoticesAsRead> {
  MarkAllNoticesAsReadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markAllNoticesAsReadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markAllNoticesAsReadHash();

  @$internal
  @override
  $ProviderElement<MarkAllNoticesAsRead> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkAllNoticesAsRead create(Ref ref) {
    return markAllNoticesAsRead(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkAllNoticesAsRead value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkAllNoticesAsRead>(value),
    );
  }
}

String _$markAllNoticesAsReadHash() =>
    r'41fa67f6c77dc12c884a775a741c88192c47904a';
