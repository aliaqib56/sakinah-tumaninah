import 'dart:async';
import 'package:flutter/material.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../data/zikr_data.dart';
import '../models/spiritual_models.dart';

class QalbiScreen extends StatefulWidget {
  final AppLang lang;
  const QalbiScreen({super.key, required this.lang});

  @override
  State<QalbiScreen> createState() => _QalbiScreenState();
}

class _QalbiScreenState extends State<QalbiScreen> {
  int _selectedMinutes = 10;
  int _secondsLeft = 600;
  bool _running = false;
  Timer? _timer;
  int _tick = 0;
  LatifahPoint _selected = ZikrData.lataif.first;

  void _setMinutes(int m) {
    _stop();
    setState(() {
      _selectedMinutes = m;
      _secondsLeft = m * 60;
    });
  }

  void _toggle() {
    if (_running) {
      _stop();
    } else {
      setState(() => _running = true);
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() {
          _tick++;
          if (_secondsLeft > 0) {
            _secondsLeft--;
          } else {
            _stop();
          }
        });
      });
    }
  }

  void _stop() {
    _timer?.cancel();
    _running = false;
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _clock {
    final m = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final s = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.lang;
    final phases = [
      AppStrings.pick(l, en: 'Breathe softly', ur: 'نرم سانس لیں', ar: 'تنفّس بهدوء'),
      AppStrings.pick(l, en: 'Rest in Qalb', ur: 'قلب میں سکون', ar: 'السكون في القلب'),
      AppStrings.pick(l, en: 'Exhale peace', ur: 'اطمینان سے سانس چھوڑیں', ar: 'زفير السكينة'),
      'اللّٰه · اللّٰه',
    ];
    final phaseText = _running
        ? phases[(_tick ~/ 4) % phases.length]
        : AppStrings.pick(l, en: 'Stillness', ur: 'خاموشی', ar: 'السكينة');

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Text(
          AppStrings.pick(
            l,
            en: 'Zikr-e-Qalbi Sanctuary',
            ur: 'ذکرِ قلبی (نقشبندی اہلِ سنت)',
            ar: 'الذكر القلبي (النقشبندية)',
          ),
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 12),

        // Always-calm candlelit emerald meditation medallion
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const RadialGradient(
              radius: 1.05,
              colors: [Color(0xFF103830), Color(0xFF041412)],
            ),
            border: Border.all(color: AppTheme.gold.withValues(alpha: 0.3)),
          ),
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 1600),
                curve: Curves.easeInOut,
                width: _running && _tick.isEven ? 148 : 132,
                height: _running && _tick.isEven ? 148 : 132,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.gold.withValues(alpha: 0.14),
                  border: Border.all(
                    color: AppTheme.gold.withValues(alpha: 0.55),
                    width: 1.6,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.gold.withValues(alpha: _running ? 0.25 : 0.12),
                      blurRadius: _running ? 36 : 18,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'اللّٰه',
                      style: TextStyle(fontSize: 34, color: Color(0xFFF9E7BC)),
                    ),
                    Text(
                      phaseText,
                      style: const TextStyle(fontSize: 11, color: AppTheme.gold),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Text(
                _clock,
                style: const TextStyle(
                  fontSize: 32,
                  color: Color(0xFFF6EFE0),
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                children: [5, 10, 15, 30, 40].map((m) {
                  return ChoiceChip(
                    label: Text('${m}m'),
                    selected: _selectedMinutes == m,
                    onSelected: (_) => _setMinutes(m),
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FilledButton(
                    onPressed: _toggle,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppTheme.gold,
                      foregroundColor: const Color(0xFF061B17),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 12,
                      ),
                    ),
                    child: Text(
                      _running
                          ? AppStrings.pick(
                              l,
                              en: 'Pause',
                              ur: 'روکیں',
                              ar: 'إيقاف مؤقت',
                            )
                          : AppStrings.pick(
                              l,
                              en: 'Begin Silence',
                              ur: 'خاموشی شروع کریں',
                              ar: 'ابدأ السكينة',
                            ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton(
                    onPressed: () => _setMinutes(_selectedMinutes),
                    child: Text(AppStrings.reset(l)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Interactive Lataif-e-Sitta Map
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.pick(
                    l,
                    en: 'Lataif-e-Sitta (Tap to Focus)',
                    ur: 'لطائفِ ستہ (توجہ کے لیے منتخب کریں)',
                    ar: 'اللطائف الست (اضغط للتركيز)',
                  ),
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 10),
                LayoutBuilder(
                  builder: (context, constraints) {
                    const height = 220.0;
                    final width = constraints.maxWidth;
                    return Container(
                      height: height,
                      width: width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color: const Color(0xFF061B17),
                        border: Border.all(
                          color: AppTheme.gold.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Stack(
                        children: ZikrData.lataif.map((pt) {
                          final active = pt.id == _selected.id;
                          return Positioned(
                            left: width * pt.x - (active ? 15 : 12),
                            top: height * pt.y - (active ? 15 : 12),
                            child: GestureDetector(
                              onTap: () => setState(() => _selected = pt),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 220),
                                width: active ? 30 : 24,
                                height: active ? 30 : 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: pt.color,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: active ? 2.4 : 1,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: pt.color.withValues(alpha: 0.8),
                                      blurRadius: active ? 20 : 10,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                Text(
                  '${AppStrings.pick(l, en: _selected.title.en, ur: _selected.title.ur, ar: _selected.title.ar)} — ${AppStrings.pick(l, en: _selected.location.en, ur: _selected.location.ur, ar: _selected.location.ar)}',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.accent(context),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  AppStrings.pick(
                    l,
                    en: _selected.guidance.en,
                    ur: _selected.guidance.ur,
                    ar: _selected.guidance.ar,
                  ),
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.55,
                    color: AppTheme.softText(context),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Text(
              AppStrings.pick(
                l,
                en: 'Adab Note: Learn formal Tawajjuh and progression of Lataif under a qualified Shaykh / Murshid of the Ahlus-Sunnah Naqshbandi silsila.',
                ur: 'ادب: لطائف و مراقبات کی باقاعدہ مشق اہلِ سنت سلسلہ نقشبندیہ کے مستند شیخ و مرشد کی رہنمائی میں کریں۔',
                ar: 'ملاحظة أدبية: تعلّم التوجه ومراتب اللطائف يكون بإرشاد شيخ صادق من أهل السنة والجماعة.',
              ),
              style: TextStyle(
                fontSize: 12,
                height: 1.55,
                color: AppTheme.mutedText(context),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
