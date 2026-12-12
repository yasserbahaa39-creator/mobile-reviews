import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'data.dart';
import 'main.dart';

Widget backBtn(BuildContext c) => Padding(
      padding: const EdgeInsetsDirectional.only(start: 12),
      child: IconButton.filledTonal(
        onPressed: () => Navigator.pop(c),
        icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
        style: IconButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );

AppBar bar(BuildContext c, String title, {bool back = false}) => AppBar(
      leading: back ? backBtn(c) : null,
      leadingWidth: back ? 64 : null,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
    );

final _cache = <String, Uint8List>{};
ImageProvider? imgProv(String s) {
  if (s.isEmpty) return null;
  if (s.startsWith('http')) return NetworkImage(s);
  try {
    return MemoryImage(_cache.putIfAbsent(s, () => base64Decode(s)));
  } catch (_) {
    return null;
  }
}

class Thumb extends StatelessWidget {
  const Thumb(this.p, {super.key, this.w = 56, this.h = 74});
  final Phone p;
  final double w, h;
  @override
  Widget build(BuildContext c) {
    final icon = Icon(Icons.smartphone_rounded, size: w * .5);
    final pr = imgProv(p.img);
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: w,
        height: h,
        color: Theme.of(c).colorScheme.surfaceContainerHighest,
        child: pr == null ? icon : Image(image: pr, fit: BoxFit.contain, errorBuilder: (_, __, ___) => icon),
      ),
    );
  }
}

class PhoneTile extends StatelessWidget {
  const PhoneTile(this.s, this.p, this.onTap, {super.key});
  final AppState s;
  final Phone p;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext c) => Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(children: [
              Thumb(p),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p.name, style: Theme.of(c).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  Text([p.brand, p.val('launch_date'), p.val('memory_ram')].where((e) => e.isNotEmpty).join(' · '),
                      style: Theme.of(c).textTheme.bodySmall),
                ]),
              ),
            ]),
          ),
        ),
      );
}

class PhoneHero extends StatelessWidget {
  const PhoneHero(this.p, {super.key});
  final Phone p;
  @override
  Widget build(BuildContext c) {
    Widget chip(String t) => Container(
          margin: const EdgeInsetsDirectional.only(end: 6, top: 6),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(99)),
          child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 12)),
        );
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(colors: [Color(0xFF0B4FD1), Color(0xFF06B6D4)]),
      ),
      child: Row(children: [
        Thumb(p, w: 84, h: 110),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p.name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            Text([p.brand, p.val('launch_date')].where((e) => e.isNotEmpty).join(' · '),
                style: const TextStyle(color: Colors.white70)),
            Wrap(children: [
              for (final k in ['display_size', 'memory_ram', 'memory_storage'])
                if (p.val(k).isNotEmpty) chip(p.val(k)),
            ]),
          ]),
        ),
      ]),
    );
  }
}

class SpecCard extends StatelessWidget {
  const SpecCard(this.title, this.rows, {super.key});
  final String title;
  final List<Widget> rows;
  @override
  Widget build(BuildContext c) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(c).colorScheme.primary)),
            const SizedBox(height: 4),
            ...rows,
          ]),
        ),
      );
}

Widget kvRow(String l, String v) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(flex: 2, child: Text(l, style: const TextStyle(color: Colors.grey))),
        const SizedBox(width: 14),
        Expanded(flex: 3, child: Text(v, textAlign: TextAlign.end)),
      ]),
    );

List<Widget> specCards(AppState s, Phone p) {
  final out = <Widget>[];
  for (final sec in schema) {
    final rows = <Widget>[];
    if (sec.id == 'price') {
      for (final r in p.prices) {
        rows.add(kvRow(r[0], r[1]));
      }
    } else {
      for (final x in sec.f) {
        final v = p.val('${sec.id}_${x.id}');
        if (v.isNotEmpty) rows.add(kvRow(s.name(x.ar, x.en), v));
      }
    }
    if (rows.isNotEmpty) out.add(SpecCard(s.name(sec.ar, sec.en), rows));
  }
  return out;
}

