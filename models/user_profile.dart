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
class RedemptionRecord {class UserProfileModel {
final String uid;
final String name;
final String email;
final String freeFireUid;
final int coinBalance;
final int totalEarnedCoins;
final int dailyRedeemedInr;
final String lastRedemptionDate;
final String lastCheckInDate;
final String referralCode;
final int referralCount;
UserProfileModel({
required this.uid,
required this.name,
required this.email,
required this.freeFireUid,
required this.coinBalance,
required this.totalEarnedCoins,
required this.dailyRedeemedInr,
required this.lastRedemptionDate,
required this.lastCheckInDate,
required this.referralCode,
required this.referralCount,
});
factory UserProfileModel.fromMap(String uid, Map<String, dynamic>
data) {
return UserProfileModel(
uid: uid,
name: data['name'] ?? 'गेमर',
email: data['email'] ?? '',
freeFireUid: data['freeFireUid'] ?? '',
coinBalance: (data['coinBalance'] ?? 0) as int,
totalEarnedCoins: (data['totalEarnedCoins'] ?? 0) as int,
dailyRedeemedInr: (data['dailyRedeemedInr'] ?? 0) as int,
lastRedemptionDate: data['lastRedemptionDate'] ?? '',
lastCheckInDate: data['lastCheckInDate'] ?? '',
