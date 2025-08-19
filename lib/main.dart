import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:impulse_mind/service/session_tracking_service.dart';
import 'package:provider/provider.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
//import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:uni_links/uni_links.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'index.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  usePathUrlStrategy();

  await FlutterFlowTheme.initialize();

  final appState = FFAppState();
  await appState.initializePersistedState();
  await SessionTrackingService().startSession();

  try {
    await Purchases.configure(
      PurchasesConfiguration('appl_CjvoVhJwDayXdnkOQYjBAhhvDsm'),
    );

    Purchases.setLogLevel(LogLevel.debug);

    // 👇 Confirm it's initialized by calling getCustomerInfo
    final customerInfo = await Purchases.getCustomerInfo();
    print("✅ RevenueCat initialized successfully. Customer ID: ${customerInfo.originalAppUserId}");
    print("✅ RevenueCat initialized successfully. Customer ID: ${customerInfo.entitlements}");
    print("✅ RevenueCat initialized successfully. Customer ID: ${customerInfo.activeSubscriptions}");
    print("✅ RevenueCat initialized successfully. Customer ID: ${customerInfo.allExpirationDates}");
    print("✅ RevenueCat initialized successfully. Customer ID: ${customerInfo.allPurchaseDates}");
    print("✅ RevenueCat initialized successfully. Customer ID: ${customerInfo.allPurchasedProductIdentifiers}");
    print("✅ RevenueCat initialized successfully. Customer ID: ${customerInfo.latestExpirationDate}");
    print("✅ RevenueCat initialized successfully. Customer ID: ${customerInfo.originalPurchaseDate}");
    print("✅ RevenueCat initialized successfully. Customer ID: ${customerInfo.firstSeen}");
    print("✅ RevenueCat initialized successfully. Customer ID: ${customerInfo.managementURL}");
    print("✅ RevenueCat initialized successfully. Customer ID: ${customerInfo.originalApplicationVersion}");
  } catch (e) {
    print("❌ RevenueCat initialization failed: $e");
  }

  runApp(ChangeNotifierProvider(
    create: (context) => appState,
    child: MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();

  static _MyAppState of(BuildContext context) => context.findAncestorStateOfType<_MyAppState>()!;
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  ThemeMode _themeMode = FlutterFlowTheme.themeMode;

  late AppStateNotifier _appStateNotifier;
  late GoRouter _router;

  String getRoute([RouteMatch? routeMatch]) {
    final RouteMatch lastMatch = routeMatch ?? _router.routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList =
        lastMatch is ImperativeRouteMatch ? lastMatch.matches : _router.routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }

  List<String> getRouteStack() =>
      _router.routerDelegate.currentConfiguration.matches.map((e) => getRoute(e)).toList();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _appStateNotifier = AppStateNotifier.instance;
    _router = createRouter(_appStateNotifier);
    _listenDeepLinks(); // <-- Add this
    _logStats();
  }

  void _listenDeepLinks() {
    uriLinkStream.listen((Uri? uri) {
      if (uri != null && uri.path == '/BlockScreen') {
        appNavigatorKey.currentState?.pushNamed('/BlockScreen');
      }
    });
  }

  void _logStats() async {
    final stats = await SessionTrackingService().getTodayStats();
    print("Session count: ${stats['count']}, Total duration: ${stats['duration']}s");
  }

  @override
  void dispose() {
    SessionTrackingService().endSession();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.detached) {
      SessionTrackingService().endSession(); // ✅ Jab user background me jaye
    } else if (state == AppLifecycleState.resumed) {
      SessionTrackingService().startSession(); // ✅ Jab user app me wapas aaye
    }
  }

  void setThemeMode(ThemeMode mode) => safeSetState(() {
        _themeMode = mode;
        FlutterFlowTheme.saveThemeMode(mode);
      });

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Impulse Mind',
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en', '')],
      theme: ThemeData(
        brightness: Brightness.light,
        useMaterial3: false,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: false,
      ),
      themeMode: _themeMode,
      routerConfig: _router,
    );
  }
}

class NavBarPage extends StatefulWidget {
  NavBarPage({
    Key? key,
    this.initialPage,
    this.page,
    this.disableResizeToAvoidBottomInset = false,
  }) : super(key: key);

  final String? initialPage;
  final Widget? page;
  final bool disableResizeToAvoidBottomInset;

  @override
  _NavBarPageState createState() => _NavBarPageState();
}

class _NavBarPageState extends State<NavBarPage> {
  String _currentPageName = 'HomePage';
  late Widget? _currentPage;

  final tabs = {
    'HomePage': const HomePageWidget(),
    'SettingsPage': const SettingsPageWidget(),
  };

  @override
  void initState() {
    super.initState();
    _currentPageName = widget.initialPage ?? _currentPageName;
    _currentPage = widget.page;
    SessionTrackingService().startScreen(_currentPageName); // start first screen session
  }

  void _onTabTapped(int index) {
    final newPageName = tabs.keys.toList()[index];

    if (newPageName != _currentPageName) {
      SessionTrackingService().pauseScreen(_currentPageName);
      if (SessionTrackingService().hasScreenBeenStarted(newPageName)) {
        SessionTrackingService().resumeScreen(newPageName);
      } else {
        SessionTrackingService().startScreen(newPageName);
      }
      setState(() {
        _currentPageName = newPageName;
        _currentPage = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = tabs.keys.toList().indexOf(_currentPageName);

    return Scaffold(
      resizeToAvoidBottomInset: !widget.disableResizeToAvoidBottomInset,
      body: _currentPage ?? tabs[_currentPageName],
      bottomNavigationBar: Visibility(
        visible: responsiveVisibility(
          context: context,
          tablet: false,
          tabletLandscape: false,
          desktop: false,
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: _onTabTapped,
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          selectedItemColor: FlutterFlowTheme.of(context).primary,
          unselectedItemColor: FlutterFlowTheme.of(context).secondaryText,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded, size: 35.0),
              label: 'Home',
              tooltip: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_sharp, size: 35.0),
              label: 'Settings',
              tooltip: '',
            )
          ],
        ),
      ),
    );
  }
}

//
// 6. Apple Shortcuts (iOS)
// Add “Start Focus Session” shortcut
//
// Handle shortcut trigger in app
//
// UI to manage shortcuts
