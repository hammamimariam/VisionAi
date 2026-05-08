import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';
import 'package:google_mlkit_translation/google_mlkit_translation.dart';
import 'package:provider/provider.dart';
import '../services/mlkit_service.dart';
import '../services/audio_service.dart';
import '../services/database_service.dart';
import '../services/settings_service.dart';
import '../services/translation_service.dart';
import '../models/result_model.dart';
import '../widgets/image_picker_widget.dart';
import '../widgets/ai_pulse_widget.dart';
import '../widgets/confidence_bar.dart';
import '../theme/app_theme.dart';

class LabelScreen extends StatefulWidget {
  const LabelScreen({super.key});
  @override
  State<LabelScreen> createState() => _LabelScreenState();
}

class _LabelScreenState extends State<LabelScreen>
    with SingleTickerProviderStateMixin {
  File? _image;
  List<ImageLabel> _labels = [];
  List<String> _translated = [];
  bool _processing = false;
  bool _translating = false;
  bool _showTranslation = false;
  late AnimationController _resultCtrl;
  late Animation<double> _resultAnim;

  @override
  void initState() {
    super.initState();
    _resultCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _resultAnim = CurvedAnimation(
      parent: _resultCtrl,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _resultCtrl.dispose();
    super.dispose();
  }

  Future<void> _process(File image) async {
    final settings = context.read<AppSettings>();
    setState(() {
      _image = image;
      _processing = true;
      _labels = [];
      _translated = [];
      _showTranslation = false;
    });
    try {
      final labels = await ImageLabelingService.labelImage(image);
      setState(() {
        _labels = labels;
        _processing = false;
      });
      _resultCtrl.reset();
      _resultCtrl.forward();
      if (labels.isNotEmpty) {
        await AudioService.vibrateOnSuccess(settings.vibrationEnabled);
        await AudioService.playSuccessSound(settings.soundEnabled);
        if (settings.translationEnabled) await _translateLabels();
      }
    } catch (_) {
      setState(() => _processing = false);
    }
  }

  Future<void> _translateLabels() async {
    final settings = context.read<AppSettings>();
    if (!settings.translationEnabled || _labels.isEmpty) return;
    setState(() => _translating = true);
    try {
      final results = <String>[];
      for (final lbl in _labels) {
        final r = await TranslationService.translate(
          text: lbl.label,
          sourceLanguage: TranslateLanguage.english,
          targetLanguage: settings.translationLanguage,
        );
        results.add(r);
      }
      setState(() {
        _translated = results;
        _showTranslation = true;
        _translating = false;
      });
    } catch (_) {
      setState(() => _translating = false);
    }
  }

  Future<void> _save() async {
    if (_labels.isEmpty) return;
    final content = _labels
        .asMap()
        .entries
        .map((e) {
          final trans = _showTranslation && e.key < _translated.length
              ? _translated[e.key]
              : null;
          return '${trans ?? e.value.label}: ${(e.value.confidence * 100).toStringAsFixed(0)}%';
        })
        .join('\n');
    try {
      await DatabaseService.insertResult(
        ResultModel(
          type: 'label',
          title: 'Object Recognition',
          content: content,
          imagePath: _image?.path,
          createdAt: DateTime.now(),
        ),
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅  Saved to history', style: GoogleFonts.poppins()),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌  Save failed: $e', style: GoogleFonts.poppins()),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final settings = context.watch<AppSettings>();

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 130,
            pinned: true,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_rounded,
                color: Colors.white,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              if (_labels.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.save_rounded, color: Colors.white),
                  onPressed: _save,
                ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.coralGradient,
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(22, 12, 22, 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.image_search_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Object Recognition',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  'AI identifies objects with confidence scores',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                ImagePickerWidget(
                  title: 'Select or capture an image',
                  onImageSelected: _process,
                ),

                if (_image != null) ...[
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.file(
                      _image!,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],

                if (_processing) ...[
                  const SizedBox(height: 24),
                  AiPulseWidget(
                    message: 'Recognizing objects...',
                    color: AppColors.accent,
                  ),
                ],

                if (_labels.isNotEmpty && !_processing) ...[
                  const SizedBox(height: 24),
                  FadeTransition(
                    opacity: _resultAnim,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header row
                        Row(
                          children: [
                            Text(
                              '${_labels.length} Objects Found',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: isDark
                                    ? AppColors.darkText
                                    : AppColors.lightText,
                              ),
                            ),
                            const Spacer(),
                            if (settings.translationEnabled)
                              GestureDetector(
                                onTap: _translating ? null : _translateLabels,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: AppColors.tealGradient,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      _translating
                                          ? const SizedBox(
                                              width: 14,
                                              height: 14,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: Colors.white,
                                              ),
                                            )
                                          : const Icon(
                                              Icons.translate_rounded,
                                              color: Colors.white,
                                              size: 14,
                                            ),
                                      const SizedBox(width: 6),
                                      Text(
                                        _showTranslation
                                            ? 'Re-translate'
                                            : 'Translate',
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Confidence bars
                        ..._labels.asMap().entries.map((e) {
                          final label = e.value;
                          final displayLabel =
                              _showTranslation && e.key < _translated.length
                              ? _translated[e.key]
                              : label.label;
                          final sublabel =
                              _showTranslation && e.key < _translated.length
                              ? 'EN: ${label.label}'
                              : null;
                          return ConfidenceBar(
                            label: displayLabel,
                            sublabel: sublabel,
                            confidence: label.confidence,
                            color: AppColors.accent,
                            index: e.key,
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
