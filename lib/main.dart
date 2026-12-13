import 'dart:ui' show ImageFilter;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data.dart';
import 'screens.dart';

const firebaseOptions = FirebaseOptions(
  apiKey: 'AIzaSyBbtQ8H9P4OH_eH5pQ72pa7UNfGd9yW9N8',
  appId: '1:267103695678:android:52b9ad154bfbab2fdc726f',
  messagingSenderId: '267103695678',
  projectId: 'mobile-reviews-d8ebc',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final s = AppState(prefs);
  runApp(App(s));
  s.init();
}

class AppState extends ChangeNotifier {
  AppState(this.prefs)
      : lang = prefs.getString('lang') ?? 'ar',
        theme = prefs.getString('theme') ?? 'system';
  final SharedPreferences prefs;
  String lang, theme;
  String status = '';
  List<Phone> phones = [];
  List<NewsItem> news = [];

  String t(String k) => tr[lang]![k] ?? tr['en']![k] ?? k;
  bool get rtl => lang == 'ar';
  String name(String ar, String en) => lang == 'ar' ? ar : en;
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

  void _err(Object e) {
    status = '$e';
    notifyListeners();
  }

  Future<void> init() async {
    try {
      await Firebase.initializeApp(options: firebaseOptions);
      final db = FirebaseFirestore.instance;
      db.collection('phones').snapshots().listen((q) {
        phones = q.docs.map((d) => Phone.fromMap(d.id, d.data())).toList()
          ..sort((a, b) => b.ts.compareTo(a.ts));
        notifyListeners();
      }, onError: _err);
      db.collection('news').snapshots().listen((q) {
        news = q.docs.map((d) => NewsItem.fromMap(d.id, d.data())).toList()
          ..sort((a, b) => b.ts.compareTo(a.ts));
        notifyListeners();
      }, onError: _err);
      final m = FirebaseMessaging.instance;
      await m.requestPermission();
      await m.subscribeToTopic('all');
    } catch (e) {
      _err(e);
    }
  }
}

class App extends StatelessWidget {
  const App(this.s, {super.key});
  final AppState s;

  ThemeData _theme(Brightness b) => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0A7FD1), brightness: b),
        scaffoldBackgroundColor: Colors.transparent,
        pageTransitionsTheme: const PageTransitionsTheme(builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        }),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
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
    final dark = Theme.of(context).brightness == Brightness.dark;
    final tabs = [PhonesTab(s), CompareTab(s), NewsTab(s), SettingsTab(s)];
    return GlassPage(
      body: IndexedStack(index: i, children: tabs),
      bottom: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: NavigationBar(
            backgroundColor: dark ? Colors.white.withValues(alpha: .07) : Colors.white.withValues(alpha: .55),
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            selectedIndex: i,
            onDestinationSelected: (v) => setState(() => i = v),
            destinations: [
              NavigationDestination(icon: const Icon(Icons.smartphone_rounded), label: s.t('phones')),
              NavigationDestination(icon: const Icon(Icons.compare_arrows_rounded), label: s.t('compare')),
              NavigationDestination(icon: const Icon(Icons.newspaper_rounded), label: s.t('news')),
              NavigationDestination(icon: const Icon(Icons.settings_rounded), label: s.t('settings')),
            ],
          ),
        ),
      ),
    );
  }
}
