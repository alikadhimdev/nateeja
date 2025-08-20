import 'package:flutter/material.dart';
import 'package:nateeja/data.dart';
import 'package:nateeja/widgets/build_match_card.dart';

class Yesterday extends StatelessWidget {
  const Yesterday({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) =>
          BuildMatchCard(matchDetails: getYesterdayMatches()[index]),
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemCount: getYesterdayMatches().length,
    );
  }
}
