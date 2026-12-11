import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data.dart';
import 'screens.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(App(AppState(prefs)));
}

class AppState extends ChangeNotifier {
  AppState(this.prefs)
      : lang = prefs.getString('lang') ?? 'ar',
        theme = prefs.getString('theme') ?? 'system';
  final SharedPreferences prefs;
  String lang, theme;

  String t(String k) => tr[lang]![k] ?? tr['en']![k] ?? k;
  bool get rtl => lang == 'ar';
  ThemeMode get mode => theme == 'light'
      ? ThemeMode.light
      : theme == 'dark'
          ? ThemeMode.dark
          : ThemeMode.system;

  void setLang(String v) {
    lang = v;
    prefs.setString('lang', v);
    notifyListeners();
  }

  void setTheme(String v) {
    theme = v;
    prefs.setString('theme', v);
    notifyListeners();
  }
}

class App extends StatelessWidget {
  const App(this.s, {super.key});
  final AppState s;

  ThemeData _theme(Brightness b) => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0A7FD1), brightness: b),
      );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: s,
        builder: (_, __) => MaterialApp(
          title: s.t('app'),
          debugShowCheckedModeBanner: false,
          themeMode: s.mode,
          theme: _theme(Brightness.light),
          darkTheme: _theme(Brightness.dark),
          builder: (_, child) => Directionality(
            textDirection: s.rtl ? TextDirection.rtl : TextDirection.ltr,
            child: child!,
          ),
          home: Home(s),
        ),
      );
}

class Home extends StatefulWidget {
  const Home(this.s, {super.key});
  final AppState s;
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int i = 0;

  @override
  Widget build(BuildContext context) {
    final s = widget.s;
    final tabs = [PhonesTab(s), CompareTab(s), NewsTab(s), SettingsTab(s)];
    return Scaffold(
      body: IndexedStack(index: i, children: tabs),
      bottomNavigationBar: NavigationBar(
        selectedIndex: i,
        onDestinationSelected: (v) => setState(() => i = v),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.smartphone_rounded), label: s.t('phones')),
          NavigationDestination(icon: const Icon(Icons.compare_arrows_rounded), label: s.t('compare')),
          NavigationDestination(icon: const Icon(Icons.newspaper_rounded), label: s.t('news')),
          NavigationDestination(icon: const Icon(Icons.settings_rounded), label: s.t('settings')),
        ],
      ),
    );
  }
}
