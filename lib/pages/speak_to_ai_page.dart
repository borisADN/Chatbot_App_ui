import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SpeakToAiPage extends StatelessWidget {
  const SpeakToAiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Speaking to AI"),
        actions: [Icon(Icons.more_horiz_outlined)],
      ),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: Image.asset("assets/images/robot_2.png", height: 300),
          ),
          Text.rich(
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
            TextSpan(
              text: "Describe and show me the perfect vacation spot",
              children: [
                TextSpan(
                  text: " on an island in the Ocean",
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 30),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
              height: 55,
              width: 55,
              child: IconButton.filledTonal(
                //new tip
                onPressed: () {},
                icon: Icon(Icons.keyboard_alt_outlined),
                style: IconButton.styleFrom(backgroundColor: Color(0xFF232729)),
                color: Colors.white,
              ),
            ),
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Color(0xFF232729), spreadRadius: 20),
                ],
              ),
              child: IconButton.filledTonal(
                onPressed: () {},
                iconSize: 40,
                style: IconButton.styleFrom(backgroundColor: Color(0xFF313638)),
                color: Colors.white,
                icon: Icon(CupertinoIcons.mic),
              ),
            ),
            SizedBox(
              height: 55,
              width: 55,
              child: IconButton.filledTonal(
                //new tip
                onPressed: () {},
                icon: Icon(Icons.more_horiz_outlined),
                style: IconButton.styleFrom(backgroundColor: Color(0xFF232729)),
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
