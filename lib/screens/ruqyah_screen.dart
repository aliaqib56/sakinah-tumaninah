import 'package:flutter/material.dart';
import '../core/app_storage.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../data/ruqyah_data.dart';
import '../models/spiritual_models.dart';
import '../services/audio_service.dart';

class RuqyahScreen extends StatefulWidget {
  final AppLang lang;
  final int requestedTab;
  final int navNonce;

  const RuqyahScreen({
    super.key,
    required this.lang,
    this.requestedTab = 0,
    this.navNonce = 0,
  });

  @override
  State<RuqyahScreen> createState() => _RuqyahScreenState();
}

class _RuqyahScreenState extends State<RuqyahScreen> {
  late int _tab = widget.requestedTab.clamp(0, 3);
  int _repeat = 3;
  late String _qariId = AppStorage.selectedQariId;

  @override
  void didUpdateWidget(covariant RuqyahScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.navNonce != oldWidget.navNonce) {
      setState(() => _tab = widget.requestedTab.clamp(0, 3));
    }
  }

  QariOption get _selectedQari => RuqyahData.qaris.firstWhere(
        (q) => q.id == _qariId,
        orElse: () => RuqyahData.qaris.first,
      );

  List<RuqyahItem> get _items => switch (_tab) {
        0 => RuqyahData.evilEye,
        1 => RuqyahData.sihrTafreeq,
        2 => RuqyahData.shifa,
        _ => const [],
      };

  Future<void> _play(RuqyahItem item) async {
    final audio = AudioService.instance;
    if (audio.activeItemId.value == item.id && audio.playing.value) {
      await audio.stop();
      return;
    }
    try {
      await audio.playRuqyahItem(
        item: item,
        qari: _selectedQari,
        repeatCount: _repeat,
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppStrings.pick(
                widget.lang,
                en: 'Audio needs internet (HTTPS EveryAyah). Text works offline.',
                ur: 'آڈیو کے لیے انٹرنیٹ درکار ہے؛ تحریری رقیہ آف لائن دستیاب ہے۔',
                ar: 'التلاوة الصوتية تحتاج إلى إنترنت؛ النص متاح بدون إنترنت.',
              ),
            ),
          ),
        );
      }
    }
  }

  Future<void> _selectQari(String qariId) async {
    await AppStorage.setSelectedQariId(qariId);
    if (AudioService.instance.playing.value) {
      await AudioService.instance.stop();
    }
    if (mounted) setState(() => _qariId = qariId);
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.lang;
    final accent = AppTheme.accent(context);
    final soft = AppTheme.softText(context);
    final muted = AppTheme.mutedText(context);
    final audio = AudioService.instance;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Text(
          AppStrings.pick(
            l,
            en: 'Ruqyah Shariah',
            ur: 'رقیہ شرعیہ',
            ar: 'الرقية الشرعية',
          ),
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),

        // Reciter Selector (All 3 Qaris)
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.graphic_eq_rounded, color: accent, size: 18),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        AppStrings.pick(
                          l,
                          en: 'Select Qari (HTTPS Audio)',
                          ur: 'قاری منتخب کریں',
                          ar: 'اختر القارئ',
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: muted),
                      ),
                    ),
                    const SizedBox(width: 6),
                    ActionChip(
                      label: Text('$_repeat×'),
                      onPressed: () {
                        const opts = [1, 3, 7];
                        setState(
                          () => _repeat =
                              opts[(opts.indexOf(_repeat) + 1) % opts.length],
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: RuqyahData.qaris.map((q) {
                    return ChoiceChip(
                      label: Text(
                        AppStrings.pick(
                          l,
                          en: q.name.en,
                          ur: q.name.ur,
                          ar: q.name.ar,
                        ),
                      ),
                      selected: q.id == _qariId,
                      onSelected: (_) => _selectQari(q.id),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),

        // Category Tabs
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _tabChip(0, AppStrings.evilEye(l)),
              const SizedBox(width: 8),
              _tabChip(1, AppStrings.sihrTafreeq(l)),
              const SizedBox(width: 8),
              _tabChip(2, AppStrings.shifaSakina(l)),
              const SizedBox(width: 8),
              _tabChip(3, AppStrings.sunnahGuide(l)),
            ],
          ),
        ),
        const SizedBox(height: 12),

        if (_tab == 3)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                AppStrings.pick(
                  l,
                  en: '• Begin with firm trust that healing belongs to Allah alone.\n'
                      '• Maintain daily Morning & Evening Adhkar (Ayatul Kursi, 3 Quls, Bismillahilladhi la yadurru).\n'
                      '• Blow gently into cupped palms after the 3 Quls and wipe over the body (3×).\n'
                      '• For Sihr-at-Tafreeq, keep consistency with Surah Al-Baqarah, prayer, patience, and forgiveness.\n'
                      '• Always pair spiritual Ruqyah with qualified medical or mental-health care when needed.',
                  ur: '• کامل یقین رکھیں کہ شفا صرف اللہ کے ہاتھ میں ہے۔\n'
                      '• صبح و شام کے اذکار (آیۃ الکرسی، تین قل، بسم اللہ الذی لا یضر) کی پابندی کریں۔\n'
                      '• تین قل پڑھ کر ہاتھوں پر پھونک ماریں اور جسم پر پھیر لیں (۳ بار)۔\n'
                      '• سحرِ تفریق کے لیے سورۃ البقرہ، نماز، صبر اور استغفار کا اہتمام کریں۔\n'
                      '• مستقل ڈپریشن یا جسمانی تکلیف میں مستند ڈاکٹر یا معالج سے بھی مشورہ لیں۔',
                  ar: '• ابدأ باليقين التام أن الشفاء من الله وحده.\n'
                      '• حافظ على أذكار الصباح والمساء (آية الكرسي، المعوذات، بسم الله الذي لا يضر).\n'
                      '• انفث في كفيك بعد المعوذات وامسح بهما الجسد (٣ مرات).\n'
                      '• لسحر التفريق داوم على سورة البقرة والصلاة والصبر والاستغفار.\n'
                      '• اجمع بين الرقية الشرعية والاستشارة الطبية المختصة عند الحاجة.',
                ),
                style: TextStyle(fontSize: 13.5, height: 1.75, color: soft),
              ),
            ),
          )
        else
          ValueListenableBuilder<String?>(
            valueListenable: audio.loadingItemId,
            builder: (context, loadingId, _) {
              return ValueListenableBuilder<String?>(
                valueListenable: audio.activeItemId,
                builder: (context, activeId, _) {
                  return ValueListenableBuilder<bool>(
                    valueListenable: audio.playing,
                    builder: (context, isPlaying, _) {
                      return Column(
                        children: _items.map((item) {
                          final active = activeId == item.id && isPlaying;
                          final loading = loadingId == item.id;
                          final hasAudio =
                              item.surah != null && item.ayahs.isNotEmpty;
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              AppStrings.pick(
                                                l,
                                                en: item.title.en,
                                                ur: item.title.ur,
                                                ar: item.title.ar,
                                              ),
                                              style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                                color: active ? accent : null,
                                              ),
                                            ),
                                            Text(
                                              item.reference,
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: muted,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (hasAudio)
                                        IconButton.filledTonal(
                                          onPressed: loading
                                              ? null
                                              : () => _play(item),
                                          icon: loading
                                              ? const SizedBox(
                                                  width: 18,
                                                  height: 18,
                                                  child:
                                                      CircularProgressIndicator(
                                                    strokeWidth: 2,
                                                  ),
                                                )
                                              : Icon(
                                                  active
                                                      ? Icons.stop_rounded
                                                      : Icons.play_arrow_rounded,
                                                ),
                                        )
                                      else
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(99),
                                            color:
                                                accent.withValues(alpha: 0.12),
                                          ),
                                          child: Text(
                                            AppStrings.pick(
                                              l,
                                              en: 'Dua',
                                              ur: 'دعا',
                                              ar: 'دعاء',
                                            ),
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: accent,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    item.arabic,
                                    textAlign: TextAlign.right,
                                    textDirection: TextDirection.rtl,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      height: 1.95,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    AppStrings.pick(
                                      l,
                                      en: item.note.en,
                                      ur: item.note.ur,
                                      ar: item.note.ar,
                                    ),
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: soft,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  );
                },
              );
            },
          ),
      ],
    );
  }

  Widget _tabChip(int idx, String label) {
    return ChoiceChip(
      label: Text(label),
      selected: _tab == idx,
      onSelected: (_) => setState(() => _tab = idx),
    );
  }
}
