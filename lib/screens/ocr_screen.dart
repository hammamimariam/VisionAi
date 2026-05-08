import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../models/result_model.dart';
import '../services/audio_service.dart';
import '../services/database_service.dart';
import '../services/mlkit_service.dart';
import '../services/settings_service.dart';
import '../widgets/ai_pulse_widget.dart';
import '../widgets/image_picker_widget.dart';
import '../theme/app_theme.dart';
import 'translate_text_screen.dart';

class OcrScreen extends StatefulWidget {
  const OcrScreen({super.key});

  @override
  State<OcrScreen> createState() => _OcrScreenState();
}

class _OcrScreenState extends State<OcrScreen>
    with SingleTickerProviderStateMixin {
  File? _image;
  String _text = '';
  bool _processing = false;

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
      _text = '';
    });

    try {
      final recognized = await TextRecognitionService.recognizeText(image);
      setState(() {
        _text = recognized.isNotEmpty
            ? recognized
            : 'No text found in image.';
        _processing = false;
      });

      _resultCtrl.reset();
      _resultCtrl.forward();

      if (recognized.isNotEmpty) {
        await AudioService.vibrateOnSuccess(settings.vibrationEnabled);
        await AudioService.playSuccessSound(settings.soundEnabled);
        // OCR only: no translation here.
      } else {
        await AudioService.vibrateOnError(settings.vibrationEnabled);
      }
    } catch (e) {
      setState(() {
        _text = 'Error: $e';
        _processing = false;
      });
    }
  }

  Future<void> _save() async {
    if (_text.isEmpty) return;

    try {
      await DatabaseService.insertResult(
        ResultModel(
          type: 'ocr',
          title: 'OCR Scan',
          content: _text,
          imagePath: _image?.path,
          createdAt: DateTime.now(),
        ),
      );
      if (mounted) _snack('✅  Saved to history');
    } catch (e) {
      if (mounted) _snack('❌  Save failed: $e');
    }
  }

  void _copy() {
    Clipboard.setData(ClipboardData(text: _text));
    _snack('📋  Text copied to clipboard');
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          msg,
          style: GoogleFonts.poppins(fontSize: 13),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 130,
            pinned: true,
            leading: _BackBtn(isDark: isDark),
            actions: [
              if (_text.isNotEmpty) ...[
                _ActionBtn(
                  icon: Icons.copy_rounded,
                  onTap: _copy,
                  isDark: isDark,
                ),
                _ActionBtn(
                  icon: Icons.save_rounded,
                  onTap: _save,
                  isDark: isDark,
                ),
              ],
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.purpleGradient,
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
                                Icons.document_scanner_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'OCR Scanner',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  'Extract text from any image',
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
                _PickerCard(
                  isDark: isDark,
                  image: _image,
                  onPick: _process,
                ),

                if (_processing) ...[
                  const SizedBox(height: 24),
                  AiPulseWidget(
                    message: 'Reading text with AI...',
                    color: AppColors.primary,
                  ),
                ],

                if (_text.isNotEmpty && !_processing) ...[
                  const SizedBox(height: 24),
                  FadeTransition(
                    opacity: _resultAnim,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.1),
                        end: Offset.zero,
                      ).animate(_resultAnim),
                      child: _ResultSection(
                        isDark: isDark,
                        text: _text,
                        onOpenTranslateText: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => TranslateTextScreen(
                                initialText: _text,
                              ),
                            ),
                          );
                        },
                      ),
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

class _PickerCard extends StatelessWidget {
  final bool isDark;
  final File? image;
  final Function(File) onPick;

  const _PickerCard({
    required this.isDark,
    required this.image,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ImagePickerWidget(
          title: 'Select or capture an image',
          onImageSelected: onPick,
        ),
        if (image != null) ...[
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Image.file(
                image!,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _ResultSection extends StatelessWidget {
  final bool isDark;
  final String text;
  final VoidCallback onOpenTranslateText;

  const _ResultSection({
    required this.isDark,
    required this.text,
    required this.onOpenTranslateText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TextCard(
          isDark: isDark,
          title: 'Extracted Text',
          subtitle: '${text.split(' ').length} words detected',
          content: text,
          accent: AppColors.primary,
          icon: Icons.text_fields_rounded,
        ),
        const SizedBox(height: 14),
        GestureDetector(
          onTap: onOpenTranslateText,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.secondary.withOpacity(isDark ? 0.08 : 0.05),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.secondary.withOpacity(0.25),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.translate_rounded,
                  color: AppColors.secondary,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Text(
                  'Translate Text',
                  style: GoogleFonts.poppins(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: AppColors.secondary,
                  size: 14,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TextCard extends StatelessWidget {
  final bool isDark;
  final String title;
  final String subtitle;
  final String content;
  final Color accent;
  final IconData icon;

  const _TextCard({
    required this.isDark,
    required this.title,
    required this.subtitle,
    required this.content,
    required this.accent,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
        boxShadow: [
          BoxShadow(
            color: accent.withOpacity(isDark ? 0.06 : 0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: accent.withOpacity(isDark ? 0.1 : 0.06),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: accent.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: accent, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: isDark ? AppColors.darkText : AppColors.lightText,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          color: isDark ? AppColors.darkSub : AppColors.lightSub,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: SelectableText(
              content,
              style: GoogleFonts.inter(
                fontSize: 13.5,
                color: isDark
                    ? AppColors.darkText.withOpacity(0.85)
                    : AppColors.lightText.withOpacity(0.85),
                height: 1.7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackBtn extends StatelessWidget {
  final bool isDark;

  const _BackBtn({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
      onPressed: () => Navigator.pop(context),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isDark;

  const _ActionBtn({
    required this.icon,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, color: Colors.white),
      onPressed: onTap,
    );
  }
}

