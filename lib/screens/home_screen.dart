import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../services/settings_service.dart';
import '../theme/app_theme.dart';
import '../l10n/app_localizations.dart';
import 'barcode_screen.dart';
import 'label_screen.dart';
import 'ocr_screen.dart';
import 'translate_text_screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final user = AuthService().currentUser;
    final settings = context.watch<AppSettings>();

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      body: CustomScrollView(
        slivers: [
          // ── App bar ────────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 16, 22, 0),
                child: Row(children: [
                   Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                       Text(
                         _greeting(context),
                         style: GoogleFonts.poppins(
                           fontSize: 13,
                           color: isDark ? AppColors.darkSub : AppColors.lightSub,
                         ),
                       ),

                      Text(
                        _displayName(user?.email),
                        style: GoogleFonts.poppins(
                          fontSize: 22, fontWeight: FontWeight.w800,
                          color: isDark ? AppColors.darkText : AppColors.lightText,
                          letterSpacing: -0.4,
                        ),
                      ),
                    ]),
                  // Theme toggle
                  GestureDetector(
                    onTap: () => settings.toggleDarkMode(),
                    child: Container(
                      width: 48, height: 48,
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkCard : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                        ),
                      ),
                      child: Icon(
                        isDark ? Icons.wb_sunny_rounded : Icons.nightlight_round,
                        color: isDark ? AppColors.gold : AppColors.primary,
                        size: 22,
                      ),
                    ),
                  ),
                ]),
              ),
            ),
          ),

          // ── Hero banner ────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 0),
              child: _HeroBanner(),
            ),
          ),

          // ── Section title ─────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 32, 22, 16),
              child: Row(children: [
                 Text(l10n.aiFeatures,
                     style: GoogleFonts.poppins(
                       fontSize: 18, fontWeight: FontWeight.w700,
                       color: isDark ? AppColors.darkText : AppColors.lightText,
                       letterSpacing: -0.3,
                     )),
                 const Spacer(),
                 Container(
                   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                   decoration: BoxDecoration(
                     color: AppColors.secondary.withOpacity(0.12),
                     borderRadius: BorderRadius.circular(8),
                   ),
                   child: Text(l10n.onDevice,
                       style: GoogleFonts.poppins(
                         color: AppColors.secondary, fontSize: 11, fontWeight: FontWeight.w600,
                       )),
                ),
              ]),
            ),
          ),

          // ── Feature grid ──────────────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, crossAxisSpacing: 14, mainAxisSpacing: 14,
                childAspectRatio: 0.88,
              ),
              delegate: SliverChildListDelegate([

                // ✅ OCR Scanner → OcrScreen
                _FeatureCard(
                  gradient: AppColors.purpleGradient,
                  icon: Icons.document_scanner_rounded,
                  title: l10n.featureOCR,
                  subtitle: l10n.featureOCRDesc,
                  badge: 'TEXT',
                  glowColor: AppColors.primary,
                  onTap: () => _push(context, const OcrScreen()),
                ),

                // ✅ QR & Barcode → BarcodeScreen (unchanged)
                _FeatureCard(
                  gradient: AppColors.tealGradient,
                  icon: Icons.qr_code_scanner_rounded,
                  title: l10n.featureBarcode,
                  subtitle: l10n.featureBarcodeDesc,
                  badge: 'SCAN',
                  glowColor: AppColors.secondary,
                  onTap: () => _push(context, const BarcodeScreen()),
                ),

                // ✅ Object AI → LabelScreen (unchanged)
                _FeatureCard(
                  gradient: AppColors.coralGradient,
                  icon: Icons.image_search_rounded,
                  title: l10n.featureLabel,
                  subtitle: l10n.featureLabelDesc,
                  badge: 'VISION',
                  glowColor: AppColors.accent,
                  onTap: () => _push(context, const LabelScreen()),
                ),

                // ✅ Translate → TranslateTextScreen
                _FeatureCard(
                  gradient: AppColors.goldGradient,
                  icon: Icons.translate_rounded,
                  title: l10n.featureTranslate,
                  subtitle: l10n.featureTranslateDesc,
                  badge: 'LANGUAGE',
                  glowColor: AppColors.gold,
                  onTap: () => _push(context, const TranslateTextScreen()),
                ),

              ]),
            ),
          ),

          // ── Stats row ─────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 28, 22, 0),
              child: _StatsRow(isDark: isDark),
            ),
          ),

          // ── Tip card ──────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 32),
              child: _TipCard(isDark: isDark),
            ),
          ),
        ],
      ),
    );
  }

  void _push(BuildContext ctx, Widget screen) =>
      Navigator.push(ctx, MaterialPageRoute(builder: (_) => screen));

  String _greeting(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final h = DateTime.now().hour;
    if (h < 12) return l10n.goodGreetingMorning;
    if (h < 17) return l10n.goodGreetingAfternoon;
    return l10n.goodGreetingEvening;
  }

  String _displayName(String? email) {
    if (email == null) return 'Explorer';
    final local = email.split('@').first;
    return local[0].toUpperCase() + local.substring(1);
  }
}

