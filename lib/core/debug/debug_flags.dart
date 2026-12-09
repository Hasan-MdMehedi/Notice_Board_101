import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_flags.g.dart';

/// Small debug switches for the mock API (only shown in debug builds).
///
/// The mock API never fails at random. Instead you flip a switch and the
/// *next* load or save fails once, so the error state and the rollback can be
/// shown on demand.
class DebugFlags {
  bool failNextLoad = false;
  bool failNextSave = false;

  /// Makes GET /notices answer with an empty list (to see the empty state).
  bool emptyResponse = false;

  /// Returns true once, then resets the switch.
  bool consumeFailNextLoad() {
    final shouldFail = failNextLoad;
    failNextLoad = false;
    return shouldFail;
  }

  /// Returns true once, then resets the switch.
  bool consumeFailNextSave() {
    final shouldFail = failNextSave;
    failNextSave = false;
    return shouldFail;
  }
}

@Riverpod(keepAlive: true)
DebugFlags debugFlags(Ref ref) => DebugFlags();
