import '../models/spiritual_models.dart';

class RuqyahData {
  // All 3 verified reciters using EveryAyah HTTPS MP3 streaming
  static const List<QariOption> qaris = [
    QariOption(
      id: 'alafasy',
      name: LocalizedText(
        en: 'Mishary Alafasy',
        ur: 'مشاری راشد العفاسی',
        ar: 'مشاري راشد العفاسي',
      ),
      everyAyahFolder: 'Alafasy_128kbps',
    ),
    QariOption(
      id: 'muaiqly',
      name: LocalizedText(
        en: 'Maher Al-Muaiqly',
        ur: 'ماہر المعیقلی',
        ar: 'ماهر المعيقلي',
      ),
      everyAyahFolder: 'MaherAlMuaiqly128kbps',
    ),
    QariOption(
      id: 'ghamdi',
      name: LocalizedText(
        en: 'Saad Al-Ghamdi',
        ur: 'سعد الغامدی',
        ar: 'سعد الغامدي',
      ),
      everyAyahFolder: 'Ghamadi_40kbps',
    ),
  ];

  static const List<RuqyahItem> evilEye = [
    RuqyahItem(
      id: 're_fatihah',
      title: LocalizedText(
        en: 'Surah Al-Fatihah',
        ur: 'سورۃ الفاتحہ',
        ar: 'سورة الفاتحة',
      ),
      reference: 'Al-Fatihah 1:1–7',
      arabic:
          'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ ۝ الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ ۝ الرَّحْمَٰنِ الرَّحِيمِ ۝ مَالِكِ يَوْمِ الدِّينِ ۝ إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ ۝ اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ ۝ صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ',
      note: LocalizedText(
        en: 'The greatest healing Surah — foundation of every Ruqyah.',
        ur: 'قرآن کی سب سے عظیم شفا بخش سورت۔',
        ar: 'أعظم سورة للرقية والشفاء بإذن الله.',
      ),
      surah: 1,
      ayahs: [1, 2, 3, 4, 5, 6, 7],
    ),
    RuqyahItem(
      id: 're_kursi',
      title: LocalizedText(
        en: 'Ayatul Kursi',
        ur: 'آیۃ الکرسی',
        ar: 'آية الكرسي',
      ),
      reference: 'Al-Baqarah 2:255',
      arabic:
          'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ ۚ لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ ۚ لَهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ ۗ مَنْ ذَا الَّذِي يَشْفَعُ عِنْدَهُ إِلَّا بِإِذْنِهِ ۚ يَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ ۖ وَلَا يُحِيطُونَ بِشَيْءٍ مِنْ عِلْمِهِ إِلَّا بِمَا شَاءَ ۚ وَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالْأَرْضَ ۖ وَلَا يَئُودُهُ حِفْظُهُمَا ۚ وَهُوَ الْعَلِيُّ الْعَظِيمُ',
      note: LocalizedText(
        en: 'Strongest shield against Evil Eye, envy, and unseen harm.',
        ur: 'نظرِ بد، حسد اور ہر پوشیدہ شر کے خلاف مضبوط حصار۔',
        ar: 'حصن عظيم ضد العين والحسد.',
      ),
      surah: 2,
      ayahs: [255],
    ),
    RuqyahItem(
      id: 're_qalam',
      title: LocalizedText(
        en: 'Al-Qalam (Piercing Gaze)',
        ur: 'سورۃ القلم (نظرِ بد کے لیے)',
        ar: 'سورة القلم ٥١-٥٢',
      ),
      reference: 'Al-Qalam 68:51–52',
      arabic:
          'وَإِنْ يَكَادُ الَّذِينَ كَفَرُوا لَيُزْلِقُونَكَ بِأَبْصَارِهِمْ لَمَّا سَمِعُوا الذِّكْرَ وَيَقُولُونَ إِنَّهُ لَمَجْنُونٌ ۝ وَمَا هُوَ إِلَّا ذِكْرٌ لِلْعَالَمِينَ',
      note: LocalizedText(
        en: 'Recited gently for protection from envious gazes.',
        ur: 'حاسد کی نظر کے اثر کو دور کرنے کے لیے مسنون انداز میں پڑھیں۔',
        ar: 'تُتلى بإخلاص للتحصين من العين.',
      ),
      surah: 68,
      ayahs: [51, 52],
    ),
    RuqyahItem(
      id: 're_falaq',
      title: LocalizedText(
        en: 'Surah Al-Falaq',
        ur: 'سورۃ الفلق',
        ar: 'سورة الفلق',
      ),
      reference: 'Al-Falaq 113:1–5',
      arabic:
          'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ ۝ مِنْ شَرِّ مَا خَلَقَ ۝ وَمِنْ شَرِّ غَاسِقٍ إِذَا وَقَبَ ۝ وَمِنْ شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ ۝ وَمِنْ شَرِّ حَاسِدٍ إِذَا حَسَدَ',
      note: LocalizedText(
        en: 'Direct refuge from the envier when he envies.',
        ur: 'حاسد کے حسد اور گرہوں کے شر سے اللہ کی پناہ۔',
        ar: 'استعاذة مباشرة من شر حاسد إذا حسد.',
      ),
      surah: 113,
      ayahs: [1, 2, 3, 4, 5],
    ),
    RuqyahItem(
      id: 're_nas',
      title: LocalizedText(
        en: 'Surah An-Nas',
        ur: 'سورۃ الناس',
        ar: 'سورة الناس',
      ),
      reference: 'An-Nas 114:1–6',
      arabic:
          'قُلْ أَعُوذُ بِرَبِّ النَّاسِ ۝ مَلِكِ النَّاسِ ۝ إِلَٰهِ النَّاسِ ۝ مِنْ شَرِّ الْوَسْوَاسِ الْخَنَّاسِ ۝ الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ ۝ مِنَ الْجِنَّةِ وَالنَّاسِ',
      note: LocalizedText(
        en: 'Shields the chest from whispers and restlessness.',
        ur: 'وسوسوں اور دل کی بے چینی سے حفاظت۔',
        ar: 'حماية للصدور من الوساوس والقلق.',
      ),
      surah: 114,
      ayahs: [1, 2, 3, 4, 5, 6],
    ),
    RuqyahItem(
      id: 're_jibreel',
      title: LocalizedText(
        en: 'Ruqyah of Jibreel (عليه السلام)',
        ur: 'رقیہ جبریل علیہ السلام',
        ar: 'رقية جبريل عليه السلام',
      ),
      reference: 'Sahih Muslim',
      arabic:
          'بِسْمِ اللَّهِ أَرْقِيكَ، مِنْ كُلِّ شَيْءٍ يُؤْذِيكَ، مِنْ شَرِّ كُلِّ نَفْسٍ أَوْ عَيْنِ حَاسِدٍ، اللَّهُ يَشْفِيكَ، بِسْمِ اللَّهِ أَرْقِيكَ',
      note: LocalizedText(
        en: 'Authentic Prophetic dua for Evil Eye and envy (read yourself).',
        ur: 'نظرِ بد اور حسد کے لیے مسنون نبوی دم۔',
        ar: 'دعاء نبوي صحيح للرقية من العين والحسد.',
      ),
    ),
    RuqyahItem(
      id: 're_kalimat',
      title: LocalizedText(
        en: 'Prophetic Shield for Self & Family',
        ur: 'نظرِ بد سے حفاظت کی نبوی دعا',
        ar: 'التعويذة النبوية من العين',
      ),
      reference: 'Sahih al-Bukhari',
      arabic:
          'أُعِيذُكَ بِكَلِمَاتِ اللَّهِ التَّامَّةِ مِنْ كُلِّ شَيْطَانٍ وَهَامَّةٍ، وَمِنْ كُلِّ عَيْنٍ لَامَّةٍ',
      note: LocalizedText(
        en: 'The Prophet ﷺ sought this refuge for Hasan and Husayn (رضي الله عنهما).',
        ur: 'نبی کریم ﷺ حسن و حسین رضی اللہ عنہما پر یہی دعا پڑھ کر دم فرماتے تھے۔',
        ar: 'كان النبي ﷺ يعوّذ بها الحسن والحسين رضي الله عنهما.',
      ),
    ),
  ];

