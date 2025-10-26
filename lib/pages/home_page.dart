import 'package:application/pages/chat_with_ai_page.dart';
import 'package:application/widgets/idea_card.dart';
import 'package:application/widgets/premium_plan_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            PremiumPlanCard(),

            const SizedBox(height: 20),

            Row(
              children: [
                IdeaCard(
                  icon: CupertinoIcons.pencil,
                  text: "Générer des idées et rédiger des articles",
                ),
                const SizedBox(width: 10),
                IdeaCard(
                  icon: FontAwesomeIcons.fileImage,
                  text: "Générer des images et des œuvres d'art imaginatives",
                ),
              ],
            ),
            const SizedBox(height: 20),

            Text(
              "History",
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 20),

            Wrap(
              runSpacing: 14,
              children: List.generate(
                8,
                (index) => ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ChatWithAiPage(),
                      ),
                    );
                  },
                  titleTextStyle: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),

                  title: const Text(
                    "Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium tellus duis convallis. ",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  leading: const Icon(Icons.chat_rounded),
                  trailing: const Icon(CupertinoIcons.arrow_right),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
