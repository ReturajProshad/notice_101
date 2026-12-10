import 'package:shared_preferences/shared_preferences.dart';

/// Keeps the read / unread choices made on this device, so they survive an
/// app restart even though the mock server forgets them.
class NoticeLocalDataSource {
  NoticeLocalDataSource(this._prefs);

  static const String _readIdsKey = 'notices.read_ids';
  static const String _unreadIdsKey = 'notices.unread_ids';

  final SharedPreferencesAsync _prefs;

  Map<String, bool>? _cache;

  /// Writes run one after another, so two quick taps can't overwrite
  /// each other's ids.
  Future<void> _writeQueue = Future<void>.value();

  /// Read state chosen on the device, by notice id (true = read).
  Future<Map<String, bool>> readStates() async {
    final cache = _cache ??= {
      for (final id in await _list(_unreadIdsKey)) id: false,
      for (final id in await _list(_readIdsKey)) id: true,
    };
    return {...cache};
  }

  Future<void> saveReadState(Iterable<String> ids, {required bool read}) {
    final changed = ids.toList();
    final write = _writeQueue.then((_) async {
      final states = await readStates();
      for (final id in changed) {
        states[id] = read;
      }
      await _prefs.setStringList(_readIdsKey, _idsWhere(states, read: true));
      await _prefs.setStringList(_unreadIdsKey, _idsWhere(states, read: false));
      _cache = states;
    });
    // A failed write must not block the ones queued after it.
    _writeQueue = write.catchError((Object _) {});
    return write;
  }

  Future<List<String>> _list(String key) async =>
      await _prefs.getStringList(key) ?? const <String>[];

  static List<String> _idsWhere(
    Map<String, bool> states, {
    required bool read,
  }) => [
    for (final MapEntry(:key, :value) in states.entries)
      if (value == read) key,
  ]..sort();
}
