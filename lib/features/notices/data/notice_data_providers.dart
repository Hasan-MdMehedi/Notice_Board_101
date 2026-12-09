import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/debug/debug_flags.dart';
import '../../../core/storage/shared_preferences_provider.dart';
import '../domain/notice_repository.dart';
import 'datasources/notice_remote_data_source.dart';
import 'datasources/read_state_local_data_source.dart';
import 'mock/mock_notice_adapter.dart';
import 'mock/mock_notice_server.dart';
import 'repositories/notice_repository_impl.dart';

part 'notice_data_providers.g.dart';

// Wiring for the data layer. Only main.dart imports this file.

@Riverpod(keepAlive: true)
MockNoticeServer mockNoticeServer(Ref ref) {
  return MockNoticeServer(
    loadSeedJson: () => rootBundle.loadString('assets/mock/notices.json'),
    debugFlags: ref.watch(debugFlagsProvider),
  );
}

@Riverpod(keepAlive: true)
Dio noticeDio(Ref ref) {
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'));
  dio.httpClientAdapter = MockNoticeAdapter(
    server: ref.watch(mockNoticeServerProvider),
    debugFlags: ref.watch(debugFlagsProvider),
    isOnline: deviceIsOnline,
  );
  return dio;
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepositoryImpl(Ref ref) {
  return NoticeRepositoryImpl(
    remote: NoticeRemoteDataSource(ref.watch(noticeDioProvider)),
    local: ReadStateLocalDataSource(ref.watch(sharedPreferencesProvider)),
  );
}
