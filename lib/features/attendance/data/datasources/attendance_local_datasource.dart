import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/attendance_model.dart';

abstract interface class AttendanceLocalDataSource {
  Future<List<AttendanceModel>> getAll();
  Future<void> save(AttendanceModel model);
  Future<void> update(AttendanceModel model);
  Future<void> delete(String id);
}

class AttendanceLocalDataSourceImpl implements AttendanceLocalDataSource {
  const AttendanceLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;
  static const _key = 'attendance_records';

  @override
  Future<List<AttendanceModel>> getAll() async {
    final jsonStr = _prefs.getString(_key);
    if (jsonStr == null) return [];
    final list = jsonDecode(jsonStr) as List;
    return list
        .map((e) => AttendanceModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> save(AttendanceModel model) async {
    final existing = await getAll();
    existing.add(model);
    await _persist(existing);
  }

  @override
  Future<void> update(AttendanceModel model) async {
    final existing = await getAll();
    final idx = existing.indexWhere((e) => e.id == model.id);
    if (idx == -1) {
      existing.add(model);
    } else {
      existing[idx] = model;
    }
    await _persist(existing);
  }

  @override
  Future<void> delete(String id) async {
    final existing = await getAll();
    existing.removeWhere((e) => e.id == id);
    await _persist(existing);
  }

  Future<void> _persist(List<AttendanceModel> list) async {
    await _prefs.setString(
      _key,
      jsonEncode(list.map((e) => e.toJson()).toList()),
    );
  }
}