  static const List<RuqyahItem> sihrTafreeq = [
    RuqyahItem(
      id: 'rt_baqarah102',
      title: LocalizedText(
        en: 'Surah Al-Baqarah (102)',
        ur: 'سورۃ البقرہ (آیت ۱۰۲)',
        ar: 'سورة البقرة ١٠٢',
      ),
      reference: 'Al-Baqarah 2:102',
      arabic:
          'وَمَا كَفَرَ سُلَيْمَانُ وَلَٰكِنَّ الشَّيَاطِينَ كَفَرُوا يُعَلِّمُونَ النَّاسَ السِّحْرَ ... وَمَا هُمْ بِضَارِّينَ بِهِ مِنْ أَحَدٍ إِلَّا بِإِذْنِ اللَّهِ',
      note: LocalizedText(
        en: 'No Sihr or Sihr-at-Tafreeq can harm anyone except by Allah’s permission.',
        ur: 'کوئی سحر یا سحرِ تفریق اللہ کے اذن کے بغیر نقصان نہیں پہنچا سکتا۔',
        ar: 'لا يضر السحر والتفريق أحداً إلا بإذن الله.',
      ),
      surah: 2,
      ayahs: [102],
    ),
    RuqyahItem(
      id: 'rt_araf',
      title: LocalizedText(
        en: 'Nullifying Every Falsehood',
        ur: 'باطل سحر کے توڑ کی آیات',
        ar: 'سورة الأعراف ١١٧-١١٩',
      ),
      reference: 'Al-A’raf 7:117–119',
      arabic:
          'وَأَوْحَيْنَا إِلَىٰ مُوسَىٰ أَنْ أَلْقِ عَصَاكَ ۖ فَإِذَا هِيَ تَلْقَفُ مَا يَأْفِكُونَ ۝ فَوَقَعَ الْحَقُّ وَبَطَلَ مَا كَانُوا يَعْمَلُونَ ۝ فَغُلِبُوا هُنَالِكَ وَانْقَلَبُوا صَاغِرِينَ',
      note: LocalizedText(
        en: 'So the truth became established and all they crafted was voided.',
        ur: 'حق ثابت ہو گیا اور ان کا کیا دھرا باطل ہو گیا۔',
        ar: 'فوقع الحق وبطل ما كانوا يعملون.',
      ),
      surah: 7,
      ayahs: [117, 118, 119],
    ),
    RuqyahItem(
      id: 'rt_yunus',
      title: LocalizedText(
        en: 'Allah Will Undo Sihr',
        ur: 'اللہ سحر کو باطل فرما دے گا',
        ar: 'سورة يونس ٨١-٨٢',
      ),
      reference: 'Yunus 10:81–82',
      arabic:
          'فَلَمَّا أَلْقَوْا قَالَ مُوسَىٰ مَا جِئْتُمْ بِهِ السِّحْرُ ۖ إِنَّ اللَّهَ سَيُبْطِلُهُ ۖ إِنَّ اللَّهَ لَا يُصْلِحُ عَمَلَ الْمُفْسِدِينَ ۝ وَيُحِقُّ اللَّهُ الْحَقَّ بِكَلِمَاتِهِ وَلَوْ كَرِهَ الْمُجْرِمُونَ',
      note: LocalizedText(
        en: 'Core Ruqyah ayah against Sihr-at-Tafreeq (separation & discord).',
        ur: 'سحرِ تفریق اور ناچاقی کے توڑ کے لیے بنیادی قرآنی آیات۔',
        ar: 'آيات عظيمة لإبطال سحر التفريق بإذن الله.',
      ),
      surah: 10,
      ayahs: [81, 82],
    ),
    RuqyahItem(
      id: 'rt_taha',
      title: LocalizedText(
        en: 'No Sorcerer Succeeds',
        ur: 'جادوگر کامیاب نہیں ہوتا',
        ar: 'سورة طه ٦٩',
      ),
      reference: 'Ta-Ha 20:69',
      arabic:
          'وَأَلْقِ مَا فِي يَمِينِكَ تَلْقَفْ مَا صَنَعُوا ۖ إِنَّمَا صَنَعُوا كَيْدُ سَاحِرٍ ۖ وَلَا يُفْلِحُ السَّاحِرُ حَيْثُ أَتَىٰ',
      note: LocalizedText(
        en: 'Whatever plot is crafted, a sorcerer never succeeds.',
        ur: 'جادوگر کہیں بھی جائے کبھی کامیاب نہیں ہوتا۔',
        ar: 'ولا يفلح الساحر حيث أتى.',
      ),
      surah: 20,
      ayahs: [69],
    ),
    RuqyahItem(
      id: 'rt_kafirun',
      title: LocalizedText(
        en: 'Surah Al-Kafirun & Al-Ikhlas',
        ur: 'سورۃ الکافرون و سورۃ الاخلاص',
        ar: 'سورة الكافرون والإخلاص',
      ),
      reference: 'Surahs 109 & 112',
      arabic:
          'قُلْ يَا أَيُّهَا الْكَافِرُونَ ۝ ... قُلْ هُوَ اللَّهُ أَحَدٌ ۝ اللَّهُ الصَّمَدُ ۝ لَمْ يَلِدْ وَلَمْ يُولَدْ ۝ وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ',
      note: LocalizedText(
        en: 'Pure Tawheed cuts off every tie of sorcery and fear.',
        ur: 'خالص توحید ہر قسم کے جادو اور خوف کو کاٹ دیتی ہے۔',
        ar: 'التوحيد الخالص يقطع كل تعلق بالسحر.',
      ),
      surah: 112,
      ayahs: [1, 2, 3, 4],
    ),
    RuqyahItem(
      id: 'rt_falaq',
      title: LocalizedText(
        en: 'Surah Al-Falaq',
        ur: 'سورۃ الفلق',
        ar: 'سورة الفلق',
      ),
      reference: 'Al-Falaq 113:1–5',
      arabic:
          'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ ۝ مِنْ شَرِّ مَا خَلَقَ ۝ وَمِنْ شَرِّ غَاسِقٍ إِذَا وَقَبَ ۝ وَمِنْ شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ ۝ وَمِنْ شَرِّ حَاسِدٍ إِذَا حَسَدَ',
      note: LocalizedText(
        en: 'Recite 3× or 7× with calm certainty in Allah’s mercy.',
        ur: 'اللہ کی رحمت پر یقین کے ساتھ ۳ یا ۷ مرتبہ تلاوت کریں۔',
        ar: 'تُقرأ ٣ أو ٧ مرات بيقين وطمأنينة.',
      ),
      surah: 113,
      ayahs: [1, 2, 3, 4, 5],
    ),
    RuqyahItem(
      id: 'rt_shafi',
      title: LocalizedText(
        en: 'Prophetic Healing Dua',
        ur: 'مسنون دعائے شفا',
        ar: 'دعاء الشفاء النبوي',
      ),
      reference: 'Sahih al-Bukhari & Muslim',
      arabic:
          'اللَّهُمَّ رَبَّ النَّاسِ أَذْهِبِ الْبَأْسَ، اشْفِهِ وَأَنْتَ الشَّافِي، لَا شِفَاءَ إِلَّا شِفَاؤُكَ، شِفَاءً لَا يُغَادِرُ سَقَمًا',
      note: LocalizedText(
        en: 'O Allah, Lord of mankind, remove this affliction and heal completely.',
        ur: 'اے اللہ، اے لوگوں کے رب، تکلیف دور فرما اور مکمل شفا عطا فرما۔',
        ar: 'اللهم رب الناس أذهب البأس واشفِ أنت الشافي.',
      ),
    ),
  ];

