import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';

/// Splash Screen - Branded app launch experience with offline service initialization
///
/// Displays full-screen branded splash with logo animation while performing:
/// - Local database initialization (Hive boxes)
/// - Business profile verification
/// - User preferences loading
/// - Cached invoice data preparation
///
/// Navigation Logic:
/// - Existing business profile → Dashboard
/// - New user → Onboarding flow
/// - Database corruption → Recovery options
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  bool _initializationComplete = false;
  String _statusMessage = 'Initializing...';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeApp();
  }

  /// Setup logo animations - fade and scale effects
  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack),
      ),
    );

    _animationController.forward();
  }

  /// Initialize app services and determine navigation path
  Future<void> _initializeApp() async {
    try {
      // Simulate database initialization
      await _initializeDatabase();

      // Check business profile existence
      await _checkBusinessProfile();

      // Load user preferences
      await _loadPreferences();

      // Prepare cached data
      await _prepareCachedData();

      setState(() {
        _initializationComplete = true;
        _statusMessage = 'Ready!';
      });

      // Wait for animation to complete
      await Future.delayed(const Duration(milliseconds: 500));

      // Navigate based on profile status
      await _navigateToNextScreen();
    } catch (e) {
      // Handle initialization errors
      setState(() {
        _statusMessage = 'Initialization failed';
      });

      // Show recovery options after delay
      await Future.delayed(const Duration(seconds: 2));
      _showRecoveryOptions();
    }
  }

  /// Initialize Hive database boxes
  Future<void> _initializeDatabase() async {
    setState(() => _statusMessage = 'Setting up database...');
    await Future.delayed(const Duration(milliseconds: 800));
    // Hive initialization would happen here
  }

  /// Check if business profile exists
  Future<void> _checkBusinessProfile() async {
    setState(() => _statusMessage = 'Loading profile...');
    await Future.delayed(const Duration(milliseconds: 600));
    // Profile check logic would happen here
  }

  /// Load user preferences
  Future<void> _loadPreferences() async {
    setState(() => _statusMessage = 'Loading preferences...');
    await Future.delayed(const Duration(milliseconds: 500));
    // Preferences loading would happen here
  }

  /// Prepare cached invoice data
  Future<void> _prepareCachedData() async {
    setState(() => _statusMessage = 'Preparing data...');
    await Future.delayed(const Duration(milliseconds: 700));
    // Cache preparation would happen here
  }

  /// Navigate to appropriate screen based on app state
  Future<void> _navigateToNextScreen() async {
    if (!mounted) return;

    // Simulate profile check - in real app, check Hive database
    final bool hasBusinessProfile = false; // Replace with actual check

    // Smooth fade transition
    await Future.delayed(const Duration(milliseconds: 300));

    if (hasBusinessProfile) {
      Navigator.pushReplacementNamed(context, '/dashboard');
    } else {
      Navigator.pushReplacementNamed(context, '/onboarding-flow');
    }
  }

  /// Show recovery options for database corruption
  void _showRecoveryOptions() {
    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Initialization Error'),
        content: const Text(
          'Unable to initialize the app. Would you like to reset and start fresh?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _retryInitialization();
            },
            child: const Text('Retry'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _resetAndRestart();
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  /// Retry initialization process
  Future<void> _retryInitialization() async {
    setState(() {
      _initializationComplete = false;
      _statusMessage = 'Retrying...';
    });
    await _initializeApp();
  }

  /// Reset app data and restart
  Future<void> _resetAndRestart() async {
    setState(() => _statusMessage = 'Resetting...');
    await Future.delayed(const Duration(seconds: 1));
    // Reset logic would happen here
    Navigator.pushReplacementNamed(context, '/onboarding-flow');
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    // Hide status bar on Android, match brand color on iOS
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: theme.colorScheme.primary,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              theme.colorScheme.primary,
              theme.colorScheme.primaryContainer,
              theme.colorScheme.secondary,
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // Animated logo section
              AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _fadeAnimation.value,
                    child: Transform.scale(
                      scale: _scaleAnimation.value,
                      child: child,
                    ),
                  );
                },
                child: _buildLogoSection(theme),
              ),

              const Spacer(flex: 1),

              // Loading indicator and status
              _buildLoadingSection(theme),

              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  /// Build logo section with app branding
  Widget _buildLogoSection(ThemeData theme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // App logo/icon
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Center(
            child: CustomIconWidget(
              iconName: 'receipt_long',
              size: 64,
              color: theme.colorScheme.primary,
            ),
          ),
        ),

        const SizedBox(height: 24),

        // App name
        Text(
          'Chalaani',
          style: theme.textTheme.headlineLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),

        const SizedBox(height: 8),

        // App tagline
        Text(
          'Invoice Maker',
          style: theme.textTheme.titleMedium?.copyWith(
            color: Colors.white.withValues(alpha: 0.9),
            fontWeight: FontWeight.w500,
            letterSpacing: 0.8,
          ),
        ),
      ],
    );
  }

  /// Build loading indicator and status message
  Widget _buildLoadingSection(ThemeData theme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Loading indicator
        SizedBox(
          width: 32,
          height: 32,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            valueColor: AlwaysStoppedAnimation<Color>(
              Colors.white.withValues(alpha: 0.9),
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Status message
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Text(
            _statusMessage,
            key: ValueKey<String>(_statusMessage),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.8),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        // Success indicator
        if (_initializationComplete) ...[
          const SizedBox(height: 12),
          CustomIconWidget(
            iconName: 'check_circle',
            size: 24,
            color: Colors.white,
          ),
        ],
      ],
    );
  }
}
