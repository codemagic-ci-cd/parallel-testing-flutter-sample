/// Helpers that make the sample suites behave like a slow, real-world suite.
library;

import 'dart:io';

/// Iterations of the busy loop per unit of work. One unit is roughly eight
/// seconds of CPU time on a Codemagic linux_x2 machine.
const iterationsPerUnit = 2000000000;

/// Stands in for the CPU time a real test spends rendering, parsing or
/// computing. It is CPU work, not a sleep, so test files that run at the same
/// time compete for cores the way real tests do.
///
/// `HANG_SHARD` exists only to exercise failure handling: when it equals
/// `SHARD_INDEX`, the work never finishes, so the coordinator's timeout and
/// cancel path can be tested.
Future<void> simulateWork(int units) async {
  final env = Platform.environment;
  final hangShard = env['HANG_SHARD'];
  if (hangShard != null && hangShard == (env['SHARD_INDEX'] ?? '0')) {
    await Future<void>.delayed(const Duration(hours: 2));
  }
  var x = 1;
  for (var i = 0; i < units * iterationsPerUnit; i++) {
    x = (x * 1103515245 + 12345) & 0x7fffffff;
  }
  if (x < 0) throw StateError('unreachable');
}

/// True when the run should include one deliberately failing test.
bool get failOneTest => Platform.environment['FAIL_ONE_TEST'] == 'true';
