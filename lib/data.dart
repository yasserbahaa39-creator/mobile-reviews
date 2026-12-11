class Phone {
  final String id, brand, name, year, img;
  final List<String> v;
  Phone(this.id, this.brand, this.name, this.year, String specs, {this.img = ''})
      : v = specs.split('|');
}

class NewsItem {
  final String title, body, date, img;
  const NewsItem(this.title, this.body, this.date, {this.img = ''});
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

// Sample data (phase 1). Phase 2 replaces this with Firebase.
final phones = <Phone>[
  Phone('s0', 'Samsung', 'Galaxy S25 Ultra', '2025', '6.9 in|Dynamic AMOLED 2X|120 Hz|1440 x 3120|12 GB|Snapdragon 8 Elite for Galaxy|256 GB / 512 GB / 1 TB|No|2G / 3G / 4G / 5G|Nano-SIM + eSIM|Wi-Fi 7|5.4|Yes|Type-C 3.2|5000 mAh, 45W|200 MP|IP68|S Pen'),
  Phone('s1', 'Samsung', 'Galaxy S25', '2025', '6.2 in|Dynamic AMOLED 2X|120 Hz|1080 x 2340|12 GB|Snapdragon 8 Elite for Galaxy|128 GB / 256 GB / 512 GB|No|2G / 3G / 4G / 5G|Nano-SIM + eSIM|Wi-Fi 7|5.4|Yes|Type-C 3.2|4000 mAh, 25W|50 MP|IP68|-'),
  Phone('s2', 'Apple', 'iPhone 16 Pro', '2024', '6.3 in|LTPO Super Retina XDR OLED|120 Hz|1206 x 2622|8 GB|Apple A18 Pro|128 GB / 256 GB / 512 GB / 1 TB|No|2G / 3G / 4G / 5G|Nano-SIM + eSIM|Wi-Fi 7|5.3|Yes|Type-C 3.0|-|48 MP|IP68|Camera Control'),
  Phone('s3', 'Oppo', 'Find X8 Pro', '2024', '6.78 in|LTPO AMOLED|120 Hz|1264 x 2780|12 GB / 16 GB|Dimensity 9400|256 GB / 512 GB|No|2G / 3G / 4G / 5G|Dual Nano-SIM|Wi-Fi 7|5.4|Yes|Type-C 3.2|5910 mAh, 80W|50 MP|IP68 / IP69|-'),
  Phone('s4', 'Realme', 'GT 7 Pro', '2024', '6.78 in|LTPO AMOLED|120 Hz|1264 x 2780|12 GB / 16 GB|Snapdragon 8 Elite|256 GB / 512 GB / 1 TB|No|2G / 3G / 4G / 5G|Dual Nano-SIM|Wi-Fi 7|5.4|Yes|Type-C 3.2|6500 mAh, 120W|50 MP|IP68 / IP69|-'),
  Phone('s5', 'Xiaomi', 'Xiaomi 15', '2024', '6.36 in|LTPO AMOLED|120 Hz|1200 x 2670|12 GB|Snapdragon 8 Elite|256 GB / 512 GB|No|2G / 3G / 4G / 5G|Dual Nano-SIM|Wi-Fi 7|5.4|Yes|Type-C 3.2|5240 mAh, 90W|50 MP|IP68|-'),
  Phone('s6', 'OnePlus', 'OnePlus 13', '2024', '6.82 in|LTPO AMOLED|120 Hz|1440 x 3168|12 GB / 16 GB / 24 GB|Snapdragon 8 Elite|256 GB / 512 GB / 1 TB|No|2G / 3G / 4G / 5G|Dual Nano-SIM|Wi-Fi 7|5.4|Yes|Type-C 3.2|6000 mAh, 100W|50 MP|IP68 / IP69|-'),
];

const news = <NewsItem>[
  NewsItem('خبر تجريبي: إضافة Galaxy S25 Ultra', 'ده خبر تجريبي. هنا هتظهر أخبار الموبايلات اللي هتنزلها من لوحة التحكم.', '2026-12-01'),
  NewsItem('خبر تجريبي: قارن بين أي موبايلين', 'افتح تابة المقارنة، اختار موبايل، وبعدها اختار موبايل تاني.', '2026-11-28'),
];

const tr = <String, Map<String, String>>{
  'en': {
    'app': 'Mobile Reviews', 'phones': 'Phones', 'compare': 'Compare', 'news': 'News', 'settings': 'Settings',
    'count': 'phones', 'rel': 'Released', 'appearance': 'Appearance', 'light': 'Light', 'dark': 'Dark',
    'system': 'System default', 'language': 'Language', 'pick1': 'Choose the first phone',
    'pick2': 'Choose the second phone', 'cmpHint': 'Pick a phone to see its details, then pick another one to compare.',
    'cmpWith': 'Compare with another phone', 'reset': 'Start over', 'empty': 'No phones yet.',
    's_Display': 'Display', 's_RAM': 'RAM', 's_Storage': 'Internal storage', 's_Network': 'Networks',
    's_Connectivity': 'Connectivity', 's_Features': 'Other features',
  },
  'ar': {
    'app': 'مراجعة الموبايلات', 'phones': 'الموبايلات', 'compare': 'مقارنة', 'news': 'الأخبار', 'settings': 'الإعدادات',
    'count': 'موبايل', 'rel': 'صدر', 'appearance': 'طريقة العرض', 'light': 'فاتح', 'dark': 'داكن',
    'system': 'حسب الجهاز', 'language': 'لغة التطبيق', 'pick1': 'اختار الموبايل الأول',
    'pick2': 'اختار الموبايل التاني', 'cmpHint': 'اختار موبايل عشان تشوف تفاصيله، وبعدها اختار موبايل تاني للمقارنة.',
    'cmpWith': 'قارنه بموبايل تاني', 'reset': 'ابدأ من الأول', 'empty': 'مفيش موبايلات لسه.',
    's_Display': 'الشاشة', 's_RAM': 'الرام', 's_Storage': 'الذاكرة الداخلية', 's_Network': 'الشبكات',
    's_Connectivity': 'الاتصال', 's_Features': 'مميزات أخرى',
  },
};
