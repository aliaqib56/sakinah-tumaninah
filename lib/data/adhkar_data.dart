import '../models/spiritual_models.dart';

class AdhkarData {
  static const List<AdhkarItem> morning = [
    AdhkarItem(
      id: 'm_kursi',
      title: LocalizedText(
        en: 'Ayatul Kursi',
        ur: 'آیۃ الکرسی',
        ar: 'آية الكرسي',
      ),
      arabic:
          'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ ۚ لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ ۚ لَهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ ۗ مَنْ ذَا الَّذِي يَشْفَعُ عِنْدَهُ إِلَّا بِإِذْنِهِ ۚ يَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ ۖ وَلَا يُحِيطُونَ بِشَيْءٍ مِنْ عِلْمِهِ إِلَّا بِمَا شَاءَ ۚ وَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالْأَرْضَ ۖ وَلَا يَئُودُهُ حِفْظُهُمَا ۚ وَهُوَ الْعَلِيُّ الْعَظِيمُ',
      transliteration: 'Allahu la ilaha illa huwal-Hayyul-Qayyum...',
      meaning: LocalizedText(
        en: 'Protection throughout the day until evening.',
        ur: 'صبح سے شام تک اللہ کی حفاظت کا حصار۔',
        ar: 'حفظٌ وحماية بإذن الله طوال اليوم حتى المساء.',
      ),
      reference: 'Al-Baqarah 2:255',
      target: 1,
    ),
    AdhkarItem(
      id: 'm_quls',
      title: LocalizedText(
        en: 'Surah Al-Ikhlas, Al-Falaq & An-Nas',
        ur: 'تین قل (اخلاص، فلق، ناس)',
        ar: 'المعوذات الثلاث (الإخلاص والفلق والناس)',
      ),
      arabic:
          'قُلْ هُوَ اللَّهُ أَحَدٌ ۝ قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ ۝ قُلْ أَعُوذُ بِرَبِّ النَّاسِ',
      transliteration: 'Recite each Surah 3 times gently.',
      meaning: LocalizedText(
        en: 'Sufficient for protection from evil, envy, and every harm.',
        ur: 'ہر شر، حسد اور تکلیف سے حفاظت کے لیے کافی ہیں۔',
        ar: 'تكفيك من كل شر وحسد وأذى بإذن الله.',
      ),
      reference: 'Abu Dawud & Tirmidhi',
      target: 3,
    ),
    AdhkarItem(
      id: 'm_asbahna',
      title: LocalizedText(
        en: 'Entering the Morning',
        ur: 'صبح کی دعا',
        ar: 'دعاء الصباح',
      ),
      arabic:
          'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
      transliteration: 'Asbahna wa asbahal-mulku lillah, wal-hamdu lillah...',
      meaning: LocalizedText(
        en: 'We have reached morning, and all dominion belongs to Allah.',
        ur: 'ہم نے صبح کی اور تمام بادشاہت اللہ ہی کے لیے ہے۔',
        ar: 'أصبحنا والملك كله لله والحمد لله وحده.',
      ),
      reference: 'Sahih Muslim',
      target: 1,
    ),
    AdhkarItem(
      id: 'm_bismillah',
      title: LocalizedText(
        en: 'Shield from Every Harm',
        ur: 'ہر نقصان سے حفاظت',
        ar: 'التحصين من كل ضرر',
      ),
      arabic:
          'بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ',
      transliteration:
          'Bismillahilladhi la yadurru ma’asmihi shay’un fil-ardi wa la fis-sama’i wa huwas-Sami’ul-‘Alim.',
      meaning: LocalizedText(
        en: 'In Allah’s Name, with which nothing on earth or heaven can harm.',
        ur: 'اللہ کے نام سے جس کے نام کے ساتھ زمین و آسمان میں کوئی چیز نقصان نہیں پہنچا سکتی۔',
        ar: 'بسم الله الذي لا يضر مع اسمه شيء في الأرض ولا في السماء.',
      ),
      reference: 'Abu Dawud & Tirmidhi',
      target: 3,
    ),
    AdhkarItem(
      id: 'm_sayyid',
      title: LocalizedText(
        en: 'Sayyidul Istighfar',
        ur: 'سید الاستغفار',
        ar: 'سيد الاستغفار',
      ),
      arabic:
          'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَٰهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَىٰ عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ، أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ، أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ، وَأَبُوءُ بِذَنْبِي فَاغْفِرْ لِي فَإِنَّهُ لَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ',
      transliteration: 'Allahumma Anta Rabbi la ilaha illa Anta...',
      meaning: LocalizedText(
        en: 'The supreme prayer for forgiveness and renewal of the heart.',
        ur: 'مغفرت اور دل کی صفائی کے لیے بہترین دعا۔',
        ar: 'أفضل صيغة للاستغفار والتوبة الصادقة.',
      ),
      reference: 'Sahih al-Bukhari',
      target: 1,
    ),
    AdhkarItem(
      id: 'm_raditu',
      title: LocalizedText(
        en: 'Contentment in Faith',
        ur: 'ایمان پر رضامندی کی دعا',
        ar: 'الرضا بالله رباً',
      ),
      arabic:
          'رَضِيتُ بِاللَّهِ رَبًّا، وَبِالْإِسْلَامِ دِينًا، وَبِمُحَمَّدٍ ﷺ نَبِيًّا',
      transliteration:
          'Raditu billahi Rabba, wa bil-Islami dina, wa bi-Muhammadin ﷺ nabiyya.',
      meaning: LocalizedText(
        en: 'I am pleased with Allah as Lord, Islam as my faith, and Muhammad ﷺ as Prophet.',
        ur: 'میں اللہ کے رب ہونے، اسلام کے دین ہونے اور محمد ﷺ کے نبی ہونے پر راضی ہوں۔',
        ar: 'رضيت بالله رباً وبالإسلام ديناً وبمحمد ﷺ نبياً.',
      ),
      reference: 'Abu Dawud & Tirmidhi',
      target: 3,
    ),
    AdhkarItem(
      id: 'm_hasbi',
      title: LocalizedText(
        en: 'Allah is Sufficient for Me',
        ur: 'میرے لیے اللہ کافی ہے',
        ar: 'حسبي الله',
      ),
      arabic:
          'حَسْبِيَ اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ ۖ عَلَيْهِ تَوَكَّلْتُ ۖ وَهُوَ رَبُّ الْعَرْشِ الْعَظِيمِ',
      transliteration:
          'Hasbiyallahu la ilaha illa Huwa, ‘alayhi tawakkaltu, wa Huwa Rabbul-‘Arshil-‘Azim.',
      meaning: LocalizedText(
        en: 'Allah suffices him against every worry of this world and the next.',
        ur: 'دنیا اور آخرت کی ہر فکر میں اللہ کافی ہو جاتا ہے۔',
        ar: 'كفاه الله ما أهمه من أمر الدنيا والآخرة.',
      ),
      reference: 'At-Tawbah 9:129',
      target: 7,
    ),
    AdhkarItem(
      id: 'm_hayyu',
      title: LocalizedText(
        en: 'Seeking Mercy & Relief',
        ur: 'رحمت اور آسانی کی دعا',
        ar: 'الاستغاثة برحمة الله',
      ),
      arabic:
          'يَا حَيُّ يَا قَيُّومُ بِرَحْمَتِكَ أَسْتَغِيثُ، أَصْلِحْ لِي شَأْنِي كُلَّهُ وَلَا تَكِلْنِي إِلَىٰ نَفْسِي طَرْفَةَ عَيْنٍ',
      transliteration:
          'Ya Hayyu Ya Qayyum bi rahmatika astagheeth, aslih li sha’ni kullahu...',
      meaning: LocalizedText(
        en: 'O Ever-Living, Sustainer, mend all my affairs by Your mercy.',
        ur: 'اے زندہ اور قائم رکھنے والے، تیری رحمت کی پناہ مانگتا ہوں۔',
        ar: 'يا حي يا قيوم برحمتك أستغيث، أصلح لي شأني كله.',
      ),
      reference: 'Al-Mustadrak',
      target: 3,
    ),
    AdhkarItem(
      id: 'm_adada',
      title: LocalizedText(
        en: 'Tasbeeh of Creation’s Count',
        ur: 'مخلوقات کی تعداد کے برابر تسبیح',
        ar: 'تسبيحٌ مضاعف الأجر',
      ),
      arabic:
          'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، عَدَدَ خَلْقِهِ، وَرِضَا نَفْسِهِ، وَزِنَةَ عَرْشِهِ، وَمِدَادَ كَلِمَاتِهِ',
      transliteration:
          'SubhanAllahi wa bihamdihi, ‘adada khalqihi, wa rida nafsihi, wa zinata ‘arshihi, wa midada kalimatih.',
      meaning: LocalizedText(
        en: 'Glory and praise to Allah as many times as His creation and the weight of His Throne.',
        ur: 'اللہ پاک ہے اپنی مخلوق کی تعداد، اپنی رضا، عرش کے وزن اور کلمات کی روشنائی کے برابر۔',
        ar: 'سبحان الله وبحمده عدد خلقه ورضا نفسه وزنة عرشه ومداد كلماته.',
      ),
      reference: 'Sahih Muslim',
      target: 3,
    ),
    AdhkarItem(
      id: 'm_subhan',
      title: LocalizedText(
        en: 'SubhanAllahi wa bihamdihi',
        ur: 'سبحان اللہ وبحمدہ',
        ar: 'سبحان الله وبحمده',
      ),
      arabic: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
      transliteration: 'SubhanAllahi wa bihamdihi.',
      meaning: LocalizedText(
        en: 'Glory be to Allah and praise Him.',
        ur: 'اللہ پاک ہے اور تمام تعریفیں اسی کے لیے ہیں۔',
        ar: 'تنزيه الله وحمده.',
      ),
      reference: 'Sahih Muslim',
      target: 100,
    ),
  ];

