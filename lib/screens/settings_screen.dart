import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../services/settings_service.dart';
import '../services/auth_service.dart';
import '../services/audio_service.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final settings = context.watch<AppSettings>();
    final auth = AuthService();

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      body: CustomScrollView(slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
          title: Text(
            'Settings',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w700,
              fontSize: 18,
              color: isDark ? AppColors.darkText : AppColors.lightText,
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 32),
          sliver: SliverList(
            delegate: SliverChildListDelegate([

              // ── Profile card ───────────────────────────────────────────────
              _ProfileCard(email: auth.currentUser?.email, isDark: isDark),
              const SizedBox(height: 24),

              // ── Appearance ─────────────────────────────────────────────────
              _SectionLabel(label: 'Appearance', isDark: isDark),
              const SizedBox(height: 10),
              _SettingsCard(isDark: isDark, children: [
                _SwitchTile(
                  icon: Icons.dark_mode_rounded,
                  iconColor: AppColors.primary,
                  title: 'Dark Mode',
                  subtitle: 'Switch between light and dark',
                  value: settings.isDarkMode,
                  onChanged: (_) => settings.toggleDarkMode(),
                  isDark: isDark,
                ),
                _Divider(isDark: isDark),
                // ── App Language (Arabic / French / English) ─────────────────
                _NavTile(
                  icon: Icons.language_rounded,
                  iconColor: AppColors.secondary,
                  title: 'App Language',
                  subtitle: _localeName(settings.locale.languageCode),
                  isDark: isDark,
                  onTap: () => _showLanguagePicker(context, settings, isDark),
                ),
              ]),
              const SizedBox(height: 20),

              // ── Feedback ───────────────────────────────────────────────────
              _SectionLabel(label: 'Feedback', isDark: isDark),
              const SizedBox(height: 10),
              _SettingsCard(isDark: isDark, children: [
                _SwitchTile(
                  icon: Icons.volume_up_rounded,
                  iconColor: AppColors.accentWarm,
                  title: 'Sound Effects',
                  subtitle: 'Play sounds on scan results',
                  value: settings.soundEnabled,
                  onChanged: (_) async {
                    await settings.toggleSound();
                    // Play a test sound when enabling
                    if (settings.soundEnabled) {
                      await AudioService.playSuccessSound(true);
                    }
                  },
                  isDark: isDark,
                ),
                _Divider(isDark: isDark),
                _SwitchTile(
                  icon: Icons.vibration_rounded,
                  iconColor: AppColors.accent,
                  title: 'Haptic Feedback',
                  subtitle: 'Vibrate on actions',
                  value: settings.vibrationEnabled,
                  onChanged: (_) async {
                    await settings.toggleVibration();
                    // Give a test vibration when enabling
                    if (settings.vibrationEnabled) {
                      await AudioService.vibrateOnSuccess(true);
                    }
                  },
                  isDark: isDark,
                ),
              ]),
              const SizedBox(height: 20),

              // ── Account ────────────────────────────────────────────────────
              _SectionLabel(label: 'Account', isDark: isDark),
              const SizedBox(height: 10),
              _SettingsCard(isDark: isDark, children: [
                _NavTile(
                  icon: Icons.logout_rounded,
                  iconColor: AppColors.errorRed,
                  title: 'Sign Out',
                  subtitle: auth.currentUser?.email ?? '',
                  isDark: isDark,
                  titleColor: AppColors.errorRed,
                  onTap: () => _showLogout(context, auth, isDark),
                ),
              ]),
              const SizedBox(height: 20),

              // ── About ──────────────────────────────────────────────────────
              Center(
                child: Column(children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.visibility_rounded,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'VisionAid AI',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: isDark ? AppColors.darkText : AppColors.lightText,
                    ),
                  ),
                  Text(
                    'v1.0.0  ·  On-device AI',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: isDark ? AppColors.darkSub : AppColors.lightSub,
                    ),
                  ),
                ]),
              ),
            ]),
          ),
        ),
      ]),
    );
  }

  /// Human-readable locale name for Arabic / French / English
  String _localeName(String code) {
    switch (code) {
      case 'ar':
        return 'العربية';
      case 'fr':
        return 'Français';
      case 'en':
      default:
        return 'English';
    }
  }

  // ── Language picker bottom-sheet (Arabic, French, English) ─────────────────
  void _showLanguagePicker(
    BuildContext context,
    AppSettings settings,
    bool isDark,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkCard : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _BottomPicker(
        title: 'App Language',
        isDark: isDark,
        options: const [
          _PickerOption(label: '🇬🇧  English', value: 'en'),
          _PickerOption(label: '🇫🇷  Français', value: 'fr'),
          _PickerOption(label: '🇸🇦  العربية', value: 'ar'),
        ],
        selected: settings.locale.languageCode,
        onSelect: (v) {
          settings.setLocale(v);
          Navigator.pop(context);
        },
      ),
    );
  }

  // ── Logout dialog ──────────────────────────────────────────────────────────
  void _showLogout(BuildContext context, AuthService auth, bool isDark) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: isDark ? AppColors.darkCard : Colors.white,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: Text(
          'Sign Out',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w700,
            color: isDark ? AppColors.darkText : AppColors.lightText,
          ),
        ),
        content: Text(
          'Are you sure you want to sign out?',
          style: GoogleFonts.poppins(
            color: isDark ? AppColors.darkSub : AppColors.lightSub,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: GoogleFonts.poppins(
                color: isDark ? AppColors.darkSub : AppColors.lightSub,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.errorRed,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () async {
              await auth.logout();
              if (!context.mounted) return;

              // Close the dialog first to avoid stacked UI.
              Navigator.pop(context);

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (_) => false,
              );
            },
            child: Text(
              'Sign Out',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Profile card ───────────────────────────────────────────────────────────────
class _ProfileCard extends StatelessWidget {
  final String? email;
  final bool isDark;
  const _ProfileCard({required this.email, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final name = email != null
        ? email!.split('@').first.replaceAll('.', ' ')
        : 'User';
    final displayName =
        name.isNotEmpty ? name[0].toUpperCase() + name.substring(1) : 'User';
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              displayName.isNotEmpty ? displayName[0].toUpperCase() : 'U',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  displayName,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  email ?? 'No email',
                  style:
                      GoogleFonts.poppins(color: Colors.white70, fontSize: 12),
                ),
              ]),
        ),
        Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            'Free',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ]),
    );
  }
}

