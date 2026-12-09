/// Why a notice request failed. The UI turns this into a friendly,
/// translated message, so no raw error text ever reaches the user.
enum NoticeErrorType { offline, server }

class NoticeException implements Exception {
  const NoticeException(this.type);

  final NoticeErrorType type;

  @override
  String toString() => 'NoticeException(${type.name})';
}
