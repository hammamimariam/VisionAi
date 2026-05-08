import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';
import 'package:provider/provider.dart';
import '../services/mlkit_service.dart';
import '../services/audio_service.dart';
import '../services/database_service.dart';
import '../services/settings_service.dart';
import '../models/result_model.dart';
import '../widgets/image_picker_widget.dart';
import '../widgets/ai_pulse_widget.dart';
import '../theme/app_theme.dart';

class BarcodeScreen extends StatefulWidget {
  const BarcodeScreen({super.key});
  @override
  State<BarcodeScreen> createState() => _BarcodeScreenState();
}

class _BarcodeScreenState extends State<BarcodeScreen>
    with SingleTickerProviderStateMixin {
  File? _image;
  List<Barcode> _barcodes = [];
  bool _processing = false;
  bool _hasResult = false;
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
      _hasResult = false;
      _barcodes = [];
    });
    await AudioService.vibrateOnScan(settings.vibrationEnabled);
    try {
      final barcodes = await BarcodeScanService.scanBarcodes(image);
      setState(() {
        _barcodes = barcodes;
        _hasResult = true;
        _processing = false;
      });
      _resultCtrl.reset();
      _resultCtrl.forward();
      if (barcodes.isNotEmpty) {
        await AudioService.vibrateOnSuccess(settings.vibrationEnabled);
        await AudioService.playSuccessSound(settings.soundEnabled);
      } else {
        await AudioService.vibrateOnError(settings.vibrationEnabled);
      }
    } catch (_) {
      setState(() {
        _hasResult = true;
        _processing = false;
      });
      await AudioService.vibrateOnError(settings.vibrationEnabled);
    }
  }

  Future<void> _save() async {
    if (_barcodes.isEmpty) return;
    final content = _barcodes
        .map(
          (b) =>
              '${BarcodeScanService.getFormatName(b.format)}: ${b.rawValue ?? "N/A"}',
        )
        .join('\n');
    try {
      await DatabaseService.insertResult(
        ResultModel(
          type: 'barcode',
          title: 'QR / Barcode Scan',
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
              if (_hasResult && _barcodes.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.save_rounded, color: Colors.white),
                  onPressed: _save,
                ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.tealGradient,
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
                                Icons.qr_code_scanner_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'QR & Barcode Scanner',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  'QR · EAN-13 · Code128 · PDF417',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white70,
                                    fontSize: 11,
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
                _FormatsRow(isDark: isDark),
                const SizedBox(height: 20),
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
                    message: 'Scanning for codes...',
                    color: AppColors.secondary,
                  ),
                ],
                if (_hasResult) ...[
                  const SizedBox(height: 24),
                  FadeTransition(
                    opacity: _resultAnim,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.1),
                        end: Offset.zero,
                      ).animate(_resultAnim),
                      child: _barcodes.isEmpty
                          ? _EmptyResult(isDark: isDark)
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _ResultHeader(
                                  count: _barcodes.length,
                                  isDark: isDark,
                                ),
                                const SizedBox(height: 14),
                                ..._barcodes.asMap().entries.map(
                                  (e) => Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: _BarcodeCard(
                                      barcode: e.value,
                                      index: e.key,
                                      isDark: isDark,
                                    ),
                                  ),
                                ),
                              ],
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

class _FormatsRow extends StatelessWidget {
  final bool isDark;
  const _FormatsRow({required this.isDark});
  static const _fmts = [
    'QR Code',
    'EAN-13',
    'EAN-8',
    'Code 128',
    'PDF417',
    'Aztec',
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.info_outline_rounded,
                color: AppColors.secondary,
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                'Supported Formats',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _fmts
                .map(
                  (f) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withOpacity(
                        isDark ? 0.1 : 0.07,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      f,
                      style: GoogleFonts.poppins(
                        color: AppColors.secondary,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _ResultHeader extends StatelessWidget {
  final int count;
  final bool isDark;
  const _ResultHeader({required this.count, required this.isDark});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$count Code${count > 1 ? "s" : ""} Found',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: isDark ? AppColors.darkText : AppColors.lightText,
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.secondary.withOpacity(0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            '✓ Detected',
            style: GoogleFonts.poppins(
              color: AppColors.secondary,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _EmptyResult extends StatelessWidget {
  final bool isDark;
  const _EmptyResult({required this.isDark});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.errorRed.withOpacity(isDark ? 0.06 : 0.04),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.errorRed.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.errorRed.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.search_off_rounded,
              color: AppColors.errorRed,
              size: 22,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'No codes detected',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: AppColors.errorRed,
                  ),
                ),
                Text(
                  'Try a clearer, well-lit image.',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: isDark ? AppColors.darkSub : AppColors.lightSub,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BarcodeCard extends StatelessWidget {
  final Barcode barcode;
  final int index;
  final bool isDark;
  const _BarcodeCard({
    required this.barcode,
    required this.index,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final format = BarcodeScanService.getFormatName(barcode.format);
    final type = BarcodeScanService.getBarcodeTypeName(barcode.type);
    final value = barcode.rawValue ?? 'N/A';
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.secondary.withOpacity(0.25),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondary.withOpacity(isDark ? 0.06 : 0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  gradient: AppColors.tealGradient,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  format,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  type,
                  style: GoogleFonts.poppins(
                    color: AppColors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: value));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '📋  Copied!',
                        style: GoogleFonts.poppins(),
                      ),
                    ),
                  );
                },
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.copy_rounded,
                    color: AppColors.secondary,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Divider(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            height: 1,
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Value: ',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: isDark ? AppColors.darkSub : AppColors.lightSub,
                ),
              ),
              Expanded(
                child: Text(
                  value,
                  style: GoogleFonts.robotoMono(
                    fontSize: 13,
                    height: 1.5,
                    color: isDark ? AppColors.darkText : AppColors.lightText,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
