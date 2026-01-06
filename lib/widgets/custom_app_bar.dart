import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// App bar style variants for different contexts
enum CustomAppBarStyle {
  /// Standard app bar with back button and title
  standard,

  /// Centered title with optional actions
  centered,

  /// Large title for main screens
  large,

  /// Search-focused app bar
  search,

  /// Transparent overlay style
  transparent,
}

/// Custom app bar widget for the invoice application
/// Implements clean professional design with contextual variations
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// App bar title text
  final String? title;

  /// Optional subtitle for additional context
  final String? subtitle;

  /// Leading widget (defaults to back button if canPop is true)
  final Widget? leading;

  /// Action widgets displayed on the right
  final List<Widget>? actions;

  /// App bar style variant
  final CustomAppBarStyle style;

  /// Whether to show back button automatically
  final bool automaticallyImplyLeading;

  /// Custom background color (overrides theme)
  final Color? backgroundColor;

  /// Custom foreground color for text and icons
  final Color? foregroundColor;

  /// Elevation level (0-4 for subtle shadows)
  final double elevation;

  /// Whether to show bottom border
  final bool showBottomBorder;

  /// Custom bottom widget (e.g., TabBar)
  final PreferredSizeWidget? bottom;

  /// Callback when back button is pressed
  final VoidCallback? onBackPressed;

  /// Search query callback for search style
  final ValueChanged<String>? onSearchChanged;

  /// Search focus node for search style
  final FocusNode? searchFocusNode;

  /// Initial search query
  final String? initialSearchQuery;

  const CustomAppBar({
    super.key,
    this.title,
    this.subtitle,
    this.leading,
    this.actions,
    this.style = CustomAppBarStyle.standard,
    this.automaticallyImplyLeading = true,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 0,
    this.showBottomBorder = false,
    this.bottom,
    this.onBackPressed,
    this.onSearchChanged,
    this.searchFocusNode,
    this.initialSearchQuery,
  });

  @override
  Size get preferredSize {
    double height = 56.0; // Standard app bar height

    if (style == CustomAppBarStyle.large) {
      height = 112.0; // Large title height
    }

    if (bottom != null) {
      height += bottom!.preferredSize.height;
    }

    return Size.fromHeight(height);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Determine colors
    final bgColor =
        backgroundColor ??
        (style == CustomAppBarStyle.transparent
            ? Colors.transparent
            : colorScheme.surface);
    final fgColor = foregroundColor ?? colorScheme.onSurface;

    // Build app bar based on style
    switch (style) {
      case CustomAppBarStyle.search:
        return _buildSearchAppBar(context, bgColor, fgColor);
      case CustomAppBarStyle.large:
        return _buildLargeAppBar(context, bgColor, fgColor);
      case CustomAppBarStyle.transparent:
        return _buildTransparentAppBar(context, fgColor);
      case CustomAppBarStyle.centered:
        return _buildCenteredAppBar(context, bgColor, fgColor);
      case CustomAppBarStyle.standard:
      default:
        return _buildStandardAppBar(context, bgColor, fgColor);
    }
  }

  /// Standard app bar with left-aligned title
  Widget _buildStandardAppBar(
    BuildContext context,
    Color bgColor,
    Color fgColor,
  ) {
    final theme = Theme.of(context);

    return AppBar(
      backgroundColor: bgColor,
      foregroundColor: fgColor,
      elevation: elevation,
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: _getSystemOverlayStyle(context),
      leading: _buildLeading(context),
      title: subtitle != null
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title ?? '',
                  style: theme.textTheme.titleLarge?.copyWith(color: fgColor),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: fgColor.withValues(alpha: 0.7),
                  ),
                ),
              ],
            )
          : Text(title ?? ''),
      actions: actions,
      bottom: _buildBottom(context),
    );
  }

  /// Centered title app bar
  Widget _buildCenteredAppBar(
    BuildContext context,
    Color bgColor,
    Color fgColor,
  ) {
    return AppBar(
      backgroundColor: bgColor,
      foregroundColor: fgColor,
      elevation: elevation,
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: _getSystemOverlayStyle(context),
      leading: _buildLeading(context),
      centerTitle: true,
      title: Text(title ?? ''),
      actions: actions,
      bottom: _buildBottom(context),
    );
  }

  /// Large title app bar for main screens
  Widget _buildLargeAppBar(BuildContext context, Color bgColor, Color fgColor) {
    final theme = Theme.of(context);

    return AppBar(
      backgroundColor: bgColor,
      foregroundColor: fgColor,
      elevation: elevation,
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: _getSystemOverlayStyle(context),
      toolbarHeight: 112,
      leading: _buildLeading(context),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title ?? '',
            style: theme.textTheme.headlineMedium?.copyWith(
              color: fgColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: fgColor.withValues(alpha: 0.7),
              ),
            ),
          ],
        ],
      ),
      actions: actions,
      bottom: _buildBottom(context),
    );
  }

  /// Search-focused app bar
  Widget _buildSearchAppBar(
    BuildContext context,
    Color bgColor,
    Color fgColor,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppBar(
      backgroundColor: bgColor,
      foregroundColor: fgColor,
      elevation: elevation,
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: _getSystemOverlayStyle(context),
      leading: _buildLeading(context),
      title: Container(
        height: 44,
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: colorScheme.outline.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
        child: TextField(
          focusNode: searchFocusNode,
          onChanged: onSearchChanged,
          controller: initialSearchQuery != null
              ? TextEditingController(text: initialSearchQuery)
              : null,
          style: theme.textTheme.bodyLarge?.copyWith(color: fgColor),
          decoration: InputDecoration(
            hintText: 'Search...',
            hintStyle: theme.textTheme.bodyLarge?.copyWith(
              color: fgColor.withValues(alpha: 0.5),
            ),
            prefixIcon: Icon(
              Icons.search,
              color: fgColor.withValues(alpha: 0.7),
              size: 20,
            ),
            suffixIcon:
                initialSearchQuery != null && initialSearchQuery!.isNotEmpty
                ? IconButton(
                    icon: Icon(
                      Icons.clear,
                      color: fgColor.withValues(alpha: 0.7),
                      size: 20,
                    ),
                    onPressed: () {
                      if (onSearchChanged != null) {
                        onSearchChanged!('');
                      }
                    },
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
      ),
      actions: actions,
      bottom: _buildBottom(context),
    );
  }

  /// Transparent overlay app bar
  Widget _buildTransparentAppBar(BuildContext context, Color fgColor) {
    return AppBar(
      backgroundColor: Colors.transparent,
      foregroundColor: fgColor,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      leading: _buildLeading(context),
      title: title != null ? Text(title!) : null,
      actions: actions,
      bottom: _buildBottom(context),
    );
  }

  /// Build leading widget with back button logic
  Widget? _buildLeading(BuildContext context) {
    if (leading != null) {
      return leading;
    }

    if (automaticallyImplyLeading && Navigator.of(context).canPop()) {
      return IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          HapticFeedback.lightImpact();
          if (onBackPressed != null) {
            onBackPressed!();
          } else {
            Navigator.of(context).pop();
          }
        },
        tooltip: MaterialLocalizations.of(context).backButtonTooltip,
      );
    }

    return null;
  }

  /// Build bottom widget with optional border
  PreferredSizeWidget? _buildBottom(BuildContext context) {
    if (bottom == null && !showBottomBorder) {
      return null;
    }

    final colorScheme = Theme.of(context).colorScheme;

    return PreferredSize(
      preferredSize: Size.fromHeight(
        (bottom?.preferredSize.height ?? 0) + (showBottomBorder ? 1 : 0),
      ),
      child: Column(
        children: [
          if (bottom != null) bottom!,
          if (showBottomBorder)
            Divider(
              height: 1,
              thickness: 1,
              color: colorScheme.outline.withValues(alpha: 0.2),
            ),
        ],
      ),
    );
  }

  /// Get system overlay style based on background brightness
  SystemUiOverlayStyle _getSystemOverlayStyle(BuildContext context) {
    final bgColor = backgroundColor ?? Theme.of(context).colorScheme.surface;
    final brightness = ThemeData.estimateBrightnessForColor(bgColor);

    return brightness == Brightness.light
        ? SystemUiOverlayStyle.dark
        : SystemUiOverlayStyle.light;
  }
}

/// Action button for app bar with consistent styling
class CustomAppBarAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final String? tooltip;
  final bool showBadge;
  final int? badgeCount;

  const CustomAppBarAction({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.showBadge = false,
    this.badgeCount,
  });

  @override
  Widget build(BuildContext context) {
    final iconButton = IconButton(
      icon: Icon(icon),
      onPressed: () {
        HapticFeedback.lightImpact();
        onPressed();
      },
      tooltip: tooltip,
    );

    if (!showBadge || (badgeCount == null || badgeCount! <= 0)) {
      return iconButton;
    }

    return Badge(
      label: Text(
        badgeCount! > 99 ? '99+' : badgeCount.toString(),
        style: Theme.of(context).textTheme.labelSmall!.copyWith(
          color: Theme.of(context).colorScheme.onError,
          fontWeight: FontWeight.w600,
        ),
      ),
      backgroundColor: Theme.of(context).colorScheme.error,
      child: iconButton,
    );
  }
}
