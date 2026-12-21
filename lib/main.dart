import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/theme/app_theme.dart';
import 'screens/assessment_screen.dart';
import 'screens/home_shell.dart';
import 'screens/splash_screen.dart';
import 'services/leitner_service.dart';
import 'services/profile_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  await initializeDateFormatting('id_ID');
  final preferences = await SharedPreferences.getInstance();
  runApp(
    AksaraApp(
      service: LeitnerService(preferences),
      profile: ProfileService(preferences),
    ),
  );
}

class AksaraApp extends StatefulWidget {
  const AksaraApp({
    super.key,
    required this.service,
    this.profile,
    this.splashDuration = const Duration(milliseconds: 2400),
  });

  final LeitnerService service;
  final ProfileService? profile;
  final Duration splashDuration;

  @override
  State<AksaraApp> createState() => _AksaraAppState();
}

class _AksaraAppState extends State<AksaraApp> {
  ProfileService? _fallbackProfile;

  ProfileService get _effectiveProfile =>
      widget.profile ??
      (_fallbackProfile ??= ProfileService(widget.service.preferences));

  @override
  void didUpdateWidget(covariant AksaraApp oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.profile != null && _fallbackProfile != null) {
      _fallbackProfile!.dispose();
      _fallbackProfile = null;
    }
  }

  @override
  void dispose() {
    _fallbackProfile?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<LeitnerService>.value(value: widget.service),
        ChangeNotifierProvider<ProfileService>.value(value: _effectiveProfile),
      ],
      child: MaterialApp(
        title: 'Belajar Aksara Bali',
        debugShowCheckedModeBanner: false,
        locale: const Locale('id', 'ID'),
        supportedLocales: const [Locale('id', 'ID')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: ThemeMode.light,
        home: _AppRoot(splashDuration: widget.splashDuration),
      ),
    );
  }
}

class _AppRoot extends StatefulWidget {
  const _AppRoot({required this.splashDuration});
  final Duration splashDuration;

  @override
  State<_AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<_AppRoot> {
  bool _showSplash = true;

  @override
  void initState() {
    super.initState();
    _showSplash = widget.splashDuration > Duration.zero;
  }

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileService>();
    final needsOnboarding = !profile.completedOnboarding;
    final Widget screen;
    if (_showSplash) {
      screen = SplashScreen(
        key: const ValueKey('splash'),
        requireAction: needsOnboarding,
        duration: widget.splashDuration,
        onFinished: () {
          if (mounted) setState(() => _showSplash = false);
        },
      );
    } else if (needsOnboarding) {
      screen = AssessmentScreen(
        key: const ValueKey('assessment'),
        showWelcome: false,
        onCompleted: profile.saveLevel,
      );
    } else {
      screen = const HomeShell(key: ValueKey('home'));
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: screen,
    );
  }
}
