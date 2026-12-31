import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';

/// Shared look of the login, register and password pages: the title on a blue
/// header, with the form in a card that overlaps it.
class AuthLayout extends StatelessWidget {
  static const _overlap = 40.0;
  static const _maxWidth = 440.0;

  final String title;
  final String subtitle;
  final List<Widget> children;

  /// Shown under the card.
  final Widget? footer;
  final GlobalKey<FormState>? formKey;

  const AuthLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
    this.footer,
    this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);

    return LaundryTheme(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Scaffold(
          backgroundColor: colors.background,
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _header(context),
                Transform.translate(
                  offset: const Offset(0, -_overlap),
                  child: _centered(
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _card(colors),
                        if (footer != null) ...[
                          const SizedBox(height: 24),
                          footer!,
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _centered(Widget child) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxWidth),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: child,
          ),
        ),
      );

  Widget _header(BuildContext context) {
    final canGoBack = Navigator.of(context).canPop();
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.paddingOf(context).top + (canGoBack ? 4 : 56),
        bottom: _overlap + 32,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0B2A5B), Color(0xFF0369A1)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (canGoBack)
            const Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 4, bottom: 4),
                child: BackButton(color: Colors.white),
              ),
            ),
          _centered(
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFFD6E8F5),
                    fontSize: 15,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(LaundryColors colors) => Container(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.border),
          boxShadow: [
            if (!colors.isDark)
              const BoxShadow(
                color: Color(0x1410273A),
                blurRadius: 20,
                offset: Offset(0, 6),
              ),
          ],
        ),
        child: Form(
          key: formKey,
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
      );
}
