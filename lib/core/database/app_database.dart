import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../constants.dart';

part 'app_database.g.dart';

@DataClassName('RecipeRow')
class Recipes extends Table {
  TextColumn get id => text()();
  IntColumn get schemaVersion =>
      integer().withDefault(const Constant(AppConstants.currentModelSchemaVersion))();
  TextColumn get title => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  IntColumn get servings =>
      integer().withDefault(const Constant(AppConstants.defaultServings))();
  IntColumn get prepMinutes => integer().withDefault(const Constant(0))();
  IntColumn get cookMinutes => integer().withDefault(const Constant(0))();
  TextColumn get coursesJson => text().withDefault(const Constant('[]'))();
  TextColumn get tagsJson => text().withDefault(const Constant('[]'))();
  TextColumn get photoPath => text().nullable()();
  TextColumn get source => text().nullable()();
  BoolColumn get cooked => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('IngredientRow')
class Ingredients extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get recipeId =>
      text().references(Recipes, #id, onDelete: KeyAction.cascade)();
  IntColumn get sortOrder => integer()();
  TextColumn get groupName => text().nullable()();
  TextColumn get name => text()();
  RealColumn get amount => real()();
  TextColumn get unit => text()();
  TextColumn get note => text().withDefault(const Constant(''))();
}

@DataClassName('RecipeStepRow')
class RecipeSteps extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get recipeId =>
      text().references(Recipes, #id, onDelete: KeyAction.cascade)();
  IntColumn get stepOrder => integer()();
  TextColumn get stepText => text().named('text')();
  IntColumn get timerMinutes => integer().nullable()();
}

@DataClassName('PlannedMealRow')
class PlannedMeals extends Table {
  TextColumn get id => text()();
  IntColumn get schemaVersion =>
      integer().withDefault(const Constant(AppConstants.currentModelSchemaVersion))();
  TextColumn get date => text()();
  TextColumn get slot => text()();
  TextColumn get recipeId =>
      text().nullable().references(Recipes, #id, onDelete: KeyAction.setNull)();
  TextColumn get customTitle => text().nullable()();
  BoolColumn get locked => boolean().withDefault(const Constant(false))();
  IntColumn get servings =>
      integer().withDefault(const Constant(AppConstants.defaultServings))();
  BoolColumn get turnedOutWell => boolean().withDefault(const Constant(false))();
  DateTimeColumn get outcomeMarkedAt => dateTime().nullable()();
  DateTimeColumn get ingredientsDeductedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ShoppingItemRow')
class ShoppingItems extends Table {
  TextColumn get id => text()();
  IntColumn get schemaVersion =>
      integer().withDefault(const Constant(AppConstants.currentModelSchemaVersion))();
  TextColumn get name => text()();
  RealColumn get amount => real()();
  TextColumn get unit => text()();
  BoolColumn get checked => boolean().withDefault(const Constant(false))();
  TextColumn get sourceDate => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ShopClosedWeekdayRow')
class ShopClosedWeekdays extends Table {
  IntColumn get weekday => integer()();

  @override
  Set<Column> get primaryKey => {weekday};
}

@DataClassName('ShopClosedDateRow')
class ShopClosedDates extends Table {
  TextColumn get id => text()();
  TextColumn get date => text()();
  TextColumn get name => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('InventoryItemRow')
class InventoryItems extends Table {
  TextColumn get id => text()();
  IntColumn get schemaVersion =>
      integer().withDefault(const Constant(AppConstants.currentModelSchemaVersion))();
  TextColumn get name => text()();
  RealColumn get amount => real()();
  TextColumn get unit => text()();
  TextColumn get note => text().withDefault(const Constant(''))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MealEndTimeRow')
class MealEndTimes extends Table {
  TextColumn get slot => text()();
  IntColumn get hour => integer()();
  IntColumn get minute => integer()();

  @override
  Set<Column> get primaryKey => {slot};
}

@DataClassName('AppSettingRow')
class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DataClassName('GeneratorSettingRow')
class GeneratorSettingsTables extends Table {
  IntColumn get id => integer()();
  IntColumn get repetitionWindowDays => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('GeneratorDayProfileRow')
class GeneratorDayProfilesTables extends Table {
  IntColumn get weekday => integer()();
  TextColumn get mode => text()();

  @override
  Set<Column> get primaryKey => {weekday};
}

@DataClassName('GeneratorTemplateRow')
class GeneratorTemplatesTables extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get weekday => integer()();
  TextColumn get slot => text()();
  TextColumn get recipeId => text()();
}

/// Application SQLite database powered by Drift.
@DriftDatabase(
  tables: [
    Recipes,
    Ingredients,
    RecipeSteps,
    PlannedMeals,
    ShoppingItems,
    ShopClosedWeekdays,
    ShopClosedDates,
    InventoryItems,
    MealEndTimes,
    AppSettings,
    GeneratorSettingsTables,
    GeneratorDayProfilesTables,
    GeneratorTemplatesTables,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(shopClosedWeekdays);
            await m.createTable(shopClosedDates);
            await m.createTable(inventoryItems);
          }
          if (from < 3) {
            await m.createTable(mealEndTimes);
            await m.addColumn(plannedMeals, plannedMeals.turnedOutWell);
            await m.addColumn(plannedMeals, plannedMeals.outcomeMarkedAt);
            await m.addColumn(plannedMeals, plannedMeals.ingredientsDeductedAt);
          }
          if (from < 4) {
            await m.createTable(appSettings);
          }
          if (from < 5) {
            await m.addColumn(plannedMeals, plannedMeals.servings);
          }
          if (from < 6) {
            await m.createTable(generatorSettingsTables);
            await m.createTable(generatorDayProfilesTables);
            await m.createTable(generatorTemplatesTables);
          }
        },
      );

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: AppConstants.databaseName,
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    );
  }
}
