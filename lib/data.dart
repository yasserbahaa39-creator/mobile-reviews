class Fld {
  final String id, ar, en, t;
  const Fld(this.id, this.ar, this.en, [this.t = 'text']);
}

class Sec {
  final String id, ar, en;
  final List<Fld> f;
  const Sec(this.id, this.ar, this.en, this.f);
}

class Phone {
  final String id, brand, name, img;
  final Map<String, String> f;
  final List<List<String>> prices;
  final int ts;
  Phone(this.id, this.brand, this.name, this.img, this.f, this.prices, this.ts);

  String val(String k) => f[k] ?? '';

  factory Phone.fromMap(String id, Map<String, dynamic> m) {
    final s = <String, String>{};
    final raw = m['s'];
    if (raw is Map) {
      raw.forEach((k, v) {
        final t = '${v ?? ''}'.trim();
        if (t.isNotEmpty) s['$k'] = t;
      });
    }
    final pr = <List<String>>[];
    final rp = m['prices'];
    if (rp is List) {
      for (final e in rp) {
        if (e is Map) pr.add(['${e['l'] ?? ''}', '${e['p'] ?? ''}']);
      }
    }
    return Phone(id, '${m['brand'] ?? ''}', '${m['name'] ?? ''}', '${m['img'] ?? ''}', s, pr,
        (m['ts'] as num?)?.toInt() ?? 0);
  }
}

class NewsItem {
  final String id, title, body, date, img;
  final int ts;
  NewsItem(this.id, this.title, this.body, this.date, {this.img = '', this.ts = 0});

  factory NewsItem.fromMap(String id, Map<String, dynamic> m) => NewsItem(
      id, '${m['title'] ?? ''}', '${m['body'] ?? ''}', '${m['date'] ?? ''}',
      img: '${m['img'] ?? ''}', ts: (m['ts'] as num?)?.toInt() ?? 0);
}

const schema = [
  Sec('launch', 'الإطلاق', 'Launch', [Fld('date', 'تاريخ الإصدار', 'Release date', 'date')]),
  Sec('body', 'جسم الجهاز', 'Body', [Fld('dim', 'الأبعاد', 'Dimensions'), Fld('weight', 'الوزن', 'Weight'), Fld('protection', 'الحماية', 'Protection'), Fld('sim', 'الشريحة', 'SIM'), Fld('water', 'مقاومة الماء', 'Water resistance')]),
  Sec('display', 'الشاشة', 'Display', [Fld('size', 'الحجم', 'Size'), Fld('type', 'نوع الشاشة', 'Type'), Fld('res', 'الدقة', 'Resolution'), Fld('density', 'الكثافة', 'Density'), Fld('brightness', 'السطوع', 'Brightness'), Fld('refresh', 'معدل التحديث', 'Refresh rate')]),
  Sec('rear', 'الكاميرا الخلفية', 'Rear camera', [Fld('cams', 'الكاميرات', 'Cameras', 'area'), Fld('video', 'تصوير الفيديو', 'Video', 'area')]),
  Sec('front', 'الكاميرا الأمامية (السيلفي)', 'Front camera (selfie)', [Fld('cams', 'الكاميرات', 'Cameras', 'area'), Fld('video', 'تصوير الفيديو', 'Video', 'area')]),
  Sec('cpu', 'المعالجات', 'Processors', [Fld('main', 'المعالج الرئيسي', 'Main processor'), Fld('gpu', 'معالج الرسوميات', 'GPU')]),
  Sec('sensors', 'الحساسات', 'Sensors', [Fld('fp', 'بصمة الإصبع', 'Fingerprint'), Fld('types', 'أنواع الحساسات', 'Sensor types', 'area')]),
  Sec('audio', 'الصوت', 'Audio', [Fld('spk', 'مكبر الصوت', 'Loudspeaker'), Fld('jack', 'مدخل 3.5 ملم', '3.5mm jack'), Fld('dolby', 'دولبي أتموس', 'Dolby Atmos')]),
  Sec('network', 'الشبكة', 'Network', [Fld('speed', 'السرعة', 'Speed'), Fld('gen', 'الأجيال', 'Generations', 'nets')]),
  Sec('conn', 'الاتصال', 'Connectivity', [Fld('wifi', 'واي فاي', 'Wi-Fi'), Fld('bt', 'بلوتوث', 'Bluetooth'), Fld('gps', 'الموقع', 'Location (GPS)'), Fld('hotspot', 'نقطة الاتصال القريبة (Hotspot)', 'Hotspot'), Fld('nfc', 'الاتصال قريب المدى (NFC)', 'NFC'), Fld('radio', 'الراديو', 'FM radio')]),
  Sec('battery', 'البطارية', 'Battery', [Fld('cap', 'السعة', 'Capacity'), Fld('type', 'النوع', 'Type'), Fld('port', 'منفذ الشحن', 'Charging port'), Fld('wired', 'الشحن السلكي', 'Wired charging'), Fld('wireless', 'الشحن اللاسلكي', 'Wireless charging'), Fld('reverse', 'الشحن اللاسلكي العكسي', 'Reverse wireless charging')]),
  Sec('memory', 'الذاكرة', 'Memory', [Fld('ram', 'الذاكرة العشوائية', 'RAM'), Fld('storage', 'سعة التخزين', 'Storage capacity'), Fld('stype', 'نوع ذاكرة التخزين', 'Storage type'), Fld('card', 'كارت الذاكرة', 'Memory card')]),
  Sec('system', 'النظام', 'System', [Fld('os', 'نظام التشغيل', 'Operating system'), Fld('ui', 'واجهة المستخدم', 'User interface'), Fld('updates', 'دعم التحديثات', 'Update support')]),
  Sec('box', 'العلبة', 'In the box', [Fld('contents', 'المحتويات', 'Contents', 'area')]),
  Sec('colors', 'الألوان', 'Colors', [Fld('list', 'الألوان', 'Available colors', 'area')]),
  Sec('price', 'السعر', 'Price', []),
];

