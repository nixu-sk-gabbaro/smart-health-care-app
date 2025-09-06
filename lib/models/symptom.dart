/* ===== lib/models/symptom.dart ===== */
class Symptom {
  final String id;
  final String name;

  Symptom({required this.id, required this.name});

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
