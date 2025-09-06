/* ===== lib/models/disease.dart ===== */
class Disease {
  final String id;
  final String name;
  final Map<String, double> symptomLikelihood; // P(symptom|disease)
  final double prior; // P(disease)

  Disease(
      {required this.id,
      required this.name,
      required this.symptomLikelihood,
      required this.prior});

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'symptomLikelihood': symptomLikelihood,
        'prior': prior
      };
}
