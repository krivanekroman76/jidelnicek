import 'package:flutter/foundation.dart';

import '../../../core/constants.dart';
import '../../planner/domain/meal_slot.dart';
import 'dish_role.dart';
import 'ingredient.dart';
import 'recipe_step.dart';

/// Immutable domain model representing a saved recipe.
@immutable
class Recipe {
  const Recipe({
    required this.id,
    this.schemaVersion = AppConstants.currentModelSchemaVersion,
    required this.title,
    this.description = '',
    this.servings = AppConstants.defaultServings,
    this.prepMinutes = 0,
    this.cookMinutes = 0,
    this.courses = const {},
    this.tags = const [],
    this.ingredients = const [],
    this.steps = const [],
    this.photoPath,
    this.source,
    this.cooked = false,
    required this.createdAt,
    this.role = DishRole.main,
    this.standalone = true,
    this.prepType = PrepType.cook,
    this.shelfLifeDays,
    this.mealsPerBatch = 1,
    this.sharedFamilyId,
  });

  final String id;
  final int schemaVersion;
  final String title;
  final String description;
  final int servings;
  final int prepMinutes;
  final int cookMinutes;
  final Set<MealSlot> courses;
  final List<String> tags;
  final List<Ingredient> ingredients;
  final List<RecipeStep> steps;
  final String? photoPath;
  final String? source;
  final bool cooked;
  final DateTime createdAt;
  final DishRole role;
  final bool standalone;
  final PrepType prepType;
  final int? shelfLifeDays;
  final int mealsPerBatch;
  final String? sharedFamilyId;

  int get totalMinutes => prepMinutes + cookMinutes;

  Recipe copyWith({
    String? id,
    int? schemaVersion,
    String? title,
    String? description,
    int? servings,
    int? prepMinutes,
    int? cookMinutes,
    Set<MealSlot>? courses,
    List<String>? tags,
    List<Ingredient>? ingredients,
    List<RecipeStep>? steps,
    String? photoPath,
    bool clearPhotoPath = false,
    String? source,
    bool clearSource = false,
    bool? cooked,
    DateTime? createdAt,
    DishRole? role,
    bool? standalone,
    PrepType? prepType,
    int? shelfLifeDays,
    bool clearShelfLifeDays = false,
    int? mealsPerBatch,
    String? sharedFamilyId,
    bool clearSharedFamilyId = false,
  }) {
    return Recipe(
      id: id ?? this.id,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      title: title ?? this.title,
      description: description ?? this.description,
      servings: servings ?? this.servings,
      prepMinutes: prepMinutes ?? this.prepMinutes,
      cookMinutes: cookMinutes ?? this.cookMinutes,
      courses: courses ?? this.courses,
      tags: tags ?? this.tags,
      ingredients: ingredients ?? this.ingredients,
      steps: steps ?? this.steps,
      photoPath: clearPhotoPath ? null : (photoPath ?? this.photoPath),
      source: clearSource ? null : (source ?? this.source),
      cooked: cooked ?? this.cooked,
      createdAt: createdAt ?? this.createdAt,
      role: role ?? this.role,
      standalone: standalone ?? this.standalone,
      prepType: prepType ?? this.prepType,
      shelfLifeDays: clearShelfLifeDays ? null : (shelfLifeDays ?? this.shelfLifeDays),
      mealsPerBatch: mealsPerBatch ?? this.mealsPerBatch,
      sharedFamilyId: clearSharedFamilyId ? null : (sharedFamilyId ?? this.sharedFamilyId),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'formatVersion': 2,
      'id': id,
      'schemaVersion': schemaVersion,
      'title': title,
      'description': description,
      'servings': servings,
      'prepMinutes': prepMinutes,
      'cookMinutes': cookMinutes,
      'courses': courses.map((c) => c.toJson()).toList(),
      'tags': tags,
      'ingredients': ingredients.map((i) => i.toJson()).toList(),
      'steps': steps.map((s) => s.toJson()).toList(),
      'photoPath': photoPath,
      'source': source,
      'cooked': cooked,
      'createdAt': createdAt.toIso8601String(),
      'role': role.toJson(),
      'standalone': standalone,
      'prepType': prepType.toJson(),
      'shelfLifeDays': shelfLifeDays,
      'mealsPerBatch': mealsPerBatch,
      'sharedFamilyId': sharedFamilyId,
    };
  }

  factory Recipe.fromJson(Map<String, dynamic> json) {
    final rawCourses = json['courses'] as List<dynamic>? ?? const [];
    final rawTags = json['tags'] as List<dynamic>? ?? const [];
    final rawIngredients = json['ingredients'] as List<dynamic>? ?? const [];
    final rawSteps = json['steps'] as List<dynamic>? ?? const [];

    return Recipe(
      id: json['id'] as String? ?? '',
      schemaVersion: (json['schemaVersion'] as num?)?.toInt() ??
          AppConstants.currentModelSchemaVersion,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      servings: (json['servings'] as num?)?.toInt() ??
          AppConstants.defaultServings,
      prepMinutes: (json['prepMinutes'] as num?)?.toInt() ?? 0,
      cookMinutes: (json['cookMinutes'] as num?)?.toInt() ?? 0,
      courses: rawCourses
          .map((item) => MealSlot.fromJson(item as String))
          .toSet(),
      tags: rawTags.map((item) => item.toString()).toList(),
      ingredients: rawIngredients
          .map((item) => Ingredient.fromJson(Map<String, dynamic>.from(item as Map)))
          .toList(),
      steps: rawSteps
          .map((item) => RecipeStep.fromJson(Map<String, dynamic>.from(item as Map)))
          .toList(),
      photoPath: json['photoPath'] as String?,
      source: json['source'] as String?,
      cooked: json['cooked'] as bool? ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      role: DishRole.fromJson(json['role'] as String?),
      standalone: json['standalone'] as bool? ?? true,
      prepType: PrepType.fromJson(json['prepType'] as String?),
      shelfLifeDays: (json['shelfLifeDays'] as num?)?.toInt(),
      mealsPerBatch: (json['mealsPerBatch'] as num?)?.toInt() ?? 1,
      sharedFamilyId: json['sharedFamilyId'] as String?,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Recipe &&
        other.id == id &&
        other.schemaVersion == schemaVersion &&
        other.title == title &&
        other.description == description &&
        other.servings == servings &&
        other.prepMinutes == prepMinutes &&
        other.cookMinutes == cookMinutes &&
        setEquals(other.courses, courses) &&
        listEquals(other.tags, tags) &&
        listEquals(other.ingredients, ingredients) &&
        listEquals(other.steps, steps) &&
        other.photoPath == photoPath &&
        other.source == source &&
        other.cooked == cooked &&
        other.createdAt == createdAt &&
        other.role == role &&
        other.standalone == standalone &&
        other.prepType == prepType &&
        other.shelfLifeDays == shelfLifeDays &&
        other.mealsPerBatch == mealsPerBatch &&
        other.sharedFamilyId == sharedFamilyId;
  }

  @override
  int get hashCode => Object.hash(
        Object.hash(
          id,
          schemaVersion,
          title,
          description,
          servings,
          prepMinutes,
          cookMinutes,
          courses,
          tags,
          ingredients,
        ),
        Object.hash(
          steps,
          photoPath,
          source,
          cooked,
          createdAt,
          role,
          standalone,
          prepType,
          shelfLifeDays,
          mealsPerBatch,
          sharedFamilyId,
        ),
      );
}
