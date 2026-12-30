import 'package:flutter/material.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';

/// Colours of the laundry screens, matching the app's sky blue and navy.
class LaundryColors {
  final bool isDark;

  const LaundryColors(this.isDark);

  factory LaundryColors.of(BuildContext context) =>
      LaundryColors(Theme.of(context).brightness == Brightness.dark);

  Color get primary =>
      isDark ? const Color(0xFF38BDF8) : const Color(0xFF0369A1);
  Color get background =>
      isDark ? const Color(0xFF071327) : const Color(0xFFF1F7FB);
  Color get surface => isDark ? const Color(0xFF0D1C30) : Colors.white;
  Color get border =>
      isDark ? const Color(0xFF22374F) : const Color(0xFFD9E6EF);
  Color get text => isDark ? const Color(0xFFF1F6FA) : const Color(0xFF10273A);
  Color get muted => isDark ? const Color(0xFFA3B7C9) : const Color(0xFF526A7D);

  Color get grey => isDark ? const Color(0xFFB4C2CF) : const Color(0xFF475A6B);
  Color get blue => primary;
  Color get violet =>
      isDark ? const Color(0xFFB4A6FF) : const Color(0xFF5B3FC4);
  Color get amber => isDark ? const Color(0xFFFBBF4B) : const Color(0xFF945200);
  Color get green => isDark ? const Color(0xFF4ADE9A) : const Color(0xFF0B7A4B);
  Color get red => isDark ? const Color(0xFFFF9090) : const Color(0xFFBE1E2D);

  Color tint(Color color) => color.withValues(alpha: isDark ? 0.18 : 0.10);

  Color cloth(ClothStatus status) => switch (status) {
        ClothStatus.orderCreated || ClothStatus.collected => grey,
        ClothStatus.receivedAtShop || ClothStatus.tagged => blue,
        ClothStatus.sentToFactory ||
        ClothStatus.factoryReceived ||
        ClothStatus.processing =>
          violet,
        ClothStatus.incomplete => amber,
        ClothStatus.completed ||
        ClothStatus.readyForDelivery ||
        ClothStatus.delivered =>
          green,
        ClothStatus.lost || ClothStatus.damaged => red,
      };

  Color order(OrderStatus status) => switch (status) {
        OrderStatus.created || OrderStatus.collected => grey,
        OrderStatus.atShop => blue,
        OrderStatus.sentToFactory || OrderStatus.processing => violet,
        OrderStatus.partialCompletion => amber,
        OrderStatus.completed ||
        OrderStatus.readyForDelivery ||
        OrderStatus.delivered =>
          green,
        OrderStatus.lostOrDamaged => red,
      };

  Color payment(PaymentStatus status) => switch (status) {
        PaymentStatus.unpaid => red,
        PaymentStatus.partiallyPaid => amber,
        PaymentStatus.paid => green,
      };
}

IconData clothIcon(String clothType) => switch (clothType) {
      'Bed Sheet' || 'Blanket' => Icons.bed_outlined,
      'Curtain' => Icons.curtains_outlined,
      'Suit' => Icons.business_center_outlined,
      'Saree' => Icons.auto_awesome_outlined,
      _ => Icons.checkroom_outlined,
    };

/// Wraps every laundry page, so the other pages of the app keep their look.
class LaundryTheme extends StatelessWidget {
  final Widget child;

  const LaundryTheme({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context);
    final colors = LaundryColors.of(context);
    final onPrimary = colors.isDark ? const Color(0xFF06223A) : Colors.white;
    // Styles set here replace the theme's, so they must name its font
    final font = base.textTheme.bodyMedium?.fontFamily;
    final shape =
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12));

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: color, width: width),
        );

    return Theme(
      data: base.copyWith(
        scaffoldBackgroundColor: colors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0EA5E9),
          brightness: base.brightness,
        ).copyWith(
          primary: colors.primary,
          onPrimary: onPrimary,
          surface: colors.surface,
          onSurface: colors.text,
          onSurfaceVariant: colors.muted,
          error: colors.red,
        ),
        textTheme: base.textTheme
            .apply(bodyColor: colors.text, displayColor: colors.text),
        dividerTheme: DividerThemeData(color: colors.border, space: 24),
        appBarTheme: AppBarTheme(
          backgroundColor: colors.surface,
          foregroundColor: colors.text,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          shape: Border(bottom: BorderSide(color: colors.border)),
          titleTextStyle: TextStyle(
              fontFamily: font,
              color: colors.text,
              fontSize: 19,
              fontWeight: FontWeight.w700),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: colors.primary,
            foregroundColor: onPrimary,
            elevation: 0,
            minimumSize: const Size(64, 48),
            shape: shape,
            textStyle: TextStyle(
                fontFamily: font, fontSize: 15, fontWeight: FontWeight.w700),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: colors.primary,
            minimumSize: const Size(64, 48),
            side: BorderSide(color: colors.border),
            shape: shape,
            textStyle: TextStyle(
                fontFamily: font, fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: colors.surface,
          labelStyle: TextStyle(color: colors.muted),
          hintStyle: TextStyle(color: colors.muted),
          border: border(colors.border),
          enabledBorder: border(colors.border),
          focusedBorder: border(colors.primary, 2),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: colors.surface,
          surfaceTintColor: Colors.transparent,
          indicatorColor: colors.tint(colors.primary),
          labelTextStyle: WidgetStatePropertyAll(TextStyle(
              fontFamily: font,
              color: colors.text,
              fontSize: 12,
              fontWeight: FontWeight.w600)),
        ),
        bottomSheetTheme: BottomSheetThemeData(
          backgroundColor: colors.surface,
          surfaceTintColor: Colors.transparent,
          showDragHandle: true,
        ),
        snackBarTheme:
            const SnackBarThemeData(behavior: SnackBarBehavior.floating),
      ),
      child: child,
    );
  }
}
