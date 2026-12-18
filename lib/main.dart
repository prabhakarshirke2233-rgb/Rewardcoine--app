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
