import 'package:chalaani/presentation/analytics_dashboard/analytics_dashboard.dart';
import 'package:chalaani/presentation/backup_management/backup_management.dart';
import 'package:chalaani/presentation/business_profile_setup/business_profile_setup.dart';
import 'package:chalaani/presentation/client_management/client_management.dart';
import 'package:chalaani/presentation/create_invoice/create_invoice.dart';
import 'package:chalaani/presentation/dashboard/dashboard.dart';
import 'package:chalaani/presentation/invoice_preview/invoice_preview.dart';
import 'package:chalaani/presentation/onboarding_flow/onboarding_flow.dart';
import 'package:chalaani/presentation/rewards_center/rewards_center.dart';
import 'package:chalaani/presentation/settings/settings.dart';
import 'package:chalaani/presentation/splash_screen/splash_screen.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const String initial = '/';
  static const String settings = '/settings';
  static const String clientManagement = '/client-management';
  static const String splash = '/splash-screen';
  static const String createInvoice = '/create-invoice';
  static const String rewardsCenter = '/rewards-center';
  static const String dashboard = '/dashboard';
  static const String businessProfileSetup = '/business-profile-setup';
  static const String onboardingFlow = '/onboarding-flow';
  static const String invoicePreview = '/invoice-preview';
  static const String backupManagement = '/backup-management';
  static const String analyticsDashboard = '/analytics-dashboard';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    settings: (context) => const Settings(),
    clientManagement: (context) => const ClientManagement(),
    splash: (context) => const SplashScreen(),
    createInvoice: (context) => const CreateInvoice(),
    rewardsCenter: (context) => const RewardsCenter(),
    dashboard: (context) => const Dashboard(),
    businessProfileSetup: (context) => const BusinessProfileSetup(),
    onboardingFlow: (context) => const OnboardingFlow(),
    invoicePreview: (context) => const InvoicePreview(),
    backupManagement: (context) => const BackupManagement(),
    analyticsDashboard: (context) => const AnalyticsDashboard(),
  };
}
