import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/debug/debug_flags.dart';
import 'package:notice_101/features/notices/data/mock/mock_notice_server.dart';

void main() {
  late MockNoticeServer server;
  late DebugFlags flags;

  setUp(() {
    flags = DebugFlags();
    final seed = jsonEncode({
      'notices': [
        _rawNotice('n_1', isRead: false),
        _rawNotice('n_2', isRead: true),
        _rawNotice('n_3', isRead: false),
      ],
    });
    server = MockNoticeServer(
      loadSeedJson: () async => seed,
      debugFlags: flags,
    );
  });

  Future<List<dynamic>> getNotices({bool unreadOnly = false}) async {
    final response = await server.handle(
      'GET',
      '/notices',
      unreadOnly ? {'filter': 'unread'} : {},
    );
    expect(response.statusCode, 200);
    expect(response.body['server_time'], isA<String>());
    return response.body['notices'] as List<dynamic>;
  }

  test('GET /notices returns all notices', () async {
    expect(await getNotices(), hasLength(3));
  });

  test('GET /notices?filter=unread returns only unread ones', () async {
    expect(await getNotices(unreadOnly: true), hasLength(2));
  });

  test('POST /notices/{id}/read is remembered by the next GET', () async {
    final response = await server.handle('POST', '/notices/n_1/read', {});

    expect(response.body, {'id': 'n_1', 'is_read': true});
    expect(await getNotices(unreadOnly: true), hasLength(1));
  });

  test('POST /notices/read-all returns how many were updated', () async {
    final response = await server.handle('POST', '/notices/read-all', {});

    expect(response.body, {'updated': 2});
    expect(await getNotices(unreadOnly: true), isEmpty);
  });

  test('unknown notice id returns 404', () async {
    final response = await server.handle('POST', '/notices/nope/read', {});
    expect(response.statusCode, 404);
  });

  test('empty response switch returns no notices', () async {
    flags.emptyResponse = true;
    expect(await getNotices(), isEmpty);
  });
}

Map<String, dynamic> _rawNotice(String id, {required bool isRead}) {
  return {
    'id': id,
    'category': 'general',
    'title_en': 'Title',
    'title_bn': 'শিরোনাম',
    'body_en': 'Body',
    'body_bn': 'বিস্তারিত',
    'published_at': '08:00:00',
    'days_ago': 1,
    'is_read': isRead,
  };
}
