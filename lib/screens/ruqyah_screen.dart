import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../core/app_storage.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../data/ruqyah_data.dart';
import '../models/spiritual_models.dart';
import '../services/audio_service.dart';

class RuqyahScreen extends StatefulWidget {
  final AppLang lang;
  final int initialTab;

  const RuqyahScreen({
    super.key,
    required this.lang,
    this.initialTab = 0,
  });

  @override
  State<RuqyahScreen> createState() => _RuqyahScreenState();
}

class _RuqyahScreenState extends State<RuqyahScreen> {
  late int _tab = widget.initialTab.clamp(0, 3);
  int _repeat = 3;
  late String _qariId = AppStorage.selectedQariId;
  bool _loading = false;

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
    if (audio.currentItemId == item.id && audio.player.playing) {
      await audio.stop();
      if (mounted) setState(() {});
      return;
    }
    setState(() => _loading = true);
    try {
      await audio.playRuqyahItem(
        item: item,
        qari: _selectedQari,
        repeatCount: _repeat,
      );
    } catch (e) {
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
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.lang;
    final accent = AppTheme.accent(context);
    final soft = AppTheme.softText(context);
    final muted = AppTheme.mutedText(context);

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
                    Text(
                      AppStrings.pick(
                        l,
                        en: 'Select Qari (HTTPS Audio)',
                        ur: 'قاری منتخب کریں',
                        ar: 'اختر القارئ',
                      ),
                      style: TextStyle(fontSize: 12, color: muted),
                    ),
                    const Spacer(),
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
                    final selected = q.id == _qariId;
                    return ChoiceChip(
                      label: Text(
                        AppStrings.pick(
                          l,
                          en: q.name.en,
                          ur: q.name.ur,
                          ar: q.name.ar,
                        ),
                      ),
                      selected: selected,
                      onSelected: (_) async {
                        await AppStorage.setSelectedQariId(q.id);
                        setState(() => _qariId = q.id);
                      },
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
          StreamBuilder<PlayerState>(
            stream: AudioService.instance.player.playerStateStream,
            builder: (context, snapshot) {
              final isPlaying = snapshot.data?.playing ?? false;
              return Column(
                children: _items.map((item) {
                  final active =
                      AudioService.instance.currentItemId == item.id &&
                          isPlaying;
                  final hasAudio = item.surah != null && item.ayahs.isNotEmpty;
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                      style:
                                          TextStyle(fontSize: 11, color: muted),
                                    ),
                                  ],
                                ),
                              ),
                              if (hasAudio)
                                IconButton.filledTonal(
                                  onPressed: _loading ? null : () => _play(item),
                                  icon: Icon(
                                    active
                                        ? Icons.stop_rounded
                                        : Icons.play_arrow_rounded,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            item.arabic,
                            textAlign: TextAlign.right,
                            textDirection: TextDirection.rtl,
                            style: const TextStyle(fontSize: 22, height: 1.95),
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
