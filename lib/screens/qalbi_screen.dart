import 'dart:async';
import 'dart:math' as math;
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

class _QalbiScreenState extends State<QalbiScreen>
    with SingleTickerProviderStateMixin {
  int _selectedMinutes = 10;
  int _secondsLeft = 600;
  bool _running = false;
  Timer? _timer;
  int _tick = 0;
  LatifahPoint _selected = ZikrData.lataif.first;

  late final AnimationController _breathCtrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 6500),
  );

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
      _breathCtrl.repeat(reverse: true);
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
    _breathCtrl.stop();
    _running = false;
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _timer?.cancel();
    _breathCtrl.dispose();
    super.dispose();
  }

  String get _clock {
    final m = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final s = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _showAdabSheet() {
    final l = widget.lang;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.pick(
                l,
                en: 'Adab of Zikr-e-Qalbi (Naqshbandi Ahlus-Sunnah)',
                ur: 'آدابِ ذکرِ قلبی (نقشبندی اہلِ سنت)',
                ar: 'آداب الذكر القلبي (النقشبندية)',
              ),
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppTheme.accent(ctx),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              AppStrings.pick(
                l,
                en: '1. Sit calmly in a quiet place, with wudu if possible, facing Qiblah.\n'
                    '2. Begin softly with Astaghfirullah (3×), Durood Sharif (3×), and Surah Al-Fatihah.\n'
                    '3. Keep the lips gently closed and tongue resting on the upper palate.\n'
                    '4. Practice Wuquf-e-Qalbi: turn quiet attention to the Qalb (left chest) with silent remembrance of Allah.\n'
                    '5. Seek formal guidance from a trustworthy Ahlus-Sunnah Shaykh / Murshid for Lataif progression.',
                ur: '1. باوضو ہو کر قبلہ رخ یا کسی پرسکون جگہ آرام سے بیٹھ جائیں۔\n'
                    '2. آہستگی سے استغفار (۳ بار)، درود شریف (۳ بار) اور سورۃ الفاتحہ پڑھیں۔\n'
                    '3. ہونٹ نرمی سے بند رکھیں اور زبان کو اوپر کے تالو سے لگا لیں۔\n'
                    '4. وقوفِ قلبی: تمام خیالات ہٹا کر دل (بائیں جانب) میں خاموشی سے اللہ کی یاد پر توجہ رکھیں۔\n'
                    '5. لطائف و مراقبات کی باقاعدہ تربیت کسی مستند اہلِ سنت شیخ و مرشد کی رہنمائی میں حاصل کریں۔',
                ar: '١. اجلس في هدوء على وضوء متجهاً للقبلة ما أمكن.\n'
                    '٢. ابدأ بالاستغفار (٣) والصلاة على النبي ﷺ (٣) وسورة الفاتحة.\n'
                    '٣. أغلق الشفتين برفق وألصق اللسان بسقف الحنك.\n'
                    '٤. مارس الوقوف القلبي: استشعر ذكر الله الصامت في لطيفة القلب.\n'
                    '٥. اطلب التوجيه من شيخ صادق من أهل السنة والجماعة لمراتب اللطائف.',
              ),
              style: TextStyle(
                fontSize: 13.5,
                height: 1.65,
                color: AppTheme.softText(ctx),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.lang;
    final phases = [
      AppStrings.pick(
        l,
        en: 'Breathe softly',
        ur: 'نرم سانس لیں',
        ar: 'تنفّس بهدوء',
      ),
      AppStrings.pick(
        l,
        en: 'Rest in Qalb',
        ur: 'قلب میں سکون',
        ar: 'السكون في القلب',
      ),
      AppStrings.pick(
        l,
        en: 'Exhale peace',
        ur: 'اطمینان سے سانس چھوڑیں',
        ar: 'زفير السكينة',
      ),
      'اللّٰه · اللّٰه',
    ];
    final phaseText = _running
        ? phases[(_tick ~/ 4) % phases.length]
        : AppStrings.pick(l, en: 'Stillness', ur: 'خاموشی', ar: 'السكينة');

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                AppStrings.pick(
                  l,
                  en: 'Zikr-e-Qalbi Sanctuary',
                  ur: 'ذکرِ قلبی (نقشبندی اہلِ سنت)',
                  ar: 'الذكر القلبي (النقشبندية)',
                ),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            TextButton.icon(
              onPressed: _showAdabSheet,
              icon: const Icon(Icons.menu_book_outlined, size: 17),
              label: Text(
                AppStrings.pick(l, en: 'Adab', ur: 'آداب', ar: 'الآداب'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // Always-calm candlelit emerald meditation medallion wrapped in explicit Dark Theme
        // so chips and buttons maintain high contrast even when Fajr Light Mode is active.
        Theme(
          data: AppTheme.dark(),
          child: Container(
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
                AnimatedBuilder(
                  animation: _breathCtrl,
                  builder: (_, child) {
                    final t = _running
                        ? 0.5 - 0.5 * math.cos(_breathCtrl.value * math.pi)
                        : 0.15;
                    final scale = 1.0 + t * 0.14;
                    return Transform.scale(scale: scale, child: child);
                  },
                  child: Container(
                    width: 144,
                    height: 144,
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
                          color: AppTheme.gold.withValues(
                            alpha: _running ? 0.28 : 0.12,
                          ),
                          blurRadius: _running ? 34 : 18,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'اللّٰه',
                          style: TextStyle(
                            fontSize: 34,
                            color: Color(0xFFF9E7BC),
                          ),
                        ),
                        Text(
                          phaseText,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppTheme.gold,
                          ),
                        ),
                      ],
                    ),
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
                  runSpacing: 6,
                  alignment: WrapAlignment.center,
                  children: [5, 10, 15, 30, 40].map((m) {
                    return ChoiceChip(
                      label: Text('${m}m'),
                      selected: _selectedMinutes == m,
                      onSelected: (_) => _setMinutes(m),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    FilledButton(
                      onPressed: _toggle,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.gold,
                        foregroundColor: const Color(0xFF061B17),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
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
                    OutlinedButton(
                      onPressed: () => _setMinutes(_selectedMinutes),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.darkTextSoft,
                        side: BorderSide(
                          color: AppTheme.gold.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Text(AppStrings.reset(l)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Interactive Lataif-e-Sitta Map with Silhouette Guide
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.pick(
                    l,
                    en: 'Lataif-e-Sitta (Tap a point to focus)',
                    ur: 'لطائفِ ستہ (توجہ کے لیے منتخب کریں)',
                    ar: 'اللطائف الست (اضغط للتركيز)',
                  ),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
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
                        children: [
                          Positioned.fill(
                            child: CustomPaint(
                              painter: _TorsoGuidePainter(),
                            ),
                          ),
                          Positioned(
                            left: 12,
                            bottom: 8,
                            child: Text(
                              AppStrings.pick(
                                l,
                                en: 'Right',
                                ur: 'دائیں',
                                ar: 'يمين',
                              ),
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppTheme.darkTextMuted,
                              ),
                            ),
                          ),
                          Positioned(
                            right: 12,
                            bottom: 8,
                            child: Text(
                              AppStrings.pick(
                                l,
                                en: 'Left (Heart)',
                                ur: 'بائیں (قلب)',
                                ar: 'يسار (القلب)',
                              ),
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppTheme.darkTextMuted,
                              ),
                            ),
                          ),
                          ...ZikrData.lataif.map((pt) {
                            final active = pt.id == _selected.id;
                            return Positioned(
                              left: width * pt.x - (active ? 16 : 13),
                              top: height * pt.y - (active ? 16 : 13),
                              child: GestureDetector(
                                key: Key('latifah_${pt.id}'),
                                onTap: () => setState(() => _selected = pt),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 220),
                                  width: active ? 32 : 26,
                                  height: active ? 32 : 26,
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
                          }),
                        ],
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

class _TorsoGuidePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = AppTheme.gold.withValues(alpha: 0.28);

    final cx = size.width / 2;
    // Head circle aligned with Nafs point (~19% height)
    canvas.drawCircle(Offset(cx, size.height * 0.19), 20, p);

    // Shoulders & torso outline
    final path = Path()
      ..moveTo(cx - 22, size.height * 0.30)
      ..cubicTo(
        cx - 60,
        size.height * 0.36,
        cx - 86,
        size.height * 0.50,
        cx - 90,
        size.height * 0.92,
      )
      ..moveTo(cx + 22, size.height * 0.30)
      ..cubicTo(
        cx + 60,
        size.height * 0.36,
        cx + 86,
        size.height * 0.50,
        cx + 90,
        size.height * 0.92,
      );
    canvas.drawPath(path, p);

    // Subtle centerline
    final dashPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = AppTheme.gold.withValues(alpha: 0.16);
    canvas.drawLine(
      Offset(cx, size.height * 0.32),
      Offset(cx, size.height * 0.88),
      dashPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
