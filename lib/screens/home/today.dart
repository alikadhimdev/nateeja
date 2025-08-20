import 'package:flutter/material.dart';
import 'package:nateeja/data.dart';
import 'package:nateeja/widgets/build_match_card.dart';

class Today extends StatelessWidget {
  const Today({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) =>
          BuildMatchCard(matchDetails: getTodayMatches()[index]),
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemCount: getTodayMatches().length,
    );
  }
}
