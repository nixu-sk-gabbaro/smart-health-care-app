/* ===== lib/data/knowledge_base.dart ===== */
// A small built-in dataset for demo/training. You can expand or replace with real dataset.
import '../models/disease.dart';

final List<String> symptomIds = [
  's_fever',
  's_cough',
  's_fatigue',
  's_headache',
  's_sore_throat',
  's_short_breath',
  's_loss_taste',
  's_nausea',
];

final List<Disease> diseases = [
  Disease(
    id: 'd_cold',
    name: 'Common Cold',
    prior: 0.3,
    symptomLikelihood: {
      's_fever': 0.2,
      's_cough': 0.7,
      's_fatigue': 0.4,
      's_headache': 0.3,
      's_sore_throat': 0.6,
      's_short_breath': 0.05,
      's_loss_taste': 0.01,
      's_nausea': 0.05,
    },
  ),
  Disease(
    id: 'd_flu',
    name: 'Influenza (Flu)',
    prior: 0.15,
    symptomLikelihood: {
      's_fever': 0.8,
      's_cough': 0.6,
      's_fatigue': 0.8,
      's_headache': 0.5,
      's_sore_throat': 0.3,
      's_short_breath': 0.1,
      's_loss_taste': 0.02,
      's_nausea': 0.2,
    },
  ),
  Disease(
    id: 'd_covid',
    name: 'COVID-19',
    prior: 0.05,
    symptomLikelihood: {
      's_fever': 0.6,
      's_cough': 0.7,
      's_fatigue': 0.7,
      's_headache': 0.4,
      's_sore_throat': 0.3,
      's_short_breath': 0.3,
      's_loss_taste': 0.5,
      's_nausea': 0.1,
    },
  ),
  Disease(
    id: 'd_migraine',
    name: 'Migraine',
    prior: 0.08,
    symptomLikelihood: {
      's_fever': 0.01,
      's_cough': 0.01,
      's_fatigue': 0.4,
      's_headache': 0.95,
      's_sore_throat': 0.01,
      's_short_breath': 0.01,
      's_loss_taste': 0.01,
      's_nausea': 0.6,
    },
  ),
];
