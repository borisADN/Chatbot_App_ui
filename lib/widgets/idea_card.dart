import 'package:application/pages/speak_to_ai_page.dart';
import 'package:flutter/material.dart';

class IdeaCard extends StatelessWidget {
  final String text;
  final IconData icon;

  final VoidCallback? onTap;

  const IdeaCard({
    super.key,
    required this.text,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: SizedBox(
        height: 150,
        child: Card.filled(
          clipBehavior: Clip
              .hardEdge, //The clipBehavior property is set to Clip.hardEdge, which means that the box will have sharp edges and no clipping will occur.
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SpeakToAiPage()),
              );
            },
            // borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor: Color.fromARGB(255, 28, 30, 30),
                    child: Icon(icon),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    text,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
