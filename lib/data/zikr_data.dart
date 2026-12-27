import 'package:flutter/material.dart';
import '../models/spiritual_models.dart';

class ZikrData {
  static const List<ZikrPreset> presets = [
    ZikrPreset(
      id: 'z_subhan',
      arabic: 'سُبْحَانَ اللَّهِ',
      transliteration: 'SubhanAllah',
      meaning: LocalizedText(
        en: 'Glory be to Allah',
        ur: 'اللہ پاک ہے',
        ar: 'تنزيه الله عن كل نقص',
      ),
      defaultTarget: 33,
    ),
    ZikrPreset(
      id: 'z_hamd',
      arabic: 'الْحَمْدُ لِلَّهِ',
      transliteration: 'Alhamdulillah',
      meaning: LocalizedText(
        en: 'All praise belongs to Allah',
        ur: 'تمام تعریفیں اللہ کے لیے ہیں',
        ar: 'الثناء الكامل لله',
      ),
      defaultTarget: 33,
    ),
    ZikrPreset(
      id: 'z_akbar',
      arabic: 'اللَّهُ أَكْبَرُ',
      transliteration: 'Allahu Akbar',
      meaning: LocalizedText(
        en: 'Allah is the Greatest',
        ur: 'اللہ سب سے بڑا ہے',
        ar: 'الله أكبر من كل شيء',
      ),
      defaultTarget: 34,
    ),
    ZikrPreset(
      id: 'z_istighfar',
      arabic: 'أَسْتَغْفِرُ اللَّهَ الْعَظِيمَ',
      transliteration: 'Astaghfirullah al-‘Azim',
      meaning: LocalizedText(
        en: 'I seek forgiveness from Allah, the Mighty',
        ur: 'میں عظمت والے اللہ سے معافی مانگتا ہوں',
        ar: 'أطلب المغفرة من الله العظيم',
      ),
      defaultTarget: 100,
    ),
    ZikrPreset(
      id: 'z_kalima_tahmid',
      arabic: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، سُبْحَانَ اللَّهِ الْعَظِيمِ',
      transliteration: 'SubhanAllahi wa bihamdihi, SubhanAllahil-‘Azim',
      meaning: LocalizedText(
        en: 'Light on the tongue, heavy on the scale',
        ur: 'زبان پر ہلکے اور میزان میں بھاری کلمات',
        ar: 'كلمتان خفيفتان على اللسان ثقيلتان في الميزان',
      ),
      defaultTarget: 100,
    ),
    ZikrPreset(
      id: 'z_durood',
      arabic: 'اللَّهُمَّ صَلِّ عَلَىٰ مُحَمَّدٍ وَعَلَىٰ آلِ مُحَمَّدٍ',
      transliteration: 'Durood / Salawat',
      meaning: LocalizedText(
        en: 'Peace and blessings upon the Prophet ﷺ',
        ur: 'نبی کریم ﷺ پر درود و سلام',
        ar: 'الصلاة والسلام على النبي ﷺ',
      ),
      defaultTarget: 100,
    ),
    ZikrPreset(
      id: 'z_hawla',
      arabic: 'لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ',
      transliteration: 'La hawla wa la quwwata illa billah',
      meaning: LocalizedText(
        en: 'A treasure from beneath the Throne',
        ur: 'جنت کے خزانوں میں سے ایک خزانہ',
        ar: 'كنز من كنوز الجنة',
      ),
      defaultTarget: 100,
    ),
    ZikrPreset(
      id: 'z_yunus',
      arabic: 'لَا إِلَٰهَ إِلَّا أَنْتَ سُبْحَانَكَ إِنِّي كُنْتُ مِنَ الظَّالِمِينَ',
      transliteration: 'La ilaha illa Anta Subhanaka...',
      meaning: LocalizedText(
        en: 'Dua of Yunus (عليه السلام) for relief',
        ur: 'مشکلات اور بے چینی کے لیے دعائے یونس علیہ السلام',
        ar: 'دعاء الفرج وزوال الغم',
      ),
      defaultTarget: 40,
    ),
    ZikrPreset(
      id: 'z_hasbuna',
      arabic: 'حَسْبُنَا اللَّهُ وَنِعْمَ الْوَكِيلُ',
      transliteration: 'Hasbunallahu wa ni’mal-wakeel',
      meaning: LocalizedText(
        en: 'Allah is sufficient for us',
        ur: 'اللہ ہمارے لیے کافی اور بہترین کارساز ہے',
        ar: 'حسبنا الله ونعم الوكيل',
      ),
      defaultTarget: 40,
    ),
  ];

