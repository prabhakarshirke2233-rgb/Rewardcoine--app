import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'services/reward_operations_service.dart';
import 'screens/auth_screen.dart';
import 'screens/main_navigation_shell.dart';
MaterialApp(
  title: 'RewardCoin App',
  theme: ThemeData(
    primarySwatch: Colors.blue,
  ),
  initialRoute: '/',
  routes: {
    '/': (context) =&gt; const AuthScreen(),
    '/reward': (context) =&gt; const RewardScreen(),
    '/mission': (context) =&gt; const MissionScreen(),
    '/leaderboard': (context) =&gt; const LeaderboardScreen(),
  },
)
  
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
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RewardcoinApp());
}

class RewardcoinApp extends StatelessWidget {
  const RewardcoinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rewardcoin',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFB800),
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D1117),
        primaryColor: const Color(0xFFFFB800),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFFB800),
          secondary: Color(0xFF00E5FF),
          surface: Color(0xFF161B22),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF161B22),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) =&gt; const HomeScreen(),
        '/rewards': (context) =&gt; const RewardsScreen(),
        '/wallet': (context) =&gt; const WalletScreen(),
        '/profile': (context) =&gt; const ProfileScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rewardcoin')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Coin Balance', style: TextStyle(fontSize: 14)),
                    SizedBox(height: 8),
                    Text(
                      '0 RC',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFFB800),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () =&gt; Navigator.pushNamed(context, '/rewards'),
              icon: const Icon(Icons.card_giftcard),
              label: const Text('Explore Rewards'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () =&gt; Navigator.pushNamed(context, '/wallet'),
              icon: const Icon(Icons.account_balance_wallet),
              label: const Text('Open Wallet'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () =&gt; Navigator.pushNamed(context, '/profile'),
              icon: const Icon(Icons.person),
              label: const Text('Profile'),
            ),
          ],
        ),
      ),
    );
  }
}

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rewards')),
      body: const Center(
        child: Text('Available rewards will appear here.'),
      ),
    );
  }
}

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wallet')),
      body: const Center(
        child: Text('Your Rewardcoin transactions will appear here.'),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const Center(
        child: Text('Account settings and stats will appear here.'),
      ),
    );
  }
}
