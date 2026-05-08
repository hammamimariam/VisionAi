import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../theme/app_theme.dart';
import '../l10n/app_localizations.dart';

class ImagePickerWidget extends StatelessWidget {
  final String title;
  final Function(File) onImageSelected;

  const ImagePickerWidget({
    super.key,
    required this.title,
    required this.onImageSelected,
  });

  Future<void> _pick(BuildContext context, ImageSource source) async {
    try {
      final picker = ImagePicker();
      final xFile = await picker.pickImage(
        source: source,
        imageQuality: 90,
        maxWidth: 1920,
      );
      if (xFile != null) {
        onImageSelected(File(xFile.path));
      }
    } catch (e) {
      if (context.mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.couldNotAccessImage(e.toString()),
                style: GoogleFonts.poppins(fontSize: 13)),
          ),
        );
      }
    }
  }

  void _showOptions(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkCard : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 40, height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text(l10n.chooseImageSource,
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w700,
                    color: isDark ? AppColors.darkText : AppColors.lightText)),
            const SizedBox(height: 20),
            Row(children: [
              _SourceBtn(
                icon: Icons.camera_alt_rounded,
                label: l10n.camera,
                gradient: AppColors.purpleGradient,
                glowColor: AppColors.primary,
                onTap: () {
                  HapticFeedback.selectionClick();
                  Navigator.pop(context);
                  _pick(context, ImageSource.camera);
                },
              ),
              const SizedBox(width: 14),
              _SourceBtn(
                icon: Icons.photo_library_rounded,
                label: l10n.pickFromGallery,
                gradient: AppColors.tealGradient,
                glowColor: AppColors.secondary,
                onTap: () {
                  HapticFeedback.selectionClick();
                  Navigator.pop(context);
                  _pick(context, ImageSource.gallery);
                },
              ),
            ]),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () => _showOptions(context),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 28),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
            width: 1.5,
            strokeAlign: BorderSide.strokeAlignInside,
          ),
        ),
        child: Column(children: [
          Container(
            width: 64, height: 64,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.35),
                  blurRadius: 20, offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(Icons.add_photo_alternate_rounded,
                color: Colors.white, size: 30),
          ),
          const SizedBox(height: 14),
          Text(title,
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600, fontSize: 14,
                  color: isDark ? AppColors.darkText : AppColors.lightText)),
          const SizedBox(height: 5),
          Text(l10n.tapToOpenCamera,
              style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: isDark ? AppColors.darkSub : AppColors.lightSub)),
          const SizedBox(height: 14),
          Row(mainAxisSize: MainAxisSize.min, children: [
            _MiniChip(icon: Icons.camera_alt_rounded, label: l10n.camera,
                color: AppColors.primary, isDark: isDark),
            const SizedBox(width: 8),
            _MiniChip(icon: Icons.photo_library_rounded, label: l10n.pickFromGallery,
                color: AppColors.secondary, isDark: isDark),
          ]),
        ]),
      ),
    );
  }
}

class _SourceBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final LinearGradient gradient;
  final Color glowColor;
  final VoidCallback onTap;

  const _SourceBtn({
    required this.icon, required this.label, required this.gradient,
    required this.glowColor, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: glowColor.withOpacity(0.35),
                blurRadius: 18, offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(children: [
            Icon(icon, color: Colors.white, size: 32),
            const SizedBox(height: 8),
            Text(label,
                style: GoogleFonts.poppins(
                    color: Colors.white, fontWeight: FontWeight.w600,
                    fontSize: 14)),
          ]),
        ),
      ),
    );
  }
}

class _MiniChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isDark;

  const _MiniChip({
    required this.icon, required this.label,
    required this.color, required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(isDark ? 0.1 : 0.07),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: color, size: 13),
        const SizedBox(width: 5),
        Text(label,
            style: GoogleFonts.poppins(
                color: color, fontSize: 11, fontWeight: FontWeight.w600)),
      ]),
    );
  }
}