  // Naqshbandi Ahlus-Sunnah Lataif-e-Sitta + Sultan-ul-Azkar
  static const List<LatifahPoint> lataif = [
    LatifahPoint(
      id: 'qalb',
      title: LocalizedText(en: 'Qalb (Heart)', ur: 'لطیفہ قلب', ar: 'لطيفة القلب'),
      location: LocalizedText(
        en: 'Left side of chest',
        ur: 'بائیں پستان کے نیچے',
        ar: 'الجانب الأيسر من الصدر',
      ),
      guidance: LocalizedText(
        en: 'Primary seat of silent Zikr-e-Qalbi. Keep lips closed and rest awareness softly upon the heart with silent remembrance of Allah.',
        ur: 'ذکرِ قلبی کا بنیادی مقام۔ ہونٹ بند رکھ کر خاموشی سے توجہ دل کی دھڑکن اور اسمِ ذات (اللہ) پر مرکوز رکھیں۔',
        ar: 'مركز الذكر القلبي الصامت. أغلق الشفتين برفق واجعل حضورك مع اسم الله في القلب.',
      ),
      color: Color(0xFFDFBC74),
      x: 0.62,
      y: 0.68,
    ),
    LatifahPoint(
      id: 'rooh',
      title: LocalizedText(en: 'Rooh (Spirit)', ur: 'لطیفہ روح', ar: 'لطيفة الروح'),
      location: LocalizedText(
        en: 'Right side of chest',
        ur: 'دائیں پستان کے نیچے',
        ar: 'الجانب الأيمن من الصدر',
      ),
      guidance: LocalizedText(
        en: 'Opposite the Qalb. Brings gentle warmth, devotion, and calm stillness.',
        ur: 'قلب کے مقابل دائیں جانب؛ سکون، محبت اور خشوع کا لطیف مرکز۔',
        ar: 'مقابل القلب؛ يمنح طمأنينة ولطافة وخشوعاً.',
      ),
      color: Color(0xFFC8646E),
      x: 0.38,
      y: 0.68,
    ),
    LatifahPoint(
      id: 'sirr',
      title: LocalizedText(en: 'Sirr (Inner Secret)', ur: 'لطیفہ سرّ', ar: 'لطيفة السر'),
      location: LocalizedText(
        en: 'Left upper chest',
        ur: 'بائیں جانب قلب سے اوپر',
        ar: 'أعلى الجانب الأيسر',
      ),
      guidance: LocalizedText(
        en: 'Subtle center of pure sincerity and freedom from worldly distraction.',
        ur: 'اخلاص اور دنیوی خیالات سے سکون کا مقام۔',
        ar: 'مركز الصفاء والإخلاص والسكينة.',
      ),
      color: Color(0xFFE7ECEA),
      x: 0.61,
      y: 0.46,
    ),
    LatifahPoint(
      id: 'khafi',
      title: LocalizedText(en: 'Khafi (Hidden)', ur: 'لطیفہ خفی', ar: 'لطيفة الخفي'),
      location: LocalizedText(
        en: 'Right upper chest',
        ur: 'دائیں جانب روح سے اوپر',
        ar: 'أعلى الجانب الأيمن',
      ),
      guidance: LocalizedText(
        en: 'Deep tranquil stillness where anxious thoughts gently quiet down.',
        ur: 'گہری خاموشی اور بے چینی کے تھمنے کا مقام۔',
        ar: 'سكون عميق تهدأ فيه الخواطر.',
      ),
      color: Color(0xFF4F79B8),
      x: 0.39,
      y: 0.46,
    ),
    LatifahPoint(
      id: 'akhfa',
      title: LocalizedText(en: 'Akhfa (Most Hidden)', ur: 'لطیفہ اخفیٰ', ar: 'لطيفة الأخفى'),
      location: LocalizedText(
        en: 'Center of the chest',
        ur: 'سینے کے درمیان',
        ar: 'وسط الصدر',
      ),
      guidance: LocalizedText(
        en: 'Profound calm and peaceful surrender to Allah’s will.',
        ur: 'اللہ کی رضا اور کامل تسلیم و سکون کا مقام۔',
        ar: 'طمأنينة عميقة وتسليم هادئ لأمر الله.',
      ),
      color: Color(0xFF2EA48C),
      x: 0.50,
      y: 0.56,
    ),
    LatifahPoint(
      id: 'nafs',
      title: LocalizedText(en: 'Nafs (Self)', ur: 'لطیفہ نفس', ar: 'لطيفة النفس'),
      location: LocalizedText(
        en: 'Center of forehead',
        ur: 'پیشانی کے درمیان',
        ar: 'وسط الجبهة',
      ),
      guidance: LocalizedText(
        en: 'Gently release anger, ego, and heavy rumination into humility.',
        ur: 'غصہ، نفسانی بے چینی اور بار بار آنے والے خیالات کو نرم کریں۔',
        ar: 'تهذيب النفس وإطلاق القلق نحو التواضع.',
      ),
      color: Color(0xFF9F80D8),
      x: 0.50,
      y: 0.19,
    ),
  ];
}