// ── Helpers ────────────────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String label;
  final bool isDark;
  const _SectionLabel({required this.label, required this.isDark});
  @override
  Widget build(BuildContext context) => Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: isDark ? AppColors.darkSub : AppColors.lightSub,
          letterSpacing: 0.5,
        ),
      );
}

class _SettingsCard extends StatelessWidget {
  final bool isDark;
  final List<Widget> children;
  const _SettingsCard({required this.isDark, required this.children});
  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
        child: Column(children: children),
      );
}

class _Divider extends StatelessWidget {
  final bool isDark;
  const _Divider({required this.isDark});
  @override
  Widget build(BuildContext context) => Divider(
        height: 1,
        indent: 58,
        endIndent: 0,
        color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
      );
}

class _SwitchTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title, subtitle;
  final bool value, isDark;
  final ValueChanged<bool> onChanged;

  const _SwitchTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.isDark,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Row(children: [
          _IconBox(icon: icon, color: iconColor),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color:
                          isDark ? AppColors.darkText : AppColors.lightText,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color:
                          isDark ? AppColors.darkSub : AppColors.lightSub,
                    ),
                  ),
                ]),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
          ),
        ]),
      );
}

class _NavTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title, subtitle;
  final bool isDark;
  final Color? titleColor;
  final VoidCallback onTap;

  const _NavTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.isDark,
    required this.onTap,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(children: [
            _IconBox(icon: icon, color: iconColor),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: titleColor ??
                            (isDark
                                ? AppColors.darkText
                                : AppColors.lightText),
                      ),
                    ),
                    if (subtitle.isNotEmpty)
                      Text(
                        subtitle,
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          color: isDark
                              ? AppColors.darkSub
                              : AppColors.lightSub,
                        ),
                      ),
                  ]),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: isDark ? AppColors.darkSub : AppColors.lightSub,
            ),
          ]),
        ),
      );
}

class _IconBox extends StatelessWidget {
  final IconData icon;
  final Color color;
  const _IconBox({required this.icon, required this.color});
  @override
  Widget build(BuildContext context) => Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color, size: 18),
      );
}

class _PickerOption {
  final String label, value;
  const _PickerOption({required this.label, required this.value});
}

class _BottomPicker extends StatelessWidget {
  final String title;
  final bool isDark;
  final List<_PickerOption> options;
  final String? selected;
  final ValueChanged<String> onSelect;

  const _BottomPicker({
    required this.title,
    required this.isDark,
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 40,
          height: 4,
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: isDark ? AppColors.darkText : AppColors.lightText,
          ),
        ),
        const SizedBox(height: 16),
        ...options.map((o) => ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 4),
              title: Text(
                o.label,
                style: GoogleFonts.poppins(fontSize: 15),
              ),
              trailing: o.value == selected
                  ? const Icon(Icons.check_circle_rounded,
                      color: AppColors.primary)
                  : null,
              onTap: () => onSelect(o.value),
            )),
      ]),
    );
  }
}