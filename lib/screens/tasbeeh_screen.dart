import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/app_storage.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../data/zikr_data.dart';
import '../models/spiritual_models.dart';

class TasbeehScreen extends StatefulWidget {
  final AppLang lang;
  final VoidCallback? onCountChanged;

  const TasbeehScreen({
    super.key,
    required this.lang,
    this.onCountChanged,
  });

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  late List<ZikrPreset> _custom = AppStorage.getCustomZikr();
  late int _index = AppStorage.tasbeehIndex;
  int _count = AppStorage.tasbeehCount;
  int _target = AppStorage.tasbeehTarget;
  int _total = AppStorage.tasbeehTotal;
  int _cycles = AppStorage.tasbeehCycles;
  double _tapScale = 1.0;

  List<ZikrPreset> get _all => [...ZikrData.presets, ..._custom];

  int get _safeIndex => _index.clamp(0, _all.length - 1);

  Future<void> _tap() async {
    HapticFeedback.lightImpact();
    var completed = false;
    setState(() {
      _tapScale = 0.96;
      _count++;
      _total++;
      if (_target > 0 && _count >= _target) {
        _cycles++;
        _count = 0;
        completed = true;
        HapticFeedback.mediumImpact();
      }
    });
    Future.delayed(const Duration(milliseconds: 90), () {
      if (mounted) setState(() => _tapScale = 1.0);
    });
    await AppStorage.setTasbeehCount(_count);
    await AppStorage.setTasbeehTotal(_total);
    await AppStorage.setTasbeehCycles(_cycles);
    widget.onCountChanged?.call();
    if (completed && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text(
            AppStrings.pick(
              widget.lang,
              en: 'Cycle complete ($_target) — Alhamdulillah',
              ur: 'چکر مکمل ($_target) — الحمدللہ',
              ar: 'اكتملت الدورة ($_target) — الحمد لله',
            ),
          ),
        ),
      );
    }
  }

  Future<void> _undo() async {
    if (_count <= 0) return;
    setState(() {
      _count--;
      if (_total > 0) _total--;
    });
    await AppStorage.setTasbeehCount(_count);
    await AppStorage.setTasbeehTotal(_total);
    widget.onCountChanged?.call();
  }

  Future<void> _reset() async {
    setState(() => _count = 0);
    await AppStorage.setTasbeehCount(0);
  }

  Future<void> _selectPreset(int i) async {
    final p = _all[i];
    setState(() {
      _index = i;
      _count = 0;
      _target = p.defaultTarget;
    });
    await AppStorage.setTasbeehIndex(i);
    await AppStorage.setTasbeehCount(0);
    await AppStorage.setTasbeehTarget(_target);
  }

  Future<void> _showAddCustomDialog() async {
    final l = widget.lang;
    final titleCtrl = TextEditingController();
    final arabicCtrl = TextEditingController();
    final targetCtrl = TextEditingController(text: '100');

    final added = await showDialog<ZikrPreset>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          AppStrings.pick(
            l,
            en: 'Add Personal Zikr',
            ur: 'ذاتی ذکر شامل کریں',
            ar: 'إضافة ذكر خاص',
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: InputDecoration(
                  labelText: AppStrings.pick(
                    l,
                    en: 'Title (e.g. Ya Salam)',
                    ur: 'نام (مثلاً یا سلام)',
                    ar: 'العنوان (مثال: يا سلام)',
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: arabicCtrl,
                textDirection: TextDirection.rtl,
                decoration: InputDecoration(
                  labelText: AppStrings.pick(
                    l,
                    en: 'Arabic text (optional)',
                    ur: 'عربی عبارت (اختیاری)',
                    ar: 'النص العربي (اختياري)',
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: targetCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: AppStrings.pick(
                    l,
                    en: 'Target count (0 for ∞)',
                    ur: 'ہدف کی تعداد (لامحدود کے لیے 0)',
                    ar: 'العدد المستهدف (0 لمفتوح)',
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              AppStrings.pick(l, en: 'Cancel', ur: 'منسوخ', ar: 'إلغاء'),
            ),
          ),
          FilledButton(
            onPressed: () {
              final title = titleCtrl.text.trim();
              if (title.isEmpty) return;
              final arabic = arabicCtrl.text.trim();
              final target =
                  (int.tryParse(targetCtrl.text.trim()) ?? 100).clamp(0, 100000);
              Navigator.of(ctx).pop(
                ZikrPreset(
                  id: 'cz_${DateTime.now().millisecondsSinceEpoch}',
                  arabic: arabic.isEmpty ? title : arabic,
                  transliteration: title,
                  meaning: const LocalizedText(
                    en: 'Personal Zikr',
                    ur: 'ذاتی ذکر',
                    ar: 'ذكر شخصي',
                  ),
                  defaultTarget: target,
                ),
              );
            },
            child: Text(
              AppStrings.pick(l, en: 'Save', ur: 'محفوظ کریں', ar: 'حفظ'),
            ),
          ),
        ],
      ),
    );

    if (added != null) {
      final updated = [..._custom, added];
      await AppStorage.saveCustomZikr(updated);
      if (!mounted) return;
      setState(() => _custom = updated);
      await _selectPreset(_all.length - 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.lang;
    final accent = AppTheme.accent(context);
    final muted = AppTheme.mutedText(context);
    final cur = _all[_safeIndex];
    final progress =
        _target > 0 ? (_count / _target).clamp(0.0, 1.0) : (_count % 100) / 100;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                AppStrings.navTasbeeh(l),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
              ),
            ),
            TextButton.icon(
              onPressed: _showAddCustomDialog,
              icon: const Icon(Icons.add_rounded, size: 18),
              label: Text(
                AppStrings.pick(l, en: 'Custom', ur: 'نیا ذکر', ar: 'مخصص'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(_all.length, (i) {
              return Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: ChoiceChip(
                  label: Text(_all[i].transliteration.split(',').first),
                  selected: i == _safeIndex,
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
        const SizedBox(height: 18),

        // Tactile Breathing Counter Circle
        Center(
          child: GestureDetector(
            key: const Key('tasbeeh_tap_circle'),
            onTap: _tap,
            child: AnimatedScale(
              scale: _tapScale,
              duration: const Duration(milliseconds: 90),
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
                        border: Border.all(
                          color: accent.withValues(alpha: 0.35),
                        ),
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
        ),
        const SizedBox(height: 16),

        // Target & Controls
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 8,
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
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(
                  onPressed: _undo,
                  child: const Text('−1'),
                ),
                TextButton(
                  onPressed: _reset,
                  child: Text(AppStrings.reset(l)),
                ),
              ],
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
