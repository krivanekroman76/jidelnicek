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

/// Application SQLite database powered by Drift.
@DriftDatabase(
  tables: [
    Recipes,
    Ingredients,
    RecipeSteps,
    PlannedMeals,
    ShoppingItems,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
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