List<Widget> compareCards(AppState s, Phone a, Phone b) {
  String pv(Phone p) => p.prices.map((r) => '${r[0]}: ${r[1]}').join('\n');
  Widget cell(BuildContext c, String t, bool diff) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: diff ? Theme.of(c).colorScheme.primaryContainer : null,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(t.isEmpty ? '-' : t),
        ),
      );
  final out = <Widget>[
    Row(children: [
      for (final p in [a, b])
        Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(children: [
                Thumb(p),
                const SizedBox(height: 6),
                Text(p.name, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(p.brand, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ]),
            ),
          ),
        ),
    ]),
  ];
  for (final sec in schema) {
    final rows = <List<String>>[];
    if (sec.id == 'price') {
      rows.add([s.name(sec.ar, sec.en), pv(a), pv(b)]);
    } else {
      for (final x in sec.f) {
        rows.add([s.name(x.ar, x.en), a.val('${sec.id}_${x.id}'), b.val('${sec.id}_${x.id}')]);
      }
    }
    final shown = rows.where((r) => r[1].isNotEmpty || r[2].isNotEmpty).toList();
    if (shown.isEmpty) continue;
    out.add(SpecCard(s.name(sec.ar, sec.en), [
      for (final r in shown)
        Builder(
          builder: (c) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(r[0], style: const TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 4),
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                cell(c, r[1], r[1] != r[2]),
                const SizedBox(width: 8),
                cell(c, r[2], r[1] != r[2]),
              ]),
            ]),
          ),
        ),
    ]));
  }
  return out;
}

// ---------- Phones tab ----------
class PhonesTab extends StatelessWidget {
  const PhonesTab(this.s, {super.key});
  final AppState s;
  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: bar(c, s.t('phones')),
        body: GridView.count(
          padding: const EdgeInsets.all(16),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            for (var i = 0; i < brands.length; i++)
              Material(
                color: i == 0 ? Theme.of(c).colorScheme.primary : Theme.of(c).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => BrandScreen(s, brands[i]))),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(brands[i],
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: i == 0 ? Theme.of(c).colorScheme.onPrimary : null)),
                      Text('${s.phones.where((p) => p.brand == brands[i]).length} ${s.t('count')}',
                          style: TextStyle(color: i == 0 ? Theme.of(c).colorScheme.onPrimary : Colors.grey)),
                    ]),
                  ),
                ),
              ),
          ],
        ),
      );
}

class BrandScreen extends StatelessWidget {
  const BrandScreen(this.s, this.brand, {super.key});
  final AppState s;
  final String brand;
  @override
  Widget build(BuildContext c) => ListenableBuilder(listenable: s, builder: (c, _) {
    final list = s.phones.where((p) => p.brand == brand).toList();
    return Scaffold(
      appBar: bar(c, brand, back: true),
      body: list.isEmpty
          ? Center(child: Text(s.t('empty')))
          : ListView(padding: const EdgeInsets.all(16), children: [
              for (final p in list)
                PhoneTile(s, p, () => Navigator.push(c, MaterialPageRoute(builder: (_) => PhoneScreen(s, p)))),
            ]),
    );
  });
}

class PhoneScreen extends StatelessWidget {
  const PhoneScreen(this.s, this.p, {super.key});
  final AppState s;
  final Phone p;
  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: bar(c, p.name, back: true),
        body: ListView(padding: const EdgeInsets.all(16), children: [PhoneHero(p), ...specCards(s, p)]),
      );
}

// ---------- Compare tab ----------
class CompareTab extends StatefulWidget {
  const CompareTab(this.s, {super.key});
  final AppState s;
  @override
  State<CompareTab> createState() => _CompareTabState();
}

class _CompareTabState extends State<CompareTab> {
  Phone? a, b;

