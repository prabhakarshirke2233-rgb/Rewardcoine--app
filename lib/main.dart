import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'services/reward_operations_service.dart';
import 'screens/auth_screen.dart';
import 'screens/main_navigation_shell.dart';
void main() async {
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp();
runApp(
Provider<RewardOperationsService>(
create: (_) => RewardOperationsService(),
child: const RewardCoinApp(),
),
);
}
class RewardCoinApp extends StatelessWidget {
const RewardCoinApp({super.key});
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'services/reward_operations_service.dart';
import 'screens/auth_screen.dart';
import 'screens/main_navigation_shell.dart';
void main() async {
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp();
runApp(
Provider<RewardOperationsService>(
create: (_) => RewardOperationsService(),
child: const RewardCoinApp(),
),
);
}
class RewardCoinApp extends StatelessWidget {
const RewardCoinApp({super.key});
@override
Widget build(BuildContext context) {
final service = context.read<RewardOperationsService>();
return MaterialApp(
title: 'रि वॉर्ड कॉइन',
debugShowCheckedModeBanner: false,
theme: ThemeData.dark().copyWith(
scaffoldBackgroundColor: const Color(0xFF0D1117),
primaryColor: const Color(0xFFFFB800),
colorScheme: const ColorScheme.dark(
primary: Color(0xFFFFB800), // Gaming Gold
secondary: Color(0xFF00E5FF), // Neon Cyan
surface: Color(0xFF161B22),
),
appBarTheme: const AppBarTheme(
backgroundColor: Color(0xFF161B22),
