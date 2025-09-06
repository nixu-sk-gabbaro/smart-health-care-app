/* ===== lib/services/storage_service.dart ===== */
import 'package:get_storage/get_storage.dart';

class StorageService {
  static late GetStorage _box;
  static const _appointmentsKey = 'appointments';
  static const _knowledgeKey = 'knowledge';

  static void init() {
    _box = GetStorage();
  }

  static List<Map<String, dynamic>> loadAppointments() {
    final raw = _box.read(_appointmentsKey);
    if (raw == null) return [];
    return List<Map<String, dynamic>>.from(raw as List);
  }

  static void saveAppointments(List<Map<String, dynamic>> apps) {
    _box.write(_appointmentsKey, apps);
  }

  static Map<String, dynamic>? loadKnowledge() {
    return _box.read(_knowledgeKey);
  }

  static void saveKnowledge(Map<String, dynamic> k) {
    _box.write(_knowledgeKey, k);
  }
}
