import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../services/translation_service.dart';
import '../services/settings_service.dart';
import '../theme/app_theme.dart';
import '../l10n/app_localizations.dart';
import 'package:google_mlkit_translation/google_mlkit_translation.dart';

class TranslateTextScreen extends StatefulWidget {
  final String? initialText;

  const TranslateTextScreen({super.key, this.initialText});


  @override
  State<TranslateTextScreen> createState() => _TranslateTextScreenState();
}

class _TranslateTextScreenState extends State<TranslateTextScreen> {
  final _sourceController = TextEditingController();
  bool _translating = false;
  String _translation = '';

  @override
  void initState() {
    super.initState();
    if (widget.initialText != null && widget.initialText!.trim().isNotEmpty) {
      _sourceController.text = widget.initialText!.trim();
    }
  }


  TranslateLanguage _targetLanguage = TranslationService.supportedLanguages
      .firstWhere((l) => l == TranslateLanguage.french,
          orElse: () => TranslationService.supportedLanguages.first);

  @override
  void dispose() {
    _sourceController.dispose();
    super.dispose();
  }

  Future<void> _translate() async {
    try {
      final settings = context.read<AppSettings>();
      final input = _sourceController.text;
      final text = input.trim();
      if (text.isEmpty) return;

      setState(() {
        _translating = true;
        _translation = '';
      });


      final result = await TranslationService.translateAutoDetect(
        text: text,
        targetLanguage: _targetLanguage,
      );

      if (!mounted) return;
      setState(() => _translation = result);
       } catch (e) {
       if (!mounted) return;
       setState(() => _translation = 'Translation error: $e');
       ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
           content: Text(
             AppLocalizations.of(context)!.translationFailed,
             style: GoogleFonts.poppins(fontSize: 13),
           ),
         ),
       );
    } finally {
      if (mounted) {
        setState(() => _translating = false);
      }
    }
  }


  void _copyTranslation() {
    final content = _translation.trim();
    if (content.isEmpty) return;
    Clipboard.setData(ClipboardData(text: content));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('✅ ${AppLocalizations.of(context)!.copiedToClipboard}', style: GoogleFonts.poppins(fontSize: 13)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            pinned: true,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios_rounded,
                  color: isDark ? Colors.white : Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
             flexibleSpace: FlexibleSpaceBar(
               background: Container(
                 decoration: const BoxDecoration(
                   gradient: AppColors.primaryGradient,
                 ),
                 child: SafeArea(
                   child: Padding(
                     padding: const EdgeInsets.fromLTRB(22, 12, 22, 16),
                     child: Column(
                       mainAxisAlignment: MainAxisAlignment.end,
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text(
                           l10n.translate,
                           style: GoogleFonts.poppins(
                             color: Colors.white,
                             fontSize: 22,
                             fontWeight: FontWeight.w800,
                           ),
                         ),
                         const SizedBox(height: 4),
                         Text(
                           l10n.textToText,
                           style: GoogleFonts.poppins(
                             color: Colors.white70,
                             fontSize: 12,
                           ),
                         ),
                       ],
                     ),
                   ),
                 ),
               ),
             ),
            actions: [
              if (_translation.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.copy_rounded, color: Colors.white),
                  onPressed: _copyTranslation,
                ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.all(18),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                    ),
                  ),
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Text(
                         l10n.originalText,
                         style: GoogleFonts.poppins(
                           fontSize: 13,
                           fontWeight: FontWeight.w700,
                           color: isDark ? AppColors.darkText : AppColors.lightText,
                         ),
                       ),
                       const SizedBox(height: 12),
                       TextField(
                         controller: _sourceController,
                         maxLines: 5,
                         minLines: 4,
                         keyboardType: TextInputType.multiline,
                         decoration: InputDecoration(
                           hintText: l10n.typeOrPaste,
                           hintStyle: GoogleFonts.poppins(
                             color: isDark ? AppColors.darkSub : AppColors.lightSub,
                           ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: isDark
                                  ? AppColors.darkBorder
                                  : AppColors.lightBorder,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: isDark
                                  ? AppColors.darkBorder
                                  : AppColors.lightBorder,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: AppColors.secondary,
                              width: 1.6,
                            ),
                          ),
                        ),
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: isDark
                              ? AppColors.darkText.withOpacity(0.9)
                              : AppColors.lightText.withOpacity(0.9),
                        ),
                      ),
                      const SizedBox(height: 14),

                      Row(
                         children: [
                           Expanded(
                             child: Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Text(
                                   l10n.translateTo,
                                   style: GoogleFonts.poppins(
                                     fontSize: 13,
                                     fontWeight: FontWeight.w700,
                                     color: isDark
                                         ? AppColors.darkText
                                         : AppColors.lightText,
                                   ),
                                 ),
                                const SizedBox(height: 10),
                                DropdownButtonFormField<TranslateLanguage>(
                                  initialValue: _targetLanguage,
                                  items: TranslationService
                                      .supportedLanguages
                                      .map((lang) => DropdownMenuItem(
                                            value: lang,
                                            child: Text(
                                              '${TranslationService.getLanguageFlag(lang)} ${TranslationService.getLanguageName(lang)}',
                                              style: GoogleFonts.poppins(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ))
                                      .toList(),
                                  onChanged: (v) {
                                    if (v == null) return;
                                    setState(() => _targetLanguage = v);
                                  },
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide(
                                        color: isDark
                                            ? AppColors.darkBorder
                                            : AppColors.lightBorder,
                                      ),
                                    ),
                                    contentPadding:
                                        const EdgeInsets.symmetric(horizontal: 14),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                       SizedBox(
                         width: double.infinity,
                         child: ElevatedButton.icon(
                           onPressed: _translating
                               ? null
                               : () {
                                   FocusScope.of(context).unfocus();
                                   _translate();
                                 },
                           icon: const Icon(Icons.translate_rounded),
                           label: Text(
                             _translating ? l10n.translating : l10n.translate,
                             style: GoogleFonts.poppins(
                               fontSize: 14,
                               fontWeight: FontWeight.w700,
                             ),
                           ),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            backgroundColor: AppColors.secondary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                if (_translating)
                  const SizedBox(height: 18),
                if (_translating)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 26),
                      child: CircularProgressIndicator(
                        color: AppColors.secondary,
                      ),
                    ),
                  ),

                if (_translation.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(top: 18),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkCard : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                      ),
                    ),
                    child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text(
                           l10n.translationResult(TranslationService.getLanguageName(_targetLanguage)),
                           style: GoogleFonts.poppins(
                             fontSize: 13,
                             fontWeight: FontWeight.w700,
                             color: AppColors.secondary,
                           ),
                         ),
                        const SizedBox(height: 12),
                        SelectableText(
                          _translation,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: isDark
                                ? AppColors.darkText.withOpacity(0.9)
                                : AppColors.lightText.withOpacity(0.9),
                            height: 1.7,
                          ),
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 24),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

