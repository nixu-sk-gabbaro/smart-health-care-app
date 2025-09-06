/* ===== lib/views/chat_view.dart ===== */
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/chat_controller.dart';

class ChatView extends StatelessWidget {
  const ChatView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ChatController c = Get.find();
    final TextEditingController inputCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Healthcare Assistant'),
        actions: [
          IconButton(
              icon: const Icon(Icons.calendar_month),
              onPressed: () => Get.toNamed('/appointments'))
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: c.messages.length,
                itemBuilder: (context, i) {
                  final m = c.messages[i];
                  return Align(
                    alignment: m.fromUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: m.fromUser ? Colors.blue[200] : Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(m.text),
                    ),
                  );
                },
              );
            }),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            color: Colors.grey[100],
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: inputCtrl,
                    decoration: const InputDecoration(
                        hintText: 'Describe symptoms (e.g. fever, cough)'),
                    onSubmitted: (v) {
                      if (v.trim().isEmpty) return;
                      c.addUserMessage(v.trim());
                      inputCtrl.clear();
                    },
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    final v = inputCtrl.text.trim();
                    if (v.isEmpty) return;
                    c.addUserMessage(v);
                    inputCtrl.clear();
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
