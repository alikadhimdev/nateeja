import 'package:nateeja/screens/home/yesterday.dart';

class MatchData {
  final int id;
  final String teamName;
  final String flagImage;
  final int? score;
  final String leagueName;
  final int? opponentScore;
  final String opponentTeamName;
  final String opponentFlagImage;
  final DateTime matchDate;

  MatchData({
    required this.id,
    required this.teamName,
    required this.flagImage,
    required this.score,
    required this.leagueName,
    required this.opponentScore,
    required this.opponentTeamName,
    required this.opponentFlagImage,
    required this.matchDate,
  });

  String get status {
    final now = DateTime.now();

    if (matchDate.isBefore(now.subtract(const Duration(minutes: 90)))) {
      return "انتهت";
    } else if (matchDate.isBefore(now) &&
        matchDate.isAfter(now.subtract(const Duration(minutes: 90)))) {
      return "مباشر";
    } else if (matchDate.isAfter(now) &&
        matchDate.isBefore(now.add(const Duration(minutes: 30)))) {
      return "بعد قليل";
    } else {
      return "${matchDate.hour.toString().padLeft(2, '0')}:${matchDate.minute.toString().padLeft(2, '0')}";
    }
  }
}

List<MatchData> getYesterdayMatches() {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final yesterday = today.subtract(const Duration(days: 1));

  return matches.where((match) {
    return match.matchDate.isAfter(yesterday) &&
        match.matchDate.isBefore(today);
  }).toList();
}

List<MatchData> getTodayMatches() {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  return matches.where((match) {
    return match.matchDate.isAfter(today) &&
        match.matchDate.isBefore(today.add(const Duration(days: 1)));
  }).toList();
}

List<MatchData> getTomorrowMatches() {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final tomorrow = today.add(const Duration(days: 1));

  return matches.where((match) {
    return match.matchDate.isAfter(tomorrow) &&
        match.matchDate.isBefore(tomorrow.add(const Duration(days: 1)));
  }).toList();
}

