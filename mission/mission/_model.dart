referralCode: data['referralCode'] ?? uid.substring(0,
6).toUpperCase(),
referralCount: (data['referralCount'] ?? 0) as int,
);
}
Map<String, dynamic> toMap() {
return {
'name': name,
'email': email,
'freeFireUid': freeFireUid,
'coinBalance': coinBalance,
'totalEarnedCoins': totalEarnedCoins,
'dailyRedeemedInr': dailyRedeemedInr,
'lastRedemptionDate': lastRedemptionDate,
'lastCheckInDate': lastCheckInDate,
'referralCode': referralCode,
'referralCount': referralCount,
};
}
}
class MissionItem {
final String id;
final String title;
final String subtitle;
final String category; // 'daily', 'quiz', 'partner', 'event'
final int rewardCoins;
final bool isCompletedToday;
MissionItem({
required this.id,
required this.title,
required this.subtitle,
required this.category,
required this.rewardCoins,
this.isCompletedToday = false,
});
}
class RedemptionRecord {
