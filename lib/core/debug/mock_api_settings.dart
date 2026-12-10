/// Knobs for the fake backend. There are no random errors: a failure only
/// happens when someone arms it from the debug menu, and it fires once.
class MockApiSettings {
  MockApiSettings({
    this.readLatency = const Duration(seconds: 5),
    this.writeLatency = const Duration(milliseconds: 800),
  });

  /// GET delay. The brief asks for 5 s so the skeletons are easy to see.
  final Duration readLatency;

  /// POST delay. Shorter, so optimistic updates and rollbacks feel real
  /// without making a demo slow.
  final Duration writeLatency;

  bool _failNextLoad = false;
  bool _failNextSave = false;

  bool get isNextLoadArmed => _failNextLoad;
  bool get isNextSaveArmed => _failNextSave;

  void failNextLoad() => _failNextLoad = true;
  void failNextSave() => _failNextSave = true;

  /// Returns true once after [failNextLoad], then resets.
  bool consumeLoadFailure() {
    final armed = _failNextLoad;
    _failNextLoad = false;
    return armed;
  }

  /// Returns true once after [failNextSave], then resets.
  bool consumeSaveFailure() {
    final armed = _failNextSave;
    _failNextSave = false;
    return armed;
  }
}