final List<MatchData> matches = [
  // ======= مباريات الأمس (5) =======
  MatchData(
    id: 1,
    teamName: "إسبانيا",
    flagImage: "https://flagcdn.com/w320/es.png",
    score: 3,
    leagueName: "دوري الأمم الأوروبية",
    opponentScore: 2,
    opponentTeamName: "فرنسا",
    opponentFlagImage: "https://flagcdn.com/w320/fr.png",
    matchDate: DateTime.now().subtract(const Duration(hours: 20)),
  ),
  MatchData(
    id: 2,
    teamName: "ألمانيا",
    flagImage: "https://flagcdn.com/w320/de.png",
    score: 1,
    leagueName: "مباراة ودية",
    opponentScore: 1,
    opponentTeamName: "إيطاليا",
    opponentFlagImage: "https://flagcdn.com/w320/it.png",
    matchDate: DateTime.now().subtract(const Duration(hours: 22)),
  ),
  MatchData(
    id: 3,
    teamName: "البرازيل",
    flagImage: "https://flagcdn.com/w320/br.png",
    score: 4,
    leagueName: "كوبا أمريكا",
    opponentScore: 0,
    opponentTeamName: "الأوروغواي",
    opponentFlagImage: "https://flagcdn.com/w320/uy.png",
    matchDate: DateTime.now().subtract(const Duration(hours: 18)),
  ),
  MatchData(
    id: 4,
    teamName: "مصر",
    flagImage: "https://flagcdn.com/w320/eg.png",
    score: 2,
    leagueName: "تصفيات كأس إفريقيا",
    opponentScore: 1,
    opponentTeamName: "المغرب",
    opponentFlagImage: "https://flagcdn.com/w320/ma.png",
    matchDate: DateTime.now().subtract(const Duration(hours: 19)),
  ),
  MatchData(
    id: 5,
    teamName: "إنجلترا",
    flagImage: "https://flagcdn.com/w320/gb-eng.png",
    score: 2,
    leagueName: "تصفيات كأس أوروبا",
    opponentScore: 3,
    opponentTeamName: "هولندا",
    opponentFlagImage: "https://flagcdn.com/w320/nl.png",
    matchDate: DateTime.now().subtract(const Duration(hours: 21)),
  ),

  // ======= مباريات اليوم (10) =======
  MatchData(
    id: 6,
    teamName: "الأرجنتين",
    flagImage: "https://flagcdn.com/w320/ar.png",
    score: 2,
    leagueName: "كوبا أمريكا",
    opponentScore: 1,
    opponentTeamName: "تشيلي",
    opponentFlagImage: "https://flagcdn.com/w320/cl.png",
    matchDate: DateTime.now().subtract(const Duration(minutes: 100)),
  ),
  MatchData(
    id: 7,
    teamName: "العراق",
    flagImage: "https://flagcdn.com/w320/iq.png",
    score: 0,
    leagueName: "تصفيات كأس العالم",
    opponentScore: 0,
    opponentTeamName: "اليابان",
    opponentFlagImage: "https://flagcdn.com/w320/jp.png",
    matchDate: DateTime.now().subtract(const Duration(minutes: 40)),
  ),
  MatchData(
    id: 8,
    teamName: "البرتغال",
    flagImage: "https://flagcdn.com/w320/pt.png",
    score: null,
    leagueName: "تصفيات كأس أوروبا",
    opponentScore: null,
    opponentTeamName: "هولندا",
    opponentFlagImage: "https://flagcdn.com/w320/nl.png",
    matchDate: DateTime.now().add(const Duration(minutes: 10)),
  ),
  MatchData(
    id: 9,
    teamName: "إنجلترا",
    flagImage: "https://flagcdn.com/w320/gb-eng.png",
    score: null,
    leagueName: "دوري الأمم الأوروبية",
    opponentScore: null,
    opponentTeamName: "بلجيكا",
    opponentFlagImage: "https://flagcdn.com/w320/be.png",
    matchDate: DateTime.now().add(const Duration(hours: 3)),
  ),
  MatchData(
    id: 10,
    teamName: "السعودية",
    flagImage: "https://flagcdn.com/w320/sa.png",
    score: 2,
    leagueName: "مباراة ودية",
    opponentScore: 2,
    opponentTeamName: "قطر",
    opponentFlagImage: "https://flagcdn.com/w320/qa.png",
    matchDate: DateTime.now().subtract(const Duration(hours: 2)),
  ),
  // أندية أوربية (اليوم)
  MatchData(
    id: 11,
    teamName: "ريال مدريد",
    flagImage:
        "https://upload.wikimedia.org/wikipedia/en/5/56/Real_Madrid_CF.svg",
    score: 2,
    leagueName: "دوري أبطال أوروبا",
    opponentScore: 2,
    opponentTeamName: "مانشستر سيتي",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/en/e/eb/Manchester_City_FC_badge.svg",
    matchDate: DateTime.now().subtract(const Duration(minutes: 50)),
  ),
  MatchData(
    id: 12,
    teamName: "برشلونة",
    flagImage:
        "https://upload.wikimedia.org/wikipedia/en/4/47/FC_Barcelona_%28crest%29.svg",
    score: 3,
    leagueName: "الدوري الإسباني",
    opponentScore: 1,
    opponentTeamName: "إشبيلية",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/en/3/3b/Sevilla_FC_logo.svg",
    matchDate: DateTime.now().subtract(const Duration(minutes: 120)),
  ),
  MatchData(
    id: 13,
    teamName: "بايرن ميونخ",
    flagImage:
        "https://upload.wikimedia.org/wikipedia/en/1/1f/FC_Bayern_Munich_logo_%282017%29.svg",
    score: null,
    leagueName: "البوندسليغا",
    opponentScore: null,
    opponentTeamName: "بوروسيا دورتموند",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/commons/6/67/Borussia_Dortmund_logo.svg",
    matchDate: DateTime.now().add(const Duration(hours: 5)),
  ),
  MatchData(
    id: 14,
    teamName: "ميلان",
    flagImage:
        "https://upload.wikimedia.org/wikipedia/commons/d/d0/Logo_of_AC_Milan.svg",
    score: null,
    leagueName: "الدوري الإيطالي",
    opponentScore: null,
    opponentTeamName: "يوفنتوس",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/commons/1/15/Juventus_FC_2017_logo.svg",
    matchDate: DateTime.now().add(const Duration(hours: 2)),
  ),
  MatchData(
    id: 15,
    teamName: "باريس سان جيرمان",
    flagImage:
        "https://upload.wikimedia.org/wikipedia/en/a/a7/Paris_Saint-Germain_F.C..svg",
    score: null,
    leagueName: "الدوري الفرنسي",
    opponentScore: null,
    opponentTeamName: "مارسيليا",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/commons/d/d8/Olympique_Marseille_logo.svg",
    matchDate: DateTime.now().add(const Duration(hours: 4)),
  ),

  // ======= مباريات الغد (15) =======
  MatchData(
    id: 16,
    teamName: "تركيا",
    flagImage: "https://flagcdn.com/w320/tr.png",
    score: null,
    leagueName: "تصفيات أوروبا",
    opponentScore: null,
    opponentTeamName: "اليونان",
    opponentFlagImage: "https://flagcdn.com/w320/gr.png",
    matchDate: DateTime.now().add(const Duration(hours: 20)),
  ),
  MatchData(
    id: 17,
    teamName: "الأردن",
    flagImage: "https://flagcdn.com/w320/jo.png",
    score: null,
    leagueName: "تصفيات كأس آسيا",
    opponentScore: null,
    opponentTeamName: "سوريا",
    opponentFlagImage: "https://flagcdn.com/w320/sy.png",
    matchDate: DateTime.now().add(const Duration(hours: 26)),
  ),
  MatchData(
    id: 18,
    teamName: "الجزائر",
    flagImage: "https://flagcdn.com/w320/dz.png",
    score: null,
    leagueName: "تصفيات كأس إفريقيا",
    opponentScore: null,
    opponentTeamName: "تونس",
    opponentFlagImage: "https://flagcdn.com/w320/tn.png",
    matchDate: DateTime.now().add(const Duration(hours: 28)),
  ),
  MatchData(
    id: 19,
    teamName: "الصين",
    flagImage: "https://flagcdn.com/w320/cn.png",
    score: null,
    leagueName: "تصفيات كأس العالم",
    opponentScore: null,
    opponentTeamName: "كوريا الجنوبية",
    opponentFlagImage: "https://flagcdn.com/w320/kr.png",
    matchDate: DateTime.now().add(const Duration(hours: 32)),
  ),
  MatchData(
    id: 20,
    teamName: "الإمارات",
    flagImage: "https://flagcdn.com/w320/ae.png",
    score: null,
    leagueName: "كأس الخليج",
    opponentScore: null,
    opponentTeamName: "عُمان",
    opponentFlagImage: "https://flagcdn.com/w320/om.png",
    matchDate: DateTime.now().add(const Duration(hours: 36)),
  ),
  // أندية أوربية (الغد)
  MatchData(
    id: 21,
    teamName: "تشيلسي",
    flagImage: "https://upload.wikimedia.org/wikipedia/en/c/cc/Chelsea_FC.svg",
    score: null,
    leagueName: "الدوري الإنجليزي",
    opponentScore: null,
    opponentTeamName: "ليفربول",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/en/0/0c/Liverpool_FC.svg",
    matchDate: DateTime.now().add(const Duration(hours: 22)),
  ),
  MatchData(
    id: 22,
    teamName: "مانشستر يونايتد",
    flagImage:
        "https://upload.wikimedia.org/wikipedia/en/7/7a/Manchester_United_FC_crest.svg",
    score: null,
    leagueName: "الدوري الإنجليزي",
    opponentScore: null,
    opponentTeamName: "آرسنال",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/en/5/53/Arsenal_FC.svg",
    matchDate: DateTime.now().add(const Duration(hours: 25)),
  ),
  MatchData(
    id: 23,
    teamName: "إنتر ميلان",
    flagImage: "https://upload.wikimedia.org/wikipedia/en/0/05/Inter_Milan.svg",
    score: null,
    leagueName: "الدوري الإيطالي",
    opponentScore: null,
    opponentTeamName: "نابولي",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/commons/2/2d/SSC_Napoli.svg",
    matchDate: DateTime.now().add(const Duration(hours: 27)),
  ),
  MatchData(
    id: 24,
    teamName: "أتلتيكو مدريد",
    flagImage:
        "https://upload.wikimedia.org/wikipedia/en/f/f4/Atletico_Madrid_2017_logo.svg",
    score: null,
    leagueName: "الدوري الإسباني",
    opponentScore: null,
    opponentTeamName: "فالنسيا",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/en/c/ce/Valencia_CF_logo.svg",
    matchDate: DateTime.now().add(const Duration(hours: 30)),
  ),
  MatchData(
    id: 25,
    teamName: "باير ليفركوزن",
    flagImage:
        "https://upload.wikimedia.org/wikipedia/en/5/59/Bayer_04_Leverkusen_logo.svg",
    score: null,
    leagueName: "البوندسليغا",
    opponentScore: null,
    opponentTeamName: "لايبزيغ",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/en/0/04/RB_Leipzig_2014_logo.svg",
    matchDate: DateTime.now().add(const Duration(hours: 35)),
  ),
  MatchData(
    id: 26,
    teamName: "موناكو",
    flagImage:
        "https://upload.wikimedia.org/wikipedia/en/b/ba/AS_Monaco_FC.svg",
    score: null,
    leagueName: "الدوري الفرنسي",
    opponentScore: null,
    opponentTeamName: "ليل",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/en/6/62/Lille_OSC_2018_logo.svg",
    matchDate: DateTime.now().add(const Duration(hours: 40)),
  ),
  MatchData(
    id: 27,
    teamName: "توتنهام",
    flagImage:
        "https://upload.wikimedia.org/wikipedia/en/b/b4/Tottenham_Hotspur.svg",
    score: null,
    leagueName: "الدوري الإنجليزي",
    opponentScore: null,
    opponentTeamName: "وست هام",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/en/c/c2/West_Ham_United_FC_logo.svg",
    matchDate: DateTime.now().add(const Duration(hours: 42)),
  ),
  MatchData(
    id: 28,
    teamName: "روما",
    flagImage:
        "https://upload.wikimedia.org/wikipedia/en/f/f7/AS_Roma_logo_%282017%29.svg",
    score: null,
    leagueName: "الدوري الإيطالي",
    opponentScore: null,
    opponentTeamName: "لاتسيو",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/en/2/2e/SS_Lazio.svg",
    matchDate: DateTime.now().add(const Duration(hours: 45)),
  ),
  MatchData(
    id: 29,
    teamName: "بنفيكا",
    flagImage:
        "https://upload.wikimedia.org/wikipedia/en/a/a2/SL_Benfica_logo.svg",
    score: null,
    leagueName: "الدوري البرتغالي",
    opponentScore: null,
    opponentTeamName: "بورتو",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/en/f/f1/FC_Porto.svg",
    matchDate: DateTime.now().add(const Duration(hours: 47)),
  ),
  MatchData(
    id: 30,
    teamName: "شاختار دونيتسك",
    flagImage:
        "https://upload.wikimedia.org/wikipedia/en/7/79/FC_Shakhtar_Donetsk.svg",
    score: null,
    leagueName: "الدوري الأوكراني",
    opponentScore: null,
    opponentTeamName: "دينامو كييف",
    opponentFlagImage:
        "https://upload.wikimedia.org/wikipedia/en/5/5a/FC_Dynamo_Kyiv_logo.svg",
    matchDate: DateTime.now().add(const Duration(hours: 50)),
  ),
];
