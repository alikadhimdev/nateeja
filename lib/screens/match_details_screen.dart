import 'package:flutter/material.dart';
import 'package:nateeja/data.dart';
import 'package:nateeja/widgets/build_match_card.dart';
import 'package:flutter_timer_countdown/flutter_timer_countdown.dart';

class MatchDetailsScreen extends StatelessWidget {
  const MatchDetailsScreen({super.key});
  static String screenRouter = "/match_details";

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> matchId =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    final MatchData match = matches.firstWhere(
      (element) => element.id == matchId["id"],
    );

    return Scaffold(
      appBar: AppBar(title: Text("تفاصيل المبارة")),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 5),
        child: Column(
          children: [
            BuildMatchCard(matchDetails: match),
            const SizedBox(height: 20),
            match.matchDate.isAfter(DateTime.now())
                ? Directionality(
                    textDirection: TextDirection.ltr,
                    child: TimerCountdown(
                      endTime: match.matchDate,
                      format: CountDownTimerFormat.hoursMinutesSeconds,
                      hoursDescription: "ساعة",
                      minutesDescription: "دقيقة",
                      secondsDescription: "ثانية",
                      timeTextStyle: Theme.of(context).textTheme.headlineMedium,
                      descriptionTextStyle: Theme.of(
                        context,
                      ).textTheme.headlineMedium,
                      colonsTextStyle: Theme.of(
                        context,
                      ).textTheme.headlineMedium,

                      onEnd: () {
                        print("end");
                      },
                    ),
                  )
                : const SizedBox(),
          ],
        ),
      ),
    );
  }
}
