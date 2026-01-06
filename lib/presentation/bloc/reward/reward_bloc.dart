import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/reward/claim_daily_reward_usecase.dart';
import '../../../domain/usecases/reward/get_reward_data_usecase.dart';
import '../../../domain/usecases/reward/unlock_feature_usecase.dart';
import '../../../domain/usecases/reward/watch_ad_usecase.dart';
import './reward_event.dart';
import './reward_state.dart';
import '../invoice/invoice_bloc.dart';

class RewardBloc extends Bloc<RewardEvent, RewardState> {
  final GetRewardDataUseCase getRewardDataUseCase;
  final ClaimDailyRewardUseCase claimDailyRewardUseCase;
  final WatchAdUseCase watchAdUseCase;
  final UnlockFeatureUseCase unlockFeatureUseCase;

  static const int _maxRetries = 3;
  static const Duration _timeout = Duration(seconds: 10);
  static const Duration _retryDelay = Duration(seconds: 2);

  RewardBloc({
    required this.getRewardDataUseCase,
    required this.claimDailyRewardUseCase,
    required this.watchAdUseCase,
    required this.unlockFeatureUseCase,
  }) : super(RewardInitial()) {
    on<LoadRewardData>(_onLoadRewardData);
    on<ClaimDailyReward>(_onClaimDailyReward);
    on<WatchAd>(_onWatchAd);
    on<UnlockFeature>(_onUnlockFeature);
  }

  Future<void> _onLoadRewardData(
    LoadRewardData event,
    Emitter<RewardState> emit,
  ) async {
    emit(RewardLoading());

    final result = await _executeWithRetry(
      () => getRewardDataUseCase(),
      retries: event.isRetry ? 1 : _maxRetries,
    );

    result.fold(
      (error) => emit(
        RewardError(
          error,
          canRetry: true,
          onRetry: () => add(LoadRewardData(isRetry: true)),
        ),
      ),
      (reward) => emit(RewardLoaded(reward)),
    );
  }

  Future<void> _onClaimDailyReward(
    ClaimDailyReward event,
    Emitter<RewardState> emit,
  ) async {
    final result = await _executeWithRetry(
      () => claimDailyRewardUseCase(),
      retries: _maxRetries,
    );

    result.fold(
      (error) => emit(
        RewardError(
          'Failed to claim reward: $error',
          canRetry: true,
          onRetry: () => add(ClaimDailyReward()),
        ),
      ),
      (_) {
        emit(RewardOperationSuccess('Daily reward claimed! +10 coins'));
        add(const LoadRewardData());
      },
    );
  }

  Future<void> _onWatchAd(WatchAd event, Emitter<RewardState> emit) async {
    final result = await _executeWithRetry(
      () => watchAdUseCase(),
      retries: _maxRetries,
    );

    result.fold(
      (error) => emit(
        RewardError(
          'Failed to process ad reward: $error',
          canRetry: true,
          onRetry: () => add(WatchAd()),
        ),
      ),
      (_) {
        emit(RewardOperationSuccess('Ad watched! +5 coins'));
        add(const LoadRewardData());
      },
    );
  }

  Future<void> _onUnlockFeature(
    UnlockFeature event,
    Emitter<RewardState> emit,
  ) async {
    final result = await _executeWithRetry(
      () => unlockFeatureUseCase(event.featureId, event.cost),
      retries: _maxRetries,
    );

    result.fold(
      (error) => emit(
        RewardError(
          'Failed to unlock feature: $error',
          canRetry: true,
          onRetry: () => add(UnlockFeature(event.featureId, event.cost)),
        ),
      ),
      (_) {
        emit(RewardOperationSuccess('Feature unlocked successfully!'));
        add(const LoadRewardData());
      },
    );
  }

  Future<Either<String, T>> _executeWithRetry<T>(
    Future<T> Function() operation, {
    required int retries,
  }) async {
    int attempts = 0;

    while (attempts <= retries) {
      try {
        final result = await operation().timeout(_timeout);
        return Right(result);
      } on TimeoutException {
        if (attempts == retries) {
          return const Left(
            'Operation timed out. Please check your connection and try again.',
          );
        }
      } catch (e) {
        if (attempts == retries) {
          return Left(_formatError(e));
        }
      }

      attempts++;
      if (attempts <= retries) {
        await Future.delayed(_retryDelay * attempts);
      }
    }

    return const Left('Operation failed after multiple attempts');
  }

  String _formatError(dynamic error) {
    if (error.toString().contains('Failed to') ||
        error.toString().contains('Insufficient')) {
      return error.toString();
    }
    return 'An unexpected error occurred. Please try again.';
  }
}
