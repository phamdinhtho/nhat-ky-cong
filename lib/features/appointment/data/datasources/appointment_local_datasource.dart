import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/appointment_model.dart';

abstract interface class AppointmentLocalDataSource {
  Future<List<AppointmentModel>> getAll();
  Future<void> save(AppointmentModel model);
  Future<void> update(AppointmentModel model);
  Future<void> delete(String id);
}

class AppointmentLocalDataSourceImpl implements AppointmentLocalDataSource {
  const AppointmentLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;
  static const _key = 'appointments';

  @override
  Future<List<AppointmentModel>> getAll() async {
    final jsonStr = _prefs.getString(_key);
    if (jsonStr == null) return [];
    final list = jsonDecode(jsonStr) as List;
    return list
        .map((e) => AppointmentModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> save(AppointmentModel model) async {
    final existing = await getAll();
    existing.add(model);
    await _persist(existing);
  }

  @override
  Future<void> update(AppointmentModel model) async {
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

  Future<void> _persist(List<AppointmentModel> list) async {
    await _prefs.setString(_key, jsonEncode(list.map((e) => e.toJson()).toList()));
  }
}
