import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterbase/app.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/core/services/whatsapp_service.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_rules.dart';
import 'package:flutterbase/features/laundry/domain/entities/order_charges.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/auth/presentation/pages/splash_page.dart';
import 'package:flutterbase/theme/bloc/theme_controller.dart';
import 'package:get/get.dart';

void main() {
  const shirts =
      ClothLine(clothType: 'Shirt', quantity: 3, color: 'White', unitPrice: 50);
  final friday = DateTime(2026, 12, 25, 10);
  final monday = DateTime(2026, 12, 28, 10);

  OrderCharges charges(DateTime date,
          {LaundryRules rules = const LaundryRules(),
          List<ClothItem> items = const []}) =>
      OrderCharges.calculate(
        lines: const [shirts],
        orderDate: date,
        serviceType: ServiceType.pickUp,
        rules: rules,
        items: items,
      );

  group('Charges', () {
    test('the 70 TK charge is its own unpaid line', () {
      final result = charges(monday);
      expect((result.laundry, result.friday, result.service), (150, 0, 70));
      expect((result.total, result.unpaid), (220, 220));
      expect(result.servicePaid, isFalse);
    });

    test('Friday adds 20 TK and leaves the laundry amount alone', () {
      expect((charges(friday).laundry, charges(friday).friday), (150, 20));
      final perCloth = charges(friday,
          rules: const LaundryRules(fridayScope: FridayChargeScope.perCloth));
      expect((perCloth.laundry, perCloth.friday), (150, 60));
    });

    test('damage charge follows the chosen scope', () {
      final damaged = ClothItem(
        id: '1',
        orderId: 'ORD-1',
        lineIndex: 0,
        clothType: 'Shirt',
        color: 'White',
        history: [
          StatusChange(status: ClothStatus.damaged, at: monday, by: 'Test')
        ],
      );
      double damage(DamageChargeScope scope, [List<ClothItem>? items]) =>
          charges(monday,
                  rules: LaundryRules(damageScope: scope), items: items ?? [])
              .damage;
      expect(damage(DamageChargeScope.incidentOnly), 0);
      expect(damage(DamageChargeScope.incidentOnly, [damaged]), 200);
      expect(damage(DamageChargeScope.perOrder), 200);
      expect(damage(DamageChargeScope.perCloth), 600);
    });
  });

  test('Tentative delivery date', () {
    const rules = LaundryRules();
    DateTime date(LaundryRules rules, int hour, [int minute = 0]) =>
        rules.tentativeDeliveryDate(DateTime(2026, 12, 23, hour, minute));
    expect(date(rules, 12, 1), DateTime(2026, 12, 27));
    expect(date(rules, 11, 59), DateTime(2026, 12, 26));
    // 25 December 2026 is a Friday
    expect(date(const LaundryRules(countFridays: false), 15),
        DateTime(2026, 12, 28));
  });

  testWidgets('An order goes from the salesman to delivery', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    // The test font is far wider than a real one; shrink it so rows fit.
    tester.platformDispatcher.textScaleFactorTestValue = 0.6;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    final links = <Uri>[];
    tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(WhatsAppService.channel, (call) async {
      links.add(Uri.parse(call.arguments as String));
      return true;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(WhatsAppService.channel, null));

    FlutterSecureStorage.setMockInitialValues({});
    dotenv.testLoad(fileInput: 'APP_NAME=test');
    initDependencies();
    final auth = Get.put(AuthController(), permanent: true);
    Get.put(ThemeController(), permanent: true);
    await tester.pumpWidget(const MyApp());
    await tester.pump(SplashPage.duration);
    await tester.pumpAndSettle();
    auth.isAuthenticated.value = true;
    auth.userRole.value = 'user';
    Get.toNamed('/laundry');
    await tester.pumpAndSettle();

    final laundry = Get.find<LaundryController>();
    Future<void> tap(String text) async {
      final target = find.text(text).hitTestable();
      if (target.evaluate().isEmpty) {
        await tester.ensureVisible(find.text(text).last);
        await tester.pumpAndSettle();
      }
      await tester.tap(find.text(text).hitTestable().last);
      await tester.pumpAndSettle();
    }

    // Salesman: new order
    await tap('New order');
    await tap('Next: Clothes');
    expect(find.text('Fill this in'), findsNWidgets(2));

    // Any step can be opened first, but the order can't be created yet
    await tap('Review');
    expect(find.textContaining('Not finished yet'), findsOneWidget);
    final before = laundry.orders.length;
    await tap('Create order');
    expect(laundry.orders, hasLength(before));
    expect(links, isEmpty);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await tester.tap(find.byTooltip('Edit Customer'));
    await tester.pumpAndSettle();

    await tap('Customer list');
    await tap('Tanvir Ahmed');
    await tap('Next: Clothes');
    await tap('Add clothes');
    await tester.enterText(find.widgetWithText(TextFormField, 'Color'), 'Red');
    await tester.tap(find.byTooltip('One more'));
    await tester.pumpAndSettle();
    await tap('Add to order');
    expect(find.text('2 × Red Shirt'), findsOneWidget);
    await tap('Next: Service');
    await tap('Pick-up');
    await tap('Next: Review');
    await tap('Create order');
    expect(find.textContaining('(Unpaid)'), findsOneWidget);

    final id = laundry.orders.first.id;
    OrderStatus status() => laundry.order(id)!.status;
    expect(laundry.order(id)!.total, 2);

    // WhatsApp opens once with the confirmation, and again from the receipt
    expect(links.single.host, 'wa.me');
    expect(links.single.path, '/8801794649556');
    expect(links.single.queryParameters['text'],
        allOf(contains('Order confirmed: *$id*'), contains('2 × Red Shirt')));
    await tester.tap(find.byTooltip('Send on WhatsApp'));
    await tester.pumpAndSettle();
    expect(links, hasLength(2));

    await tap('Open order');
    await tap('Mark collected');
    expect(status(), OrderStatus.collected);

    // Shop manager: receive and tag
    laundry.changeRole(LaundryRole.shopManager);
    laundry.receiveAtShop(id, 'Uttara Shop');
    Get.toNamed('/laundry/tags/$id');
    await tester.pumpAndSettle();
    await tap('Save tags');
    expect(find.text('Enter a Tag ID'), findsNWidgets(2));
    await tap('Fill in tags');
    await tap('Save tags');
    final items = laundry.order(id)!.items;
    expect(items.map((item) => item.tagId).toSet(), hasLength(2));
    expect(status(), OrderStatus.atShop);

    // To the factory, where one is missing
    final transfer = laundry.createTransfer(
      from: StockLocation.shop,
      to: StockLocation.factory,
      location: 'Gazipur Factory',
      responsible: 'Jamal Mia',
      itemIds: {for (final item in items) item.id},
    );
    laundry.changeRole(LaundryRole.factoryManager);
    Get.toNamed('/laundry/transfers/view/${transfer.id}');
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    await tap('Save count: 1 of 2 arrived');
    await tap('Save count');
    expect(laundry.transfer(transfer.id)!.missing, 1);
    expect(find.text('Mismatch'), findsOneWidget);

    // The other cloth is finished: partial completion
    laundry.setStatus([items.first.id], ClothStatus.completed);
    expect(status(), OrderStatus.partialCompletion);

    // The missing one is reported lost, the rest goes back and is delivered
    await tap('Report');
    await tap('Lost');
    await tester.enterText(
        find.widgetWithText(TextFormField, 'Reason'), 'Not in the bag');
    await tap('Save report');
    expect(laundry.incidents.first.reason, 'Not in the bag');
    expect(find.text('Missing clothes'), findsNothing);
    laundry.changeRole(LaundryRole.shopManager);
    final back = laundry.createTransfer(
      from: StockLocation.factory,
      to: StockLocation.shop,
      location: 'Uttara Shop',
      responsible: 'Selim Reza',
      itemIds: {items.first.id},
    );
    laundry.receiveTransfer(back.id, {items.first.id});
    expect(status(), OrderStatus.readyForDelivery);
    laundry.deliver(id);
    expect(status(), OrderStatus.delivered);

    final history = laundry.item(items.first.id)!.history;
    expect(history.map((change) => change.status), [
      ClothStatus.orderCreated,
      ClothStatus.collected,
      ClothStatus.receivedAtShop,
      ClothStatus.tagged,
      ClothStatus.sentToFactory,
      ClothStatus.factoryReceived,
      ClothStatus.completed,
      ClothStatus.readyForDelivery,
      ClothStatus.delivered,
    ]);
    expect(() => history.clear(), throwsUnsupportedError);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });
}
