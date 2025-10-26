import 'package:application/entities/message.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MediaMessage extends StatelessWidget {
  const MediaMessage({super.key, required this.message});
  final Message message;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: size.width * 0.75),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: message.backgroundColor,
              borderRadius: message.borderRadius,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      message.mediaUrl!,
                      height: 300,
                      width: double.maxFinite,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Text(
                  message.text!,
                  style: TextStyle(
                    color: message.textColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton.outlined(
                onPressed: () {},
                icon: const Icon(FontAwesomeIcons.thumbsUp),
              ),
              SizedBox(width: 10),
              IconButton.outlined(
                onPressed: () {},
                icon: const Icon(FontAwesomeIcons.thumbsDown),
              ),
              Spacer(),
              IconButton.outlined(
                onPressed: () {},
                icon: const Icon(Icons.copy),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