  static const List<AdhkarItem> evening = [
    AdhkarItem(
      id: 'e_kursi',
      title: LocalizedText(
        en: 'Ayatul Kursi',
        ur: 'آیۃ الکرسی',
        ar: 'آية الكرسي',
      ),
      arabic:
          'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ ۚ لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ ۚ لَهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ ۗ مَنْ ذَا الَّذِي يَشْفَعُ عِنْدَهُ إِلَّا بِإِذْنِهِ ۚ يَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ ۖ وَلَا يُحِيطُونَ بِشَيْءٍ مِنْ عِلْمِهِ إِلَّا بِمَا شَاءَ ۚ وَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالْأَرْضَ ۖ وَلَا يَئُودُهُ حِفْظُهُمَا ۚ وَهُوَ الْعَلِيُّ الْعَظِيمُ',
      transliteration: 'Allahu la ilaha illa huwal-Hayyul-Qayyum...',
      meaning: LocalizedText(
        en: 'Guardian protection through the entire night until Fajr.',
        ur: 'فجر تک پوری رات اللہ کی طرف سے حفاظت۔',
        ar: 'حفظ من الله طوال الليل حتى الفجر.',
      ),
      reference: 'Al-Baqarah 2:255',
      target: 1,
    ),
    AdhkarItem(
      id: 'e_quls',
      title: LocalizedText(
        en: 'Surah Al-Ikhlas, Al-Falaq & An-Nas',
        ur: 'تین قل (اخلاص، فلق، ناس)',
        ar: 'المعوذات الثلاث',
      ),
      arabic:
          'قُلْ هُوَ اللَّهُ أَحَدٌ ۝ قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ ۝ قُلْ أَعُوذُ بِرَبِّ النَّاسِ',
      transliteration: 'Recite each 3 times; blow softly into palms.',
      meaning: LocalizedText(
        en: 'Peaceful sleep shielded from every harm.',
        ur: 'پرسکون نیند اور ہر شر سے حفاظت۔',
        ar: 'نوم هادئ وحفظ من كل سوء.',
      ),
      reference: 'Sahih al-Bukhari',
      target: 3,
    ),
    AdhkarItem(
      id: 'e_amsayna',
      title: LocalizedText(
        en: 'Entering the Evening',
        ur: 'شام کی دعا',
        ar: 'دعاء المساء',
      ),
      arabic:
          'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
      transliteration: 'Amsayna wa amsal-mulku lillah, wal-hamdu lillah...',
      meaning: LocalizedText(
        en: 'We have entered the evening and all praise belongs to Allah.',
        ur: 'ہم نے شام کی اور تمام بادشاہت اللہ ہی کی ہے۔',
        ar: 'أمسينا والملك لله والحمد لله.',
      ),
      reference: 'Sahih Muslim',
      target: 1,
    ),
    AdhkarItem(
      id: 'e_tammat',
      title: LocalizedText(
        en: 'Refuge in Perfect Words',
        ur: 'کلماتِ تامات کی پناہ',
        ar: 'الاستعاذة بكلمات الله التامات',
      ),
      arabic: 'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ',
      transliteration: 'A’udhu bikalimatillahit-tammati min sharri ma khalaq.',
      meaning: LocalizedText(
        en: 'I seek refuge in Allah’s perfect words from all evil created.',
        ur: 'میں اللہ کے کامل کلمات کی پناہ مانگتا ہوں اس کی مخلوق کے شر سے۔',
        ar: 'أعوذ بكلمات الله التامات من شر ما خلق.',
      ),
      reference: 'Sahih Muslim',
      target: 3,
    ),
    AdhkarItem(
      id: 'e_bismillah',
      title: LocalizedText(
        en: 'Shield from Every Harm',
        ur: 'ہر نقصان سے حفاظت',
        ar: 'التحصين من كل ضرر',
      ),
      arabic:
          'بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ',
      transliteration: 'Bismillahilladhi la yadurru ma’asmihi shay’un...',
      meaning: LocalizedText(
        en: 'Peace and security for home, heart, and family.',
        ur: 'گھر، دل اور خاندان کے لیے امن و حفاظت۔',
        ar: 'أمان وحفظ للقلب والبيت والأهل.',
      ),
      reference: 'Abu Dawud',
      target: 3,
    ),
    AdhkarItem(
      id: 'e_sayyid',
      title: LocalizedText(
        en: 'Sayyidul Istighfar',
        ur: 'سید الاستغفار',
        ar: 'سيد الاستغفار',
      ),
      arabic:
          'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَٰهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَىٰ عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ، أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ، أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ، وَأَبُوءُ بِذَنْبِي فَاغْفِرْ لِي فَإِنَّهُ لَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ',
      transliteration: 'Allahumma Anta Rabbi la ilaha illa Anta...',
      meaning: LocalizedText(
        en: 'End the day with a forgiven, light, and peaceful heart.',
        ur: 'دن کا اختتام بخشے ہوئے اور مطمئن دل کے ساتھ کریں۔',
        ar: 'اختم يومك بقلب طاهر ومغفور.',
      ),
      reference: 'Sahih al-Bukhari',
      target: 1,
    ),
    AdhkarItem(
      id: 'e_hasbi',
      title: LocalizedText(
        en: 'Allah is Sufficient for Me',
        ur: 'میرے لیے اللہ کافی ہے',
        ar: 'حسبي الله',
      ),
      arabic:
          'حَسْبِيَ اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ ۖ عَلَيْهِ تَوَكَّلْتُ ۖ وَهُوَ رَبُّ الْعَرْشِ الْعَظِيمِ',
      transliteration:
          'Hasbiyallahu la ilaha illa Huwa, ‘alayhi tawakkaltu...',
      meaning: LocalizedText(
        en: 'Rest all worries with Allah before sleeping.',
        ur: 'سونے سے پہلے ہر فکر اللہ کے سپرد کر دیں۔',
        ar: 'فوّض أمرك لله قبل النوم.',
      ),
      reference: 'At-Tawbah 9:129',
      target: 7,
    ),
    AdhkarItem(
      id: 'e_subhan',
      title: LocalizedText(
        en: 'SubhanAllahi wa bihamdihi',
        ur: 'سبحان اللہ وبحمدہ',
        ar: 'سبحان الله وبحمده',
      ),
      arabic: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
      transliteration: 'SubhanAllahi wa bihamdihi.',
      meaning: LocalizedText(
        en: 'Glory be to Allah and praise Him.',
        ur: 'اللہ پاک ہے اور تمام تعریفیں اسی کے لیے ہیں۔',
        ar: 'سبحان الله وبحمده.',
      ),
      reference: 'Sahih Muslim',
      target: 100,
    ),
  ];

