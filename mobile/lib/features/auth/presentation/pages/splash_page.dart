import 'dart:ui';

import 'package:flutter/material.dart';

/// First page of the app: the brand picture over the whole screen, until
/// AuthController opens the next page.
class SplashPage extends StatelessWidget {
  /// How long the picture stays, at least, after Android's own splash screen
  /// (SplashActivity) has shown the same picture.
  static const duration = Duration(seconds: 1);

  static const picture = AssetImage('assets/icons/splash_screen.png');

  /// Same colour as the phone's own splash screen, shown just before this page.
  static const _background = Color(0xFFEFF8FF);

  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    // The picture is made for phones. A wide screen would cut off the logo.
    final isWide = size.width / size.height > 0.8;

    return Scaffold(
      backgroundColor: _background,
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (isWide)
            ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
              child: const _Picture(BoxFit.cover),
            ),
          _Picture(isWide ? BoxFit.contain : BoxFit.cover),
        ],
      ),
    );
  }
}

class _Picture extends StatelessWidget {
  final BoxFit fit;

  const _Picture(this.fit);

  @override
  Widget build(BuildContext context) => Image(
        image: SplashPage.picture,
        fit: fit,
        semanticLabel: 'White Plus Plus',
      );
}
