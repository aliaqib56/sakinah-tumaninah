import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/app_storage.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../data/adhkar_data.dart';
import '../models/spiritual_models.dart';

class AdhkarScreen extends StatefulWidget {
  final AppLang lang;
  final int initialTab;

  const AdhkarScreen({
    super.key,
    required this.lang,
    this.initialTab = 0,
  });

  @override
  State<AdhkarScreen> createState() => _AdhkarScreenState();
}

class _AdhkarScreenState extends State<AdhkarScreen> {
  late int _tab = widget.initialTab.clamp(0, 2);
  bool _showTranslit = true;

  List<AdhkarItem> get _items => switch (_tab) {
        0 => AdhkarData.morning,
        1 => AdhkarData.evening,
        _ => AdhkarData.peace,
      };

  Future<void> _tapItem(AdhkarItem item) async {
    final current = AppStorage.getAdhkarCount(item.id);
    if (current >= item.target) return;
    HapticFeedback.lightImpact();
    await AppStorage.setAdhkarCount(item.id, current + 1);
    setState(() {});
  }

  Future<void> _resetCurrentTab() async {
    for (final item in _items) {
      await AppStorage.setAdhkarCount(item.id, 0);
    }
    setState(() {});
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
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppStrings.navAdhkar(l),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
            TextButton(
              onPressed: _resetCurrentTab,
              child: Text(AppStrings.reset(l)),
            ),
          ],
        ),
        const SizedBox(height: 6),
        SegmentedButton<int>(
          segments: [
            ButtonSegment(value: 0, label: Text(AppStrings.morning(l))),
            ButtonSegment(value: 1, label: Text(AppStrings.evening(l))),
            ButtonSegment(value: 2, label: Text(AppStrings.peace(l))),
          ],
          selected: {_tab},
          onSelectionChanged: (s) => setState(() => _tab = s.first),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          dense: true,
          title: Text(
            AppStrings.pick(
              l,
              en: 'Show Transliteration',
              ur: 'رومن تلفظ دکھائیں',
              ar: 'إظهار النطق اللاتيني',
            ),
            style: const TextStyle(fontSize: 13),
          ),
          value: _showTranslit,
          onChanged: (v) => setState(() => _showTranslit = v),
        ),
        const SizedBox(height: 6),
        ..._items.map((item) {
          final count = AppStorage.getAdhkarCount(item.id);
          final done = count >= item.target;
          final title = AppStrings.pick(
            l,
            en: item.title.en,
            ur: item.title.ur,
            ar: item.title.ar,
          );
          final meaning = AppStrings.pick(
            l,
            en: item.meaning.en,
            ur: item.meaning.ur,
            ar: item.meaning.ar,
          );

          return Card(
            color: done ? AppTheme.teal.withValues(alpha: 0.16) : null,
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
                              title,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              item.reference,
                              style: TextStyle(fontSize: 11, color: muted),
                            ),
                          ],
                        ),
                      ),
                      FilledButton(
                        onPressed: () => _tapItem(item),
                        style: FilledButton.styleFrom(
                          backgroundColor: done ? AppTheme.teal : accent,
                          foregroundColor: const Color(0xFF061B17),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                        ),
                        child: Text(
                          done
                              ? '✓ ${AppStrings.done(l)}'
                              : '$count / ${item.target}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item.arabic,
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(fontSize: 22, height: 1.9),
                  ),
                  if (_showTranslit && l != AppLang.ar) ...[
                    const SizedBox(height: 8),
                    Text(
                      item.transliteration,
                      style: TextStyle(
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                        color: accent,
                      ),
                    ),
                  ],
                  const SizedBox(height: 6),
                  Text(
                    meaning,
                    style: TextStyle(fontSize: 13, color: soft, height: 1.5),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
