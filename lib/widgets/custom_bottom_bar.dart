import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Navigation item configuration for the bottom navigation bar
class CustomBottomBarItem {
  final String route;
  final IconData icon;
  final IconData? activeIcon;
  final String label;
  final int? badgeCount;

  const CustomBottomBarItem({
    required this.route,
    required this.icon,
    this.activeIcon,
    required this.label,
    this.badgeCount,
  });
}

/// Custom bottom navigation bar widget for the invoice application
/// Implements thumb-optimized navigation with Material 3 design
/// Supports badge notifications for drafts and rewards
class CustomBottomBar extends StatelessWidget {
  /// Current active route path
  final String currentRoute;

  /// Callback when navigation item is tapped
  final Function(String route) onNavigate;

  /// Optional badge count for specific items
  final int? draftCount;
  final int? rewardNotifications;

  const CustomBottomBar({
    super.key,
    required this.currentRoute,
    required this.onNavigate,
    this.draftCount,
    this.rewardNotifications,
  });

  /// Navigation items configuration based on Mobile Navigation Hierarchy
  List<CustomBottomBarItem> get _navigationItems => [
    CustomBottomBarItem(
      route: '/dashboard',
      icon: Icons.dashboard_outlined,
      activeIcon: Icons.dashboard,
      label: 'Dashboard',
    ),
    CustomBottomBarItem(
      route: '/analytics-dashboard',
      icon: Icons.analytics_outlined,
      activeIcon: Icons.analytics,
      label: 'Analytics',
    ),
    CustomBottomBarItem(
      route: '/create-invoice',
      icon: Icons.receipt_long_outlined,
      activeIcon: Icons.receipt_long,
      label: 'Invoices',
      badgeCount: draftCount,
    ),
    CustomBottomBarItem(
      route: '/settings',
      icon: Icons.settings_outlined,
      activeIcon: Icons.settings,
      label: 'Settings',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final currentIndex = _getCurrentIndex();

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Container(
          height: 80,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _navigationItems.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isSelected = index == currentIndex;

              return Expanded(
                child: _NavigationItem(
                  item: item,
                  isSelected: isSelected,
                  onTap: () {
                    // Haptic feedback for better mobile UX
                    HapticFeedback.lightImpact();
                    onNavigate(item.route);
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  /// Get current navigation index based on route
  int _getCurrentIndex() {
    final index = _navigationItems.indexWhere(
      (item) => item.route == currentRoute,
    );
    return index >= 0 ? index : 0;
  }
}

/// Individual navigation item widget with badge support
class _NavigationItem extends StatelessWidget {
  final CustomBottomBarItem item;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavigationItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final iconColor = isSelected
        ? colorScheme.primary
        : colorScheme.onSurfaceVariant;
    final labelColor = isSelected
        ? colorScheme.primary
        : colorScheme.onSurfaceVariant;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon with badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? colorScheme.primary.withValues(alpha: 0.12)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    isSelected ? (item.activeIcon ?? item.icon) : item.icon,
                    size: 24,
                    color: iconColor,
                  ),
                ),
                // Badge indicator
                if (item.badgeCount != null && item.badgeCount! > 0)
                  Positioned(
                    right: 4,
                    top: 4,
                    child: _Badge(count: item.badgeCount!),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            // Label
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              style: theme.textTheme.labelMedium!.copyWith(
                color: labelColor,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 12,
                letterSpacing: 0.4,
              ),
              child: Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Badge widget for notification counts
class _Badge extends StatelessWidget {
  final int count;

  const _Badge({required this.count});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Format count display (99+ for large numbers)
    final displayCount = count > 99 ? '99+' : count.toString();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: colorScheme.error,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colorScheme.surface, width: 2),
      ),
      constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
      child: Text(
        displayCount,
        style: theme.textTheme.labelSmall!.copyWith(
          color: colorScheme.onError,
          fontWeight: FontWeight.w600,
          fontSize: 10,
          height: 1.2,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

/// Alternative Material 3 NavigationBar implementation
/// Use this for a more modern Material 3 look with pill-shaped indicators
class CustomBottomNavigationBar extends StatelessWidget {
  final String currentRoute;
  final Function(String route) onNavigate;
  final int? draftCount;
  final int? rewardNotifications;

  const CustomBottomNavigationBar({
    super.key,
    required this.currentRoute,
    required this.onNavigate,
    this.draftCount,
    this.rewardNotifications,
  });

  List<CustomBottomBarItem> get _navigationItems => [
    CustomBottomBarItem(
      route: '/dashboard',
      icon: Icons.dashboard_outlined,
      activeIcon: Icons.dashboard,
      label: 'Dashboard',
    ),
    CustomBottomBarItem(
      route: '/analytics-dashboard',
      icon: Icons.analytics_outlined,
      activeIcon: Icons.analytics,
      label: 'Analytics',
    ),
    CustomBottomBarItem(
      route: '/create-invoice',
      icon: Icons.receipt_long_outlined,
      activeIcon: Icons.receipt_long,
      label: 'Invoices',
      badgeCount: draftCount,
    ),
    CustomBottomBarItem(
      route: '/client-management',
      icon: Icons.people_outline,
      activeIcon: Icons.people,
      label: 'Clients',
    ),
  ];

  int _getCurrentIndex() {
    final index = _navigationItems.indexWhere(
      (item) => item.route == currentRoute,
    );
    return index >= 0 ? index : 0;
  }

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: _getCurrentIndex(),
      onDestinationSelected: (index) {
        HapticFeedback.lightImpact();
        onNavigate(_navigationItems[index].route);
      },
      destinations: _navigationItems.map((item) {
        return NavigationDestination(
          icon: _buildIconWithBadge(context, item, false),
          selectedIcon: _buildIconWithBadge(context, item, true),
          label: item.label,
        );
      }).toList(),
    );
  }

  Widget _buildIconWithBadge(
    BuildContext context,
    CustomBottomBarItem item,
    bool isSelected,
  ) {
    final icon = Icon(
      isSelected ? (item.activeIcon ?? item.icon) : item.icon,
      size: 24,
    );

    if (item.badgeCount == null || item.badgeCount! <= 0) {
      return icon;
    }

    return Badge(
      label: Text(
        item.badgeCount! > 99 ? '99+' : item.badgeCount.toString(),
        style: Theme.of(context).textTheme.labelSmall!.copyWith(
          color: Theme.of(context).colorScheme.onError,
          fontWeight: FontWeight.w600,
        ),
      ),
      backgroundColor: Theme.of(context).colorScheme.error,
      child: icon,
    );
  }
}
