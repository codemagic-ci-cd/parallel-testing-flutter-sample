/// Helpers that make the sample suites behave like a slow, real-world suite.
library;

import 'dart:io';

/// Stands in for the time a real test spends on I/O, rendering or setup.
///
/// The sample uses it so that each test file takes a known amount of time and
/// the effect of sharding is visible in build logs.
///
/// Two environment variables exist only to exercise failure handling:
/// * `HANG_SHARD`: when it equals `SHARD_INDEX`, the work never finishes, so
///   the coordinator's timeout and cancel path can be tested.
Future<void> simulateWork(int seconds) async {
  final env = Platform.environment;
  final hangShard = env['HANG_SHARD'];
  if (hangShard != null && hangShard == (env['SHARD_INDEX'] ?? '0')) {
    await Future<void>.delayed(const Duration(hours: 2));
  }
  await Future<void>.delayed(Duration(seconds: seconds));
}

/// True when the run should include one deliberately failing test.
bool get failOneTest => Platform.environment['FAIL_ONE_TEST'] == 'true';
