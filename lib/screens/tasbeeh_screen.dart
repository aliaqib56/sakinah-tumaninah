import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/app_storage.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../data/zikr_data.dart';

class TasbeehScreen extends StatefulWidget {
  final AppLang lang;
  const TasbeehScreen({super.key, required this.lang});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  int _index = AppStorage.tasbeehIndex.clamp(0, ZikrData.presets.length - 1);
  int _count = AppStorage.tasbeehCount;
  int _target = AppStorage.tasbeehTarget;
  int _total = AppStorage.tasbeehTotal;
  int _cycles = AppStorage.tasbeehCycles;

  Future<void> _tap() async {
    HapticFeedback.lightImpact();
    setState(() {
      _count++;
      _total++;
      if (_target > 0 && _count >= _target) {
        _cycles++;
        _count = 0;
        HapticFeedback.mediumImpact();
      }
    });
    await AppStorage.setTasbeehCount(_count);
    await AppStorage.setTasbeehTotal(_total);
    await AppStorage.setTasbeehCycles(_cycles);
  }

  Future<void> _selectPreset(int i) async {
    final p = ZikrData.presets[i];
    setState(() {
      _index = i;
      _count = 0;
      _target = p.defaultTarget;
    });
    await AppStorage.setTasbeehIndex(i);
    await AppStorage.setTasbeehCount(0);
    await AppStorage.setTasbeehTarget(_target);
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.lang;
    final accent = AppTheme.accent(context);
    final muted = AppTheme.mutedText(context);
    final cur = ZikrData.presets[_index];
    final progress = _target > 0 ? (_count / _target).clamp(0.0, 1.0) : (_count % 100) / 100;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Text(
          AppStrings.navTasbeeh(l),
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(ZikrData.presets.length, (i) {
              return Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: ChoiceChip(
                  label: Text(ZikrData.presets[i].transliteration.split(',').first),
                  selected: i == _index,
                  onSelected: (_) => _selectPreset(i),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                Text(
                  cur.arabic,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(fontSize: 24, height: 1.8),
                ),
                const SizedBox(height: 6),
                Text(
                  cur.transliteration,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: accent, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 4),
                Text(
                  AppStrings.pick(
                    l,
                    en: cur.meaning.en,
                    ur: cur.meaning.ur,
                    ar: cur.meaning.ar,
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: muted),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Tactile Breathing Counter Circle
        Center(
          child: GestureDetector(
            onTap: _tap,
            child: SizedBox(
              width: 220,
              height: 220,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 210,
                    height: 210,
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 7,
                      backgroundColor: accent.withValues(alpha: 0.16),
                      color: accent,
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                  Container(
                    width: 170,
                    height: 170,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Theme.of(context).colorScheme.surface,
                      border: Border.all(color: accent.withValues(alpha: 0.35)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$_count',
                          style: const TextStyle(
                            fontSize: 52,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          _target > 0 ? 'of $_target' : '∞',
                          style: TextStyle(
                            fontSize: 13,
                            color: accent,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),

        // Target & Controls
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Wrap(
              spacing: 6,
              children: [33, 99, 100, 0].map((t) {
                return ChoiceChip(
                  label: Text(t == 0 ? '∞' : '$t'),
                  selected: _target == t,
                  onSelected: (_) async {
                    setState(() => _target = t);
                    await AppStorage.setTasbeehTarget(t);
                  },
                );
              }).toList(),
            ),
            TextButton(
              onPressed: () async {
                setState(() => _count = 0);
                await AppStorage.setTasbeehCount(0);
              },
              child: Text(AppStrings.reset(l)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      Text(
                        AppStrings.pick(
                          l,
                          en: 'Total Zikr',
                          ur: 'کل ذکر',
                          ar: 'مجموع الذكر',
                        ),
                        style: TextStyle(fontSize: 12, color: muted),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$_total',
                        style: TextStyle(fontSize: 22, color: accent),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      Text(
                        AppStrings.pick(
                          l,
                          en: 'Completed Cycles',
                          ur: 'مکمل چکر',
                          ar: 'الدورات المكتملة',
                        ),
                        style: TextStyle(fontSize: 12, color: muted),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$_cycles',
                        style: const TextStyle(
                          fontSize: 22,
                          color: AppTheme.teal,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
