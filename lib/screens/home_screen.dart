import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;
import '../core/app_storage.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../data/adhkar_data.dart';
import '../models/spiritual_models.dart';
import '../services/prayer_service.dart';

class _HeartMood {
  final String id;
  final LocalizedText label;
  final String arabic;
  final LocalizedText guidance;
  final LocalizedText cta;
  final int targetTab;
  final int targetSubTab;

  const _HeartMood({
    required this.id,
    required this.label,
    required this.arabic,
    required this.guidance,
    required this.cta,
    required this.targetTab,
    this.targetSubTab = 0,
  });
}

const List<_HeartMood> _moods = [
  _HeartMood(
    id: 'heavy',
    label: LocalizedText(en: 'Heavy / Sad', ur: 'اداس دل', ar: 'قلب حزين'),
    arabic: 'لَا إِلَٰهَ إِلَّا أَنْتَ سُبْحَانَكَ إِنِّي كُنْتُ مِنَ الظَّالِمِينَ',
    guidance: LocalizedText(
      en: 'Even in deep sorrow, Allah hears the quietest sigh. Read this dua slowly with calm breath.',
      ur: 'گہرے غم اور اداسی میں بھی اللہ دل کی خاموش پکار سنتا ہے۔ سکون سے یہ دعا پڑھیں۔',
      ar: 'حتى في أشد الحزن، يسمع الله أنين القلب. اقرأ هذا الدعاء بهدوء.',
    ),
    cta: LocalizedText(
      en: 'Open Peace & Relief',
      ur: 'سکون و تسلی کے اذکار',
      ar: 'أذكار السكينة',
    ),
    targetTab: 1,
    targetSubTab: 2,
  ),
  _HeartMood(
    id: 'anxious',
    label: LocalizedText(en: 'Anxious', ur: 'بے چین', ar: 'قلق'),
    arabic: 'حَسْبُنَا اللَّهُ وَنِعْمَ الْوَكِيلُ',
    guidance: LocalizedText(
      en: '“Allah is sufficient for us.” Close your eyes and rest silently in Zikr-e-Qalbi.',
      ur: '”اللہ ہمارے لیے کافی ہے۔“ آنکھیں بند کر کے ذکرِ قلبی کی خاموشی میں سانس لیں۔',
      ar: '﴿حسبنا الله ونعم الوكيل﴾. أغلق عينيك واسكن في الذكر القلبي.',
    ),
    cta: LocalizedText(
      en: 'Enter Zikr-e-Qalbi',
      ur: 'ذکرِ قلبی شروع کریں',
      ar: 'ادخل الذكر القلبي',
    ),
    targetTab: 4,
  ),
  _HeartMood(
    id: 'protected',
    label: LocalizedText(en: 'Need Shield', ur: 'حفاظت', ar: 'تحصين'),
    arabic: 'بِسْمِ اللَّهِ أَرْقِيكَ، اللَّهُ يَشْفِيكَ',
    guidance: LocalizedText(
      en: 'Take refuge in Allah’s words against Evil Eye, Hasad, and Sihr-at-Tafreeq.',
      ur: 'نظرِ بد، حسد اور سحرِ تفریق سے اللہ کے کلام کی پناہ حاصل کریں۔',
      ar: 'تحصّن بكلمات الله من العين والحسد وسحر التفريق.',
    ),
    cta: LocalizedText(
      en: 'Open Ruqyah Shield',
      ur: 'رقیہ شرعیہ کھولیں',
      ar: 'افتح الرقية الشرعية',
    ),
    targetTab: 2,
    targetSubTab: 0,
  ),
  _HeartMood(
    id: 'tired',
    label: LocalizedText(en: 'Tired Mind', ur: 'تھکا ہوا ذہن', ar: 'ذهن متعب'),
    arabic: 'يَا حَيُّ يَا قَيُّومُ بِرَحْمَتِكَ أَسْتَغِيثُ',
    guidance: LocalizedText(
      en: 'Let your shoulders drop. Tap gently on the Tasbeeh circle without rushing.',
      ur: 'ذہن کا بوجھ ہلکا کریں اور تسبیح کے دائرے پر آرام سے ذکر کریں۔',
      ar: 'أرح ذهنك وسبّح بهدوء على مسبحة السكينة.',
    ),
    cta: LocalizedText(
      en: 'Open Tasbeeh',
      ur: 'تسبیح کھولیں',
      ar: 'افتح التسبيح',
    ),
    targetTab: 3,
  ),
  _HeartMood(
    id: 'grateful',
    label: LocalizedText(en: 'Grateful', ur: 'شکر گزار', ar: 'شاكر'),
    arabic: 'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
    guidance: LocalizedText(
      en: 'Gratitude keeps the heart radiant and multiplies serenity.',
      ur: 'شکر دل کو روشن رکھتا ہے اور سکون میں اضافہ کرتا ہے۔',
      ar: 'الشكر ينير القلب ويزيد الطمأنينة.',
    ),
    cta: LocalizedText(
      en: 'Count Alhamdulillah',
      ur: 'الحمدللہ کا ذکر',
      ar: 'سبّح بالحمد',
    ),
    targetTab: 3,
  ),
];