// ── Hero Banner ───────────────────────────────────────────────────────────────
class _HeroBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.35),
            blurRadius: 32, offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text('✦  AI READY',
                  style: GoogleFonts.poppins(
                    color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  )),
            ),
            const SizedBox(height: 12),
            Text('Point. Scan.\nUnderstand.',
                style: GoogleFonts.poppins(
                  color: Colors.white, fontSize: 22,
                  fontWeight: FontWeight.w800, height: 1.2,
                  letterSpacing: -0.5,
                )),
            const SizedBox(height: 8),
            Text('All processing is done on your device — fast, private, and offline.',
                style: GoogleFonts.poppins(
                  color: Colors.white70, fontSize: 12, height: 1.5,
                )),
          ]),
        ),
        const SizedBox(width: 16),
        Container(
          width: 80, height: 80,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.18),
            borderRadius: BorderRadius.circular(26),
          ),
          child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 40),
        ),
      ]),
    );
  }
}

// ── Feature Card ──────────────────────────────────────────────────────────────
class _FeatureCard extends StatefulWidget {
  final LinearGradient gradient;
  final IconData icon;
  final String title, subtitle, badge;
  final Color glowColor;
  final VoidCallback onTap;

  const _FeatureCard({
    required this.gradient, required this.icon, required this.title,
    required this.subtitle, required this.badge, required this.glowColor,
    required this.onTap,
  });

  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 110));
    _scale = Tween<double>(begin: 1.0, end: 0.95)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTapDown: (_) { _ctrl.forward(); HapticFeedback.selectionClick(); },
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.glowColor.withOpacity(isDark ? 0.10 : 0.08),
                blurRadius: 20, offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon
              Container(
                width: 52, height: 52,
                decoration: BoxDecoration(
                  gradient: widget.gradient,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: widget.glowColor.withOpacity(0.35),
                      blurRadius: 14, offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Icon(widget.icon, color: Colors.white, size: 26),
              ),
              const Spacer(),
              // Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: widget.glowColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(widget.badge,
                    style: GoogleFonts.poppins(
                      color: widget.glowColor, fontSize: 9,
                      fontWeight: FontWeight.w700, letterSpacing: 0.8,
                    )),
              ),
              const SizedBox(height: 6),
              Text(widget.title,
                  style: GoogleFonts.poppins(
                    fontSize: 14, fontWeight: FontWeight.w700,
                    color: isDark ? AppColors.darkText : AppColors.lightText,
                    letterSpacing: -0.2,
                  )),
              const SizedBox(height: 3),
              Text(widget.subtitle,
                  maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: isDark ? AppColors.darkSub : AppColors.lightSub,
                    height: 1.4,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Stats Row ─────────────────────────────────────────────────────────────────
class _StatsRow extends StatelessWidget {
  final bool isDark;
  const _StatsRow({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Row(children: [
      _StatChip(icon: Icons.offline_bolt_rounded, label: l10n.offline,
          color: AppColors.secondary, isDark: isDark),
      const SizedBox(width: 10),
       _StatChip(icon: Icons.security_rounded, label: l10n.privacy,
           color: AppColors.primary, isDark: isDark),
      const SizedBox(width: 10),
      _StatChip(icon: Icons.speed_rounded, label: l10n.realTime,
          color: AppColors.accentWarm, isDark: isDark),
    ]);
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon; final String label; final Color color; final bool isDark;
  const _StatChip({required this.icon, required this.label, required this.color, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(isDark ? 0.08 : 0.05),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.primary.withOpacity(0.18)),
      ),
      child: Row(children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.tips_and_updates_rounded,
              color: AppColors.primary, size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l10n.proTip,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700, fontSize: 13,
                  color: AppColors.primary,
                )),
            Text(l10n.ocrTip,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: isDark ? AppColors.darkSub : AppColors.lightSub,
                  height: 1.4,
                )),
          ]),
        ),
      ]),
    );
  }
}

// ── Tip Card ─────────────────────────────────────────────────────────────────
class _TipCard extends StatelessWidget {
  final bool isDark;
  const _TipCard({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(isDark ? 0.08 : 0.05),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.primary.withOpacity(0.18)),
      ),
      child: Row(children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.tips_and_updates_rounded,
              color: AppColors.primary, size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Pro Tip',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700, fontSize: 13,
                  color: AppColors.primary,
                )),
            Text('Best OCR results come from well-lit images with clear fonts.',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: isDark ? AppColors.darkSub : AppColors.lightSub,
                  height: 1.4,
                )),
          ]),
        ),
      ]),
    );
  }
}