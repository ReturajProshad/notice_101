import 'package:shared_preferences/shared_preferences.dart';

/// Keeps the ids of notices the user has read, so read state survives an
/// app restart even though the mock server forgets it.
class NoticeLocalDataSource {
  NoticeLocalDataSource(this._prefs);

  static const String _readIdsKey = 'notices.read_ids';

  final SharedPreferencesAsync _prefs;

  Set<String>? _cache;

  /// Writes run one after another, so two quick taps can't overwrite
  /// each other's ids.
  Future<void> _writeQueue = Future<void>.value();

  Future<Set<String>> readIds() async {
    final cache = _cache ??=
        (await _prefs.getStringList(_readIdsKey) ?? const <String>[]).toSet();
    return {...cache};
  }

  Future<void> addReadIds(Iterable<String> ids) {
    final toAdd = ids.toList();
    final write = _writeQueue.then((_) async {
      final current = await readIds();
      final before = current.length;
      current.addAll(toAdd);
      if (current.length == before) return;
      await _prefs.setStringList(_readIdsKey, current.toList()..sort());
      _cache = current;
    });
    // A failed write must not block the ones queued after it.
    _writeQueue = write.catchError((Object _) {});
    return write;
  }
}
