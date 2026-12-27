enum AppLang { en, ur, ar }

class AppStrings {
  static bool isRtl(AppLang lang) => lang == AppLang.ur || lang == AppLang.ar;

  static String code(AppLang lang) => switch (lang) {
        AppLang.en => 'EN',
        AppLang.ur => 'اردو',
        AppLang.ar => 'عربي',
      };

  static String pick(
    AppLang lang, {
    required String en,
    required String ur,
    required String ar,
  }) =>
      switch (lang) {
        AppLang.en => en,
        AppLang.ur => ur,
        AppLang.ar => ar,
      };

  static String appName(AppLang lang) => pick(
        lang,
        en: "Sakinah Tuma'ninah",
        ur: 'سکینہ و طمانینت',
        ar: 'سَكِينَة وَطُمَأْنِينَة',
      );

  static String navHome(AppLang l) =>
      pick(l, en: 'Home', ur: 'ہوم', ar: 'الرئيسية');
  static String navNamaz(AppLang l) =>
      pick(l, en: 'Namaz', ur: 'نماز', ar: 'الصلاة');
  static String navAdhkar(AppLang l) =>
      pick(l, en: 'Adhkar', ur: 'اذکار', ar: 'الأذكار');
  static String navRuqyah(AppLang l) =>
      pick(l, en: 'Ruqyah', ur: 'رقیہ', ar: 'الرقية');
  static String navTasbeeh(AppLang l) =>
      pick(l, en: 'Tasbeeh', ur: 'تسبیح', ar: 'التسبيح');
  static String navQalbi(AppLang l) =>
      pick(l, en: 'Qalbi', ur: 'ذکرِ قلبی', ar: 'قلبي');

  static String greeting(AppLang l) =>
      pick(l, en: 'Assalamu Alaikum', ur: 'السلام علیکم', ar: 'السلام عليكم');

  static String sanctuaryTitle(AppLang l) => pick(
        l,
        en: 'Your quiet sanctuary',
        ur: 'آپ کے دل کا سکون',
        ar: 'ملاذك الهادئ للذكر',
      );

  static String sanctuarySubtitle(AppLang l) => pick(
        l,
        en: 'Offline · Zero ads · Zero tracking',
        ur: 'آف لائن · بغیر اشتہارات · محفوظ',
        ar: 'بدون إنترنت · بلا إعلانات · آمن',
      );

  static String ayahPeaceMeaning(AppLang l) => pick(
        l,
        en: '“Verily, in the remembrance of Allah do hearts find rest.” (Ar-Ra’d 13:28)',
        ur: '”خبردار! اللہ کے ذکر ہی سے دلوں کو اطمینان نصیب ہوتا ہے۔“ (الرعد 13:28)',
        ar: '﴿أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ﴾ (الرعد ١٣:٢٨)',
      );

  static String morning(AppLang l) =>
      pick(l, en: 'Morning', ur: 'صبح', ar: 'الصباح');
  static String evening(AppLang l) =>
      pick(l, en: 'Evening', ur: 'شام', ar: 'المساء');
  static String peace(AppLang l) =>
      pick(l, en: 'Peace & Relief', ur: 'سکون و تسلی', ar: 'السكينة');

  static String evilEye(AppLang l) =>
      pick(l, en: 'Evil Eye & Hasad', ur: 'نظرِ بد و حسد', ar: 'العين والحسد');
  static String sihrTafreeq(AppLang l) =>
      pick(l, en: 'Sihr & Tafreeq', ur: 'سحر اور تفریق', ar: 'السحر والتفريق');
  static String shifaSakina(AppLang l) =>
      pick(l, en: 'Shifa & Sakina', ur: 'شفا و سکینہ', ar: 'الشفاء والسكينة');
  static String sunnahGuide(AppLang l) =>
      pick(l, en: 'Sunnah Guide', ur: 'مسنون طریقہ', ar: 'الهدي النبوي');

  static String reset(AppLang l) =>
      pick(l, en: 'Reset', ur: 'دوبارہ', ar: 'إعادة');
  static String done(AppLang l) =>
      pick(l, en: 'Done', ur: 'مکمل', ar: 'تم');
}
