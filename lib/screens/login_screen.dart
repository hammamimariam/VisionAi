import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_button.dart';
import '../l10n/app_localizations.dart';
import 'main_shell.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final AuthService _auth = AuthService();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  bool _isSignup = false;
  bool _isLoading = false;
  bool _obscure = true;
  String _error = '';

  late AnimationController _bgCtrl;
  late Animation<double> _bgAnim;

  @override
  void initState() {
    super.initState();
    _bgCtrl = AnimationController(
      vsync: this, duration: const Duration(seconds: 8),
    )..repeat(reverse: true);
    _bgAnim = CurvedAnimation(parent: _bgCtrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _bgCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _authenticate() async {
    setState(() {
      _isLoading = true;
      _error = '';
    });

    try {
      final email = _emailCtrl.text.trim();
      final password = _passCtrl.text;

      if (_isSignup) {
        final name = _nameCtrl.text.trim();
        debugPrint('Auth: signing up email=$email name=$name');

        await _auth.signup(email, password, name);
        debugPrint('Auth: signup success uid=${_auth.currentUser?.uid}');
      } else {
        debugPrint('Auth: signing in email=$email');

        await _auth.login(email, password);
        debugPrint('Auth: login success uid=${_auth.currentUser?.uid}');
      }

      // Force UI/routing update: after logout+login sometimes the gate stream
      // doesn't rebuild the visible route as expected.
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const MainShell()),
        );
      }
      } catch (e) {
      debugPrint('Auth: failed error=$e');
      setState(() => _error = _mapError(e.toString(), context));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _mapError(String e, BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (e.contains('user-not-found')) return l10n.errUserNotFound;
    if (e.contains('wrong-password')) return l10n.errWrongPassword;
    if (e.contains('email-already-in-use')) return l10n.errEmailInUse;
    if (e.contains('weak-password')) return l10n.errWeakPassword;
    if (e.contains('invalid-email')) return l10n.errInvalidEmail;
    if (e.contains('network')) return l10n.errNetwork;
    return l10n.errGeneric;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      body: Stack(children: [
        // Animated background orbs
        AnimatedBuilder(
          animation: _bgAnim,
          builder: (_, _) => Stack(children: [
            Positioned(
              top: -60 + _bgAnim.value * 30, right: -80,
              child: _Orb(color: AppColors.primary, size: 320, opacity: isDark ? 0.14 : 0.09),
            ),
            Positioned(
              bottom: 100 - _bgAnim.value * 20, left: -100,
              child: _Orb(color: AppColors.secondary, size: 260, opacity: isDark ? 0.12 : 0.08),
            ),
            Positioned(
              bottom: 300 + _bgAnim.value * 15, right: -40,
              child: _Orb(color: AppColors.accent, size: 180, opacity: isDark ? 0.09 : 0.06),
            ),
          ]),
        ),

        // Content
        SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(children: [
              const SizedBox(height: 48),

              // Logo
              Container(
                width: 80, height: 80,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(26),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.4),
                      blurRadius: 28, offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(Icons.visibility_rounded, color: Colors.white, size: 38),
              ),
              const SizedBox(height: 20),
               Text(
                 l10n.appTitle,
                 style: GoogleFonts.poppins(
                   fontSize: 28, fontWeight: FontWeight.w800,
                   color: isDark ? AppColors.darkText : AppColors.lightText,
                   letterSpacing: -0.8,
                 ),
               ),
               Text(
                 l10n.loginSubtitle,
                 style: GoogleFonts.poppins(
                   fontSize: 13,
                   color: isDark ? AppColors.darkSub : AppColors.lightSub,
                 ),
               ),
              const SizedBox(height: 40),

              // Card
              Container(
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(isDark ? 0.08 : 0.06),
                      blurRadius: 40, offset: const Offset(0, 16),
                    ),
                  ],
                ),
                child: Column(children: [
                   // Toggle header
                   Container(
                     decoration: BoxDecoration(
                       color: isDark ? AppColors.darkCardAlt : AppColors.lightBg,
                       borderRadius: BorderRadius.circular(14),
                     ),
                     child: Row(children: [
                       _TabBtn(label: l10n.signIn, active: !_isSignup,
                           onTap: () => setState(() { _isSignup = false; _error = ''; })),
                       _TabBtn(label: l10n.signupTitle, active: _isSignup,
                           onTap: () => setState(() { _isSignup = true; _error = ''; })),
                     ]),
                   ),
                  const SizedBox(height: 26),

                  // Fields
                  if (_isSignup) ...[
                    _Field(
                      ctrl: _nameCtrl, hint: l10n.fullName,
                      icon: Icons.person_outline_rounded,
                    ),
                    const SizedBox(height: 14),
                  ],
                  _Field(
                    ctrl: _emailCtrl, hint: l10n.emailAddress,
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 14),
                  _Field(
                    ctrl: _passCtrl, hint: l10n.password,
                    icon: Icons.lock_outline_rounded,
                    obscure: _obscure,
                    suffix: IconButton(
                      icon: Icon(
                        _obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                        color: isDark ? AppColors.darkSub : AppColors.lightSub, size: 20,
                      ),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),

                  // Error
                  if (_error.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.errorRed.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.errorRed.withOpacity(0.25)),
                      ),
                      child: Row(children: [
                        const Icon(Icons.error_outline_rounded,
                            color: AppColors.errorRed, size: 16),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(_error,
                              style: GoogleFonts.poppins(
                                  color: AppColors.errorRed, fontSize: 12)),
                        ),
                      ]),
                    ),
                  ],
                  const SizedBox(height: 24),

                  // CTA
                  GradientButton(
                    label: _isSignup ? l10n.createAccount : l10n.signIn,
                    onTap: _isLoading ? null : _authenticate,
                    gradient: AppColors.primaryGradient,
                    isLoading: _isLoading,
                    glowColor: AppColors.primary,
                  ),
                ]),
              ),
              const SizedBox(height: 32),

               // Privacy note
               Text(
                 '🔒  ${l10n.privacyNote}',
                 style: GoogleFonts.poppins(
                   fontSize: 12,
                   color: isDark ? AppColors.darkSub : AppColors.lightSub,
                 ),
               ),
              const SizedBox(height: 32),
            ]),
          ),
        ),
      ]),
    );
  }
}

