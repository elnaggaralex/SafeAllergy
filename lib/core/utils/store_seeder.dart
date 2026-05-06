import 'package:safe_allergy/services/firestore_service.dart';

class StoreSeeder {
  static final List<Map<String, dynamic>> stores = [
    {
      'id': 'chef-hamdy',
      'title': 'شيف حمدي خالي من الجلوتين',
      'rating': '4.8',
      'imageUrl': 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&q=80&w=400',
      'description': 'أول مخبز متخصص في المنتجات الخالية من الجلوتين في مصر. يقدم الخبز الطازج، البيتزا، والحلويات الآمنة تماماً لمرضى حساسية القمح.',
      'phone': '+201090173811',
      'addresses': [
        {
          'description': 'الزيتون، القاهرة',
          'latitude': 30.1032,
          'longitude': 31.3115
        },
        {
          'description': 'المعادي، القاهرة',
          'latitude': 29.9602,
          'longitude': 31.2569
        }
      ]
    },
    {
      'id': 'gf-house',
      'title': 'ذا جلوتين فري هاوس',
      'rating': '4.7',
      'imageUrl': 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&q=80&w=400',
      'description': 'مطعم متخصص يقدم وجبات خالية من الجلوتين تشمل البيتزا والسندوتشات والوجبات الخفيفة الآمنة دون مخاطر التلوث الخلطي.',
      'addresses': [
        {
          'description': 'التجمع الخامس، القاهرة الجديدة',
          'latitude': 30.0271,
          'longitude': 31.4913
        }
      ]
    },
    {
      'id': 'kaju',
      'title': 'كاجو (KAJU)',
      'rating': '4.9',
      'imageUrl': 'https://images.unsplash.com/photo-1543353071-873f17a7a088?auto=format&fit=crop&q=80&w=400',
      'description': 'منتجات نباتية، خالية من الجلوتين والألبان. متخصصون في الحلويات الصحية والمنتجات الأساسية الطبيعية.',
      'addresses': [
        {
          'description': 'المعادي، القاهرة',
          'latitude': 29.9545,
          'longitude': 31.2612
        }
      ]
    },
    {
      'id': 'healthy-tasty',
      'title': 'هيلثي آند تيستي (فروع مصر)',
      'rating': '4.5',
      'imageUrl': 'https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&q=80&w=400',
      'description': 'أكبر سلسلة متاجر للأكل الصحي في مصر، تغطي معظم المحافظات وتقدم مجموعة واسعة من المنتجات المناسبة لأنواع الحساسية المختلفة.',
      'addresses': [
        {
          'description': 'الدقي، الجيزة',
          'latitude': 30.0382,
          'longitude': 31.2117
        },
        {
          'description': 'سموحة، الإسكندرية',
          'latitude': 31.2089,
          'longitude': 29.9557
        },
        {
          'description': 'شارع سامية الجمل، المنصورة',
          'latitude': 31.0429,
          'longitude': 31.3785
        },
        {
          'description': 'شارع حسن رضوان، طنطا',
          'latitude': 30.7865,
          'longitude': 31.0003
        },
        {
          'description': 'غرب الغشام، الزقازيق',
          'latitude': 30.5877,
          'longitude': 31.5020
        },
        {
          'description': 'المنطقة المركزية، دمياط الجديدة',
          'latitude': 31.4175,
          'longitude': 31.6661
        },
        {
          'description': 'بورسعيد سي فيو، بورسعيد',
          'latitude': 31.2653,
          'longitude': 32.3019
        },
        {
          'description': 'مصر الجديدة، القاهرة',
          'latitude': 30.0911,
          'longitude': 31.3239
        }
      ]
    },
    {
      'id': 'gourmet-egypt',
      'title': 'جورميه مصر (Gourmet)',
      'rating': '4.6',
      'imageUrl': 'https://images.unsplash.com/photo-1578916171728-46686eac8d58?auto=format&fit=crop&q=80&w=400',
      'description': 'متجر بقالة فاخر يحتوي على أقسام مخصصة للأكل الصحي ومنتجات الحساسية المستوردة في جميع أنحاء مصر.',
      'addresses': [
        {
          'description': 'الشيخ زايد، الجيزة',
          'latitude': 30.0444,
          'longitude': 30.9833
        },
        {
          'description': 'الداون تاون، الجونة',
          'latitude': 27.3941,
          'longitude': 33.6749
        },
        {
          'description': 'سيدي جابر، الإسكندرية',
          'latitude': 31.2185,
          'longitude': 29.9416
        }
      ]
    },
    {
      'id': 'bestway',
      'title': 'سوبر ماركت بيست واي (Bestway)',
      'rating': '4.4',
      'imageUrl': 'https://images.unsplash.com/photo-1534723452862-4c874018d66d?auto=format&fit=crop&q=80&w=400',
      'description': 'تشكيلة ممتازة من المنتجات المستوردة الخالية من الجلوتين والمناسبة للحساسية في منطقة البحر الأحمر.',
      'addresses': [
        {
          'description': 'الداون تاون، الجونة',
          'latitude': 27.3955,
          'longitude': 33.6765
        },
        {
          'description': 'سينزو مول، الغردقة',
          'latitude': 27.0982,
          'longitude': 33.8245
        }
      ]
    }
  ];

  static Future<void> seed() async {
    final firestore = FirestoreService();
    await firestore.deleteAllStores();
    await firestore.seedStores(stores);
  }
}
