import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: const SeasonsDisplayer(),
      ),
    );
  }
}

class SeasonsDisplayer extends StatelessWidget {
  const SeasonsDisplayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[100],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Seasons',style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              SeasonCard(country: 'FRENCH'),
              SizedBox(width: 20),
              SeasonCard(country: 'CAMBODIA'),
            ],
          )
        ],
      ),
    );
  }
}

enum Seasons {
  spring,
  summer,
  autumn,
  winter;

  String get nameString {
    switch (this) {
      case Seasons.spring:
        return "spring";
      case Seasons.summer:
        return "summer";
      case Seasons.autumn:
        return "autumn";
      case Seasons.winter:
        return "winter";
    }
  }
}

class SeasonCard extends StatefulWidget {
  const SeasonCard({super.key, required this.country});
  final String country;

  @override
  State<SeasonCard> createState() => _SeasonCardState();
}

class _SeasonCardState extends State<SeasonCard> {
  @override
  void initState() {
    super.initState();
    if (widget.country == 'CAMBODIA') {
      currentSeason = Seasons.summer;
    } else {
      currentSeason = Seasons.winter;
    }
  }

  ///Cambodia has only summer and winter seasons but France has all four seasons.
  late Seasons currentSeason;
  List<Seasons> get seasonList {
    if (widget.country == 'CAMBODIA') {
      return [Seasons.summer, Seasons.winter];
    }
    return [Seasons.spring, Seasons.summer, Seasons.autumn, Seasons.winter];
  }

  String seasonCountryBase(Seasons season) {
    if (widget.country == 'FRENCH') {
      return season.nameString;
    } else if (widget.country == 'CAMBODIA') {
      return season.nameString;
    }
    return season.nameString;
  }

  void changeSeason() {
    setState(() {
      final list = seasonList;
      final index = list.indexOf(currentSeason);
      final nextIndex = (index + 1) % list.length;
      currentSeason = list[nextIndex];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[200],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: changeSeason,
            child: Image.asset(
              'assets/${currentSeason.nameString}.jpg',
              width: 110,
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            widget.country,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