const brands = ['Samsung', 'Apple', 'Oppo', 'Realme', 'Xiaomi', 'OnePlus', 'Honor', 'Huawei', 'Vivo', 'Infinix'];

const tr = <String, Map<String, String>>{
  'en': {
    'app': 'Mobile Reviews', 'details': 'Details', 'phones': 'Phones', 'compare': 'Compare', 'news': 'News', 'settings': 'Settings',
    'count': 'phones', 'rel': 'Released', 'appearance': 'Appearance', 'light': 'Light', 'dark': 'Dark',
    'system': 'System default', 'language': 'Language', 'pick1': 'Choose the first phone',
    'pick2': 'Choose the second phone', 'cmpHint': 'Pick a phone to see its details, then pick another one to compare.',
    'cmpWith': 'Compare with another phone', 'reset': 'Start over', 'empty': 'No phones yet.', 'noNews': 'No news yet.',
    's_Display': 'Display', 's_RAM': 'RAM', 's_Storage': 'Internal storage', 's_Network': 'Networks',
    's_Connectivity': 'Connectivity', 's_Features': 'Other features',
  },
  'ar': {
    'app': 'مراجعة الموبايلات', 'details': 'التفاصيل', 'phones': 'الموبايلات', 'compare': 'مقارنة', 'news': 'الأخبار', 'settings': 'الإعدادات',
    'count': 'موبايل', 'rel': 'صدر', 'appearance': 'طريقة العرض', 'light': 'فاتح', 'dark': 'داكن',
    'system': 'حسب الجهاز', 'language': 'لغة التطبيق', 'pick1': 'اختار الموبايل الأول',
    'pick2': 'اختار الموبايل التاني', 'cmpHint': 'اختار موبايل عشان تشوف تفاصيله، وبعدها اختار موبايل تاني للمقارنة.',
    'cmpWith': 'قارنه بموبايل تاني', 'reset': 'ابدأ من الأول', 'empty': 'مفيش موبايلات لسه.', 'noNews': 'مفيش أخبار لسه.',
    's_Display': 'الشاشة', 's_RAM': 'الرام', 's_Storage': 'الذاكرة الداخلية', 's_Network': 'الشبكات',
    's_Connectivity': 'الاتصال', 's_Features': 'مميزات أخرى',
  },
};
