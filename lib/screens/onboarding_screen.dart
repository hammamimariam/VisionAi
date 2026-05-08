import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';
import '../l10n/app_localizations.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageCtrl = PageController();
  int _page = 0;
  late AnimationController _animCtrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  // _pages is built dynamically using l10n in build()
  List<_OBData> _buildPages(AppLocalizations l10n) => [
    _OBData(
      gradient: AppColors.purpleGradient,
      icon: Icons.visibility_rounded,
      glowColor: const Color(0xFF7C6BFF),
      title: l10n.obPage1Title,
      subtitle: l10n.obPage1Subtitle,
      badge: '✦  AI-POWERED',
    ),
    _OBData(
      gradient: AppColors.tealGradient,
      icon: Icons.document_scanner_rounded,
      glowColor: const Color(0xFF00D4AA),
      title: l10n.obPage2Title,
      subtitle: l10n.obPage2Subtitle,
      badge: '✦  OCR + TRANSLATE',
    ),
    _OBData(
      gradient: AppColors.coralGradient,
      icon: Icons.auto_awesome_rounded,
      glowColor: const Color(0xFFFF6B9D),
      title: l10n.obPage3Title,
      subtitle: l10n.obPage3Subtitle,
      badge: '✦  ACCESSIBILITY FIRST',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 700),
    );
    _fade = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.18), end: Offset.zero)
        .animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutCubic));
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    _animCtrl.dispose();
    super.dispose();
  }

  void _next() {
    final pagesCount = _buildPages(AppLocalizations.of(context)!).length;
    if (_page < pagesCount - 1) {
      _pageCtrl.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_done', true);
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, _, _) => const LoginScreen(),
        transitionsBuilder: (_, a, _, child) =>
            FadeTransition(opacity: a, child: child),
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final pages = _buildPages(l10n);
    final glow = pages[_page].glowColor;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      body: Stack(children: [
        // Ambient glow orbs
        AnimatedPositioned(
          duration: const Duration(milliseconds: 600),
          top: -80, right: -60,
          child: _GlowOrb(color: glow, size: 280, opacity: 0.20),
        ),
        AnimatedPositioned(
          duration: const Duration(milliseconds: 600),
          bottom: 180, left: -90,
          child: _GlowOrb(color: glow, size: 220, opacity: 0.12),
        ),
        Column(children: [
           // Skip
           SafeArea(
             child: Align(
               alignment: Alignment.topRight,
               child: Padding(
                 padding: const EdgeInsets.only(right: 20, top: 6),
                 child: TextButton(
                   onPressed: _finish,
                   child: Text(l10n.skip,
                       style: GoogleFonts.poppins(
                         color: isDark ? AppColors.darkSub : AppColors.lightSub,
                         fontWeight: FontWeight.w500,
                       )),
                 ),
               ),
             ),
           ),
           // Pages
           Expanded(
             child: PageView.builder(
               controller: _pageCtrl,
               itemCount: pages.length,
               onPageChanged: (i) {
                 setState(() => _page = i);
                 _animCtrl.reset();
                 _animCtrl.forward();
               },
               itemBuilder: (_, i) => _PageContent(
                 data: pages[i],
                 isDark: isDark,
                 fade: _fade,
                 slide: _slide,
               ),
             ),
           ),
           // Dots + CTA
           Padding(
             padding: const EdgeInsets.fromLTRB(28, 0, 28, 44),
             child: Column(children: [
               Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: List.generate(pages.length, (i) => AnimatedContainer(
                   duration: const Duration(milliseconds: 350),
                   margin: const EdgeInsets.symmetric(horizontal: 4),
                   width: i == _page ? 28 : 8,
                   height: 8,
                   decoration: BoxDecoration(
                     color: i == _page
                         ? pages[_page].glowColor
                         : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                     borderRadius: BorderRadius.circular(4),
                   ),
                 )),
               ),
               const SizedBox(height: 28),
               GestureDetector(
                 onTap: _next,
                 child: AnimatedContainer(
                   duration: const Duration(milliseconds: 300),
                   width: double.infinity, height: 62,
                   decoration: BoxDecoration(
                     gradient: pages[_page].gradient,
                     borderRadius: BorderRadius.circular(20),
                     boxShadow: [
                       BoxShadow(
                         color: glow.withOpacity(0.42),
                         blurRadius: 24, offset: const Offset(0, 10),
                       ),
                     ],
                   ),
                   child: Center(
                     child: Text(
                      _page == pages.length - 1 ? '${l10n.getStarted}  →' : '${l10n.continueText}  →',
                       style: GoogleFonts.poppins(
                         color: Colors.white, fontWeight: FontWeight.w700,
                         fontSize: 16, letterSpacing: 0.3,
                       ),
                     ),
                   ),
                 ),
               ),
             ]),
           ),
        ]),
      ]),
    );
  }
}

// ── Data model ────────────────────────────────────────────────────────────────
class _OBData {
  final LinearGradient gradient;
  final IconData icon;
  final Color glowColor;
  final String title, subtitle, badge;
  const _OBData({
    required this.gradient, required this.icon, required this.glowColor,
    required this.title, required this.subtitle, required this.badge,
  });
}

// ── Glow orb helper ───────────────────────────────────────────────────────────
class _GlowOrb extends StatelessWidget {
  final Color color;
  final double size, opacity;
  const _GlowOrb({required this.color, required this.size, required this.opacity});
  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: RadialGradient(colors: [
        color.withOpacity(opacity), color.withOpacity(0),
      ]),
    ),
  );
}

// ── Page content ──────────────────────────────────────────────────────────────
class _PageContent extends StatelessWidget {
  final _OBData data;
  final bool isDark;
  final Animation<double> fade;
  final Animation<Offset> slide;

  const _PageContent({
    required this.data, required this.isDark,
    required this.fade, required this.slide,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon card
          FadeTransition(
            opacity: fade,
            child: SlideTransition(
              position: slide,
              child: Container(
                width: 160, height: 160,
                decoration: BoxDecoration(
                  gradient: data.gradient,
                  borderRadius: BorderRadius.circular(48),
                  boxShadow: [
                    BoxShadow(
                      color: data.glowColor.withOpacity(0.45),
                      blurRadius: 48, offset: const Offset(0, 18),
                    ),
                  ],
                ),
                child: Icon(data.icon, size: 72, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 52),
          // Badge
          FadeTransition(
            opacity: fade,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              decoration: BoxDecoration(
                color: data.glowColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: data.glowColor.withOpacity(0.28)),
              ),
              child: Text(
                data.badge,
                style: GoogleFonts.poppins(
                  color: data.glowColor, fontSize: 11,
                  fontWeight: FontWeight.w700, letterSpacing: 1.4,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Title
          FadeTransition(
            opacity: fade,
            child: SlideTransition(
              position: slide,
              child: Text(
                data.title,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 32, fontWeight: FontWeight.w800,
                  color: isDark ? AppColors.darkText : AppColors.lightText,
                  height: 1.2, letterSpacing: -0.8,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Subtitle
          FadeTransition(
            opacity: fade,
            child: Text(
              data.subtitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 14.5,
                color: isDark ? AppColors.darkSub : AppColors.lightSub,
                height: 1.65,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