  Future<void> pick(bool first) async {
    final r = await Navigator.push<Phone>(
        context, MaterialPageRoute(builder: (_) => PickScreen(widget.s, first ? null : a)));
    if (r == null) return;
    setState(() => first ? a = r : b = r);
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.s;
    final reset = FilledButton.tonal(
        onPressed: () => setState(() => a = b = null), child: Text(s.t('reset')));
    final List<Widget> body;
    if (a == null) {
      body = [
        Text(s.t('cmpHint')),
        const SizedBox(height: 16),
        FilledButton(onPressed: () => pick(true), child: Text(s.t('pick1'))),
      ];
    } else if (b == null) {
      body = [
        PhoneHero(a!),
        FilledButton(onPressed: () => pick(false), child: Text(s.t('cmpWith'))),
        const SizedBox(height: 8),
        reset,
        const SizedBox(height: 12),
        ...specCards(s, a!),
      ];
    } else {
      body = [...compareCards(s, a!, b!), reset];
    }
    return Scaffold(appBar: bar(context, s.t('compare')), body: ListView(padding: const EdgeInsets.all(16), children: body));
  }
}

class PickScreen extends StatelessWidget {
  const PickScreen(this.s, this.exclude, {super.key});
  final AppState s;
  final Phone? exclude;
  @override
  Widget build(BuildContext c) => ListenableBuilder(
        listenable: s,
        builder: (c, _) => Scaffold(
          appBar: bar(c, s.t(exclude == null ? 'pick1' : 'pick2'), back: true),
          body: ListView(padding: const EdgeInsets.all(16), children: [
            for (final p in s.phones.where((p) => p.id != exclude?.id)) PhoneTile(s, p, () => Navigator.pop(c, p)),
          ]),
        ),
      );
}

// ---------- News tab ----------
class NewsTab extends StatelessWidget {
  const NewsTab(this.s, {super.key});
  final AppState s;
  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: bar(c, s.t('news')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          if (s.news.isEmpty) Text(s.t('noNews')),
          for (final n in s.news)
            Card(
              clipBehavior: Clip.antiAlias,
              margin: const EdgeInsets.only(bottom: 14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (imgProv(n.img) != null) Image(image: imgProv(n.img)!, height: 180, width: double.infinity, fit: BoxFit.cover),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(n.date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(height: 4),
                    Text(n.title, style: Theme.of(c).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text(n.body),
                  ]),
                ),
              ]),
            ),
        ]),
      );
}

// ---------- Settings tab ----------
class SettingsTab extends StatelessWidget {
  const SettingsTab(this.s, {super.key});
  final AppState s;

  Widget opt(BuildContext c, String label, bool on, VoidCallback f) => Card(
        child: ListTile(
          title: Text(label),
          trailing: Icon(on ? Icons.radio_button_checked : Icons.radio_button_off,
              color: on ? Theme.of(c).colorScheme.primary : null),
          onTap: f,
        ),
      );

  Widget head(BuildContext c, String t) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
        child: Text(t, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w600)),
      );

  @override
  Widget build(BuildContext c) => ListenableBuilder(
        listenable: s,
        builder: (_, __) => Scaffold(
          appBar: bar(c, s.t('settings')),
          body: ListView(padding: const EdgeInsets.all(16), children: [
            head(c, s.t('language')),
            opt(c, 'العربية', s.lang == 'ar', () => s.setLang('ar')),
            opt(c, 'English', s.lang == 'en', () => s.setLang('en')),
            head(c, s.t('appearance')),
            opt(c, s.t('light'), s.theme == 'light', () => s.setTheme('light')),
            opt(c, s.t('dark'), s.theme == 'dark', () => s.setTheme('dark')),
            opt(c, s.t('system'), s.theme == 'system', () => s.setTheme('system')),
            if (s.status.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(s.status, style: const TextStyle(color: Colors.red, fontSize: 12)),
              ),
          ]),
        ),
      );
}
