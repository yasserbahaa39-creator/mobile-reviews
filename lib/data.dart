class Phone {
  final String id, brand, name, year, img;
  final List<String> v;
  final int ts;
  Phone(this.id, this.brand, this.name, this.year, this.v, {this.img = '', this.ts = 0});

  factory Phone.fromMap(String id, Map<String, dynamic> m) {
    final raw = (m['v'] as List?)?.map((e) => '${e ?? ''}').toList() ?? <String>[];
    final v = List<String>.generate(
        fields.length, (i) => i < raw.length && raw[i].trim().isNotEmpty ? raw[i] : '-');
    return Phone(id, '${m['brand'] ?? ''}', '${m['name'] ?? ''}', '${m['year'] ?? ''}', v,
        img: '${m['img'] ?? ''}', ts: (m['ts'] as num?)?.toInt() ?? 0);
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

const fields = [
  ['Display', 'Size'], ['Display', 'Type'], ['Display', 'Refresh rate'], ['Display', 'Resolution'],
  ['RAM', 'Memory'], ['RAM', 'Chipset'],
  ['Storage', 'Internal'], ['Storage', 'Card slot'],
  ['Network', 'Generations'], ['Network', 'SIM'],
  ['Connectivity', 'Wi-Fi'], ['Connectivity', 'Bluetooth'], ['Connectivity', 'NFC'], ['Connectivity', 'USB'],
  ['Features', 'Battery'], ['Features', 'Main camera'], ['Features', 'Water resistance'], ['Features', 'Extras'],
];
const sections = ['Display', 'RAM', 'Storage', 'Network', 'Connectivity', 'Features'];
const brands = ['Samsung', 'Apple', 'Oppo', 'Realme', 'Xiaomi', 'OnePlus'];

const tr = <String, Map<String, String>>{
  'en': {
    'app': 'Mobile Reviews', 'phones': 'Phones', 'compare': 'Compare', 'news': 'News', 'settings': 'Settings',
    'count': 'phones', 'rel': 'Released', 'appearance': 'Appearance', 'light': 'Light', 'dark': 'Dark',
    'system': 'System default', 'language': 'Language', 'pick1': 'Choose the first phone',
    'pick2': 'Choose the second phone', 'cmpHint': 'Pick a phone to see its details, then pick another one to compare.',
    'cmpWith': 'Compare with another phone', 'reset': 'Start over', 'empty': 'No phones yet.', 'noNews': 'No news yet.',
    's_Display': 'Display', 's_RAM': 'RAM', 's_Storage': 'Internal storage', 's_Network': 'Networks',
    's_Connectivity': 'Connectivity', 's_Features': 'Other features',
  },
  'ar': {
    'app': 'مراجعة الموبايلات', 'phones': 'الموبايلات', 'compare': 'مقارنة', 'news': 'الأخبار', 'settings': 'الإعدادات',
    'count': 'موبايل', 'rel': 'صدر', 'appearance': 'طريقة العرض', 'light': 'فاتح', 'dark': 'داكن',
    'system': 'حسب الجهاز', 'language': 'لغة التطبيق', 'pick1': 'اختار الموبايل الأول',
    'pick2': 'اختار الموبايل التاني', 'cmpHint': 'اختار موبايل عشان تشوف تفاصيله، وبعدها اختار موبايل تاني للمقارنة.',
    'cmpWith': 'قارنه بموبايل تاني', 'reset': 'ابدأ من الأول', 'empty': 'مفيش موبايلات لسه.', 'noNews': 'مفيش أخبار لسه.',
    's_Display': 'الشاشة', 's_RAM': 'الرام', 's_Storage': 'الذاكرة الداخلية', 's_Network': 'الشبكات',
    's_Connectivity': 'الاتصال', 's_Features': 'مميزات أخرى',
  },
};
