import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../l10n/app_localizations.dart';

class AiPulseWidget extends StatefulWidget {
  final String message;
  final Color color;
  const AiPulseWidget({
    super.key,
    this.message = 'AI Processing...',
    this.color = const Color(0xFF7C6BFF),
  });

  @override
  State<AiPulseWidget> createState() => _AiPulseWidgetState();
}

class _AiPulseWidgetState extends State<AiPulseWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _pulse;
  late Animation<double> _ring2;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1600),
    )..repeat();
    _pulse = Tween<double>(begin: 0.85, end: 1.15).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
    _ring2 = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: widget.color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: widget.color.withOpacity(0.18)),
      ),
      child: Column(
        children: [
          SizedBox(
            width: 100, height: 100,
            child: AnimatedBuilder(
              animation: _ctrl,
              builder: (_, child) => Stack(
                alignment: Alignment.center,
                children: [
                  // Outer ring
                  Opacity(
                    opacity: (1 - _ring2.value).clamp(0, 1),
                    child: Transform.scale(
                      scale: 0.6 + _ring2.value * 0.8,
                      child: Container(
                        width: 100, height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: widget.color.withOpacity(0.3), width: 2,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Middle ring
                  Transform.scale(
                    scale: _pulse.value * 0.75,
                    child: Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.color.withOpacity(0.08),
                        border: Border.all(
                          color: widget.color.withOpacity(0.25), width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  // Core
                  Transform.scale(
                    scale: _pulse.value * 0.9,
                    child: Container(
                      width: 54, height: 54,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            widget.color.withOpacity(0.9),
                            widget.color.withOpacity(0.5),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: widget.color.withOpacity(0.4),
                            blurRadius: 20, spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.auto_awesome_rounded,
                        color: Colors.white, size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            widget.message,
            style: GoogleFonts.poppins(
              color: widget.color,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.aiSubtitle,
            style: GoogleFonts.poppins(
              color: isDark ? const Color(0xFF8080B0) : const Color(0xFF6B7280),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
