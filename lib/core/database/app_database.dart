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
  TextColumn get role => text().withDefault(const Constant('main'))();
  BoolColumn get standalone => boolean().withDefault(const Constant(true))();
  TextColumn get prepType => text().withDefault(const Constant('cook'))();
  IntColumn get shelfLifeDays => integer().nullable()();
  IntColumn get mealsPerBatch => integer().withDefault(const Constant(1))();
  TextColumn get sharedFamilyId => text().nullable()();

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
  BoolColumn get needsFresh => boolean().withDefault(const Constant(false))();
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
  TextColumn get role => text().withDefault(const Constant('main'))();
  TextColumn get batchId => text().nullable()();
  BoolColumn get isLeftover => boolean().withDefault(const Constant(false))();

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
  TextColumn get lunchRolesJson => text().withDefault(const Constant('["main"]'))();
  TextColumn get dinnerRolesJson => text().withDefault(const Constant('["main"]'))();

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

@DataClassName('StapleRow')
class Staples extends Table {
  TextColumn get id => text()();
  TextColumn get normalizedName => text()();
  TextColumn get displayName => text()();
  TextColumn get status => text().withDefault(const Constant('inStock'))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ManualShoppingItemRow')
class ManualShoppingItems extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  RealColumn get amount => real().nullable()();
  TextColumn get unit => text().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get checked => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PerishableProfileRow')
class PerishableProfiles extends Table {
  TextColumn get normalizedName => text()();
  TextColumn get displayName => text()();
  IntColumn get defaultUsableDays => integer()();
  IntColumn get defaultFreshDays => integer().nullable()();

  @override
  Set<Column> get primaryKey => {normalizedName};
}

@DataClassName('InventoryLotRow')
class InventoryLots extends Table {
  TextColumn get id => text()();
  TextColumn get normalizedName => text()();
  TextColumn get displayName => text()();
  RealColumn get amount => real()();
  TextColumn get unit => text()();
  DateTimeColumn get boughtOn => dateTime()();
  DateTimeColumn get freshUntil => dateTime().nullable()();
  DateTimeColumn get usableUntil => dateTime()();
  TextColumn get note => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BatchRow')
class Batches extends Table {
  TextColumn get id => text()();
  TextColumn get recipeId => text()();
  DateTimeColumn get prepDate => dateTime()();
  DateTimeColumn get lastEdibleDate => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MealRatingRow')
class MealRatings extends Table {
  TextColumn get id => text()();
  TextColumn get plannedMealId => text()();
  TextColumn get recipeId => text()();
  TextColumn get raterId => text().nullable()();
  IntColumn get stars => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();
  DateTimeColumn get ratedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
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
    Staples,
    ManualShoppingItems,
    PerishableProfiles,
    InventoryLots,
    Batches,
    MealRatings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 9;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
          if (details.wasCreated) {
            await into(perishableProfiles).insert(
              PerishableProfilesCompanion.insert(
                normalizedName: 'chleb',
                displayName: 'Chléb',
                defaultUsableDays: 6,
                defaultFreshDays: Value(3),
              ),
            );
            await into(perishableProfiles).insert(
              PerishableProfilesCompanion.insert(
                normalizedName: 'rohlik',
                displayName: 'Rohlík',
                defaultUsableDays: 3,
                defaultFreshDays: Value(1),
              ),
            );
            await into(perishableProfiles).insert(
              PerishableProfilesCompanion.insert(
                normalizedName: 'houska',
                displayName: 'Houska',
                defaultUsableDays: 3,
                defaultFreshDays: Value(1),
              ),
            );
          }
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
          if (from < 7) {
            await m.createTable(staples);
            await m.createTable(manualShoppingItems);
            await m.createTable(perishableProfiles);
            await m.createTable(inventoryLots);
            await m.createTable(batches);
            await m.addColumn(recipes, recipes.role);
            await m.addColumn(recipes, recipes.standalone);
            await m.addColumn(recipes, recipes.prepType);
            await m.addColumn(recipes, recipes.shelfLifeDays);
            await m.addColumn(recipes, recipes.mealsPerBatch);
            await m.addColumn(ingredients, ingredients.needsFresh);
            await m.addColumn(plannedMeals, plannedMeals.role);
            await m.addColumn(plannedMeals, plannedMeals.batchId);
            await m.addColumn(plannedMeals, plannedMeals.isLeftover);
            await m.addColumn(generatorDayProfilesTables, generatorDayProfilesTables.lunchRolesJson);
            await m.addColumn(generatorDayProfilesTables, generatorDayProfilesTables.dinnerRolesJson);

            await into(perishableProfiles).insertOnConflictUpdate(
              PerishableProfilesCompanion.insert(
                normalizedName: 'chleb',
                displayName: 'Chléb',
                defaultUsableDays: 6,
                defaultFreshDays: Value(3),
              ),
            );
            await into(perishableProfiles).insertOnConflictUpdate(
              PerishableProfilesCompanion.insert(
                normalizedName: 'rohlik',
                displayName: 'Rohlík',
                defaultUsableDays: 3,
                defaultFreshDays: Value(1),
              ),
            );
            await into(perishableProfiles).insertOnConflictUpdate(
              PerishableProfilesCompanion.insert(
                normalizedName: 'houska',
                displayName: 'Houska',
                defaultUsableDays: 3,
                defaultFreshDays: Value(1),
              ),
            );
          }
          if (from < 8) {
            await m.createTable(mealRatings);
          }
          if (from < 9) {
            await m.addColumn(recipes, recipes.sharedFamilyId);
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
