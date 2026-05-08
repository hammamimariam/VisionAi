import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ConfidenceBar extends StatefulWidget {
  final double confidence; // 0.0 to 1.0
  final String label;
  final String? sublabel;
  final Color color;
  final int index;

  const ConfidenceBar({
    super.key,
    required this.confidence,
    required this.label,
    this.sublabel,
    required this.color,
    this.index = 0,
  });

  @override
  State<ConfidenceBar> createState() => _ConfidenceBarState();
}

class _ConfidenceBarState extends State<ConfidenceBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _widthAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 700 + widget.index * 120),
    );
    _widthAnim = Tween<double>(begin: 0, end: widget.confidence).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic),
    );
    _fadeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    Future.delayed(Duration(milliseconds: widget.index * 80), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Color get _barColor {
    if (widget.confidence > 0.75) return widget.color;
    if (widget.confidence > 0.5) return const Color(0xFFFFB800);
    return const Color(0xFFFF6B9D);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pct = (widget.confidence * 100).toStringAsFixed(0);

    return FadeTransition(
      opacity: _fadeAnim,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF15153A) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? const Color(0xFF26264A) : const Color(0xFFE4E2FF),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36, height: 36,
                  decoration: BoxDecoration(
                    color: _barColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      '#${widget.index + 1}',
                      style: GoogleFonts.poppins(
                        color: _barColor, fontSize: 11, fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.label,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600, fontSize: 14,
                          color: isDark ? Colors.white : const Color(0xFF0D0D2B),
                        ),
                      ),
                      if (widget.sublabel != null)
                        Text(
                          widget.sublabel!,
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: isDark ? const Color(0xFF8080B0) : const Color(0xFF6B7280),
                          ),
                        ),
                    ],
                  ),
                ),
                AnimatedBuilder(
                  animation: _widthAnim,
                  builder: (_, _) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _barColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '$pct%',
                      style: GoogleFonts.poppins(
                        color: _barColor, fontWeight: FontWeight.w700, fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Container(
                height: 6,
                color: isDark ? const Color(0xFF26264A) : const Color(0xFFE4E2FF),
                child: AnimatedBuilder(
                  animation: _widthAnim,
                  builder: (ctx, _) => FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: _widthAnim.value,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [_barColor.withOpacity(0.6), _barColor],
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
