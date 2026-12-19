import 'package:flutter/material.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({Key? key}) : super(key: key);

  @override
  State&lt;LeaderboardScreen&gt; createState() =&gt; _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State&lt;LeaderboardScreen&gt; {
  String selectedFilter = 'Daily';
  final List&lt;Map&lt;String, dynamic&gt;&gt; leaderboardData = [
    {'rank': 1, 'name': 'Alex Johnson', 'points': 2500, 'avatar': 'AJ'},
    {'rank': 2, 'name': 'Sarah Smith', 'points': 2350, 'avatar': 'SS'},
    {'rank': 3, 'name': 'Michael Brown', 'points': 2100, 'avatar': 'MB'},
  ];
