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
final String id;
final int amountInr;
final int coinsSpent;
final String status; // 'PENDING_VERIFICATION', 'DELIVERED',
'REJECTED'
final String? redeemCode;
final DateTime createdAt;
RedemptionRecord({
required this.id,
required this.amountInr,
required this.coinsSpent,
required this.status,
this.redeemCode,
required this.createdAt,
});
factory RedemptionRecord.fromDoc(DocumentSnapshot doc) {
final data = doc.data() as Map<String, dynamic>;
return RedemptionRecord(
id: doc.id,
amountInr: (data['amountInr'] ?? 0) as int,
coinsSpent: (data['coinsSpent'] ?? 0) as int,
status: data['status'] ?? 'PENDING_VERIFICATION',
redeemCode: data['redeemCode'],
createdAt: (data['createdAt'] as Timestamp?)?.toDate() ??
DateTime.now(),
);
}
}
---
३. फायरबेस ऑपरेशन्स व बि झनेस लॉजि क (lib/services/
reward_operations_service.dart)
या सर्व्हि समध्येखालील सर्व मख्ु य ऑपरेशन्स सरुक्षि त Firestore Transactions वापरून कार्या न्वि त
केली आहेत:
1. ईमेल लॉगि न, नोंदणी आणि यजु र प्रोफाईल तयार करणे
2. Free Fire UID पडताळणी व लि किंकिंग
3. दैनि क चेक-इन (Daily Check-in) आणि मि शन पर्णू र्णकरून कॉइन्स जमा करणे
4. रेफरल कोड लागूकरणे
5. दैनि क ₹१०,००० रि डम्े प्शन मर्या दा तपासणीसह Google Play रि डीम कोड वि नतं ी नोंदवणे
