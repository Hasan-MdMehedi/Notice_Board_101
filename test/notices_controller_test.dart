import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/notice.dart';
import 'package:notice_101/features/notices/domain/notice_exception.dart';
import 'package:notice_101/features/notices/domain/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';

/// Hand-written fake: no mocking package needed.
class FakeNoticeRepository implements NoticeRepository {
  FakeNoticeRepository(this.notices);

  List<Notice> notices;
  bool failSaves = false;
  int markAsReadCalls = 0;

  /// When set, saves wait for this before finishing (to test double taps).
  Completer<void>? saveGate;

  @override
  Future<List<Notice>> getNotices() async => notices;

  @override
  Future<void> markAsRead(String id) async {
    markAsReadCalls++;
    await saveGate?.future;
    if (failSaves) throw const NoticeException(NoticeErrorType.server);
  }

  @override
  Future<void> markAsUnread(String id) async {
    if (failSaves) throw const NoticeException(NoticeErrorType.server);
  }

  @override
  Future<void> markAllAsRead(List<String> ids) async {
    if (failSaves) throw const NoticeException(NoticeErrorType.server);
  }
}

Notice _notice(String id, {bool isRead = false}) {
  return Notice(
    id: id,
    category: NoticeCategory.general,
    titleEn: 'Title $id',
    titleBn: 'শিরোনাম $id',
    bodyEn: 'Body',
    bodyBn: 'বিস্তারিত',
    publishedAt: DateTime(2026, 1, 1),
    isRead: isRead,
  );
}

void main() {
  late FakeNoticeRepository repository;
  late ProviderContainer container;

  setUp(() async {
    repository = FakeNoticeRepository([
      _notice('a'),
      _notice('b'),
      _notice('c', isRead: true),
    ]);
    container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);
    await container.read(noticesControllerProvider.future);
  });

  NoticesController controller() =>
      container.read(noticesControllerProvider.notifier);

  bool isRead(String id) => container
      .read(noticesControllerProvider)
      .requireValue
      .firstWhere((n) => n.id == id)
      .isRead;

  test('unread count is calculated from the list', () {
    expect(container.read(unreadCountProvider), 2);
  });

  test('mark as read updates the list straight away (optimistic)', () async {
    repository.saveGate = Completer<void>();

    final saving = controller().markAsRead('a');

    // The save has not finished yet, but the UI is already updated.
    expect(isRead('a'), isTrue);
    expect(container.read(unreadCountProvider), 1);

    repository.saveGate!.complete();
    expect(await saving, isTrue);
  });

  test('failed save rolls the notice back to unread', () async {
    repository.failSaves = true;

    final saved = await controller().markAsRead('a');

    expect(saved, isFalse);
    expect(isRead('a'), isFalse);
    expect(container.read(unreadCountProvider), 2);
  });

  test('double tap only sends one save request', () async {
    repository.saveGate = Completer<void>();

    final first = controller().markAsRead('a');
    final second = controller().markAsRead('a');
    repository.saveGate!.complete();
    await Future.wait([first, second]);

    expect(repository.markAsReadCalls, 1);
  });

  test('mark all read rolls back only the notices it changed', () async {
    repository.failSaves = true;

    final saved = await controller().markAllAsRead();

    expect(saved, isFalse);
    expect(isRead('a'), isFalse);
    expect(isRead('b'), isFalse);
    expect(isRead('c'), isTrue); // was already read before
  });

  test('mark all read marks every notice', () async {
    final saved = await controller().markAllAsRead();

    expect(saved, isTrue);
    expect(container.read(unreadCountProvider), 0);
  });
}
