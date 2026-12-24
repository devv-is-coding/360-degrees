// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The news of the customer signed in with [session], newest first, page by page.

@ProviderFor(NotificationsController)
final notificationsControllerProvider = NotificationsControllerFamily._();

/// The news of the customer signed in with [session], newest first, page by page.
final class NotificationsControllerProvider
    extends
        $AsyncNotifierProvider<
          NotificationsController,
          PagedFeed<AppNotification>
        > {
  /// The news of the customer signed in with [session], newest first, page by page.
  NotificationsControllerProvider._({
    required NotificationsControllerFamily super.from,
    required SignedIn super.argument,
  }) : super(
         retry: null,
         name: r'notificationsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$notificationsControllerHash();

  @override
  String toString() {
    return r'notificationsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  NotificationsController create() => NotificationsController();

  @override
  bool operator ==(Object other) {
    return other is NotificationsControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$notificationsControllerHash() =>
    r'ee981490b530691f16a7f7d20440069cadf380e0';

/// The news of the customer signed in with [session], newest first, page by page.

final class NotificationsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          NotificationsController,
          AsyncValue<PagedFeed<AppNotification>>,
          PagedFeed<AppNotification>,
          FutureOr<PagedFeed<AppNotification>>,
          SignedIn
        > {
  NotificationsControllerFamily._()
    : super(
        retry: null,
        name: r'notificationsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The news of the customer signed in with [session], newest first, page by page.

  NotificationsControllerProvider call(SignedIn session) =>
      NotificationsControllerProvider._(argument: session, from: this);

  @override
  String toString() => r'notificationsControllerProvider';
}

/// The news of the customer signed in with [session], newest first, page by page.

abstract class _$NotificationsController
    extends $AsyncNotifier<PagedFeed<AppNotification>> {
  late final _$args = ref.$arg as SignedIn;
  SignedIn get session => _$args;

  FutureOr<PagedFeed<AppNotification>> build(SignedIn session);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PagedFeed<AppNotification>>,
              PagedFeed<AppNotification>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedFeed<AppNotification>>,
                PagedFeed<AppNotification>
              >,
              AsyncValue<PagedFeed<AppNotification>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
