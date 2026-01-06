import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../core/dependency_injection.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../bloc/reward/reward_bloc.dart';
import '../bloc/reward/reward_event.dart';
import '../bloc/reward/reward_state.dart';
import './widgets/daily_reward_card_widget.dart';
import './widgets/transaction_history_widget.dart';

class RewardsCenter extends StatelessWidget {
  const RewardsCenter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<RewardBloc>()..add(LoadRewardData()),
      child: const _RewardsCenterView(),
    );
  }
}

class _RewardsCenterView extends StatelessWidget {
  const _RewardsCenterView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Rewards Center'),
        backgroundColor: theme.colorScheme.surface,
      ),
      body: BlocConsumer<RewardBloc, RewardState>(
        listener: (context, state) {
          if (state is RewardOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                behavior: SnackBarBehavior.floating,
              ),
            );
          } else if (state is RewardError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: theme.colorScheme.error,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is RewardLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is RewardLoaded) {
            final reward = state.reward;

            return SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(6.w),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          theme.colorScheme.primary,
                          theme.colorScheme.secondary,
                        ],
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.monetization_on,
                          size: 60,
                          color: Colors.white,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          '${reward.currentCoins}',
                          style: theme.textTheme.displayLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Available Coins',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Earn Coins',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        DailyRewardCardWidget(
                          isAvailable: reward.isDailyRewardAvailable,
                          nextRewardTime: reward.nextRewardTime,
                          onClaim: () {
                            HapticFeedback.mediumImpact();
                            context.read<RewardBloc>().add(ClaimDailyReward());
                          },
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          'Transaction History',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        TransactionHistoryWidget(
                          transactions: reward.transactions
                              .map(
                                (t) => {
                                  'type': t.type,
                                  'amount': t.amount,
                                  'description': t.description,
                                  'timestamp': t.timestamp,
                                },
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return const Center(child: Text('Something went wrong'));
        },
      ),
      bottomNavigationBar: CustomBottomBar(
        currentRoute: '/rewards-center',
        onNavigate: (route) => Navigator.pushNamed(context, route),
      ),
    );
  }
}
