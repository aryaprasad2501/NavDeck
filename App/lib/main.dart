import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:provider/provider.dart';
import 'data/app_database.dart';
import 'data/study_repository.dart';
import 'screens/home_screen.dart';
import 'screens/library_manage_screen.dart';
import 'screens/my_lists_screen.dart';
import 'screens/study_setup_screen.dart';
import 'screens/subjects_chapters_screen.dart';
import 'services/package_service.dart';
import 'state/app_state.dart';
import 'theme/navdeck_theme.dart';
import 'widgets/tulip_motif.dart';

Future<void> main() async {
  final startupWatch = Stopwatch()..start();
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  try {
    await pdfrxFlutterInitialize(dismissPdfiumWasmWarnings: true);
  } catch (_) {}

  final appDb = AppDatabase();
  final repository = StudyRepository(appDb);
  final packageService = PackageService();
  final appState = AppState(
    repository: repository,
    packageService: packageService,
  );
  await appState.initialize();
  startupWatch.stop();
  debugPrint('NAVDECK_METRIC startup_init_ms=${startupWatch.elapsedMilliseconds}');

  runApp(
    ChangeNotifierProvider<AppState>.value(
      value: appState,
      child: const NavDeckApp(),
    ),
  );
}

class NavDeckApp extends StatelessWidget {
  const NavDeckApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    return MaterialApp(
      title: 'NavDeck',
      debugShowCheckedModeBanner: false,
      themeMode: appState.themeMode,
      theme: NavDeckTheme.lightTheme(),
      darkTheme: NavDeckTheme.darkTheme(),
      home: const MainNavigationShell(),
    );
  }
}

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final selectedIndex = appState.shellTab;

    final pages = <Widget>[
      HomeScreen(onNavigateTab: (idx) => appState.setShellTab(idx)),
      const SubjectsChaptersScreen(),
      const StudySetupScreen(),
      const MyListsScreen(),
      const LibraryManageScreen(),
    ];

    return PopScope(
      canPop: selectedIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && selectedIndex != 0) {
          appState.setShellTab(0);
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: selectedIndex,
          children: pages,
        ),
        bottomNavigationBar: FloatingWaveNavBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: (idx) => appState.setShellTab(idx),
        ),
      ),
    );
  }
}
