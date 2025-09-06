/* ===== lib/views/appointment_view.dart ===== */
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/appointment_controller.dart';
import '../controllers/chat_controller.dart';

class AppointmentView extends StatelessWidget {
  const AppointmentView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final AppointmentController c = Get.find();
    final ChatController chat = Get.find();

    final TextEditingController docCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Appointments')),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (c.appointments.isEmpty)
                return const Center(child: Text('No appointments yet'));
              return ListView.builder(
                itemCount: c.appointments.length,
                itemBuilder: (context, i) {
                  final a = c.appointments[i];
                  final date = DateTime.parse(a['date']);
                  return ListTile(
                    title: Text(a['doctor']),
                    subtitle:
                        Text(DateFormat.yMd().add_jm().format(date.toLocal())),
                    trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => c.removeAppointment(i)),
                  );
                },
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                    child: TextField(
                        controller: docCtrl,
                        decoration:
                            const InputDecoration(hintText: 'Doctor name'))),
                ElevatedButton(
                  child: const Text('Pick Date'),
                  onPressed: () async {
                    final selected = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now().add(const Duration(days: 1)),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (selected == null) return;
                    final time = await showTimePicker(
                        context: context, initialTime: TimeOfDay.now());
                    if (time == null) return;
                    final dt = DateTime(selected.year, selected.month,
                        selected.day, time.hour, time.minute);
                    c.addAppointment(
                        docCtrl.text.isEmpty ? 'Doctor' : docCtrl.text, dt);
                    // also notify chat
                    chat.messages.add(ChatMessage(
                        text:
                            'Scheduled appointment with ${docCtrl.text.isEmpty ? 'Doctor' : docCtrl.text} on ${DateFormat.yMd().add_jm().format(dt)}',
                        fromUser: false));
                    docCtrl.clear();
                  },
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
