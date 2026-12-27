import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../core/app_storage.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../services/prayer_service.dart';

class HomeScreen extends StatelessWidget {
  final AppLang lang;
  final void Function(int tab, {int subTab}) onNavigate;

  const HomeScreen({
    super.key,
    required this.lang,
    required this.onNavigate,
  });

  String _prayerName(Prayer p) => switch (p) {
        Prayer.fajr => AppStrings.pick(lang, en: 'Fajr', ur: 'فجر', ar: 'الفجر'),
        Prayer.sunrise =>
          AppStrings.pick(lang, en: 'Sunrise', ur: 'طلوعِ آفتاب', ar: 'الشروق'),
        Prayer.dhuhr =>
          AppStrings.pick(lang, en: 'Dhuhr', ur: 'ظہر', ar: 'الظهر'),
        Prayer.asr => AppStrings.pick(lang, en: 'Asr', ur: 'عصر', ar: 'العصر'),
        Prayer.maghrib =>
          AppStrings.pick(lang, en: 'Maghrib', ur: 'مغرب', ar: 'المغرب'),
        Prayer.isha => AppStrings.pick(lang, en: 'Isha', ur: 'عشاء', ar: 'العشاء'),
        Prayer.none => AppStrings.pick(lang, en: 'Fajr', ur: 'فجر', ar: 'الفجر'),
      };

  @override
  Widget build(BuildContext context) {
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

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Text(
          AppStrings.greeting(lang),
          style: TextStyle(
            fontSize: 12,
            letterSpacing: 1.4,
            color: accent,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          AppStrings.sanctuaryTitle(lang),
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
        ),
        Text(
          AppStrings.sanctuarySubtitle(lang),
          style: TextStyle(fontSize: 12, color: muted),
        ),
        const SizedBox(height: 16),

        // Hero Ayah Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  'أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    height: 1.8,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  AppStrings.ayahPeaceMeaning(lang),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: soft, height: 1.5),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Next Regional Namaz Banner
        Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => onNavigate(1),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: accent.withValues(alpha: 0.16),
                    child: Icon(Icons.mosque_outlined, color: accent),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.pick(
                            lang,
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
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: accent),
                ],
              ),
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
              title: AppStrings.morning(lang),
              subtitle: AppStrings.pick(
                lang,
                en: 'Morning Adhkar',
                ur: 'صبح کے اذکار',
                ar: 'أذكار الصباح',
              ),
              accent: accent,
              onTap: () => onNavigate(2, subTab: 0),
            ),
            _PortalCard(
              icon: Icons.nights_stay_outlined,
              title: AppStrings.evening(lang),
              subtitle: AppStrings.pick(
                lang,
                en: 'Evening Adhkar',
                ur: 'شام کے اذکار',
                ar: 'أذكار المساء',
              ),
              accent: AppTheme.teal,
              onTap: () => onNavigate(2, subTab: 1),
            ),
            _PortalCard(
              icon: Icons.shield_outlined,
              title: AppStrings.navRuqyah(lang),
              subtitle: AppStrings.pick(
                lang,
                en: 'Evil Eye & Tafreeq',
                ur: 'نظرِ بد و سحرِ تفریق',
                ar: 'العين والسحر',
              ),
              accent: accent,
              onTap: () => onNavigate(3, subTab: 0),
            ),
            _PortalCard(
              icon: Icons.radio_button_checked,
              title: AppStrings.navTasbeeh(lang),
              subtitle: AppStrings.pick(
                lang,
                en: '${AppStorage.tasbeehTotal} total',
                ur: '${AppStorage.tasbeehTotal} کل ذکر',
                ar: '${AppStorage.tasbeehTotal} مجموع',
              ),
              accent: AppTheme.teal,
              onTap: () => onNavigate(4),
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
            onTap: () => onNavigate(5),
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
                            lang,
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
                            lang,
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
                            lang,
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
