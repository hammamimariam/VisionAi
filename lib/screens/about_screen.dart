import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../l10n/app_localizations.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.about,
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // App banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.psychology_rounded,
                      color: Colors.white,
                      size: 44,
                    ),
                  ),
                   const SizedBox(height: 16),
                   Text(
                     l10n.appTitle,
                     style: GoogleFonts.poppins(
                       color: Colors.white,
                       fontSize: 28,
                       fontWeight: FontWeight.w800,
                     ),
                   ),
                   Text(
                     'v1.0.0  ·  On device',
                     style: GoogleFonts.poppins(
                       color: Colors.white70,
                       fontSize: 13,
                     ),
                   ),
                   const SizedBox(height: 8),
                   Container(
                     padding: const EdgeInsets.symmetric(
                       horizontal: 14,
                       vertical: 6,
                     ),
                     decoration: BoxDecoration(
                       color: Colors.white.withOpacity(0.2),
                       borderRadius: BorderRadius.circular(20),
                     ),
                     child: Text(
                       'Powered by ML Kit',
                       style: GoogleFonts.poppins(
                         color: Colors.white,
                         fontSize: 12,
                       ),
                     ),
                   ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Description
            _InfoCard(
              title: l10n.aboutDescTitle,
              icon: Icons.info_outline_rounded,
              color: const Color(0xFF6C63FF),
              child: Text(
                l10n.aboutDescription,
                style: GoogleFonts.poppins(fontSize: 13, height: 1.6),
              ),
            ),

            const SizedBox(height: 16),

            // ML Kit services
            _InfoCard(
              title: l10n.mlKitServices,
              icon: Icons.auto_awesome_rounded,
              color: const Color(0xFF00D4AA),
              child: Column(
                children: [
                  _ServiceRow(
                    icon: Icons.document_scanner_rounded,
                    name: l10n.textRecognition,
                    description: l10n.textRecognitionDesc,
                    color: const Color(0xFF6C63FF),
                  ),
                  const SizedBox(height: 10),
                  _ServiceRow(
                    icon: Icons.qr_code_scanner_rounded,
                    name: l10n.barcodeScanning,
                    description: l10n.barcodeDesc,
                    color: const Color(0xFF00D4AA),
                  ),
                  const SizedBox(height: 10),
                  _ServiceRow(
                    icon: Icons.label_rounded,
                    name: l10n.imageLabeling,
                    description: l10n.labelingDesc,
                    color: const Color(0xFFFF6B6B),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Tech stack
            _InfoCard(
              title: l10n.technologies,
              icon: Icons.code_rounded,
              color: const Color(0xFFFF8E53),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children:
                    [
                          'Flutter 3.x',
                          'Dart 3.x',
                          'Firebase ML Kit',
                          'Provider',
                          'SQLite',
                          'Google Fonts',
                          'Flutter Animate',
                          'Image Picker',
                          'SharedPreferences',
                        ]
                        .map(
                          (tech) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF8E53).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFFFF8E53).withOpacity(0.3),
                              ),
                            ),
                            child: Text(
                              tech,
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFFFF8E53),
                              ),
                            ),
                          ),
                        )
                        .toList(),
              ),
            ),

            const SizedBox(height: 16),

            // Fonctionnalités
            _InfoCard(
              title: l10n.features,
              icon: Icons.check_circle_outline_rounded,
              color: const Color(0xFF6C63FF),
              child: Column(
                children: [
                  _FeatureRow(l10n.featureDarkLight),
                  _FeatureRow(l10n.featureMultilingual),
                  _FeatureRow(l10n.featureHistory),
                  _FeatureRow(l10n.featureCopy),
                  _FeatureRow(l10n.featureOffline),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Info doc
            _InfoCard(
              title: l10n.documentation,
              icon: Icons.link_rounded,
              color: const Color(0xFF00D4AA),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _LinkItem(
                    label: l10n.mlKitDocs,
                    url: 'https://developers.google.com/ml-kit',
                  ),
                  const SizedBox(height: 6),
                  _LinkItem(
                    label: l10n.mlKitPub,
                    url: 'https://pub.dev/packages?q=google_mlkit',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Footer
            Text(
              'Mini-projet — Programmation Mobile\nEnseignant : S. Hadhri',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: theme.colorScheme.onSurface.withOpacity(0.45),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final Widget child;

  const _InfoCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _ServiceRow extends StatelessWidget {
  final IconData icon;
  final String name;
  final String description;
  final Color color;

  const _ServiceRow({
    required this.icon,
    required this.name,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
              Text(
                description,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final String feature;
  const _FeatureRow(this.feature);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_rounded,
            color: Color(0xFF6C63FF),
            size: 16,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(feature, style: GoogleFonts.poppins(fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

class _LinkItem extends StatelessWidget {
  final String label;
  final String url;
  const _LinkItem({required this.label, required this.url});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.open_in_new_rounded,
          color: Color(0xFF00D4AA),
          size: 14,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            url,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: const Color(0xFF00D4AA),
            ),
          ),
        ),
      ],
    );
  }
}
