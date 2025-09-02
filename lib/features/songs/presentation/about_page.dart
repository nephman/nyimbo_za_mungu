import 'package:flutter/material.dart';
import 'package:nyimbo_za_mungu/common/strings.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final t = S.about; // <-- localized strings

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0069A6),
        foregroundColor: Colors.white,
        title: Text(S.menu.aboutCredits), // e.g. “À propos & Crédits”
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          // ------- ABOUT -------
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  t.title, // “À propos” / “About” / “Kuhusu”
                  style: tt.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Text(
                  t.version, // “Version 1.0” (localized)
                  style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  t.blurb,
                  textAlign: TextAlign.center,
                  style: tt.bodyMedium,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),

          // ------- CREDITS / COMPANY -------
          Center(
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/images/nephsonic_logo.png',
                    height: 72,
                    fit: BoxFit.contain,
                    semanticLabel: 'Nephsonic Logo',
                    errorBuilder: (_, __, ___) => Container(
                      height: 72,
                      width: 72,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: cs.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'N',
                        style: tt.headlineSmall?.copyWith(
                          color: cs.onPrimaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                Text(
                  t.devHeader, // “Développée par Nephsonic (Pty) Ltd.”
                  style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  t.devDesc,
                  textAlign: TextAlign.center,
                  style: tt.bodyMedium,
                ),

                const SizedBox(height: 12),

                // Copyable contact lines from localized strings
                SelectableText(t.website, textAlign: TextAlign.center),
                SelectableText(t.email, textAlign: TextAlign.center),
                SelectableText(t.facebook, textAlign: TextAlign.center),
              ],
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
