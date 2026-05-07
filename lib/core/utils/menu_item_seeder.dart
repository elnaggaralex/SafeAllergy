import 'package:safe_allergy/services/firestore_service.dart';

class MenuItemSeeder {
  static final Map<String, List<Map<String, dynamic>>> storeMenuItems = {
    'chef-hamdy': [
      {
        'name': 'خبز فينو خالي من الجلوتين',
        'description': 'خبز طازج يومياً، آمن تماماً لمرضى حساسية القمح والجلوتين.',
        'imageUrl': 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&q=80&w=300',
        'isSafe': true,
      },
      {
        'name': 'بيتزا مارجريتا',
        'description': 'عجينة خالية من الجلوتين مع صلصة طماطم طبيعية وجبن موتزاريلا.',
        'imageUrl': 'https://images.unsplash.com/photo-1574071318508-1cdbad80ad38?auto=format&fit=crop&q=80&w=300',
        'isSafe': true,
      },
      {
        'name': 'كرواسون شوكولاتة',
        'description': 'معجنات هشة خالية من الجلوتين محشوة بشوكولاتة بلجيكية.',
        'imageUrl': 'https://images.unsplash.com/photo-1530610476181-d83430b64dcd?auto=format&fit=crop&q=80&w=300',
        'isSafe': true,
      },
    ],
    'gf-house': [
      {
        'name': 'سندوتش برجر لحم',
        'description': 'برجر لحم بقري 100% في خبز خالي من الجلوتين مع بطاطس مقلية.',
        'imageUrl': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&q=80&w=300',
        'isSafe': true,
      },
      {
        'name': 'مكرونة بشاميل',
        'description': 'مكرونة خالية من الجلوتين مع صوص بشاميل كريمي ولحم مفروم.',
        'imageUrl': 'https://images.unsplash.com/photo-1502413177829-f464122dd02a?auto=format&fit=crop&q=80&w=300',
        'isSafe': true,
      },
    ],
    'kaju': [
      {
        'name': 'آيس كريم فانيليا نباتي',
        'description': 'مصنوع من حليب الكاجو الطبيعي، خالي من الألبان واللاكتوز.',
        'imageUrl': 'https://images.unsplash.com/photo-1570197781417-0a5083004741?auto=format&fit=crop&w=300&q=80',
        'isSafe': true,
      },
      {
        'name': 'تشيز كيك بالتوت',
        'description': 'تشيز كيك نباتي بالكامل، خالي من الجلوتين والسكر المكرر.',
        'imageUrl': 'https://images.unsplash.com/photo-1533134242443-d4fd215305ad?auto=format&fit=crop&q=80&w=300',
        'isSafe': true,
      },
    ],
    'healthy-tasty': [
      {
        'name': 'بسكويت الشوفان والقرفة',
        'description': 'بسكويت مقرمش غني بالألياف، خالي من الجلوتين والزيوت المهدرجة.',
        'imageUrl': 'https://images.unsplash.com/photo-1558961363-fa8fdf82db35?auto=format&fit=crop&q=80&w=300',
        'isSafe': true,
      },
      {
        'name': 'جرانولا المكسرات',
        'description': 'خليط من الشوفان والمكسرات العضوية، محلى بعسل النحل الطبيعي.',
        'imageUrl': 'https://images.unsplash.com/photo-1517686469429-8bdb88b9f907?auto=format&fit=crop&q=80&w=300',
        'isSafe': true,
      },
    ],
    'gourmet-egypt': [
      {
        'name': 'مكرونة فوسيلي ذرة',
        'description': 'مكرونة إيطالية مستوردة مصنوعة من الذرة الصفراء، خالية من الجلوتين.',
        'imageUrl': 'https://images.unsplash.com/photo-1551462147-37885acc36f1?auto=format&fit=crop&q=80&w=300',
        'isSafe': true,
      },
      {
        'name': 'حليب لوز غير محلى',
        'description': 'حليب لوز عضوي مستورد، خالي من الألبان واللاكتوز والصويا.',
        'imageUrl': 'https://images.unsplash.com/photo-1556881286-fc6915169721?auto=format&fit=crop&q=80&w=300',
        'isSafe': true,
      },
    ],
    'bestway': [
      {
        'name': 'بسكويت أرز عضوي',
        'description': 'وجبة خفيفة مقرمشة وخفيفة، خالية من الجلوتين والدهون المشبعة.',
        'imageUrl': 'https://images.unsplash.com/photo-1627933604052-645c03a632db?auto=format&fit=crop&q=80&w=300',
        'isSafe': true,
      },
      {
        'name': 'زبدة كاجو خام',
        'description': 'زبدة مكسرات طبيعية 100% بدون أي إضافات، خالية من الصويا والألبان.',
        'imageUrl': 'https://images.unsplash.com/photo-1590080874088-eec64895b423?auto=format&fit=crop&q=80&w=300',
        'isSafe': true,
      },
    ],
  };

  static Future<void> seed() async {
    final firestore = FirestoreService();
    for (var entry in storeMenuItems.entries) {
      await firestore.seedMenuItems(entry.key, entry.value);
    }
  }
}
