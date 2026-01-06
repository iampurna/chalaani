import 'package:equatable/equatable.dart';

class RewardEntity extends Equatable {
  final int currentCoins;
  final int dailyStreak;
  final bool isDailyRewardAvailable;
  final bool isAdAvailable;
  final DateTime nextRewardTime;
  final Map<String, bool> unlockedFeatures;
  final List<TransactionEntity> transactions;

  const RewardEntity({
    required this.currentCoins,
    required this.dailyStreak,
    required this.isDailyRewardAvailable,
    required this.isAdAvailable,
    required this.nextRewardTime,
    required this.unlockedFeatures,
    required this.transactions,
  });

  @override
  List<Object?> get props => [
    currentCoins,
    dailyStreak,
    isDailyRewardAvailable,
    isAdAvailable,
    nextRewardTime,
    unlockedFeatures,
    transactions,
  ];
}

class TransactionEntity extends Equatable {
  final String type;
  final int amount;
  final String description;
  final DateTime timestamp;

  const TransactionEntity({
    required this.type,
    required this.amount,
    required this.description,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [type, amount, description, timestamp];
}
