import 'package:flutter/material.dart';
import 'package:nateeja/data.dart';
import 'package:nateeja/screens/match_details_screen.dart';
import 'package:nateeja/widgets/build_flag.dart';

class BuildMatchCard extends StatelessWidget {
  final MatchData matchDetails;
  const BuildMatchCard({super.key, required this.matchDetails});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pushNamed(
        context,
        MatchDetailsScreen.screenRouter,
        arguments: {"id": matchDetails.id},
      ),
      child: SizedBox(
        height: 120,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BuildFlag(
                teamName: matchDetails.teamName,
                flagImage: matchDetails.flagImage,
              ),
              const SizedBox(width: 10),
              Text(
                matchDetails.score != null ? "${matchDetails.score}" : "",
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(width: 5),
              Column(
                children: [
                  Container(
                    width: 100,
                    child: Text(
                      matchDetails.leagueName,
                      softWrap: true,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Card(
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(5),
                      child: Text(
                        matchDetails.status,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: matchDetails.status == "live"
                              ? Theme.of(context).colorScheme.secondary
                              : Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 5),
              Text(
                matchDetails.opponentScore != null
                    ? "${matchDetails.opponentScore}"
                    : "",
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(width: 10),
              BuildFlag(
                teamName: matchDetails.opponentTeamName,
                flagImage: matchDetails.opponentFlagImage,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