class HomeScreen extends StatefulWidget {
  final AppLang lang;
  final int refreshNonce;
  final VoidCallback onOpenPrayer;
  final void Function(int tab, {int subTab}) onNavigate;

  const HomeScreen({
    super.key,
    required this.lang,
    required this.refreshNonce,
    required this.onOpenPrayer,
    required this.onNavigate,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedMoodId;

  String _prayerName(Prayer p) {
    final l = widget.lang;
    return switch (p) {
      Prayer.fajr => AppStrings.pick(l, en: 'Fajr', ur: 'فجر', ar: 'الفجر'),
      Prayer.sunrise =>
        AppStrings.pick(l, en: 'Sunrise', ur: 'طلوعِ آفتاب', ar: 'الشروق'),
      Prayer.dhuhr => AppStrings.pick(l, en: 'Dhuhr', ur: 'ظہر', ar: 'الظهر'),
      Prayer.asr => AppStrings.pick(l, en: 'Asr', ur: 'عصر', ar: 'العصر'),
      Prayer.maghrib =>
        AppStrings.pick(l, en: 'Maghrib', ur: 'مغرب', ar: 'المغرب'),
      Prayer.isha => AppStrings.pick(l, en: 'Isha', ur: 'عشاء', ar: 'العشاء'),
      Prayer.none => AppStrings.pick(l, en: 'Fajr', ur: 'فجر', ar: 'الفجر'),
    };
  }

  String _countdownLabel(DateTime? target) {
    if (target == null) return '';
    final diff = target.difference(DateTime.now());
    if (diff.isNegative) return '';
    final h = diff.inHours;
    final m = diff.inMinutes % 60;
    return h > 0 ? '${h}h ${m}m' : '${m}m';
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.lang;
    final accent = AppTheme.accent(context);
    final soft = AppTheme.softText(context);
    final muted = AppTheme.mutedText(context);

    final schedule = PrayerService.calculate(
      lat: AppStorage.latitude,
      lng: AppStorage.longitude,
      methodKey: AppStorage.calcMethod,
      useHanafi: AppStorage.useHanafi,
    );
    final nextTimeText = schedule.nextPrayerTime != null
        ? DateFormat.jm().format(schedule.nextPrayerTime!)
        : '--:--';
    final countdown = _countdownLabel(schedule.nextPrayerTime);

    final allAdhkar = [
      ...AdhkarData.morning,
      ...AdhkarData.evening,
      ...AdhkarData.peace,
    ];
    final doneAdhkar = allAdhkar
        .where((a) => AppStorage.getAdhkarCount(a.id) >= a.target)
        .length;
    final adhkarProgress =
        allAdhkar.isEmpty ? 0.0 : doneAdhkar / allAdhkar.length;
    final pct = (adhkarProgress * 100).round();

    final selectedMood = _selectedMoodId == null
        ? null
        : _moods.firstWhere((m) => m.id == _selectedMoodId);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Text(
          AppStrings.greeting(l),
          style: TextStyle(
            fontSize: 12,
            letterSpacing: 1.4,
            color: accent,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          AppStrings.sanctuaryTitle(l),
          style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
        ),
        Text(
          AppStrings.sanctuarySubtitle(l),
          style: TextStyle(fontSize: 12, color: muted),
        ),
        const SizedBox(height: 14),

        // Hero Ayah Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                Text(
                  'أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ',
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontSize: 23,
                    height: 1.85,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  AppStrings.ayahPeaceMeaning(l),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: soft, height: 1.5),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Mood Soother Check-In
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.pick(
                    l,
                    en: 'How does your heart feel right now?',
                    ur: 'اس وقت آپ کا دل کیسا محسوس کر رہا ہے؟',
                    ar: 'كيف يشعر قلبك الآن؟',
                  ),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: soft,
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _moods.map((m) {
                      final active = m.id == _selectedMoodId;
                      return Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: ChoiceChip(
                          label: Text(
                            AppStrings.pick(
                              l,
                              en: m.label.en,
                              ur: m.label.ur,
                              ar: m.label.ar,
                            ),
                          ),
                          selected: active,
                          onSelected: (_) => setState(
                            () => _selectedMoodId = active ? null : m.id,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                if (selectedMood != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: accent.withValues(alpha: 0.10),
                      border: Border.all(color: accent.withValues(alpha: 0.25)),
                    ),
                    child: Column(
                      children: [
                        Text(
                          selectedMood.arabic,
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                          style: const TextStyle(fontSize: 19, height: 1.8),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          AppStrings.pick(
                            l,
                            en: selectedMood.guidance.en,
                            ur: selectedMood.guidance.ur,
                            ar: selectedMood.guidance.ar,
                          ),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12.5,
                            color: soft,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        FilledButton(
                          onPressed: () => widget.onNavigate(
                            selectedMood.targetTab,
                            subTab: selectedMood.targetSubTab,
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: accent,
                            foregroundColor: const Color(0xFF061B17),
                          ),
                          child: Text(
                            AppStrings.pick(
                              l,
                              en: selectedMood.cta.en,
                              ur: selectedMood.cta.ur,
                              ar: selectedMood.cta.ar,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Next Regional Namaz Card
        Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: widget.onOpenPrayer,
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: accent.withValues(alpha: 0.16),
                    child: Icon(Icons.mosque_outlined, color: accent),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.pick(
                            l,
                            en: 'Next Namaz · ${AppStorage.cityName}',
                            ur: 'اگلی نماز · ${AppStorage.cityName}',
                            ar: 'الصلاة القادمة · ${AppStorage.cityName}',
                          ),
                          style: TextStyle(fontSize: 12, color: muted),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${_prayerName(schedule.nextPrayer)} · $nextTimeText',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (countdown.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(99),
                        color: accent.withValues(alpha: 0.14),
                      ),
                      child: Text(
                        countdown,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: accent,
                        ),
                      ),
                    ),
                  const SizedBox(width: 4),
                  Icon(Icons.chevron_right_rounded, color: accent),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Daily Remembrance Progress Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                SizedBox(
                  width: 46,
                  height: 46,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: adhkarProgress,
                        strokeWidth: 4,
                        backgroundColor: accent.withValues(alpha: 0.16),
                        color: accent,
                        strokeCap: StrokeCap.round,
                      ),
                      Text(
                        '$pct%',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.pick(
                          l,
                          en: 'Today’s Remembrance',
                          ur: 'آج کے اذکار و تسبیح',
                          ar: 'ذكر اليوم',
                        ),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        AppStrings.pick(
                          l,
                          en: '$doneAdhkar / ${allAdhkar.length} Adhkar · ${AppStorage.tasbeehTotal} Tasbeeh',
                          ur: '$doneAdhkar / ${allAdhkar.length} اذکار · ${AppStorage.tasbeehTotal} تسبیح',
                          ar: '$doneAdhkar / ${allAdhkar.length} أذكار · ${AppStorage.tasbeehTotal} تسبيحة',
                        ),
                        style: TextStyle(fontSize: 12, color: muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Quick Sanctuary Portals Grid
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.28,
          children: [
            _PortalCard(
              icon: Icons.wb_sunny_outlined,
              title: AppStrings.morning(l),
              subtitle: AppStrings.pick(
                l,
                en: 'Morning Adhkar',
                ur: 'صبح کے اذکار',
                ar: 'أذكار الصباح',
              ),
              accent: accent,
              onTap: () => widget.onNavigate(1, subTab: 0),
            ),
            _PortalCard(
              icon: Icons.nights_stay_outlined,
              title: AppStrings.evening(l),
              subtitle: AppStrings.pick(
                l,
                en: 'Evening Adhkar',
                ur: 'شام کے اذکار',
                ar: 'أذكار المساء',
              ),
              accent: AppTheme.teal,
              onTap: () => widget.onNavigate(1, subTab: 1),
            ),
            _PortalCard(
              icon: Icons.shield_outlined,
              title: AppStrings.navRuqyah(l),
              subtitle: AppStrings.pick(
                l,
                en: 'Evil Eye & Tafreeq',
                ur: 'نظرِ بد و سحرِ تفریق',
                ar: 'العين والسحر',
              ),
              accent: accent,
              onTap: () => widget.onNavigate(2, subTab: 0),
            ),
            _PortalCard(
              icon: Icons.radio_button_checked,
              title: AppStrings.navTasbeeh(l),
              subtitle: AppStrings.pick(
                l,
                en: '${AppStorage.tasbeehTotal} total',
                ur: '${AppStorage.tasbeehTotal} کل ذکر',
                ar: '${AppStorage.tasbeehTotal} مجموع',
              ),
              accent: AppTheme.teal,
              onTap: () => widget.onNavigate(3),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Zikr-e-Qalbi Sanctuary Banner
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [Color(0xFF103D34), Color(0xFF061A16)],
            ),
            border: Border.all(color: AppTheme.gold.withValues(alpha: 0.35)),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: () => widget.onNavigate(4),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.pick(
                            l,
                            en: 'NAQSHBANDI AHLUS-SUNNAH',
                            ur: 'نقشبندی اہلِ سنت',
                            ar: 'النقشبندية أهل السنة',
                          ),
                          style: const TextStyle(
                            fontSize: 11,
                            letterSpacing: 1.2,
                            color: AppTheme.gold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          AppStrings.pick(
                            l,
                            en: 'Zikr-e-Qalbi Sanctuary',
                            ur: 'ذکرِ قلبی کی خلوت گاہ',
                            ar: 'خلوة الذكر القلبي',
                          ),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFFF7F2E5),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          AppStrings.pick(
                            l,
                            en: 'Silent heart remembrance · Lataif focus',
                            ur: 'خاموش ذکرِ قلبی · لطائفِ ستہ',
                            ar: 'ذكر القلب الصامت · اللطائف الست',
                          ),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFFB5CDC4),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 54,
                    height: 54,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppTheme.gold.withValues(alpha: 0.16),
                      border: Border.all(
                        color: AppTheme.gold.withValues(alpha: 0.55),
                      ),
                    ),
                    child: const Text(
                      'اللّٰه',
                      style: TextStyle(fontSize: 20, color: Color(0xFFF9E7BC)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PortalCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accent;
  final VoidCallback onTap;

  const _PortalCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: accent.withValues(alpha: 0.15),
                child: Icon(icon, color: accent, size: 20),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: AppTheme.mutedText(context),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
