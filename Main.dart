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
const RewardCoinApp(
