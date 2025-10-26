import 'package:application/data/messages.dart';
import 'package:application/entities/message.dart';
import 'package:application/widgets/media_message.dart';
import 'package:application/widgets/text_message.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatWithAiPage extends StatelessWidget {
  const ChatWithAiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chat with AI Bot"),
        actions: [Icon(Icons.more_horiz_outlined)],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    return Align(
                      alignment: message.sender == MessageSender.bot
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      child: message.type == MessageType.text
                          ? TextMessage(message: message)
                          : MediaMessage(message: message),
                    );
                  },
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 20),
                  itemCount: messages.length,
                ),
              ),
              TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xff232729),
                  hintText: "What's on your mind? ...",
                  prefixIcon: Icon(CupertinoIcons.link),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(14),
                  ),

                  suffixIcon: IconButton(
                    icon: Icon(CupertinoIcons.mic),
                    onPressed: () {},
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