// ── Helpers ────────────────────────────────────────────────────────────────────
class _Orb extends StatelessWidget {
  final Color color; final double size, opacity;
  const _Orb({required this.color, required this.size, required this.opacity});
  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: RadialGradient(
        colors: [color.withOpacity(opacity), color.withOpacity(0)],
      ),
    ),
  );
}

class _TabBtn extends StatelessWidget {
  final String label; final bool active; final VoidCallback onTap;
  const _TabBtn({required this.label, required this.active, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.all(4),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            gradient: active ? AppColors.primaryGradient : null,
            borderRadius: BorderRadius.circular(11),
            boxShadow: active
                ? [BoxShadow(color: AppColors.primary.withOpacity(0.28), blurRadius: 12)]
                : [],
          ),
          child: Center(
            child: Text(label,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600, fontSize: 14,
                  color: active ? Colors.white
                      : (Theme.of(context).brightness == Brightness.dark
                          ? AppColors.darkSub : AppColors.lightSub),
                )),
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController ctrl;
  final String hint;
  final IconData icon;
  final bool obscure;
  final TextInputType? keyboardType;
  final Widget? suffix;

  const _Field({
    required this.ctrl, required this.hint, required this.icon,
    this.obscure = false, this.keyboardType, this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextField(
      controller: ctrl,
      obscureText: obscure,
      keyboardType: keyboardType,
      style: GoogleFonts.poppins(
        fontSize: 14,
        color: isDark ? AppColors.darkText : AppColors.lightText,
      ),
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon,
            color: isDark ? AppColors.darkSub : AppColors.lightSub, size: 20),
        suffixIcon: suffix,
      ),
    );
  }
}
