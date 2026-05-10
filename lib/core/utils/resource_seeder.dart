import 'package:safe_allergy/services/firestore_service.dart';

class ResourceSeeder {
  static final List<Map<String, dynamic>> resources = [
    {
      'title': 'حساسية الطعام - الأعراض والأسباب (Mayo Clinic)',
      'description': 'مقال شامل ومبسط يشرح أسباب الحساسية، أعراضها، والفرق بينها وبين عدم تحمل الطعام.',
      'url': 'https://www.mayoclinic.org/ar/diseases-conditions/food-allergy/symptoms-causes/syc-20355095',
      'imageUrl': 'https://images.unsplash.com/photo-1505751172876-fa1923c5c528?auto=format&fit=crop&q=80&w=400',
      'type': 'article',
    },
    {
      'title': 'حساسية الغذاء عند الأطفال (الطبي)',
      'description': 'مقال مهم جداً يركز على مسببات وأعراض حساسية الغذاء لدى الأطفال وكيفية وقايتهم منها.',
      'url': 'https://altibbi.com/%D9%85%D9%82%D8%A7%D9%84%D8%A7%D8%AA-%D8%B7%D8%A8%D9%8A%D8%A9/%D8%A7%D9%85%D8%B1%D8%A7%D8%B6-%D8%A7%D9%84%D8%AD%D8%B3%D8%A7%D8%B3%D9%8A%D8%A9/%D8%AD%D8%B3%D8%A7%D8%B3%D9%8A%D8%A9-%D8%A7%D9%84%D8%BA%D8%B0%D8%A7%D8%A1-%D8%B9%D9%86%D8%AF-%D8%A7%D9%84%D8%A7%D8%B7%D9%81%D8%A7%D9%84-6301',
      'imageUrl': 'https://images.unsplash.com/photo-1532938911079-1b06ac7ceec7?auto=format&fit=crop&q=80&w=400',
      'type': 'article',
    },
    {
      'title': 'حساسية الغذاء: الأعراض والعلاج (الطبي)',
      'description': 'مقال سهل الفهم يستعرض أهم الأطعمة المسببة للحساسية وطرق التعامل معها في الحياة اليومية.',
      'url': 'https://altibbi.com/%D9%85%D8%B5%D8%B7%D9%84%D8%AD%D8%A7%D8%AA-%D8%B7%D8%A8%D9%8A%D8%A9/%D8%A7%D9%85%D8%B1%D8%A7%D8%B6-%D8%A7%D9%84%D8%AD%D8%B3%D8%A7%D8%B3%D9%8A%D8%A9/%D8%AD%D8%B3%D8%A7%D8%B3%D9%8A%D8%A9-%D8%A7%D9%84%D8%BA%D8%B0%D8%A7%D8%A1',
      'imageUrl': 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?auto=format&fit=crop&q=80&w=400',
      'type': 'article',
    },
    {
      'title': 'حساسية الطعام (ويكيبيديا)',
      'description': 'نظرة موسوعية مبسطة وعامة حول حساسية الطعام ومسبباتها وكيفية عملها في جسم الإنسان.',
      'url': 'https://ar.wikipedia.org/wiki/%D8%AD%D8%B3%D8%A7%D8%B3%D9%8A%D8%A9_%D8%A7%D9%84%D8%B7%D8%B9%D8%A7%D9%85',
      'imageUrl': 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&q=80&w=400',
      'type': 'article',
    },
    {
      'title': 'عدم تحمل الطعام: ما الفرق بينه وبين الحساسية؟',
      'description': 'مقال توعوي هام يوضح الفرق بين حساسية الطعام التي تتدخل فيها المناعة، وبين "عدم تحمل الطعام".',
      'url': 'https://ar.wikipedia.org/wiki/%D8%B9%D8%AF%D9%85_%D8%AA%D8%AD%D9%85%D9%84_%D8%A7%D9%84%D8%B7%D8%B9%D8%A7%D9%85',
      'imageUrl': 'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&q=80&w=400',
      'type': 'article',
    },
    {
      'title': 'حساسية الطعام: لماذا نصاب بها؟',
      'description': 'مقطع توعوي بسيط يشرح بأسلوب رسومي وسهل سبب استجابة الجسم الخاطئة للأطعمة.',
      'url': 'https://www.youtube.com/watch?v=ehuay3Fk0S8',
      'imageUrl': 'https://img.youtube.com/vi/ehuay3Fk0S8/hqdefault.jpg',
      'type': 'video',
    },
    {
      'title': 'الفرق بين حساسية و عدم تحمل الطعام',
      'description': 'مقطع توعوي طبي مبسط وممتاز يوضح الاختلاف بين التحسس وصعوبة الهضم.',
      'url': 'https://www.youtube.com/watch?v=XqbhOHLRpgE',
      'imageUrl': 'https://img.youtube.com/vi/XqbhOHLRpgE/hqdefault.jpg',
      'type': 'video',
    },
    {
      'title': 'تعال وتأكد إذا عندك حساسية من الطعام',
      'description': 'مقطع يشرح الأعراض والعلامات التي قد تظهر على الشخص عند تناوله أطعمة يتحسس منها.',
      'url': 'https://www.youtube.com/watch?v=OVR6qoMaAbA',
      'imageUrl': 'https://img.youtube.com/vi/OVR6qoMaAbA/hqdefault.jpg',
      'type': 'video',
    },
    {
      'title': 'حساسية الطعام ما سببها وما العلاج',
      'description': 'مقطع حواري طبي يستعرض أسباب حساسية الطعام بطريقة مناسبة لعامة الناس وكيفية التعايش معها.',
      'url': 'https://www.youtube.com/watch?v=ws6GKuAoc24',
      'imageUrl': 'https://img.youtube.com/vi/ws6GKuAoc24/hqdefault.jpg',
      'type': 'video',
    },
    {
      'title': 'حساسية الطعام.. أعراض مبكرة قد تنقذ حياتك',
      'description': 'مقطع تعليمي هام يركز على الأعراض المبكرة لحساسية الطعام وكيف أن الانتباه لها مبكراً يمكن أن يجنب المضاعفات.',
      'url': 'https://www.youtube.com/watch?v=Yj0nEDq3pb4',
      'imageUrl': 'https://img.youtube.com/vi/Yj0nEDq3pb4/hqdefault.jpg',
      'type': 'video',
    },
  ];

  static Future<void> seed() async {
    final firestore = FirestoreService();
    await firestore.deleteAllResources();
    await firestore.seedResources(resources);
  }
}
