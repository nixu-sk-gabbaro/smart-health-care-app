/* ===== lib/controllers/chat_controller.dart ===== */
import 'package:get/get.dart';
import 'package:smart_healthcare/servces/diagnosis_service.dart';
import 'package:smart_healthcare/servces/storage_service.dart';

import '../data/knowledge_base.dart';

class ChatMessage {
  final String text;
  final bool fromUser;
  ChatMessage({required this.text, required this.fromUser});
}

class ChatController extends GetxController {
  final messages = <ChatMessage>[].obs;
  final selectedSymptoms = <String>[].obs;

  void addUserMessage(String text) {
    messages.add(ChatMessage(text: text, fromUser: true));
    // For simplicity, allow user to type symptom keywords separated by commas.
    _processUserInput(text);
  }

  void _processUserInput(String text) {
    // Basic NLP-like parsing: match symptom keywords by name or id.
    final cleaned = text.toLowerCase();
    final found = <String>{};
    for (final s in symptomIds) {
      final token = s.replaceFirst('s_', '').replaceAll('_', ' ');
      if (cleaned.contains(token)) found.add(s);
    }
    // also match by symptom short name
    if (cleaned.contains('fever')) found.add('s_fever');
    if (cleaned.contains('cough')) found.add('s_cough');
    if (cleaned.contains('fatigue') || cleaned.contains('tired'))
      found.add('s_fatigue');
    if (cleaned.contains('headache')) found.add('s_headache');
    if (cleaned.contains('sore throat') || cleaned.contains('throat'))
      found.add('s_sore_throat');
    if (cleaned.contains('short') && cleaned.contains('breath'))
      found.add('s_short_breath');
    if (cleaned.contains('loss') && cleaned.contains('taste'))
      found.add('s_loss_taste');
    if (cleaned.contains('nausea')) found.add('s_nausea');

    if (found.isNotEmpty) {
      selectedSymptoms.assignAll(found.toList());
      _replyWithDiagnosis();
    } else {
      messages.add(ChatMessage(
          text:
              "I couldn't detect symptoms. Please mention symptoms like 'fever, cough'",
          fromUser: false));
    }
  }

  void _replyWithDiagnosis() {
    final bayesRes = DiagnosisService.bayes(selectedSymptoms.toList());
    final knnRes = DiagnosisService.kNN(selectedSymptoms.toList());

    final topBayes = bayesRes.first;
    final topKnn = knnRes.first;

    String reply =
        'Based on symptoms I found: ' + selectedSymptoms.join(', ') + '.\n';
    reply +=
        'Top (Bayesian) diagnosis: ${topBayes.disease.name} (${(topBayes.probability * 100).toStringAsFixed(1)}%).\n';
    reply +=
        'Top (k-NN) diagnosis: ${topKnn.disease.name} (${(topKnn.probability * 100).toStringAsFixed(1)}%).\n\n';

    // recommend actions based on rules
    final actions = <String>[];
    if (topBayes.disease.id == 'd_covid' ||
        selectedSymptoms.contains('s_short_breath')) {
      actions.add('Seek medical attention / get tested');
    } else if (topBayes.disease.id == 'd_flu') {
      actions.add(
          'Rest, stay hydrated, consider seeing a doctor if symptoms worsen');
    } else if (topBayes.disease.id == 'd_cold') {
      actions.add('Rest and home remedies');
    } else if (topBayes.disease.id == 'd_migraine') {
      actions.add('Take appropriate analgesics, rest in dark room');
    }
    reply += 'Recommended actions: ' +
        (actions.isNotEmpty
            ? actions.join('; ')
            : 'Monitor symptoms and consult a doctor if they worsen') +
        '.';

    messages.add(ChatMessage(text: reply, fromUser: false));
  }

  // Allow user to schedule appointment with simple planner
  void scheduleAppointment(String doctor, DateTime date) {
    final apps = StorageService.loadAppointments();
    apps.add({'doctor': doctor, 'date': date.toIso8601String()});
    StorageService.saveAppointments(apps);
    messages.add(ChatMessage(
        text: 'Appointment scheduled with $doctor on ${date.toLocal()}',
        fromUser: false));
  }
}
