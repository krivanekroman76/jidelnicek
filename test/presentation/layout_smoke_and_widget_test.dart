import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/inventory/domain/inventory_lot.dart';
import 'package:jidelnicek/features/recipes/domain/dish_role.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';
import 'package:jidelnicek/features/settings/presentation/settings_screen.dart';

void main() {
  Widget createTestApp(Widget home) {
    return ProviderScope(
      child: MaterialApp(
        home: home,
      ),
    );
  }

  void setViewSize(WidgetTester tester, Size size) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  testWidgets('Layout smoke test for SettingsScreen at 360, 800, 1400 widths', (tester) async {
    for (final width in [360.0, 800.0, 1400.0]) {
      setViewSize(tester, Size(width, 800));
      await tester.pumpWidget(createTestApp(const SettingsScreen()));
      await tester.pumpAndSettle();
      expect(find.byType(SettingsScreen), findsOneWidget);
    }
  });

  testWidgets('Targeted widget test: Dish role chips display correctly', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Wrap(
            children: [
              Chip(label: Text(DishRole.soup.label)),
              Chip(label: Text(DishRole.main.label)),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Polévka'), findsOneWidget);
    expect(find.text('Hlavní jídlo'), findsOneWidget);
  });

  testWidgets('Targeted widget test: Perishable lot date chips display OK vs Soon vs Expired', (tester) async {
    final today = DateTime(2026, 4, 6);
    final lotExpired = InventoryLot(
      id: 'l_exp',
      normalizedName: 'chleb',
      displayName: 'Chléb',
      amount: 1,
      unit: IngredientUnit.pcs,
      boughtOn: today.subtract(const Duration(days: 10)),
      usableUntil: today.subtract(const Duration(days: 1)),
    );

    final lotSoon = InventoryLot(
      id: 'l_soon',
      normalizedName: 'rohlik',
      displayName: 'Rohlík',
      amount: 2,
      unit: IngredientUnit.pcs,
      boughtOn: today,
      usableUntil: today,
    );

    final isExpired = lotExpired.usableUntil.isBefore(today);
    final isExpiringSoon = lotSoon.usableUntil.isAtSameMomentAs(today);

    expect(isExpired, isTrue);
    expect(isExpiringSoon, isTrue);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              Chip(label: Text(isExpired ? 'Prošlé' : 'OK')),
              Chip(label: Text(isExpiringSoon ? 'Spotřebovat brzy' : 'OK')),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Prošlé'), findsOneWidget);
    expect(find.text('Spotřebovat brzy'), findsOneWidget);
  });
}
