import 'dart:convert';

import '../../../../core/debug/debug_flags.dart';

/// A tiny pretend backend that lives in memory.
///
/// It reads the starter data from `assets/mock/notices.json` once and then
/// keeps the read flags in memory, so after a successful POST the next GET
/// returns the new state (like a real server would).
class MockNoticeServer {
  MockNoticeServer({required this.loadSeedJson, required this.debugFlags});

  /// Loads the JSON file. Injected so tests can pass a string directly.
  final Future<String> Function() loadSeedJson;
  final DebugFlags debugFlags;

  List<Map<String, dynamic>>? _notices;

  Future<MockResponse> handle(
    String method,
    String path,
    Map<String, String> query,
  ) async {
    final notices = await _loadNotices();

    // GET /notices  and  GET /notices?filter=unread
    if (method == 'GET' && path == '/notices') {
      final unreadOnly = query['filter'] == 'unread';
      final filtered = notices
          .where((notice) => !unreadOnly || notice['is_read'] == false)
          .toList();

      return MockResponse(200, {
        'server_time': DateTime.now().toUtc().toIso8601String(),
        'notices': debugFlags.emptyResponse ? <Object>[] : filtered,
        // EMPTY STATE TEST: comment out the line above and uncomment the
        // line below (or just use the "Empty response" debug switch).
        // 'notices': <Object>[],
      });
    }

    // POST /notices/read-all
    if (method == 'POST' && path == '/notices/read-all') {
      var updated = 0;
      for (final notice in notices) {
        if (notice['is_read'] == false) {
          notice['is_read'] = true;
          updated++;
        }
      }
      return MockResponse(200, {'updated': updated});
    }

    // POST /notices/{id}/read  and  POST /notices/{id}/unread
    final match = RegExp(r'^/notices/([^/]+)/(read|unread)$').firstMatch(path);
    if (method == 'POST' && match != null) {
      final id = match.group(1)!;
      final isRead = match.group(2) == 'read';
      final notice = notices.where((n) => n['id'] == id).firstOrNull;
      if (notice == null) {
        return const MockResponse(404, {'message': 'Notice not found'});
      }
      notice['is_read'] = isRead;
      return MockResponse(200, {'id': id, 'is_read': isRead});
    }

    return const MockResponse(404, {'message': 'Not found'});
  }

  Future<List<Map<String, dynamic>>> _loadNotices() async {
    if (_notices != null) return _notices!;

    final decoded = jsonDecode(await loadSeedJson()) as Map<String, dynamic>;
    final rawList = (decoded['notices'] as List<dynamic>)
        .cast<Map<String, dynamic>>();

    _notices = [
      for (final raw in rawList)
        {
          ...raw,
          'published_at': _toDateTime(
            raw['published_at'] as String,
            daysAgo: raw['days_ago'] as int? ?? 0,
          ).toUtc().toIso8601String(),
        }..remove('days_ago'),
    ];
    return _notices!;
  }

  /// The starter data only has a time like "09:45:00". We combine it with
  /// `days_ago` so the list shows realistic times ("2 h ago", "Yesterday").
  DateTime _toDateTime(String time, {required int daysAgo}) {
    final parts = time.split(':').map(int.parse).toList();
    final now = DateTime.now();
    var date = DateTime(
      now.year,
      now.month,
      now.day - daysAgo,
      parts[0],
      parts[1],
      parts.length > 2 ? parts[2] : 0,
    );
    // A notice can't be published in the future. If today's time
    // hasn't come yet, treat it as yesterday's notice.
    if (date.isAfter(now)) date = date.subtract(const Duration(days: 1));
    return date;
  }
}

class MockResponse {
  const MockResponse(this.statusCode, this.body);

  final int statusCode;
  final Map<String, dynamic> body;
}
