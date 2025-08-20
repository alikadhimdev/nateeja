import 'package:flutter/material.dart';
import 'package:nateeja/data.dart';
import 'package:nateeja/widgets/build_match_card.dart';

class Tomorrow extends StatelessWidget {
  const Tomorrow({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MatchData> matches = getTomorrowMatches();

    return ListView.separated(
      itemBuilder: (context, index) =>
          BuildMatchCard(matchDetails: matches[index]),
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemCount: matches.length,
    );
  }
}
