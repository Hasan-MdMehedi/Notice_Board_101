import 'dart:convert';
import 'dart:typed_data';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

import '../../../../core/debug/debug_flags.dart';
import 'mock_notice_server.dart';

/// A Dio adapter that answers requests from [MockNoticeServer] instead of the
/// network. The rest of the app uses Dio normally and does not know that the
/// API is fake, so swapping in a real backend later only means removing this.
class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter({
    required this.server,
    required this.debugFlags,
    required this.isOnline,
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(seconds: 1),
  });

  final MockNoticeServer server;
  final DebugFlags debugFlags;

  /// Checks the device connection, so turning on airplane mode shows the
  /// real error state even though the API is local.
  final Future<bool> Function() isOnline;

  /// GET requests are slow on purpose (5 s) so the skeleton is visible.
  final Duration loadDelay;

  /// POST requests are faster, like saving a small change.
  final Duration saveDelay;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isLoad = options.method == 'GET';
    await Future<void>.delayed(isLoad ? loadDelay : saveDelay);

    if (!await isOnline()) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection',
      );
    }

    final shouldFail = isLoad
        ? debugFlags.consumeFailNextLoad()
        : debugFlags.consumeFailNextSave();
    if (shouldFail) {
      return _jsonResponse(500, {'message': 'Simulated server error'});
    }

    final response = await server.handle(
      options.method,
      options.uri.path,
      options.uri.queryParameters,
    );
    return _jsonResponse(response.statusCode, response.body);
  }

  ResponseBody _jsonResponse(int statusCode, Map<String, dynamic> body) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Default online check used by the app.
Future<bool> deviceIsOnline() async {
  final results = await Connectivity().checkConnectivity();
  return results.any((result) => result != ConnectivityResult.none);
}
