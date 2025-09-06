/* ===== lib/services/diagnosis_service.dart ===== */
import 'dart:math';

import '../models/disease.dart';
import '../data/knowledge_base.dart';

class DiagnosisResult {
  final Disease disease;
  final double probability; // normalized posterior

  DiagnosisResult({required this.disease, required this.probability});
}

class DiagnosisService {
  // Bayesian classifier assuming conditional independence of symptoms.
  static List<DiagnosisResult> bayes(List<String> presentSymptoms) {
    final Map<String, double> unnormalized = {};

    for (final d in diseases) {
      double score = log(d.prior); // work in log-space to avoid underflow
      for (final s in symptomIds) {
        final p = d.symptomLikelihood[s] ?? 0.01;
        if (presentSymptoms.contains(s)) {
          score += log(max(p, 1e-6));
        } else {
          // use 1 - p for absence
          score += log(max(1 - p, 1e-6));
        }
      }
      unnormalized[d.id] = score;
    }

    // Convert log-scores to probabilities
    final maxLog = unnormalized.values.reduce((a, b) => a > b ? a : b);
    final exps = unnormalized.map((k, v) => MapEntry(k, exp(v - maxLog)));
    final sum = exps.values.fold<double>(0.0, (a, b) => a + b);

    final results = <DiagnosisResult>[];
    for (final d in diseases) {
      final p = (exps[d.id] ?? 0) / sum;
      results.add(DiagnosisResult(disease: d, probability: p));
    }
    results.sort((a, b) => b.probability.compareTo(a.probability));
    return results;
  }

  // Simple k-NN on binary symptom vectors
  static List<DiagnosisResult> kNN(List<String> presentSymptoms, {int k = 3}) {
    final target =
        symptomIds.map((s) => presentSymptoms.contains(s) ? 1 : 0).toList();

    // Create small synthetic training data from diseases by sampling symptom vectors from likelihoods
    final List<MapEntry<Disease, List<int>>> train = [];
    final rnd = Random(42);
    for (final d in diseases) {
      for (int i = 0; i < 7; i++) {
        final vec = symptomIds
            .map((s) =>
                rnd.nextDouble() < (d.symptomLikelihood[s] ?? 0.01) ? 1 : 0)
            .toList();
        train.add(MapEntry(d, vec));
      }
    }

    List<MapEntry<Disease, double>> distances = [];
    for (final t in train) {
      double dist = 0;
      for (int i = 0; i < target.length; i++) {
        dist += (target[i] - t.value[i]).abs();
      }
      distances.add(MapEntry(t.key, dist));
    }
    distances.sort((a, b) => a.value.compareTo(b.value));
    final topk = distances.take(k).toList();

    final Map<String, int> counts = {};
    for (final t in topk) {
      counts[t.key.id] = (counts[t.key.id] ?? 0) + 1;
    }

    final results = <DiagnosisResult>[];
    for (final d in diseases) {
      final cnt = counts[d.id] ?? 0;
      results.add(DiagnosisResult(disease: d, probability: cnt / k));
    }
    results.sort((a, b) => b.probability.compareTo(a.probability));
    return results;
  }
}
