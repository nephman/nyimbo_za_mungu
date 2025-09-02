import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nyimbo_za_mungu/common/strings.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  // Brand / constants
  static const appBlue = Color(0xFF0069A6);
  static const kEmail = 'contact@nephsonic.com';
  static const kSite = 'www.nephsonic.com';
  static const kPayPalLink = 'paypal.me/nephtalitshitadi';

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final t = S.support; // <-- localized strings

    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBlue,
        foregroundColor: Colors.white,
        title: Text(t.title),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            // ---- Intro ----
            Text(t.title, style: tt.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('${t.p1}\n\n${t.p2}\n\n${t.thanks}', style: tt.bodyMedium),

            const SizedBox(height: 20),
            _SectionCard(
              title: t.donateHeader,
              icon: Icons.favorite_border_rounded,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${t.donateText}\n\n${t.donateMethodsHeader}', style: tt.bodyMedium),
                  const SizedBox(height: 12),

                  // Airtel Money
                  _ActionTile(
                    leading: const Icon(Icons.phone_iphone_rounded),
                    title: 'Airtel Money',
                    subtitle: t.airtel, // e.g. “Airtel Money : +243 …”
                    onCopy: () => _copy(context, t.airtel),
                  ),

                  // Illico Cash
                  _ActionTile(
                    leading: const Icon(Icons.account_balance_wallet_outlined),
                    title: 'Illico Cash',
                    subtitle: t.illico,
                    onCopy: () => _copy(context, t.illico),
                  ),

                  // PayPal
                  _ActionTile(
                    leading: const Icon(Icons.payments_outlined),
                    title: 'PayPal',
                    subtitle: t.paypal, // uses the localized label + link
                    onCopy: () => _copy(context, kPayPalLink),
                  ),

                  // Bank transfer (email)
                  _ActionTile(
                    leading: const Icon(Icons.email_outlined),
                    title: t.bank.split(':').first, // “Virement bancaire” / “Bank transfer”
                    subtitle: t.bank.contains(':')
                        ? t.bank.substring(t.bank.indexOf(':') + 1).trim()
                        : ' $kEmail',
                    onCopy: () => _copy(context, kEmail),
                  ),
                ],
              ),
            ),

            _SectionCard(
              title: t.shareHeader,
              icon: Icons.share_outlined,
              actions: [
                FilledButton.tonal(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${t.shareCta} …')),
                    );
                  },
                  child: Text(t.shareCta),
                ),
              ],
              child: Text(t.shareText, style: tt.bodyMedium),
            ),

            _SectionCard(
              title: t.feedbackHeader,
              icon: Icons.rate_review_outlined,
              actions: [
                OutlinedButton(
                  onPressed: () => _copy(context, kEmail),
                  child: Text(t.copyEmailCta),
                ),
              ],
              child: Text(
                t.feedbackText.replaceAll('contact@nephsonic.com', kEmail),
                style: tt.bodyMedium,
              ),
            ),

            _SectionCard(
              title: t.proposeHeader,
              icon: Icons.edit_note_outlined,
              child: Text(t.proposeText, style: tt.bodyMedium),
            ),

            const SizedBox(height: 20),
            _SectionCard(
              title: t.transparencyHeader,
              icon: Icons.verified_user_outlined,
              child: Text(t.transparencyText, style: tt.bodyMedium),
            ),

            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  Text(
                    t.footerDev,
                    style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  SelectableText(t.footerSite.replaceAll(RegExp(r':\s*.*$'), ': $kSite'),
                      textAlign: TextAlign.center),
                  SelectableText(t.footerEmail.replaceAll(RegExp(r':\s*.*$'), ': $kEmail'),
                      textAlign: TextAlign.center),
                  SelectableText(t.footerFb, textAlign: TextAlign.center),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void _copy(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    // Localize the small feedback toast:
    final copied = switch (S.lang) {
      AppLang.en => 'Copied to clipboard',
      AppLang.sw => 'Imenakiliwa kwenye ubao wa kunakili',
      AppLang.fr => 'Copié dans le presse-papiers',
    };
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(copied)));
  }
}

/// Generic section card with title, icon and optional actions row
class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  final List<Widget>? actions;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Card(
      elevation: 1.5,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: cs.primary),
                const SizedBox(width: 10),
                Text(title, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              ],
            ),
            const SizedBox(height: 12),
            child,
            if (actions != null && actions!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(spacing: 10, runSpacing: 6, children: actions!),
            ],
          ],
        ),
      ),
    );
  }
}

/// A reusable tile with icon, title, subtitle and a copy action
class _ActionTile extends StatelessWidget {
  final Widget leading;
  final String title;
  final String subtitle;
  final VoidCallback onCopy;

  const _ActionTile({
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;

    // Localize the tooltip for “Copy”
    final copyLabel = switch (S.lang) {
      AppLang.en => 'Copy',
      AppLang.sw => 'Nakili',
      AppLang.fr => 'Copier',
    };

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: leading,
      title: Text(title, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: tt.bodySmall),
      trailing: IconButton(
        icon: const Icon(Icons.copy, size: 20),
        tooltip: copyLabel,
        onPressed: onCopy,
      ),
    );
  }
}
