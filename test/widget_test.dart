import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:jidelnicek/app/app.dart';
import 'package:jidelnicek/core/database/app_database.dart';
import 'package:jidelnicek/core/database/database_provider.dart';
import 'package:jidelnicek/core/strings.dart';

void main() {
  testWidgets('App boots and shows primary navigation destinations', (
    WidgetTester tester,
  ) async {
    await initializeDateFormatting('cs');
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
        ],
        child: const JidelnicekApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.navPlanner), findsWidgets);
    expect(find.text(AppStrings.navRecipes), findsOneWidget);
    expect(find.text(AppStrings.navShopping), findsOneWidget);
    expect(find.text(AppStrings.navSettings), findsOneWidget);

    // Unmount ProviderScope and flush Drift's zero-duration stream cleanup timers.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  });
}
