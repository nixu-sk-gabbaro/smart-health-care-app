import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:smart_healthcare/servces/storage_service.dart';

import 'controllers/chat_controller.dart';
import 'controllers/appointment_controller.dart';
import 'views/chat_view.dart';
import 'views/appointment_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  StorageService.init();

  // Initialize controllers
  Get.put(ChatController());
  Get.put(AppointmentController());

  runApp(const SmartHealthcareApp());
}

class SmartHealthcareApp extends StatelessWidget {
  const SmartHealthcareApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Smart Healthcare Assistant',
      debugShowCheckedModeBanner: false,
      initialRoute: '/chat',
      getPages: [
        GetPage(name: '/chat', page: () => const ChatView()),
        GetPage(name: '/appointments', page: () => const AppointmentView()),
      ],
    );
  }
}
