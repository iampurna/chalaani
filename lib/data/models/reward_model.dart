import '../../domain/entities/reward_entity.dart';

class RewardModel extends RewardEntity {
  final int currentCoins;

  final int dailyStreak;

  final bool isDailyRewardAvailable;

  final bool isAdAvailable;

  final DateTime nextRewardTime;

  final String unlockedFeaturesJson;

  final String transactionsJson;

  RewardModel({
    required this.currentCoins,
    required this.dailyStreak,
    required this.isDailyRewardAvailable,
    required this.isAdAvailable,
    required this.nextRewardTime,
    required Map<String, bool> unlockedFeatures,
    required List<TransactionEntity> transactions,
  }) : unlockedFeaturesJson = _encodeUnlockedFeatures(unlockedFeatures),
       transactionsJson = _encodeTransactions(transactions),
       super(
         currentCoins: currentCoins,
         dailyStreak: dailyStreak,
         isDailyRewardAvailable: isDailyRewardAvailable,
         isAdAvailable: isAdAvailable,
         nextRewardTime: nextRewardTime,
         unlockedFeatures: unlockedFeatures,
         transactions: transactions,
       );

  static String _encodeUnlockedFeatures(Map<String, bool> features) {
    return features.entries.map((e) => '${e.key}:${e.value}').join(';;');
  }

  static Map<String, bool> _decodeUnlockedFeatures(String encoded) {
    if (encoded.isEmpty) return {};
    final map = <String, bool>{};
    for (final item in encoded.split(';;')) {
      final parts = item.split(':');
      if (parts.length == 2) {
        map[parts[0]] = parts[1] == 'true';
      }
    }
    return map;
  }

  static String _encodeTransactions(List<TransactionEntity> transactions) {
    return transactions
        .map(
          (t) =>
              '${t.type}|${t.amount}|${t.description}|${t.timestamp.toIso8601String()}',
        )
        .join(';;');
  }

  static List<TransactionEntity> _decodeTransactions(String encoded) {
    if (encoded.isEmpty) return [];
    return encoded.split(';;').map((item) {
      final parts = item.split('|');
      return TransactionEntity(
        type: parts[0],
        amount: int.parse(parts[1]),
        description: parts[2],
        timestamp: DateTime.parse(parts[3]),
      );
    }).toList();
  }

  factory RewardModel.fromJson(Map<String, dynamic> json) {
    return RewardModel(
      currentCoins: json['currentCoins'] as int,
      dailyStreak: json['dailyStreak'] as int,
      isDailyRewardAvailable: json['isDailyRewardAvailable'] as bool,
      isAdAvailable: json['isAdAvailable'] as bool,
      nextRewardTime: DateTime.parse(json['nextRewardTime'] as String),
      unlockedFeatures: Map<String, bool>.from(json['unlockedFeatures']),
      transactions: (json['transactions'] as List)
          .map(
            (item) => TransactionEntity(
              type: item['type'] as String,
              amount: item['amount'] as int,
              description: item['description'] as String,
              timestamp: DateTime.parse(item['timestamp'] as String),
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currentCoins': currentCoins,
      'dailyStreak': dailyStreak,
      'isDailyRewardAvailable': isDailyRewardAvailable,
      'isAdAvailable': isAdAvailable,
      'nextRewardTime': nextRewardTime.toIso8601String(),
      'unlockedFeatures': _decodeUnlockedFeatures(unlockedFeaturesJson),
      'transactions': _decodeTransactions(transactionsJson)
          .map(
            (item) => {
              'type': item.type,
              'amount': item.amount,
              'description': item.description,
              'timestamp': item.timestamp.toIso8601String(),
            },
          )
          .toList(),
    };
  }

  factory RewardModel.fromEntity(RewardEntity entity) {
    return RewardModel(
      currentCoins: entity.currentCoins,
      dailyStreak: entity.dailyStreak,
      isDailyRewardAvailable: entity.isDailyRewardAvailable,
      isAdAvailable: entity.isAdAvailable,
      nextRewardTime: entity.nextRewardTime,
      unlockedFeatures: entity.unlockedFeatures,
      transactions: entity.transactions,
    );
  }

  RewardEntity toEntity() {
    return RewardEntity(
      currentCoins: currentCoins,
      dailyStreak: dailyStreak,
      isDailyRewardAvailable: isDailyRewardAvailable,
      isAdAvailable: isAdAvailable,
      nextRewardTime: nextRewardTime,
      unlockedFeatures: _decodeUnlockedFeatures(unlockedFeaturesJson),
      transactions: _decodeTransactions(transactionsJson),
    );
  }
}