  static const List<AdhkarItem> peace = [
    AdhkarItem(
      id: 'p_hazan',
      title: LocalizedText(
        en: 'Relief from Anxiety & Depression',
        ur: 'پریشانی، غم اور ذہنی دباؤ سے نجات',
        ar: 'دعاء الهم والحزن',
      ),
      arabic:
          'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ وَالْحَزَنِ، وَالْعَجْزِ وَالْكَسَلِ، وَالْبُخْلِ وَالْجُبْنِ، وَضَلَعِ الدَّيْنِ وَغَلَبَةِ الرِّجَالِ',
      transliteration: 'Allahumma inni a’udhu bika minal-hammi wal-hazan...',
      meaning: LocalizedText(
        en: 'O Allah, I seek refuge in You from worry, grief, weakness, and heavy burdens.',
        ur: 'یا اللہ، میں فکر، غم، کمزوری اور بوجھ سے تیری پناہ مانگتا ہوں۔',
        ar: 'اللهم إني أعوذ بك من الهم والحزن وثقل الدَّين.',
      ),
      reference: 'Sahih al-Bukhari',
      target: 3,
    ),
    AdhkarItem(
      id: 'p_yunus',
      title: LocalizedText(
        en: 'Dua of Prophet Yunus (عليه السلام)',
        ur: 'دعائے یونس علیہ السلام',
        ar: 'دعاء يونس عليه السلام',
      ),
      arabic:
          'لَا إِلَٰهَ إِلَّا أَنْتَ سُبْحَانَكَ إِنِّي كُنْتُ مِنَ الظَّالِمِينَ',
      transliteration:
          'La ilaha illa Anta, Subhanaka inni kuntu minaz-zalimin.',
      meaning: LocalizedText(
        en: 'A light of relief in every dark or overwhelming moment.',
        ur: 'ہر مشکل اور دل کے بوجھ کے لیے کشادگی کی دعا۔',
        ar: 'فرجٌ بإذن الله لكل كرب وضيق.',
      ),
      reference: 'Al-Anbiya 21:87',
      target: 40,
    ),
    AdhkarItem(
      id: 'p_sharh',
      title: LocalizedText(
        en: 'With Hardship Comes Ease',
        ur: 'بیشک مشکل کے ساتھ آسانی ہے',
        ar: 'إن مع العسر يسراً',
      ),
      arabic: 'فَإِنَّ مَعَ الْعُسْرِ يُسْرًا ۝ إِنَّ مَعَ الْعُسْرِ يُسْرًا',
      transliteration: 'Fa inna ma’al-‘usri yusra, inna ma’al-‘usri yusra.',
      meaning: LocalizedText(
        en: 'Allah’s gentle promise: relief surrounds every hardship twice over.',
        ur: 'اللہ کا وعدہ: ہر ایک تنگی کے ساتھ دو آسانیاں ہیں۔',
        ar: 'وعد الله لعباده بأن اليسر ملازم للعسر.',
      ),
      reference: 'Ash-Sharh 94:5–6',
      target: 7,
    ),
    AdhkarItem(
      id: 'p_rahmat',
      title: LocalizedText(
        en: 'When the Mind Feels Heavy',
        ur: 'جب دل بے چین ہو',
        ar: 'عند ثقل القلب',
      ),
      arabic:
          'اللَّهُمَّ رَحْمَتَكَ أَرْجُو فَلَا تَكِلْنِي إِلَىٰ نَفْسِي طَرْفَةَ عَيْنٍ، وَأَصْلِحْ لِي شَأْنِي كُلَّهُ، لَا إِلَٰهَ إِلَّا أَنْتَ',
      transliteration:
          'Allahumma rahmataka arju fala takilni ila nafsi tarfata ‘ayn...',
      meaning: LocalizedText(
        en: 'O Allah, I hope for Your mercy; mend every part of my affairs.',
        ur: 'یا اللہ، میں تیری رحمت کا امیدوار ہوں، میرے تمام معاملات سنوار دے۔',
        ar: 'اللهم رحمتك أرجو فأصلح لي شأني كله.',
      ),
      reference: 'Abu Dawud',
      target: 3,
    ),
    AdhkarItem(
      id: 'p_hasbuna',
      title: LocalizedText(
        en: 'Total Trust & Calm',
        ur: 'کامل توکل اور اطمینان',
        ar: 'التوكل والطمأنينة',
      ),
      arabic: 'حَسْبُنَا اللَّهُ وَنِعْمَ الْوَكِيلُ',
      transliteration: 'Hasbunallahu wa ni’mal-wakeel.',
      meaning: LocalizedText(
        en: 'Allah is sufficient for us and the best Disposer of affairs.',
        ur: 'اللہ ہمارے لیے کافی ہے اور بہترین کارساز ہے۔',
        ar: 'حسبنا الله ونعم الوكيل.',
      ),
      reference: 'Aal-Imran 3:173',
      target: 33,
    ),
    AdhkarItem(
      id: 'p_sahla',
      title: LocalizedText(
        en: 'Making Difficult Tasks Easy',
        ur: 'مشکل کو آسان کرنے کی دعا',
        ar: 'دعاء تيسير الأمور',
      ),
      arabic:
          'اللَّهُمَّ لَا سَهْلَ إِلَّا مَا جَعَلْتَهُ سَهْلًا، وَأَنْتَ تَجْعَلُ الْحَزْنَ إِذَا شِئْتَ سَهْلًا',
      transliteration:
          'Allahumma la sahla illa ma ja’altahu sahla, wa Anta taj’alul-hazna idha shi’ta sahla.',
      meaning: LocalizedText(
        en: 'Nothing is easy except what You make easy, and You soften even deep sorrow.',
        ur: 'کوئی کام آسان نہیں مگر جسے تو آسان کر دے، اور تو غم و مشکل کو بھی آسان بنا دیتا ہے۔',
        ar: 'اللهم لا سهل إلا ما جعلته سهلاً.',
      ),
      reference: 'Sahih Ibn Hibban',
      target: 3,
    ),
  ];
}