  static const List<RuqyahItem> shifa = [
    RuqyahItem(
      id: 'rs_fath',
      title: LocalizedText(
        en: 'Ayat-us-Sakina (Tranquility)',
        ur: 'آیتِ سکینہ (دل کا اطمینان)',
        ar: 'آية السكينة',
      ),
      reference: 'Al-Fath 48:4',
      arabic:
          'هُوَ الَّذِي أَنْزَلَ السَّكِينَةَ فِي قُلُوبِ الْمُؤْمِنِينَ لِيَزْدَادُوا إِيمَانًا مَعَ إِيمَانِهِمْ',
      note: LocalizedText(
        en: 'He is the One who sent down deep Sakinah into believing hearts.',
        ur: 'وہی ہے جس نے مومنوں کے دلوں میں سکینہ (اطمینان) نازل فرمایا۔',
        ar: 'هو الذي أنزل السكينة في قلوب المؤمنين.',
      ),
      surah: 48,
      ayahs: [4],
    ),
    RuqyahItem(
      id: 'rs_isra',
      title: LocalizedText(
        en: 'Quran as Healing & Mercy',
        ur: 'قرآن شفا اور رحمت ہے',
        ar: 'سورة الإسراء ٨٢',
      ),
      reference: 'Al-Isra 17:82',
      arabic:
          'وَنُنَزِّلُ مِنَ الْقُرْآنِ مَا هُوَ شِفَاءٌ وَرَحْمَةٌ لِلْمُؤْمِنِينَ',
      note: LocalizedText(
        en: 'Healing and mercy for believing hearts.',
        ur: 'مومنوں کے لیے مکمل شفا اور رحمت۔',
        ar: 'شفاء ورحمة للمؤمنين.',
      ),
      surah: 17,
      ayahs: [82],
    ),
    RuqyahItem(
      id: 'rs_yunus57',
      title: LocalizedText(
        en: 'Healing for the Chest',
        ur: 'دلوں کے زخموں کی شفا',
        ar: 'سورة يونس ٥٧',
      ),
      reference: 'Yunus 10:57',
      arabic:
          'يَا أَيُّهَا النَّاسُ قَدْ جَاءَتْكُمْ مَوْعِظَةٌ مِنْ رَبِّكُمْ وَشِفَاءٌ لِمَا فِي الصُّدُورِ وَهُدًى وَرَحْمَةٌ لِلْمُؤْمِنِينَ',
      note: LocalizedText(
        en: 'Deep comfort for sadness, grief, and emotional pain.',
        ur: 'غم، اداسی اور ذہنی بوجھ کے لیے تسلی بخش آیت۔',
        ar: 'شفاء لما في الصدور من الحزن والقلق.',
      ),
      surah: 10,
      ayahs: [57],
    ),
    RuqyahItem(
      id: 'rs_shuara',
      title: LocalizedText(
        en: 'He Alone Heals Me',
        ur: 'وہی مجھے شفا دیتا ہے',
        ar: 'سورة الشعراء ٨٠',
      ),
      reference: 'Ash-Shu’ara 26:80',
      arabic: 'وَإِذَا مَرِضْتُ فَهُوَ يَشْفِينِ',
      note: LocalizedText(
        en: 'And when I am ill, it is He who heals me.',
        ur: 'اور جب میں بیمار ہوتا ہوں تو وہی مجھے شفا دیتا ہے۔',
        ar: 'وإذا مرضت فهو يشفين.',
      ),
      surah: 26,
      ayahs: [80],
    ),
    RuqyahItem(
      id: 'rs_rad',
      title: LocalizedText(
        en: 'Rest for the Heart',
        ur: 'دل کا اطمینان',
        ar: 'سورة الرعد ٢٨',
      ),
      reference: 'Ar-Ra’d 13:28',
      arabic: 'أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ',
      note: LocalizedText(
        en: 'Unquestionably, by the remembrance of Allah hearts find rest.',
        ur: 'بیشک اللہ کے ذکر ہی سے دلوں کو سکون ملتا ہے۔',
        ar: 'ألا بذكر الله تطمئن القلوب.',
      ),
      surah: 13,
      ayahs: [28],
    ),
  ];
}
