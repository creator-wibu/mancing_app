import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../core/theme/app_theme.dart';
import '../features/landing/pages/landing_page.dart';
import '../features/home/pages/home_page.dart';
import '../features/collection/pages/collection_page.dart';
import '../features/tickets/pages/tickets_page.dart';
import '../features/scan/pages/scan_page.dart';
import '../features/about/pages/about_page.dart';
import '../features/profile/pages/profile_page.dart';

class MancingApp extends StatefulWidget {
  const MancingApp({super.key});

  @override
  State<MancingApp> createState() => _MancingAppState();
}

class _MancingAppState extends State<MancingApp> {
  bool _showLandingPage = true;

  void _navigateToHome() {
    setState(() {
      _showLandingPage = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Monas Xplore',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('id', 'ID'),
      ],
      home: _showLandingPage
          ? LandingPage(onGetStarted: _navigateToHome)
          : const HomePage(),
      onGenerateRoute: (RouteSettings settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const HomePage());
          case '/collection':
            return MaterialPageRoute(builder: (_) => const CollectionPage());
          case '/tickets':
            return MaterialPageRoute(builder: (_) => const TicketsPage());
          case '/scan':
            return MaterialPageRoute(builder: (_) => const ScanPage());
          case '/about':
            return MaterialPageRoute(builder: (_) => const AboutPage());
          case '/profile':
            return MaterialPageRoute(builder: (_) => const ProfilePage());
          default:
            return MaterialPageRoute(
              builder: (_) => Scaffold(
                body: Center(
                  child: Text('No route defined for ${settings.name}'),
                ),
              ),
            );
        }
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
