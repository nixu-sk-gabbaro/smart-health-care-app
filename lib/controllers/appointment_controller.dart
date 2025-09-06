/* ===== lib/controllers/appointment_controller.dart ===== */
import 'package:get/get.dart';
import 'package:smart_healthcare/servces/storage_service.dart';

class AppointmentController extends GetxController {
  final appointments = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  void load() {
    appointments.assignAll(StorageService.loadAppointments());
  }

  void addAppointment(String doctor, DateTime date) {
    final app = {'doctor': doctor, 'date': date.toIso8601String()};
    appointments.add(app);
    StorageService.saveAppointments(appointments);
  }

  void removeAppointment(int index) {
    appointments.removeAt(index);
    StorageService.saveAppointments(appointments);
  }
}
