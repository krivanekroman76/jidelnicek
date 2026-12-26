// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $RecipesTable extends Recipes with TableInfo<$RecipesTable, RecipeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(AppConstants.currentModelSchemaVersion),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _servingsMeta = const VerificationMeta(
    'servings',
  );
  @override
  late final GeneratedColumn<int> servings = GeneratedColumn<int>(
    'servings',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(AppConstants.defaultServings),
  );
  static const VerificationMeta _prepMinutesMeta = const VerificationMeta(
    'prepMinutes',
  );
  @override
  late final GeneratedColumn<int> prepMinutes = GeneratedColumn<int>(
    'prep_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _cookMinutesMeta = const VerificationMeta(
    'cookMinutes',
  );
  @override
  late final GeneratedColumn<int> cookMinutes = GeneratedColumn<int>(
    'cook_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _coursesJsonMeta = const VerificationMeta(
    'coursesJson',
  );
  @override
  late final GeneratedColumn<String> coursesJson = GeneratedColumn<String>(
    'courses_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cookedMeta = const VerificationMeta('cooked');
  @override
  late final GeneratedColumn<bool> cooked = GeneratedColumn<bool>(
    'cooked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("cooked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('main'),
  );
  static const VerificationMeta _standaloneMeta = const VerificationMeta(
    'standalone',
  );
  @override
  late final GeneratedColumn<bool> standalone = GeneratedColumn<bool>(
    'standalone',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("standalone" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _prepTypeMeta = const VerificationMeta(
    'prepType',
  );
  @override
  late final GeneratedColumn<String> prepType = GeneratedColumn<String>(
    'prep_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('cook'),
  );
  static const VerificationMeta _shelfLifeDaysMeta = const VerificationMeta(
    'shelfLifeDays',
  );
  @override
  late final GeneratedColumn<int> shelfLifeDays = GeneratedColumn<int>(
    'shelf_life_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mealsPerBatchMeta = const VerificationMeta(
    'mealsPerBatch',
  );
  @override
  late final GeneratedColumn<int> mealsPerBatch = GeneratedColumn<int>(
    'meals_per_batch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sharedFamilyIdMeta = const VerificationMeta(
    'sharedFamilyId',
  );
  @override
  late final GeneratedColumn<String> sharedFamilyId = GeneratedColumn<String>(
    'shared_family_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    schemaVersion,
    title,
    description,
    servings,
    prepMinutes,
    cookMinutes,
    coursesJson,
    tagsJson,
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
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipes';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('servings')) {
      context.handle(
        _servingsMeta,
        servings.isAcceptableOrUnknown(data['servings']!, _servingsMeta),
      );
    }
    if (data.containsKey('prep_minutes')) {
      context.handle(
        _prepMinutesMeta,
        prepMinutes.isAcceptableOrUnknown(
          data['prep_minutes']!,
          _prepMinutesMeta,
        ),
      );
    }
    if (data.containsKey('cook_minutes')) {
      context.handle(
        _cookMinutesMeta,
        cookMinutes.isAcceptableOrUnknown(
          data['cook_minutes']!,
          _cookMinutesMeta,
        ),
      );
    }
    if (data.containsKey('courses_json')) {
      context.handle(
        _coursesJsonMeta,
        coursesJson.isAcceptableOrUnknown(
          data['courses_json']!,
          _coursesJsonMeta,
        ),
      );
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('cooked')) {
      context.handle(
        _cookedMeta,
        cooked.isAcceptableOrUnknown(data['cooked']!, _cookedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    }
    if (data.containsKey('standalone')) {
      context.handle(
        _standaloneMeta,
        standalone.isAcceptableOrUnknown(data['standalone']!, _standaloneMeta),
      );
    }
    if (data.containsKey('prep_type')) {
      context.handle(
        _prepTypeMeta,
        prepType.isAcceptableOrUnknown(data['prep_type']!, _prepTypeMeta),
      );
    }
    if (data.containsKey('shelf_life_days')) {
      context.handle(
        _shelfLifeDaysMeta,
        shelfLifeDays.isAcceptableOrUnknown(
          data['shelf_life_days']!,
          _shelfLifeDaysMeta,
        ),
      );
    }
    if (data.containsKey('meals_per_batch')) {
      context.handle(
        _mealsPerBatchMeta,
        mealsPerBatch.isAcceptableOrUnknown(
          data['meals_per_batch']!,
          _mealsPerBatchMeta,
        ),
      );
    }
    if (data.containsKey('shared_family_id')) {
      context.handle(
        _sharedFamilyIdMeta,
        sharedFamilyId.isAcceptableOrUnknown(
          data['shared_family_id']!,
          _sharedFamilyIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      servings: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servings'],
      )!,
      prepMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prep_minutes'],
      )!,
      cookMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cook_minutes'],
      )!,
      coursesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}courses_json'],
      )!,
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
      cooked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}cooked'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      standalone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}standalone'],
      )!,
      prepType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prep_type'],
      )!,
      shelfLifeDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}shelf_life_days'],
      ),
      mealsPerBatch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}meals_per_batch'],
      )!,
      sharedFamilyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shared_family_id'],
      ),
    );
  }

  @override
  $RecipesTable createAlias(String alias) {
    return $RecipesTable(attachedDatabase, alias);
  }
}

class RecipeRow extends DataClass implements Insertable<RecipeRow> {
  final String id;
  final int schemaVersion;
  final String title;
  final String description;
  final int servings;
  final int prepMinutes;
  final int cookMinutes;
  final String coursesJson;
  final String tagsJson;
  final String? photoPath;
  final String? source;
  final bool cooked;
  final DateTime createdAt;
  final String role;
  final bool standalone;
  final String prepType;
  final int? shelfLifeDays;
  final int mealsPerBatch;
  final String? sharedFamilyId;
  const RecipeRow({
    required this.id,
    required this.schemaVersion,
    required this.title,
    required this.description,
    required this.servings,
    required this.prepMinutes,
    required this.cookMinutes,
    required this.coursesJson,
    required this.tagsJson,
    this.photoPath,
    this.source,
    required this.cooked,
    required this.createdAt,
    required this.role,
    required this.standalone,
    required this.prepType,
    this.shelfLifeDays,
    required this.mealsPerBatch,
    this.sharedFamilyId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['servings'] = Variable<int>(servings);
    map['prep_minutes'] = Variable<int>(prepMinutes);
    map['cook_minutes'] = Variable<int>(cookMinutes);
    map['courses_json'] = Variable<String>(coursesJson);
    map['tags_json'] = Variable<String>(tagsJson);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    map['cooked'] = Variable<bool>(cooked);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['role'] = Variable<String>(role);
    map['standalone'] = Variable<bool>(standalone);
    map['prep_type'] = Variable<String>(prepType);
    if (!nullToAbsent || shelfLifeDays != null) {
      map['shelf_life_days'] = Variable<int>(shelfLifeDays);
    }
    map['meals_per_batch'] = Variable<int>(mealsPerBatch);
    if (!nullToAbsent || sharedFamilyId != null) {
      map['shared_family_id'] = Variable<String>(sharedFamilyId);
    }
    return map;
  }

  RecipesCompanion toCompanion(bool nullToAbsent) {
    return RecipesCompanion(
      id: Value(id),
      schemaVersion: Value(schemaVersion),
      title: Value(title),
      description: Value(description),
      servings: Value(servings),
      prepMinutes: Value(prepMinutes),
      cookMinutes: Value(cookMinutes),
      coursesJson: Value(coursesJson),
      tagsJson: Value(tagsJson),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
      cooked: Value(cooked),
      createdAt: Value(createdAt),
      role: Value(role),
      standalone: Value(standalone),
      prepType: Value(prepType),
      shelfLifeDays: shelfLifeDays == null && nullToAbsent
          ? const Value.absent()
          : Value(shelfLifeDays),
      mealsPerBatch: Value(mealsPerBatch),
      sharedFamilyId: sharedFamilyId == null && nullToAbsent
          ? const Value.absent()
          : Value(sharedFamilyId),
    );
  }

  factory RecipeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeRow(
      id: serializer.fromJson<String>(json['id']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      servings: serializer.fromJson<int>(json['servings']),
      prepMinutes: serializer.fromJson<int>(json['prepMinutes']),
      cookMinutes: serializer.fromJson<int>(json['cookMinutes']),
      coursesJson: serializer.fromJson<String>(json['coursesJson']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      source: serializer.fromJson<String?>(json['source']),
      cooked: serializer.fromJson<bool>(json['cooked']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      role: serializer.fromJson<String>(json['role']),
      standalone: serializer.fromJson<bool>(json['standalone']),
      prepType: serializer.fromJson<String>(json['prepType']),
      shelfLifeDays: serializer.fromJson<int?>(json['shelfLifeDays']),
      mealsPerBatch: serializer.fromJson<int>(json['mealsPerBatch']),
      sharedFamilyId: serializer.fromJson<String?>(json['sharedFamilyId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'servings': serializer.toJson<int>(servings),
      'prepMinutes': serializer.toJson<int>(prepMinutes),
      'cookMinutes': serializer.toJson<int>(cookMinutes),
      'coursesJson': serializer.toJson<String>(coursesJson),
      'tagsJson': serializer.toJson<String>(tagsJson),
      'photoPath': serializer.toJson<String?>(photoPath),
      'source': serializer.toJson<String?>(source),
      'cooked': serializer.toJson<bool>(cooked),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'role': serializer.toJson<String>(role),
      'standalone': serializer.toJson<bool>(standalone),
      'prepType': serializer.toJson<String>(prepType),
      'shelfLifeDays': serializer.toJson<int?>(shelfLifeDays),
      'mealsPerBatch': serializer.toJson<int>(mealsPerBatch),
      'sharedFamilyId': serializer.toJson<String?>(sharedFamilyId),
    };
  }

  RecipeRow copyWith({
    String? id,
    int? schemaVersion,
    String? title,
    String? description,
    int? servings,
    int? prepMinutes,
    int? cookMinutes,
    String? coursesJson,
    String? tagsJson,
    Value<String?> photoPath = const Value.absent(),
    Value<String?> source = const Value.absent(),
    bool? cooked,
    DateTime? createdAt,
    String? role,
    bool? standalone,
    String? prepType,
    Value<int?> shelfLifeDays = const Value.absent(),
    int? mealsPerBatch,
    Value<String?> sharedFamilyId = const Value.absent(),
  }) => RecipeRow(
    id: id ?? this.id,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    title: title ?? this.title,
    description: description ?? this.description,
    servings: servings ?? this.servings,
    prepMinutes: prepMinutes ?? this.prepMinutes,
    cookMinutes: cookMinutes ?? this.cookMinutes,
    coursesJson: coursesJson ?? this.coursesJson,
    tagsJson: tagsJson ?? this.tagsJson,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    source: source.present ? source.value : this.source,
    cooked: cooked ?? this.cooked,
    createdAt: createdAt ?? this.createdAt,
    role: role ?? this.role,
    standalone: standalone ?? this.standalone,
    prepType: prepType ?? this.prepType,
    shelfLifeDays: shelfLifeDays.present
        ? shelfLifeDays.value
        : this.shelfLifeDays,
    mealsPerBatch: mealsPerBatch ?? this.mealsPerBatch,
    sharedFamilyId: sharedFamilyId.present
        ? sharedFamilyId.value
        : this.sharedFamilyId,
  );
  RecipeRow copyWithCompanion(RecipesCompanion data) {
    return RecipeRow(
      id: data.id.present ? data.id.value : this.id,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      servings: data.servings.present ? data.servings.value : this.servings,
      prepMinutes: data.prepMinutes.present
          ? data.prepMinutes.value
          : this.prepMinutes,
      cookMinutes: data.cookMinutes.present
          ? data.cookMinutes.value
          : this.cookMinutes,
      coursesJson: data.coursesJson.present
          ? data.coursesJson.value
          : this.coursesJson,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      source: data.source.present ? data.source.value : this.source,
      cooked: data.cooked.present ? data.cooked.value : this.cooked,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      role: data.role.present ? data.role.value : this.role,
      standalone: data.standalone.present
          ? data.standalone.value
          : this.standalone,
      prepType: data.prepType.present ? data.prepType.value : this.prepType,
      shelfLifeDays: data.shelfLifeDays.present
          ? data.shelfLifeDays.value
          : this.shelfLifeDays,
      mealsPerBatch: data.mealsPerBatch.present
          ? data.mealsPerBatch.value
          : this.mealsPerBatch,
      sharedFamilyId: data.sharedFamilyId.present
          ? data.sharedFamilyId.value
          : this.sharedFamilyId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeRow(')
          ..write('id: $id, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('servings: $servings, ')
          ..write('prepMinutes: $prepMinutes, ')
          ..write('cookMinutes: $cookMinutes, ')
          ..write('coursesJson: $coursesJson, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('photoPath: $photoPath, ')
          ..write('source: $source, ')
          ..write('cooked: $cooked, ')
          ..write('createdAt: $createdAt, ')
          ..write('role: $role, ')
          ..write('standalone: $standalone, ')
          ..write('prepType: $prepType, ')
          ..write('shelfLifeDays: $shelfLifeDays, ')
          ..write('mealsPerBatch: $mealsPerBatch, ')
          ..write('sharedFamilyId: $sharedFamilyId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    schemaVersion,
    title,
    description,
    servings,
    prepMinutes,
    cookMinutes,
    coursesJson,
    tagsJson,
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
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeRow &&
          other.id == this.id &&
          other.schemaVersion == this.schemaVersion &&
          other.title == this.title &&
          other.description == this.description &&
          other.servings == this.servings &&
          other.prepMinutes == this.prepMinutes &&
          other.cookMinutes == this.cookMinutes &&
          other.coursesJson == this.coursesJson &&
          other.tagsJson == this.tagsJson &&
          other.photoPath == this.photoPath &&
          other.source == this.source &&
          other.cooked == this.cooked &&
          other.createdAt == this.createdAt &&
          other.role == this.role &&
          other.standalone == this.standalone &&
          other.prepType == this.prepType &&
          other.shelfLifeDays == this.shelfLifeDays &&
          other.mealsPerBatch == this.mealsPerBatch &&
          other.sharedFamilyId == this.sharedFamilyId);
}

class RecipesCompanion extends UpdateCompanion<RecipeRow> {
  final Value<String> id;
  final Value<int> schemaVersion;
  final Value<String> title;
  final Value<String> description;
  final Value<int> servings;
  final Value<int> prepMinutes;
  final Value<int> cookMinutes;
  final Value<String> coursesJson;
  final Value<String> tagsJson;
  final Value<String?> photoPath;
  final Value<String?> source;
  final Value<bool> cooked;
  final Value<DateTime> createdAt;
  final Value<String> role;
  final Value<bool> standalone;
  final Value<String> prepType;
  final Value<int?> shelfLifeDays;
  final Value<int> mealsPerBatch;
  final Value<String?> sharedFamilyId;
  final Value<int> rowid;
  const RecipesCompanion({
    this.id = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.servings = const Value.absent(),
    this.prepMinutes = const Value.absent(),
    this.cookMinutes = const Value.absent(),
    this.coursesJson = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.source = const Value.absent(),
    this.cooked = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.role = const Value.absent(),
    this.standalone = const Value.absent(),
    this.prepType = const Value.absent(),
    this.shelfLifeDays = const Value.absent(),
    this.mealsPerBatch = const Value.absent(),
    this.sharedFamilyId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipesCompanion.insert({
    required String id,
    this.schemaVersion = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    this.servings = const Value.absent(),
    this.prepMinutes = const Value.absent(),
    this.cookMinutes = const Value.absent(),
    this.coursesJson = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.source = const Value.absent(),
    this.cooked = const Value.absent(),
    required DateTime createdAt,
    this.role = const Value.absent(),
    this.standalone = const Value.absent(),
    this.prepType = const Value.absent(),
    this.shelfLifeDays = const Value.absent(),
    this.mealsPerBatch = const Value.absent(),
    this.sharedFamilyId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       createdAt = Value(createdAt);
  static Insertable<RecipeRow> custom({
    Expression<String>? id,
    Expression<int>? schemaVersion,
    Expression<String>? title,
    Expression<String>? description,
    Expression<int>? servings,
    Expression<int>? prepMinutes,
    Expression<int>? cookMinutes,
    Expression<String>? coursesJson,
    Expression<String>? tagsJson,
    Expression<String>? photoPath,
    Expression<String>? source,
    Expression<bool>? cooked,
    Expression<DateTime>? createdAt,
    Expression<String>? role,
    Expression<bool>? standalone,
    Expression<String>? prepType,
    Expression<int>? shelfLifeDays,
    Expression<int>? mealsPerBatch,
    Expression<String>? sharedFamilyId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (servings != null) 'servings': servings,
      if (prepMinutes != null) 'prep_minutes': prepMinutes,
      if (cookMinutes != null) 'cook_minutes': cookMinutes,
      if (coursesJson != null) 'courses_json': coursesJson,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (photoPath != null) 'photo_path': photoPath,
      if (source != null) 'source': source,
      if (cooked != null) 'cooked': cooked,
      if (createdAt != null) 'created_at': createdAt,
      if (role != null) 'role': role,
      if (standalone != null) 'standalone': standalone,
      if (prepType != null) 'prep_type': prepType,
      if (shelfLifeDays != null) 'shelf_life_days': shelfLifeDays,
      if (mealsPerBatch != null) 'meals_per_batch': mealsPerBatch,
      if (sharedFamilyId != null) 'shared_family_id': sharedFamilyId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipesCompanion copyWith({
    Value<String>? id,
    Value<int>? schemaVersion,
    Value<String>? title,
    Value<String>? description,
    Value<int>? servings,
    Value<int>? prepMinutes,
    Value<int>? cookMinutes,
    Value<String>? coursesJson,
    Value<String>? tagsJson,
    Value<String?>? photoPath,
    Value<String?>? source,
    Value<bool>? cooked,
    Value<DateTime>? createdAt,
    Value<String>? role,
    Value<bool>? standalone,
    Value<String>? prepType,
    Value<int?>? shelfLifeDays,
    Value<int>? mealsPerBatch,
    Value<String?>? sharedFamilyId,
    Value<int>? rowid,
  }) {
    return RecipesCompanion(
      id: id ?? this.id,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      title: title ?? this.title,
      description: description ?? this.description,
      servings: servings ?? this.servings,
      prepMinutes: prepMinutes ?? this.prepMinutes,
      cookMinutes: cookMinutes ?? this.cookMinutes,
      coursesJson: coursesJson ?? this.coursesJson,
      tagsJson: tagsJson ?? this.tagsJson,
      photoPath: photoPath ?? this.photoPath,
      source: source ?? this.source,
      cooked: cooked ?? this.cooked,
      createdAt: createdAt ?? this.createdAt,
      role: role ?? this.role,
      standalone: standalone ?? this.standalone,
      prepType: prepType ?? this.prepType,
      shelfLifeDays: shelfLifeDays ?? this.shelfLifeDays,
      mealsPerBatch: mealsPerBatch ?? this.mealsPerBatch,
      sharedFamilyId: sharedFamilyId ?? this.sharedFamilyId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (servings.present) {
      map['servings'] = Variable<int>(servings.value);
    }
    if (prepMinutes.present) {
      map['prep_minutes'] = Variable<int>(prepMinutes.value);
    }
    if (cookMinutes.present) {
      map['cook_minutes'] = Variable<int>(cookMinutes.value);
    }
    if (coursesJson.present) {
      map['courses_json'] = Variable<String>(coursesJson.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (cooked.present) {
      map['cooked'] = Variable<bool>(cooked.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (standalone.present) {
      map['standalone'] = Variable<bool>(standalone.value);
    }
    if (prepType.present) {
      map['prep_type'] = Variable<String>(prepType.value);
    }
    if (shelfLifeDays.present) {
      map['shelf_life_days'] = Variable<int>(shelfLifeDays.value);
    }
    if (mealsPerBatch.present) {
      map['meals_per_batch'] = Variable<int>(mealsPerBatch.value);
    }
    if (sharedFamilyId.present) {
      map['shared_family_id'] = Variable<String>(sharedFamilyId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipesCompanion(')
          ..write('id: $id, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('servings: $servings, ')
          ..write('prepMinutes: $prepMinutes, ')
          ..write('cookMinutes: $cookMinutes, ')
          ..write('coursesJson: $coursesJson, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('photoPath: $photoPath, ')
          ..write('source: $source, ')
          ..write('cooked: $cooked, ')
          ..write('createdAt: $createdAt, ')
          ..write('role: $role, ')
          ..write('standalone: $standalone, ')
          ..write('prepType: $prepType, ')
          ..write('shelfLifeDays: $shelfLifeDays, ')
          ..write('mealsPerBatch: $mealsPerBatch, ')
          ..write('sharedFamilyId: $sharedFamilyId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IngredientsTable extends Ingredients
    with TableInfo<$IngredientsTable, IngredientRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IngredientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recipes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupNameMeta = const VerificationMeta(
    'groupName',
  );
  @override
  late final GeneratedColumn<String> groupName = GeneratedColumn<String>(
    'group_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _needsFreshMeta = const VerificationMeta(
    'needsFresh',
  );
  @override
  late final GeneratedColumn<bool> needsFresh = GeneratedColumn<bool>(
    'needs_fresh',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("needs_fresh" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    recipeId,
    sortOrder,
    groupName,
    name,
    amount,
    unit,
    note,
    needsFresh,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ingredients';
  @override
  VerificationContext validateIntegrity(
    Insertable<IngredientRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('group_name')) {
      context.handle(
        _groupNameMeta,
        groupName.isAcceptableOrUnknown(data['group_name']!, _groupNameMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('needs_fresh')) {
      context.handle(
        _needsFreshMeta,
        needsFresh.isAcceptableOrUnknown(data['needs_fresh']!, _needsFreshMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IngredientRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IngredientRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      groupName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_name'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      needsFresh: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}needs_fresh'],
      )!,
    );
  }

  @override
  $IngredientsTable createAlias(String alias) {
    return $IngredientsTable(attachedDatabase, alias);
  }
}

class IngredientRow extends DataClass implements Insertable<IngredientRow> {
  final int id;
  final String recipeId;
  final int sortOrder;
  final String? groupName;
  final String name;
  final double amount;
  final String unit;
  final String note;
  final bool needsFresh;
  const IngredientRow({
    required this.id,
    required this.recipeId,
    required this.sortOrder,
    this.groupName,
    required this.name,
    required this.amount,
    required this.unit,
    required this.note,
    required this.needsFresh,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['recipe_id'] = Variable<String>(recipeId);
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || groupName != null) {
      map['group_name'] = Variable<String>(groupName);
    }
    map['name'] = Variable<String>(name);
    map['amount'] = Variable<double>(amount);
    map['unit'] = Variable<String>(unit);
    map['note'] = Variable<String>(note);
    map['needs_fresh'] = Variable<bool>(needsFresh);
    return map;
  }

  IngredientsCompanion toCompanion(bool nullToAbsent) {
    return IngredientsCompanion(
      id: Value(id),
      recipeId: Value(recipeId),
      sortOrder: Value(sortOrder),
      groupName: groupName == null && nullToAbsent
          ? const Value.absent()
          : Value(groupName),
      name: Value(name),
      amount: Value(amount),
      unit: Value(unit),
      note: Value(note),
      needsFresh: Value(needsFresh),
    );
  }

  factory IngredientRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IngredientRow(
      id: serializer.fromJson<int>(json['id']),
      recipeId: serializer.fromJson<String>(json['recipeId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      groupName: serializer.fromJson<String?>(json['groupName']),
      name: serializer.fromJson<String>(json['name']),
      amount: serializer.fromJson<double>(json['amount']),
      unit: serializer.fromJson<String>(json['unit']),
      note: serializer.fromJson<String>(json['note']),
      needsFresh: serializer.fromJson<bool>(json['needsFresh']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recipeId': serializer.toJson<String>(recipeId),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'groupName': serializer.toJson<String?>(groupName),
      'name': serializer.toJson<String>(name),
      'amount': serializer.toJson<double>(amount),
      'unit': serializer.toJson<String>(unit),
      'note': serializer.toJson<String>(note),
      'needsFresh': serializer.toJson<bool>(needsFresh),
    };
  }

  IngredientRow copyWith({
    int? id,
    String? recipeId,
    int? sortOrder,
    Value<String?> groupName = const Value.absent(),
    String? name,
    double? amount,
    String? unit,
    String? note,
    bool? needsFresh,
  }) => IngredientRow(
    id: id ?? this.id,
    recipeId: recipeId ?? this.recipeId,
    sortOrder: sortOrder ?? this.sortOrder,
    groupName: groupName.present ? groupName.value : this.groupName,
    name: name ?? this.name,
    amount: amount ?? this.amount,
    unit: unit ?? this.unit,
    note: note ?? this.note,
    needsFresh: needsFresh ?? this.needsFresh,
  );
  IngredientRow copyWithCompanion(IngredientsCompanion data) {
    return IngredientRow(
      id: data.id.present ? data.id.value : this.id,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      groupName: data.groupName.present ? data.groupName.value : this.groupName,
      name: data.name.present ? data.name.value : this.name,
      amount: data.amount.present ? data.amount.value : this.amount,
      unit: data.unit.present ? data.unit.value : this.unit,
      note: data.note.present ? data.note.value : this.note,
      needsFresh: data.needsFresh.present
          ? data.needsFresh.value
          : this.needsFresh,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IngredientRow(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('groupName: $groupName, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('note: $note, ')
          ..write('needsFresh: $needsFresh')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    recipeId,
    sortOrder,
    groupName,
    name,
    amount,
    unit,
    note,
    needsFresh,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IngredientRow &&
          other.id == this.id &&
          other.recipeId == this.recipeId &&
          other.sortOrder == this.sortOrder &&
          other.groupName == this.groupName &&
          other.name == this.name &&
          other.amount == this.amount &&
          other.unit == this.unit &&
          other.note == this.note &&
          other.needsFresh == this.needsFresh);
}

class IngredientsCompanion extends UpdateCompanion<IngredientRow> {
  final Value<int> id;
  final Value<String> recipeId;
  final Value<int> sortOrder;
  final Value<String?> groupName;
  final Value<String> name;
  final Value<double> amount;
  final Value<String> unit;
  final Value<String> note;
  final Value<bool> needsFresh;
  const IngredientsCompanion({
    this.id = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.groupName = const Value.absent(),
    this.name = const Value.absent(),
    this.amount = const Value.absent(),
    this.unit = const Value.absent(),
    this.note = const Value.absent(),
    this.needsFresh = const Value.absent(),
  });
  IngredientsCompanion.insert({
    this.id = const Value.absent(),
    required String recipeId,
    required int sortOrder,
    this.groupName = const Value.absent(),
    required String name,
    required double amount,
    required String unit,
    this.note = const Value.absent(),
    this.needsFresh = const Value.absent(),
  }) : recipeId = Value(recipeId),
       sortOrder = Value(sortOrder),
       name = Value(name),
       amount = Value(amount),
       unit = Value(unit);
  static Insertable<IngredientRow> custom({
    Expression<int>? id,
    Expression<String>? recipeId,
    Expression<int>? sortOrder,
    Expression<String>? groupName,
    Expression<String>? name,
    Expression<double>? amount,
    Expression<String>? unit,
    Expression<String>? note,
    Expression<bool>? needsFresh,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipeId != null) 'recipe_id': recipeId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (groupName != null) 'group_name': groupName,
      if (name != null) 'name': name,
      if (amount != null) 'amount': amount,
      if (unit != null) 'unit': unit,
      if (note != null) 'note': note,
      if (needsFresh != null) 'needs_fresh': needsFresh,
    });
  }

  IngredientsCompanion copyWith({
    Value<int>? id,
    Value<String>? recipeId,
    Value<int>? sortOrder,
    Value<String?>? groupName,
    Value<String>? name,
    Value<double>? amount,
    Value<String>? unit,
    Value<String>? note,
    Value<bool>? needsFresh,
  }) {
    return IngredientsCompanion(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      sortOrder: sortOrder ?? this.sortOrder,
      groupName: groupName ?? this.groupName,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      unit: unit ?? this.unit,
      note: note ?? this.note,
      needsFresh: needsFresh ?? this.needsFresh,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (groupName.present) {
      map['group_name'] = Variable<String>(groupName.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (needsFresh.present) {
      map['needs_fresh'] = Variable<bool>(needsFresh.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IngredientsCompanion(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('groupName: $groupName, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('note: $note, ')
          ..write('needsFresh: $needsFresh')
          ..write(')'))
        .toString();
  }
}

class $RecipeStepsTable extends RecipeSteps
    with TableInfo<$RecipeStepsTable, RecipeStepRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeStepsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recipes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _stepOrderMeta = const VerificationMeta(
    'stepOrder',
  );
  @override
  late final GeneratedColumn<int> stepOrder = GeneratedColumn<int>(
    'step_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepTextMeta = const VerificationMeta(
    'stepText',
  );
  @override
  late final GeneratedColumn<String> stepText = GeneratedColumn<String>(
    'text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timerMinutesMeta = const VerificationMeta(
    'timerMinutes',
  );
  @override
  late final GeneratedColumn<int> timerMinutes = GeneratedColumn<int>(
    'timer_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    recipeId,
    stepOrder,
    stepText,
    timerMinutes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe_steps';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipeStepRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('step_order')) {
      context.handle(
        _stepOrderMeta,
        stepOrder.isAcceptableOrUnknown(data['step_order']!, _stepOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_stepOrderMeta);
    }
    if (data.containsKey('text')) {
      context.handle(
        _stepTextMeta,
        stepText.isAcceptableOrUnknown(data['text']!, _stepTextMeta),
      );
    } else if (isInserting) {
      context.missing(_stepTextMeta);
    }
    if (data.containsKey('timer_minutes')) {
      context.handle(
        _timerMinutesMeta,
        timerMinutes.isAcceptableOrUnknown(
          data['timer_minutes']!,
          _timerMinutesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipeStepRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeStepRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      )!,
      stepOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}step_order'],
      )!,
      stepText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text'],
      )!,
      timerMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timer_minutes'],
      ),
    );
  }

  @override
  $RecipeStepsTable createAlias(String alias) {
    return $RecipeStepsTable(attachedDatabase, alias);
  }
}

class RecipeStepRow extends DataClass implements Insertable<RecipeStepRow> {
  final int id;
  final String recipeId;
  final int stepOrder;
  final String stepText;
  final int? timerMinutes;
  const RecipeStepRow({
    required this.id,
    required this.recipeId,
    required this.stepOrder,
    required this.stepText,
    this.timerMinutes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['recipe_id'] = Variable<String>(recipeId);
    map['step_order'] = Variable<int>(stepOrder);
    map['text'] = Variable<String>(stepText);
    if (!nullToAbsent || timerMinutes != null) {
      map['timer_minutes'] = Variable<int>(timerMinutes);
    }
    return map;
  }

  RecipeStepsCompanion toCompanion(bool nullToAbsent) {
    return RecipeStepsCompanion(
      id: Value(id),
      recipeId: Value(recipeId),
      stepOrder: Value(stepOrder),
      stepText: Value(stepText),
      timerMinutes: timerMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(timerMinutes),
    );
  }

  factory RecipeStepRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeStepRow(
      id: serializer.fromJson<int>(json['id']),
      recipeId: serializer.fromJson<String>(json['recipeId']),
      stepOrder: serializer.fromJson<int>(json['stepOrder']),
      stepText: serializer.fromJson<String>(json['stepText']),
      timerMinutes: serializer.fromJson<int?>(json['timerMinutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recipeId': serializer.toJson<String>(recipeId),
      'stepOrder': serializer.toJson<int>(stepOrder),
      'stepText': serializer.toJson<String>(stepText),
      'timerMinutes': serializer.toJson<int?>(timerMinutes),
    };
  }

  RecipeStepRow copyWith({
    int? id,
    String? recipeId,
    int? stepOrder,
    String? stepText,
    Value<int?> timerMinutes = const Value.absent(),
  }) => RecipeStepRow(
    id: id ?? this.id,
    recipeId: recipeId ?? this.recipeId,
    stepOrder: stepOrder ?? this.stepOrder,
    stepText: stepText ?? this.stepText,
    timerMinutes: timerMinutes.present ? timerMinutes.value : this.timerMinutes,
  );
  RecipeStepRow copyWithCompanion(RecipeStepsCompanion data) {
    return RecipeStepRow(
      id: data.id.present ? data.id.value : this.id,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      stepOrder: data.stepOrder.present ? data.stepOrder.value : this.stepOrder,
      stepText: data.stepText.present ? data.stepText.value : this.stepText,
      timerMinutes: data.timerMinutes.present
          ? data.timerMinutes.value
          : this.timerMinutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeStepRow(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('stepOrder: $stepOrder, ')
          ..write('stepText: $stepText, ')
          ..write('timerMinutes: $timerMinutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, recipeId, stepOrder, stepText, timerMinutes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeStepRow &&
          other.id == this.id &&
          other.recipeId == this.recipeId &&
          other.stepOrder == this.stepOrder &&
          other.stepText == this.stepText &&
          other.timerMinutes == this.timerMinutes);
}

class RecipeStepsCompanion extends UpdateCompanion<RecipeStepRow> {
  final Value<int> id;
  final Value<String> recipeId;
  final Value<int> stepOrder;
  final Value<String> stepText;
  final Value<int?> timerMinutes;
  const RecipeStepsCompanion({
    this.id = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.stepOrder = const Value.absent(),
    this.stepText = const Value.absent(),
    this.timerMinutes = const Value.absent(),
  });
  RecipeStepsCompanion.insert({
    this.id = const Value.absent(),
    required String recipeId,
    required int stepOrder,
    required String stepText,
    this.timerMinutes = const Value.absent(),
  }) : recipeId = Value(recipeId),
       stepOrder = Value(stepOrder),
       stepText = Value(stepText);
  static Insertable<RecipeStepRow> custom({
    Expression<int>? id,
    Expression<String>? recipeId,
    Expression<int>? stepOrder,
    Expression<String>? stepText,
    Expression<int>? timerMinutes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipeId != null) 'recipe_id': recipeId,
      if (stepOrder != null) 'step_order': stepOrder,
      if (stepText != null) 'text': stepText,
      if (timerMinutes != null) 'timer_minutes': timerMinutes,
    });
  }

  RecipeStepsCompanion copyWith({
    Value<int>? id,
    Value<String>? recipeId,
    Value<int>? stepOrder,
    Value<String>? stepText,
    Value<int?>? timerMinutes,
  }) {
    return RecipeStepsCompanion(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      stepOrder: stepOrder ?? this.stepOrder,
      stepText: stepText ?? this.stepText,
      timerMinutes: timerMinutes ?? this.timerMinutes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (stepOrder.present) {
      map['step_order'] = Variable<int>(stepOrder.value);
    }
    if (stepText.present) {
      map['text'] = Variable<String>(stepText.value);
    }
    if (timerMinutes.present) {
      map['timer_minutes'] = Variable<int>(timerMinutes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeStepsCompanion(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('stepOrder: $stepOrder, ')
          ..write('stepText: $stepText, ')
          ..write('timerMinutes: $timerMinutes')
          ..write(')'))
        .toString();
  }
}

class $PlannedMealsTable extends PlannedMeals
    with TableInfo<$PlannedMealsTable, PlannedMealRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlannedMealsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(AppConstants.currentModelSchemaVersion),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<String> slot = GeneratedColumn<String>(
    'slot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recipes (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _customTitleMeta = const VerificationMeta(
    'customTitle',
  );
  @override
  late final GeneratedColumn<String> customTitle = GeneratedColumn<String>(
    'custom_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lockedMeta = const VerificationMeta('locked');
  @override
  late final GeneratedColumn<bool> locked = GeneratedColumn<bool>(
    'locked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("locked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _servingsMeta = const VerificationMeta(
    'servings',
  );
  @override
  late final GeneratedColumn<int> servings = GeneratedColumn<int>(
    'servings',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(AppConstants.defaultServings),
  );
  static const VerificationMeta _turnedOutWellMeta = const VerificationMeta(
    'turnedOutWell',
  );
  @override
  late final GeneratedColumn<bool> turnedOutWell = GeneratedColumn<bool>(
    'turned_out_well',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("turned_out_well" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _outcomeMarkedAtMeta = const VerificationMeta(
    'outcomeMarkedAt',
  );
  @override
  late final GeneratedColumn<DateTime> outcomeMarkedAt =
      GeneratedColumn<DateTime>(
        'outcome_marked_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _ingredientsDeductedAtMeta =
      const VerificationMeta('ingredientsDeductedAt');
  @override
  late final GeneratedColumn<DateTime> ingredientsDeductedAt =
      GeneratedColumn<DateTime>(
        'ingredients_deducted_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('main'),
  );
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
    'batch_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isLeftoverMeta = const VerificationMeta(
    'isLeftover',
  );
  @override
  late final GeneratedColumn<bool> isLeftover = GeneratedColumn<bool>(
    'is_leftover',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_leftover" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    schemaVersion,
    date,
    slot,
    recipeId,
    customTitle,
    locked,
    servings,
    turnedOutWell,
    outcomeMarkedAt,
    ingredientsDeductedAt,
    role,
    batchId,
    isLeftover,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'planned_meals';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlannedMealRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('slot')) {
      context.handle(
        _slotMeta,
        slot.isAcceptableOrUnknown(data['slot']!, _slotMeta),
      );
    } else if (isInserting) {
      context.missing(_slotMeta);
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    }
    if (data.containsKey('custom_title')) {
      context.handle(
        _customTitleMeta,
        customTitle.isAcceptableOrUnknown(
          data['custom_title']!,
          _customTitleMeta,
        ),
      );
    }
    if (data.containsKey('locked')) {
      context.handle(
        _lockedMeta,
        locked.isAcceptableOrUnknown(data['locked']!, _lockedMeta),
      );
    }
    if (data.containsKey('servings')) {
      context.handle(
        _servingsMeta,
        servings.isAcceptableOrUnknown(data['servings']!, _servingsMeta),
      );
    }
    if (data.containsKey('turned_out_well')) {
      context.handle(
        _turnedOutWellMeta,
        turnedOutWell.isAcceptableOrUnknown(
          data['turned_out_well']!,
          _turnedOutWellMeta,
        ),
      );
    }
    if (data.containsKey('outcome_marked_at')) {
      context.handle(
        _outcomeMarkedAtMeta,
        outcomeMarkedAt.isAcceptableOrUnknown(
          data['outcome_marked_at']!,
          _outcomeMarkedAtMeta,
        ),
      );
    }
    if (data.containsKey('ingredients_deducted_at')) {
      context.handle(
        _ingredientsDeductedAtMeta,
        ingredientsDeductedAt.isAcceptableOrUnknown(
          data['ingredients_deducted_at']!,
          _ingredientsDeductedAtMeta,
        ),
      );
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    }
    if (data.containsKey('is_leftover')) {
      context.handle(
        _isLeftoverMeta,
        isLeftover.isAcceptableOrUnknown(data['is_leftover']!, _isLeftoverMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlannedMealRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlannedMealRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      slot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slot'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      ),
      customTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_title'],
      ),
      locked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}locked'],
      )!,
      servings: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servings'],
      )!,
      turnedOutWell: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}turned_out_well'],
      )!,
      outcomeMarkedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}outcome_marked_at'],
      ),
      ingredientsDeductedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ingredients_deducted_at'],
      ),
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_id'],
      ),
      isLeftover: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_leftover'],
      )!,
    );
  }

  @override
  $PlannedMealsTable createAlias(String alias) {
    return $PlannedMealsTable(attachedDatabase, alias);
  }
}

class PlannedMealRow extends DataClass implements Insertable<PlannedMealRow> {
  final String id;
  final int schemaVersion;
  final String date;
  final String slot;
  final String? recipeId;
  final String? customTitle;
  final bool locked;
  final int servings;
  final bool turnedOutWell;
  final DateTime? outcomeMarkedAt;
  final DateTime? ingredientsDeductedAt;
  final String role;
  final String? batchId;
  final bool isLeftover;
  const PlannedMealRow({
    required this.id,
    required this.schemaVersion,
    required this.date,
    required this.slot,
    this.recipeId,
    this.customTitle,
    required this.locked,
    required this.servings,
    required this.turnedOutWell,
    this.outcomeMarkedAt,
    this.ingredientsDeductedAt,
    required this.role,
    this.batchId,
    required this.isLeftover,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['date'] = Variable<String>(date);
    map['slot'] = Variable<String>(slot);
    if (!nullToAbsent || recipeId != null) {
      map['recipe_id'] = Variable<String>(recipeId);
    }
    if (!nullToAbsent || customTitle != null) {
      map['custom_title'] = Variable<String>(customTitle);
    }
    map['locked'] = Variable<bool>(locked);
    map['servings'] = Variable<int>(servings);
    map['turned_out_well'] = Variable<bool>(turnedOutWell);
    if (!nullToAbsent || outcomeMarkedAt != null) {
      map['outcome_marked_at'] = Variable<DateTime>(outcomeMarkedAt);
    }
    if (!nullToAbsent || ingredientsDeductedAt != null) {
      map['ingredients_deducted_at'] = Variable<DateTime>(
        ingredientsDeductedAt,
      );
    }
    map['role'] = Variable<String>(role);
    if (!nullToAbsent || batchId != null) {
      map['batch_id'] = Variable<String>(batchId);
    }
    map['is_leftover'] = Variable<bool>(isLeftover);
    return map;
  }

  PlannedMealsCompanion toCompanion(bool nullToAbsent) {
    return PlannedMealsCompanion(
      id: Value(id),
      schemaVersion: Value(schemaVersion),
      date: Value(date),
      slot: Value(slot),
      recipeId: recipeId == null && nullToAbsent
          ? const Value.absent()
          : Value(recipeId),
      customTitle: customTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(customTitle),
      locked: Value(locked),
      servings: Value(servings),
      turnedOutWell: Value(turnedOutWell),
      outcomeMarkedAt: outcomeMarkedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(outcomeMarkedAt),
      ingredientsDeductedAt: ingredientsDeductedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(ingredientsDeductedAt),
      role: Value(role),
      batchId: batchId == null && nullToAbsent
          ? const Value.absent()
          : Value(batchId),
      isLeftover: Value(isLeftover),
    );
  }

  factory PlannedMealRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlannedMealRow(
      id: serializer.fromJson<String>(json['id']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      date: serializer.fromJson<String>(json['date']),
      slot: serializer.fromJson<String>(json['slot']),
      recipeId: serializer.fromJson<String?>(json['recipeId']),
      customTitle: serializer.fromJson<String?>(json['customTitle']),
      locked: serializer.fromJson<bool>(json['locked']),
      servings: serializer.fromJson<int>(json['servings']),
      turnedOutWell: serializer.fromJson<bool>(json['turnedOutWell']),
      outcomeMarkedAt: serializer.fromJson<DateTime?>(json['outcomeMarkedAt']),
      ingredientsDeductedAt: serializer.fromJson<DateTime?>(
        json['ingredientsDeductedAt'],
      ),
      role: serializer.fromJson<String>(json['role']),
      batchId: serializer.fromJson<String?>(json['batchId']),
      isLeftover: serializer.fromJson<bool>(json['isLeftover']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'date': serializer.toJson<String>(date),
      'slot': serializer.toJson<String>(slot),
      'recipeId': serializer.toJson<String?>(recipeId),
      'customTitle': serializer.toJson<String?>(customTitle),
      'locked': serializer.toJson<bool>(locked),
      'servings': serializer.toJson<int>(servings),
      'turnedOutWell': serializer.toJson<bool>(turnedOutWell),
      'outcomeMarkedAt': serializer.toJson<DateTime?>(outcomeMarkedAt),
      'ingredientsDeductedAt': serializer.toJson<DateTime?>(
        ingredientsDeductedAt,
      ),
      'role': serializer.toJson<String>(role),
      'batchId': serializer.toJson<String?>(batchId),
      'isLeftover': serializer.toJson<bool>(isLeftover),
    };
  }

  PlannedMealRow copyWith({
    String? id,
    int? schemaVersion,
    String? date,
    String? slot,
    Value<String?> recipeId = const Value.absent(),
    Value<String?> customTitle = const Value.absent(),
    bool? locked,
    int? servings,
    bool? turnedOutWell,
    Value<DateTime?> outcomeMarkedAt = const Value.absent(),
    Value<DateTime?> ingredientsDeductedAt = const Value.absent(),
    String? role,
    Value<String?> batchId = const Value.absent(),
    bool? isLeftover,
  }) => PlannedMealRow(
    id: id ?? this.id,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    date: date ?? this.date,
    slot: slot ?? this.slot,
    recipeId: recipeId.present ? recipeId.value : this.recipeId,
    customTitle: customTitle.present ? customTitle.value : this.customTitle,
    locked: locked ?? this.locked,
    servings: servings ?? this.servings,
    turnedOutWell: turnedOutWell ?? this.turnedOutWell,
    outcomeMarkedAt: outcomeMarkedAt.present
        ? outcomeMarkedAt.value
        : this.outcomeMarkedAt,
    ingredientsDeductedAt: ingredientsDeductedAt.present
        ? ingredientsDeductedAt.value
        : this.ingredientsDeductedAt,
    role: role ?? this.role,
    batchId: batchId.present ? batchId.value : this.batchId,
    isLeftover: isLeftover ?? this.isLeftover,
  );
  PlannedMealRow copyWithCompanion(PlannedMealsCompanion data) {
    return PlannedMealRow(
      id: data.id.present ? data.id.value : this.id,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      date: data.date.present ? data.date.value : this.date,
      slot: data.slot.present ? data.slot.value : this.slot,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      customTitle: data.customTitle.present
          ? data.customTitle.value
          : this.customTitle,
      locked: data.locked.present ? data.locked.value : this.locked,
      servings: data.servings.present ? data.servings.value : this.servings,
      turnedOutWell: data.turnedOutWell.present
          ? data.turnedOutWell.value
          : this.turnedOutWell,
      outcomeMarkedAt: data.outcomeMarkedAt.present
          ? data.outcomeMarkedAt.value
          : this.outcomeMarkedAt,
      ingredientsDeductedAt: data.ingredientsDeductedAt.present
          ? data.ingredientsDeductedAt.value
          : this.ingredientsDeductedAt,
      role: data.role.present ? data.role.value : this.role,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      isLeftover: data.isLeftover.present
          ? data.isLeftover.value
          : this.isLeftover,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlannedMealRow(')
          ..write('id: $id, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('date: $date, ')
          ..write('slot: $slot, ')
          ..write('recipeId: $recipeId, ')
          ..write('customTitle: $customTitle, ')
          ..write('locked: $locked, ')
          ..write('servings: $servings, ')
          ..write('turnedOutWell: $turnedOutWell, ')
          ..write('outcomeMarkedAt: $outcomeMarkedAt, ')
          ..write('ingredientsDeductedAt: $ingredientsDeductedAt, ')
          ..write('role: $role, ')
          ..write('batchId: $batchId, ')
          ..write('isLeftover: $isLeftover')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    schemaVersion,
    date,
    slot,
    recipeId,
    customTitle,
    locked,
    servings,
    turnedOutWell,
    outcomeMarkedAt,
    ingredientsDeductedAt,
    role,
    batchId,
    isLeftover,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlannedMealRow &&
          other.id == this.id &&
          other.schemaVersion == this.schemaVersion &&
          other.date == this.date &&
          other.slot == this.slot &&
          other.recipeId == this.recipeId &&
          other.customTitle == this.customTitle &&
          other.locked == this.locked &&
          other.servings == this.servings &&
          other.turnedOutWell == this.turnedOutWell &&
          other.outcomeMarkedAt == this.outcomeMarkedAt &&
          other.ingredientsDeductedAt == this.ingredientsDeductedAt &&
          other.role == this.role &&
          other.batchId == this.batchId &&
          other.isLeftover == this.isLeftover);
}

class PlannedMealsCompanion extends UpdateCompanion<PlannedMealRow> {
  final Value<String> id;
  final Value<int> schemaVersion;
  final Value<String> date;
  final Value<String> slot;
  final Value<String?> recipeId;
  final Value<String?> customTitle;
  final Value<bool> locked;
  final Value<int> servings;
  final Value<bool> turnedOutWell;
  final Value<DateTime?> outcomeMarkedAt;
  final Value<DateTime?> ingredientsDeductedAt;
  final Value<String> role;
  final Value<String?> batchId;
  final Value<bool> isLeftover;
  final Value<int> rowid;
  const PlannedMealsCompanion({
    this.id = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.date = const Value.absent(),
    this.slot = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.customTitle = const Value.absent(),
    this.locked = const Value.absent(),
    this.servings = const Value.absent(),
    this.turnedOutWell = const Value.absent(),
    this.outcomeMarkedAt = const Value.absent(),
    this.ingredientsDeductedAt = const Value.absent(),
    this.role = const Value.absent(),
    this.batchId = const Value.absent(),
    this.isLeftover = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlannedMealsCompanion.insert({
    required String id,
    this.schemaVersion = const Value.absent(),
    required String date,
    required String slot,
    this.recipeId = const Value.absent(),
    this.customTitle = const Value.absent(),
    this.locked = const Value.absent(),
    this.servings = const Value.absent(),
    this.turnedOutWell = const Value.absent(),
    this.outcomeMarkedAt = const Value.absent(),
    this.ingredientsDeductedAt = const Value.absent(),
    this.role = const Value.absent(),
    this.batchId = const Value.absent(),
    this.isLeftover = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       date = Value(date),
       slot = Value(slot);
  static Insertable<PlannedMealRow> custom({
    Expression<String>? id,
    Expression<int>? schemaVersion,
    Expression<String>? date,
    Expression<String>? slot,
    Expression<String>? recipeId,
    Expression<String>? customTitle,
    Expression<bool>? locked,
    Expression<int>? servings,
    Expression<bool>? turnedOutWell,
    Expression<DateTime>? outcomeMarkedAt,
    Expression<DateTime>? ingredientsDeductedAt,
    Expression<String>? role,
    Expression<String>? batchId,
    Expression<bool>? isLeftover,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (date != null) 'date': date,
      if (slot != null) 'slot': slot,
      if (recipeId != null) 'recipe_id': recipeId,
      if (customTitle != null) 'custom_title': customTitle,
      if (locked != null) 'locked': locked,
      if (servings != null) 'servings': servings,
      if (turnedOutWell != null) 'turned_out_well': turnedOutWell,
      if (outcomeMarkedAt != null) 'outcome_marked_at': outcomeMarkedAt,
      if (ingredientsDeductedAt != null)
        'ingredients_deducted_at': ingredientsDeductedAt,
      if (role != null) 'role': role,
      if (batchId != null) 'batch_id': batchId,
      if (isLeftover != null) 'is_leftover': isLeftover,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlannedMealsCompanion copyWith({
    Value<String>? id,
    Value<int>? schemaVersion,
    Value<String>? date,
    Value<String>? slot,
    Value<String?>? recipeId,
    Value<String?>? customTitle,
    Value<bool>? locked,
    Value<int>? servings,
    Value<bool>? turnedOutWell,
    Value<DateTime?>? outcomeMarkedAt,
    Value<DateTime?>? ingredientsDeductedAt,
    Value<String>? role,
    Value<String?>? batchId,
    Value<bool>? isLeftover,
    Value<int>? rowid,
  }) {
    return PlannedMealsCompanion(
      id: id ?? this.id,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      date: date ?? this.date,
      slot: slot ?? this.slot,
      recipeId: recipeId ?? this.recipeId,
      customTitle: customTitle ?? this.customTitle,
      locked: locked ?? this.locked,
      servings: servings ?? this.servings,
      turnedOutWell: turnedOutWell ?? this.turnedOutWell,
      outcomeMarkedAt: outcomeMarkedAt ?? this.outcomeMarkedAt,
      ingredientsDeductedAt:
          ingredientsDeductedAt ?? this.ingredientsDeductedAt,
      role: role ?? this.role,
      batchId: batchId ?? this.batchId,
      isLeftover: isLeftover ?? this.isLeftover,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (slot.present) {
      map['slot'] = Variable<String>(slot.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (customTitle.present) {
      map['custom_title'] = Variable<String>(customTitle.value);
    }
    if (locked.present) {
      map['locked'] = Variable<bool>(locked.value);
    }
    if (servings.present) {
      map['servings'] = Variable<int>(servings.value);
    }
    if (turnedOutWell.present) {
      map['turned_out_well'] = Variable<bool>(turnedOutWell.value);
    }
    if (outcomeMarkedAt.present) {
      map['outcome_marked_at'] = Variable<DateTime>(outcomeMarkedAt.value);
    }
    if (ingredientsDeductedAt.present) {
      map['ingredients_deducted_at'] = Variable<DateTime>(
        ingredientsDeductedAt.value,
      );
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (isLeftover.present) {
      map['is_leftover'] = Variable<bool>(isLeftover.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlannedMealsCompanion(')
          ..write('id: $id, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('date: $date, ')
          ..write('slot: $slot, ')
          ..write('recipeId: $recipeId, ')
          ..write('customTitle: $customTitle, ')
          ..write('locked: $locked, ')
          ..write('servings: $servings, ')
          ..write('turnedOutWell: $turnedOutWell, ')
          ..write('outcomeMarkedAt: $outcomeMarkedAt, ')
          ..write('ingredientsDeductedAt: $ingredientsDeductedAt, ')
          ..write('role: $role, ')
          ..write('batchId: $batchId, ')
          ..write('isLeftover: $isLeftover, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShoppingItemsTable extends ShoppingItems
    with TableInfo<$ShoppingItemsTable, ShoppingItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShoppingItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(AppConstants.currentModelSchemaVersion),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _checkedMeta = const VerificationMeta(
    'checked',
  );
  @override
  late final GeneratedColumn<bool> checked = GeneratedColumn<bool>(
    'checked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("checked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sourceDateMeta = const VerificationMeta(
    'sourceDate',
  );
  @override
  late final GeneratedColumn<String> sourceDate = GeneratedColumn<String>(
    'source_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    schemaVersion,
    name,
    amount,
    unit,
    checked,
    sourceDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shopping_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShoppingItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('checked')) {
      context.handle(
        _checkedMeta,
        checked.isAcceptableOrUnknown(data['checked']!, _checkedMeta),
      );
    }
    if (data.containsKey('source_date')) {
      context.handle(
        _sourceDateMeta,
        sourceDate.isAcceptableOrUnknown(data['source_date']!, _sourceDateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShoppingItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShoppingItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      checked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}checked'],
      )!,
      sourceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_date'],
      ),
    );
  }

  @override
  $ShoppingItemsTable createAlias(String alias) {
    return $ShoppingItemsTable(attachedDatabase, alias);
  }
}

class ShoppingItemRow extends DataClass implements Insertable<ShoppingItemRow> {
  final String id;
  final int schemaVersion;
  final String name;
  final double amount;
  final String unit;
  final bool checked;
  final String? sourceDate;
  const ShoppingItemRow({
    required this.id,
    required this.schemaVersion,
    required this.name,
    required this.amount,
    required this.unit,
    required this.checked,
    this.sourceDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['name'] = Variable<String>(name);
    map['amount'] = Variable<double>(amount);
    map['unit'] = Variable<String>(unit);
    map['checked'] = Variable<bool>(checked);
    if (!nullToAbsent || sourceDate != null) {
      map['source_date'] = Variable<String>(sourceDate);
    }
    return map;
  }

  ShoppingItemsCompanion toCompanion(bool nullToAbsent) {
    return ShoppingItemsCompanion(
      id: Value(id),
      schemaVersion: Value(schemaVersion),
      name: Value(name),
      amount: Value(amount),
      unit: Value(unit),
      checked: Value(checked),
      sourceDate: sourceDate == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceDate),
    );
  }

  factory ShoppingItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShoppingItemRow(
      id: serializer.fromJson<String>(json['id']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      name: serializer.fromJson<String>(json['name']),
      amount: serializer.fromJson<double>(json['amount']),
      unit: serializer.fromJson<String>(json['unit']),
      checked: serializer.fromJson<bool>(json['checked']),
      sourceDate: serializer.fromJson<String?>(json['sourceDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'name': serializer.toJson<String>(name),
      'amount': serializer.toJson<double>(amount),
      'unit': serializer.toJson<String>(unit),
      'checked': serializer.toJson<bool>(checked),
      'sourceDate': serializer.toJson<String?>(sourceDate),
    };
  }

  ShoppingItemRow copyWith({
    String? id,
    int? schemaVersion,
    String? name,
    double? amount,
    String? unit,
    bool? checked,
    Value<String?> sourceDate = const Value.absent(),
  }) => ShoppingItemRow(
    id: id ?? this.id,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    name: name ?? this.name,
    amount: amount ?? this.amount,
    unit: unit ?? this.unit,
    checked: checked ?? this.checked,
    sourceDate: sourceDate.present ? sourceDate.value : this.sourceDate,
  );
  ShoppingItemRow copyWithCompanion(ShoppingItemsCompanion data) {
    return ShoppingItemRow(
      id: data.id.present ? data.id.value : this.id,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      name: data.name.present ? data.name.value : this.name,
      amount: data.amount.present ? data.amount.value : this.amount,
      unit: data.unit.present ? data.unit.value : this.unit,
      checked: data.checked.present ? data.checked.value : this.checked,
      sourceDate: data.sourceDate.present
          ? data.sourceDate.value
          : this.sourceDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShoppingItemRow(')
          ..write('id: $id, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('checked: $checked, ')
          ..write('sourceDate: $sourceDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, schemaVersion, name, amount, unit, checked, sourceDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShoppingItemRow &&
          other.id == this.id &&
          other.schemaVersion == this.schemaVersion &&
          other.name == this.name &&
          other.amount == this.amount &&
          other.unit == this.unit &&
          other.checked == this.checked &&
          other.sourceDate == this.sourceDate);
}

class ShoppingItemsCompanion extends UpdateCompanion<ShoppingItemRow> {
  final Value<String> id;
  final Value<int> schemaVersion;
  final Value<String> name;
  final Value<double> amount;
  final Value<String> unit;
  final Value<bool> checked;
  final Value<String?> sourceDate;
  final Value<int> rowid;
  const ShoppingItemsCompanion({
    this.id = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.name = const Value.absent(),
    this.amount = const Value.absent(),
    this.unit = const Value.absent(),
    this.checked = const Value.absent(),
    this.sourceDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShoppingItemsCompanion.insert({
    required String id,
    this.schemaVersion = const Value.absent(),
    required String name,
    required double amount,
    required String unit,
    this.checked = const Value.absent(),
    this.sourceDate = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       amount = Value(amount),
       unit = Value(unit);
  static Insertable<ShoppingItemRow> custom({
    Expression<String>? id,
    Expression<int>? schemaVersion,
    Expression<String>? name,
    Expression<double>? amount,
    Expression<String>? unit,
    Expression<bool>? checked,
    Expression<String>? sourceDate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (name != null) 'name': name,
      if (amount != null) 'amount': amount,
      if (unit != null) 'unit': unit,
      if (checked != null) 'checked': checked,
      if (sourceDate != null) 'source_date': sourceDate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShoppingItemsCompanion copyWith({
    Value<String>? id,
    Value<int>? schemaVersion,
    Value<String>? name,
    Value<double>? amount,
    Value<String>? unit,
    Value<bool>? checked,
    Value<String?>? sourceDate,
    Value<int>? rowid,
  }) {
    return ShoppingItemsCompanion(
      id: id ?? this.id,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      unit: unit ?? this.unit,
      checked: checked ?? this.checked,
      sourceDate: sourceDate ?? this.sourceDate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (checked.present) {
      map['checked'] = Variable<bool>(checked.value);
    }
    if (sourceDate.present) {
      map['source_date'] = Variable<String>(sourceDate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShoppingItemsCompanion(')
          ..write('id: $id, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('checked: $checked, ')
          ..write('sourceDate: $sourceDate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShopClosedWeekdaysTable extends ShopClosedWeekdays
    with TableInfo<$ShopClosedWeekdaysTable, ShopClosedWeekdayRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShopClosedWeekdaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _weekdayMeta = const VerificationMeta(
    'weekday',
  );
  @override
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
    'weekday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [weekday];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shop_closed_weekdays';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShopClosedWeekdayRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('weekday')) {
      context.handle(
        _weekdayMeta,
        weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {weekday};
  @override
  ShopClosedWeekdayRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShopClosedWeekdayRow(
      weekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekday'],
      )!,
    );
  }

  @override
  $ShopClosedWeekdaysTable createAlias(String alias) {
    return $ShopClosedWeekdaysTable(attachedDatabase, alias);
  }
}

class ShopClosedWeekdayRow extends DataClass
    implements Insertable<ShopClosedWeekdayRow> {
  final int weekday;
  const ShopClosedWeekdayRow({required this.weekday});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['weekday'] = Variable<int>(weekday);
    return map;
  }

  ShopClosedWeekdaysCompanion toCompanion(bool nullToAbsent) {
    return ShopClosedWeekdaysCompanion(weekday: Value(weekday));
  }

  factory ShopClosedWeekdayRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShopClosedWeekdayRow(
      weekday: serializer.fromJson<int>(json['weekday']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'weekday': serializer.toJson<int>(weekday)};
  }

  ShopClosedWeekdayRow copyWith({int? weekday}) =>
      ShopClosedWeekdayRow(weekday: weekday ?? this.weekday);
  ShopClosedWeekdayRow copyWithCompanion(ShopClosedWeekdaysCompanion data) {
    return ShopClosedWeekdayRow(
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShopClosedWeekdayRow(')
          ..write('weekday: $weekday')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => weekday.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShopClosedWeekdayRow && other.weekday == this.weekday);
}

class ShopClosedWeekdaysCompanion
    extends UpdateCompanion<ShopClosedWeekdayRow> {
  final Value<int> weekday;
  const ShopClosedWeekdaysCompanion({this.weekday = const Value.absent()});
  ShopClosedWeekdaysCompanion.insert({this.weekday = const Value.absent()});
  static Insertable<ShopClosedWeekdayRow> custom({Expression<int>? weekday}) {
    return RawValuesInsertable({if (weekday != null) 'weekday': weekday});
  }

  ShopClosedWeekdaysCompanion copyWith({Value<int>? weekday}) {
    return ShopClosedWeekdaysCompanion(weekday: weekday ?? this.weekday);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShopClosedWeekdaysCompanion(')
          ..write('weekday: $weekday')
          ..write(')'))
        .toString();
  }
}

class $ShopClosedDatesTable extends ShopClosedDates
    with TableInfo<$ShopClosedDatesTable, ShopClosedDateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShopClosedDatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, date, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shop_closed_dates';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShopClosedDateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShopClosedDateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShopClosedDateRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
    );
  }

  @override
  $ShopClosedDatesTable createAlias(String alias) {
    return $ShopClosedDatesTable(attachedDatabase, alias);
  }
}

class ShopClosedDateRow extends DataClass
    implements Insertable<ShopClosedDateRow> {
  final String id;
  final String date;
  final String? name;
  const ShopClosedDateRow({required this.id, required this.date, this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date'] = Variable<String>(date);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    return map;
  }

  ShopClosedDatesCompanion toCompanion(bool nullToAbsent) {
    return ShopClosedDatesCompanion(
      id: Value(id),
      date: Value(date),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
    );
  }

  factory ShopClosedDateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShopClosedDateRow(
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<String>(json['date']),
      name: serializer.fromJson<String?>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<String>(date),
      'name': serializer.toJson<String?>(name),
    };
  }

  ShopClosedDateRow copyWith({
    String? id,
    String? date,
    Value<String?> name = const Value.absent(),
  }) => ShopClosedDateRow(
    id: id ?? this.id,
    date: date ?? this.date,
    name: name.present ? name.value : this.name,
  );
  ShopClosedDateRow copyWithCompanion(ShopClosedDatesCompanion data) {
    return ShopClosedDateRow(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShopClosedDateRow(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShopClosedDateRow &&
          other.id == this.id &&
          other.date == this.date &&
          other.name == this.name);
}

class ShopClosedDatesCompanion extends UpdateCompanion<ShopClosedDateRow> {
  final Value<String> id;
  final Value<String> date;
  final Value<String?> name;
  final Value<int> rowid;
  const ShopClosedDatesCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShopClosedDatesCompanion.insert({
    required String id,
    required String date,
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       date = Value(date);
  static Insertable<ShopClosedDateRow> custom({
    Expression<String>? id,
    Expression<String>? date,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShopClosedDatesCompanion copyWith({
    Value<String>? id,
    Value<String>? date,
    Value<String?>? name,
    Value<int>? rowid,
  }) {
    return ShopClosedDatesCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShopClosedDatesCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoryItemsTable extends InventoryItems
    with TableInfo<$InventoryItemsTable, InventoryItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(AppConstants.currentModelSchemaVersion),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    schemaVersion,
    name,
    amount,
    unit,
    note,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<InventoryItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $InventoryItemsTable createAlias(String alias) {
    return $InventoryItemsTable(attachedDatabase, alias);
  }
}

class InventoryItemRow extends DataClass
    implements Insertable<InventoryItemRow> {
  final String id;
  final int schemaVersion;
  final String name;
  final double amount;
  final String unit;
  final String note;
  final DateTime updatedAt;
  const InventoryItemRow({
    required this.id,
    required this.schemaVersion,
    required this.name,
    required this.amount,
    required this.unit,
    required this.note,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['name'] = Variable<String>(name);
    map['amount'] = Variable<double>(amount);
    map['unit'] = Variable<String>(unit);
    map['note'] = Variable<String>(note);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  InventoryItemsCompanion toCompanion(bool nullToAbsent) {
    return InventoryItemsCompanion(
      id: Value(id),
      schemaVersion: Value(schemaVersion),
      name: Value(name),
      amount: Value(amount),
      unit: Value(unit),
      note: Value(note),
      updatedAt: Value(updatedAt),
    );
  }

  factory InventoryItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryItemRow(
      id: serializer.fromJson<String>(json['id']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      name: serializer.fromJson<String>(json['name']),
      amount: serializer.fromJson<double>(json['amount']),
      unit: serializer.fromJson<String>(json['unit']),
      note: serializer.fromJson<String>(json['note']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'name': serializer.toJson<String>(name),
      'amount': serializer.toJson<double>(amount),
      'unit': serializer.toJson<String>(unit),
      'note': serializer.toJson<String>(note),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  InventoryItemRow copyWith({
    String? id,
    int? schemaVersion,
    String? name,
    double? amount,
    String? unit,
    String? note,
    DateTime? updatedAt,
  }) => InventoryItemRow(
    id: id ?? this.id,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    name: name ?? this.name,
    amount: amount ?? this.amount,
    unit: unit ?? this.unit,
    note: note ?? this.note,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  InventoryItemRow copyWithCompanion(InventoryItemsCompanion data) {
    return InventoryItemRow(
      id: data.id.present ? data.id.value : this.id,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      name: data.name.present ? data.name.value : this.name,
      amount: data.amount.present ? data.amount.value : this.amount,
      unit: data.unit.present ? data.unit.value : this.unit,
      note: data.note.present ? data.note.value : this.note,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryItemRow(')
          ..write('id: $id, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('note: $note, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, schemaVersion, name, amount, unit, note, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryItemRow &&
          other.id == this.id &&
          other.schemaVersion == this.schemaVersion &&
          other.name == this.name &&
          other.amount == this.amount &&
          other.unit == this.unit &&
          other.note == this.note &&
          other.updatedAt == this.updatedAt);
}

class InventoryItemsCompanion extends UpdateCompanion<InventoryItemRow> {
  final Value<String> id;
  final Value<int> schemaVersion;
  final Value<String> name;
  final Value<double> amount;
  final Value<String> unit;
  final Value<String> note;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const InventoryItemsCompanion({
    this.id = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.name = const Value.absent(),
    this.amount = const Value.absent(),
    this.unit = const Value.absent(),
    this.note = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoryItemsCompanion.insert({
    required String id,
    this.schemaVersion = const Value.absent(),
    required String name,
    required double amount,
    required String unit,
    this.note = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       amount = Value(amount),
       unit = Value(unit),
       updatedAt = Value(updatedAt);
  static Insertable<InventoryItemRow> custom({
    Expression<String>? id,
    Expression<int>? schemaVersion,
    Expression<String>? name,
    Expression<double>? amount,
    Expression<String>? unit,
    Expression<String>? note,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (name != null) 'name': name,
      if (amount != null) 'amount': amount,
      if (unit != null) 'unit': unit,
      if (note != null) 'note': note,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoryItemsCompanion copyWith({
    Value<String>? id,
    Value<int>? schemaVersion,
    Value<String>? name,
    Value<double>? amount,
    Value<String>? unit,
    Value<String>? note,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return InventoryItemsCompanion(
      id: id ?? this.id,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      unit: unit ?? this.unit,
      note: note ?? this.note,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryItemsCompanion(')
          ..write('id: $id, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('note: $note, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealEndTimesTable extends MealEndTimes
    with TableInfo<$MealEndTimesTable, MealEndTimeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealEndTimesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<String> slot = GeneratedColumn<String>(
    'slot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hourMeta = const VerificationMeta('hour');
  @override
  late final GeneratedColumn<int> hour = GeneratedColumn<int>(
    'hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minuteMeta = const VerificationMeta('minute');
  @override
  late final GeneratedColumn<int> minute = GeneratedColumn<int>(
    'minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [slot, hour, minute];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_end_times';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealEndTimeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('slot')) {
      context.handle(
        _slotMeta,
        slot.isAcceptableOrUnknown(data['slot']!, _slotMeta),
      );
    } else if (isInserting) {
      context.missing(_slotMeta);
    }
    if (data.containsKey('hour')) {
      context.handle(
        _hourMeta,
        hour.isAcceptableOrUnknown(data['hour']!, _hourMeta),
      );
    } else if (isInserting) {
      context.missing(_hourMeta);
    }
    if (data.containsKey('minute')) {
      context.handle(
        _minuteMeta,
        minute.isAcceptableOrUnknown(data['minute']!, _minuteMeta),
      );
    } else if (isInserting) {
      context.missing(_minuteMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slot};
  @override
  MealEndTimeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealEndTimeRow(
      slot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slot'],
      )!,
      hour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hour'],
      )!,
      minute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minute'],
      )!,
    );
  }

  @override
  $MealEndTimesTable createAlias(String alias) {
    return $MealEndTimesTable(attachedDatabase, alias);
  }
}

class MealEndTimeRow extends DataClass implements Insertable<MealEndTimeRow> {
  final String slot;
  final int hour;
  final int minute;
  const MealEndTimeRow({
    required this.slot,
    required this.hour,
    required this.minute,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['slot'] = Variable<String>(slot);
    map['hour'] = Variable<int>(hour);
    map['minute'] = Variable<int>(minute);
    return map;
  }

  MealEndTimesCompanion toCompanion(bool nullToAbsent) {
    return MealEndTimesCompanion(
      slot: Value(slot),
      hour: Value(hour),
      minute: Value(minute),
    );
  }

  factory MealEndTimeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealEndTimeRow(
      slot: serializer.fromJson<String>(json['slot']),
      hour: serializer.fromJson<int>(json['hour']),
      minute: serializer.fromJson<int>(json['minute']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'slot': serializer.toJson<String>(slot),
      'hour': serializer.toJson<int>(hour),
      'minute': serializer.toJson<int>(minute),
    };
  }

  MealEndTimeRow copyWith({String? slot, int? hour, int? minute}) =>
      MealEndTimeRow(
        slot: slot ?? this.slot,
        hour: hour ?? this.hour,
        minute: minute ?? this.minute,
      );
  MealEndTimeRow copyWithCompanion(MealEndTimesCompanion data) {
    return MealEndTimeRow(
      slot: data.slot.present ? data.slot.value : this.slot,
      hour: data.hour.present ? data.hour.value : this.hour,
      minute: data.minute.present ? data.minute.value : this.minute,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealEndTimeRow(')
          ..write('slot: $slot, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(slot, hour, minute);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealEndTimeRow &&
          other.slot == this.slot &&
          other.hour == this.hour &&
          other.minute == this.minute);
}

class MealEndTimesCompanion extends UpdateCompanion<MealEndTimeRow> {
  final Value<String> slot;
  final Value<int> hour;
  final Value<int> minute;
  final Value<int> rowid;
  const MealEndTimesCompanion({
    this.slot = const Value.absent(),
    this.hour = const Value.absent(),
    this.minute = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealEndTimesCompanion.insert({
    required String slot,
    required int hour,
    required int minute,
    this.rowid = const Value.absent(),
  }) : slot = Value(slot),
       hour = Value(hour),
       minute = Value(minute);
  static Insertable<MealEndTimeRow> custom({
    Expression<String>? slot,
    Expression<int>? hour,
    Expression<int>? minute,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (slot != null) 'slot': slot,
      if (hour != null) 'hour': hour,
      if (minute != null) 'minute': minute,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealEndTimesCompanion copyWith({
    Value<String>? slot,
    Value<int>? hour,
    Value<int>? minute,
    Value<int>? rowid,
  }) {
    return MealEndTimesCompanion(
      slot: slot ?? this.slot,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (slot.present) {
      map['slot'] = Variable<String>(slot.value);
    }
    if (hour.present) {
      map['hour'] = Variable<int>(hour.value);
    }
    if (minute.present) {
      map['minute'] = Variable<int>(minute.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealEndTimesCompanion(')
          ..write('slot: $slot, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSettingRow extends DataClass implements Insertable<AppSettingRow> {
  final String key;
  final String value;
  const AppSettingRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory AppSettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppSettingRow copyWith({String? key, String? value}) =>
      AppSettingRow(key: key ?? this.key, value: value ?? this.value);
  AppSettingRow copyWithCompanion(AppSettingsCompanion data) {
    return AppSettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<AppSettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppSettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GeneratorSettingsTablesTable extends GeneratorSettingsTables
    with TableInfo<$GeneratorSettingsTablesTable, GeneratorSettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GeneratorSettingsTablesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _repetitionWindowDaysMeta =
      const VerificationMeta('repetitionWindowDays');
  @override
  late final GeneratedColumn<int> repetitionWindowDays = GeneratedColumn<int>(
    'repetition_window_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, repetitionWindowDays];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'generator_settings_tables';
  @override
  VerificationContext validateIntegrity(
    Insertable<GeneratorSettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('repetition_window_days')) {
      context.handle(
        _repetitionWindowDaysMeta,
        repetitionWindowDays.isAcceptableOrUnknown(
          data['repetition_window_days']!,
          _repetitionWindowDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_repetitionWindowDaysMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GeneratorSettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GeneratorSettingRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      repetitionWindowDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repetition_window_days'],
      )!,
    );
  }

  @override
  $GeneratorSettingsTablesTable createAlias(String alias) {
    return $GeneratorSettingsTablesTable(attachedDatabase, alias);
  }
}

class GeneratorSettingRow extends DataClass
    implements Insertable<GeneratorSettingRow> {
  final int id;
  final int repetitionWindowDays;
  const GeneratorSettingRow({
    required this.id,
    required this.repetitionWindowDays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['repetition_window_days'] = Variable<int>(repetitionWindowDays);
    return map;
  }

  GeneratorSettingsTablesCompanion toCompanion(bool nullToAbsent) {
    return GeneratorSettingsTablesCompanion(
      id: Value(id),
      repetitionWindowDays: Value(repetitionWindowDays),
    );
  }

  factory GeneratorSettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GeneratorSettingRow(
      id: serializer.fromJson<int>(json['id']),
      repetitionWindowDays: serializer.fromJson<int>(
        json['repetitionWindowDays'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'repetitionWindowDays': serializer.toJson<int>(repetitionWindowDays),
    };
  }

  GeneratorSettingRow copyWith({int? id, int? repetitionWindowDays}) =>
      GeneratorSettingRow(
        id: id ?? this.id,
        repetitionWindowDays: repetitionWindowDays ?? this.repetitionWindowDays,
      );
  GeneratorSettingRow copyWithCompanion(GeneratorSettingsTablesCompanion data) {
    return GeneratorSettingRow(
      id: data.id.present ? data.id.value : this.id,
      repetitionWindowDays: data.repetitionWindowDays.present
          ? data.repetitionWindowDays.value
          : this.repetitionWindowDays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GeneratorSettingRow(')
          ..write('id: $id, ')
          ..write('repetitionWindowDays: $repetitionWindowDays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, repetitionWindowDays);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GeneratorSettingRow &&
          other.id == this.id &&
          other.repetitionWindowDays == this.repetitionWindowDays);
}

class GeneratorSettingsTablesCompanion
    extends UpdateCompanion<GeneratorSettingRow> {
  final Value<int> id;
  final Value<int> repetitionWindowDays;
  const GeneratorSettingsTablesCompanion({
    this.id = const Value.absent(),
    this.repetitionWindowDays = const Value.absent(),
  });
  GeneratorSettingsTablesCompanion.insert({
    this.id = const Value.absent(),
    required int repetitionWindowDays,
  }) : repetitionWindowDays = Value(repetitionWindowDays);
  static Insertable<GeneratorSettingRow> custom({
    Expression<int>? id,
    Expression<int>? repetitionWindowDays,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (repetitionWindowDays != null)
        'repetition_window_days': repetitionWindowDays,
    });
  }

  GeneratorSettingsTablesCompanion copyWith({
    Value<int>? id,
    Value<int>? repetitionWindowDays,
  }) {
    return GeneratorSettingsTablesCompanion(
      id: id ?? this.id,
      repetitionWindowDays: repetitionWindowDays ?? this.repetitionWindowDays,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (repetitionWindowDays.present) {
      map['repetition_window_days'] = Variable<int>(repetitionWindowDays.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GeneratorSettingsTablesCompanion(')
          ..write('id: $id, ')
          ..write('repetitionWindowDays: $repetitionWindowDays')
          ..write(')'))
        .toString();
  }
}

class $GeneratorDayProfilesTablesTable extends GeneratorDayProfilesTables
    with TableInfo<$GeneratorDayProfilesTablesTable, GeneratorDayProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GeneratorDayProfilesTablesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _weekdayMeta = const VerificationMeta(
    'weekday',
  );
  @override
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
    'weekday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lunchRolesJsonMeta = const VerificationMeta(
    'lunchRolesJson',
  );
  @override
  late final GeneratedColumn<String> lunchRolesJson = GeneratedColumn<String>(
    'lunch_roles_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('["main"]'),
  );
  static const VerificationMeta _dinnerRolesJsonMeta = const VerificationMeta(
    'dinnerRolesJson',
  );
  @override
  late final GeneratedColumn<String> dinnerRolesJson = GeneratedColumn<String>(
    'dinner_roles_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('["main"]'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    weekday,
    mode,
    lunchRolesJson,
    dinnerRolesJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'generator_day_profiles_tables';
  @override
  VerificationContext validateIntegrity(
    Insertable<GeneratorDayProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('weekday')) {
      context.handle(
        _weekdayMeta,
        weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta),
      );
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('lunch_roles_json')) {
      context.handle(
        _lunchRolesJsonMeta,
        lunchRolesJson.isAcceptableOrUnknown(
          data['lunch_roles_json']!,
          _lunchRolesJsonMeta,
        ),
      );
    }
    if (data.containsKey('dinner_roles_json')) {
      context.handle(
        _dinnerRolesJsonMeta,
        dinnerRolesJson.isAcceptableOrUnknown(
          data['dinner_roles_json']!,
          _dinnerRolesJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {weekday};
  @override
  GeneratorDayProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GeneratorDayProfileRow(
      weekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekday'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      lunchRolesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lunch_roles_json'],
      )!,
      dinnerRolesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dinner_roles_json'],
      )!,
    );
  }

  @override
  $GeneratorDayProfilesTablesTable createAlias(String alias) {
    return $GeneratorDayProfilesTablesTable(attachedDatabase, alias);
  }
}

class GeneratorDayProfileRow extends DataClass
    implements Insertable<GeneratorDayProfileRow> {
  final int weekday;
  final String mode;
  final String lunchRolesJson;
  final String dinnerRolesJson;
  const GeneratorDayProfileRow({
    required this.weekday,
    required this.mode,
    required this.lunchRolesJson,
    required this.dinnerRolesJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['weekday'] = Variable<int>(weekday);
    map['mode'] = Variable<String>(mode);
    map['lunch_roles_json'] = Variable<String>(lunchRolesJson);
    map['dinner_roles_json'] = Variable<String>(dinnerRolesJson);
    return map;
  }

  GeneratorDayProfilesTablesCompanion toCompanion(bool nullToAbsent) {
    return GeneratorDayProfilesTablesCompanion(
      weekday: Value(weekday),
      mode: Value(mode),
      lunchRolesJson: Value(lunchRolesJson),
      dinnerRolesJson: Value(dinnerRolesJson),
    );
  }

  factory GeneratorDayProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GeneratorDayProfileRow(
      weekday: serializer.fromJson<int>(json['weekday']),
      mode: serializer.fromJson<String>(json['mode']),
      lunchRolesJson: serializer.fromJson<String>(json['lunchRolesJson']),
      dinnerRolesJson: serializer.fromJson<String>(json['dinnerRolesJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'weekday': serializer.toJson<int>(weekday),
      'mode': serializer.toJson<String>(mode),
      'lunchRolesJson': serializer.toJson<String>(lunchRolesJson),
      'dinnerRolesJson': serializer.toJson<String>(dinnerRolesJson),
    };
  }

  GeneratorDayProfileRow copyWith({
    int? weekday,
    String? mode,
    String? lunchRolesJson,
    String? dinnerRolesJson,
  }) => GeneratorDayProfileRow(
    weekday: weekday ?? this.weekday,
    mode: mode ?? this.mode,
    lunchRolesJson: lunchRolesJson ?? this.lunchRolesJson,
    dinnerRolesJson: dinnerRolesJson ?? this.dinnerRolesJson,
  );
  GeneratorDayProfileRow copyWithCompanion(
    GeneratorDayProfilesTablesCompanion data,
  ) {
    return GeneratorDayProfileRow(
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
      mode: data.mode.present ? data.mode.value : this.mode,
      lunchRolesJson: data.lunchRolesJson.present
          ? data.lunchRolesJson.value
          : this.lunchRolesJson,
      dinnerRolesJson: data.dinnerRolesJson.present
          ? data.dinnerRolesJson.value
          : this.dinnerRolesJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GeneratorDayProfileRow(')
          ..write('weekday: $weekday, ')
          ..write('mode: $mode, ')
          ..write('lunchRolesJson: $lunchRolesJson, ')
          ..write('dinnerRolesJson: $dinnerRolesJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(weekday, mode, lunchRolesJson, dinnerRolesJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GeneratorDayProfileRow &&
          other.weekday == this.weekday &&
          other.mode == this.mode &&
          other.lunchRolesJson == this.lunchRolesJson &&
          other.dinnerRolesJson == this.dinnerRolesJson);
}

class GeneratorDayProfilesTablesCompanion
    extends UpdateCompanion<GeneratorDayProfileRow> {
  final Value<int> weekday;
  final Value<String> mode;
  final Value<String> lunchRolesJson;
  final Value<String> dinnerRolesJson;
  const GeneratorDayProfilesTablesCompanion({
    this.weekday = const Value.absent(),
    this.mode = const Value.absent(),
    this.lunchRolesJson = const Value.absent(),
    this.dinnerRolesJson = const Value.absent(),
  });
  GeneratorDayProfilesTablesCompanion.insert({
    this.weekday = const Value.absent(),
    required String mode,
    this.lunchRolesJson = const Value.absent(),
    this.dinnerRolesJson = const Value.absent(),
  }) : mode = Value(mode);
  static Insertable<GeneratorDayProfileRow> custom({
    Expression<int>? weekday,
    Expression<String>? mode,
    Expression<String>? lunchRolesJson,
    Expression<String>? dinnerRolesJson,
  }) {
    return RawValuesInsertable({
      if (weekday != null) 'weekday': weekday,
      if (mode != null) 'mode': mode,
      if (lunchRolesJson != null) 'lunch_roles_json': lunchRolesJson,
      if (dinnerRolesJson != null) 'dinner_roles_json': dinnerRolesJson,
    });
  }

  GeneratorDayProfilesTablesCompanion copyWith({
    Value<int>? weekday,
    Value<String>? mode,
    Value<String>? lunchRolesJson,
    Value<String>? dinnerRolesJson,
  }) {
    return GeneratorDayProfilesTablesCompanion(
      weekday: weekday ?? this.weekday,
      mode: mode ?? this.mode,
      lunchRolesJson: lunchRolesJson ?? this.lunchRolesJson,
      dinnerRolesJson: dinnerRolesJson ?? this.dinnerRolesJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (lunchRolesJson.present) {
      map['lunch_roles_json'] = Variable<String>(lunchRolesJson.value);
    }
    if (dinnerRolesJson.present) {
      map['dinner_roles_json'] = Variable<String>(dinnerRolesJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GeneratorDayProfilesTablesCompanion(')
          ..write('weekday: $weekday, ')
          ..write('mode: $mode, ')
          ..write('lunchRolesJson: $lunchRolesJson, ')
          ..write('dinnerRolesJson: $dinnerRolesJson')
          ..write(')'))
        .toString();
  }
}

class $GeneratorTemplatesTablesTable extends GeneratorTemplatesTables
    with TableInfo<$GeneratorTemplatesTablesTable, GeneratorTemplateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GeneratorTemplatesTablesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _weekdayMeta = const VerificationMeta(
    'weekday',
  );
  @override
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
    'weekday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<String> slot = GeneratedColumn<String>(
    'slot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, weekday, slot, recipeId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'generator_templates_tables';
  @override
  VerificationContext validateIntegrity(
    Insertable<GeneratorTemplateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('weekday')) {
      context.handle(
        _weekdayMeta,
        weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta),
      );
    } else if (isInserting) {
      context.missing(_weekdayMeta);
    }
    if (data.containsKey('slot')) {
      context.handle(
        _slotMeta,
        slot.isAcceptableOrUnknown(data['slot']!, _slotMeta),
      );
    } else if (isInserting) {
      context.missing(_slotMeta);
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GeneratorTemplateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GeneratorTemplateRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      weekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekday'],
      )!,
      slot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slot'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      )!,
    );
  }

  @override
  $GeneratorTemplatesTablesTable createAlias(String alias) {
    return $GeneratorTemplatesTablesTable(attachedDatabase, alias);
  }
}

class GeneratorTemplateRow extends DataClass
    implements Insertable<GeneratorTemplateRow> {
  final int id;
  final int weekday;
  final String slot;
  final String recipeId;
  const GeneratorTemplateRow({
    required this.id,
    required this.weekday,
    required this.slot,
    required this.recipeId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['weekday'] = Variable<int>(weekday);
    map['slot'] = Variable<String>(slot);
    map['recipe_id'] = Variable<String>(recipeId);
    return map;
  }

  GeneratorTemplatesTablesCompanion toCompanion(bool nullToAbsent) {
    return GeneratorTemplatesTablesCompanion(
      id: Value(id),
      weekday: Value(weekday),
      slot: Value(slot),
      recipeId: Value(recipeId),
    );
  }

  factory GeneratorTemplateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GeneratorTemplateRow(
      id: serializer.fromJson<int>(json['id']),
      weekday: serializer.fromJson<int>(json['weekday']),
      slot: serializer.fromJson<String>(json['slot']),
      recipeId: serializer.fromJson<String>(json['recipeId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'weekday': serializer.toJson<int>(weekday),
      'slot': serializer.toJson<String>(slot),
      'recipeId': serializer.toJson<String>(recipeId),
    };
  }

  GeneratorTemplateRow copyWith({
    int? id,
    int? weekday,
    String? slot,
    String? recipeId,
  }) => GeneratorTemplateRow(
    id: id ?? this.id,
    weekday: weekday ?? this.weekday,
    slot: slot ?? this.slot,
    recipeId: recipeId ?? this.recipeId,
  );
  GeneratorTemplateRow copyWithCompanion(
    GeneratorTemplatesTablesCompanion data,
  ) {
    return GeneratorTemplateRow(
      id: data.id.present ? data.id.value : this.id,
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
      slot: data.slot.present ? data.slot.value : this.slot,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GeneratorTemplateRow(')
          ..write('id: $id, ')
          ..write('weekday: $weekday, ')
          ..write('slot: $slot, ')
          ..write('recipeId: $recipeId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, weekday, slot, recipeId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GeneratorTemplateRow &&
          other.id == this.id &&
          other.weekday == this.weekday &&
          other.slot == this.slot &&
          other.recipeId == this.recipeId);
}

class GeneratorTemplatesTablesCompanion
    extends UpdateCompanion<GeneratorTemplateRow> {
  final Value<int> id;
  final Value<int> weekday;
  final Value<String> slot;
  final Value<String> recipeId;
  const GeneratorTemplatesTablesCompanion({
    this.id = const Value.absent(),
    this.weekday = const Value.absent(),
    this.slot = const Value.absent(),
    this.recipeId = const Value.absent(),
  });
  GeneratorTemplatesTablesCompanion.insert({
    this.id = const Value.absent(),
    required int weekday,
    required String slot,
    required String recipeId,
  }) : weekday = Value(weekday),
       slot = Value(slot),
       recipeId = Value(recipeId);
  static Insertable<GeneratorTemplateRow> custom({
    Expression<int>? id,
    Expression<int>? weekday,
    Expression<String>? slot,
    Expression<String>? recipeId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (weekday != null) 'weekday': weekday,
      if (slot != null) 'slot': slot,
      if (recipeId != null) 'recipe_id': recipeId,
    });
  }

  GeneratorTemplatesTablesCompanion copyWith({
    Value<int>? id,
    Value<int>? weekday,
    Value<String>? slot,
    Value<String>? recipeId,
  }) {
    return GeneratorTemplatesTablesCompanion(
      id: id ?? this.id,
      weekday: weekday ?? this.weekday,
      slot: slot ?? this.slot,
      recipeId: recipeId ?? this.recipeId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    if (slot.present) {
      map['slot'] = Variable<String>(slot.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GeneratorTemplatesTablesCompanion(')
          ..write('id: $id, ')
          ..write('weekday: $weekday, ')
          ..write('slot: $slot, ')
          ..write('recipeId: $recipeId')
          ..write(')'))
        .toString();
  }
}

class $StaplesTable extends Staples with TableInfo<$StaplesTable, StapleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StaplesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedNameMeta = const VerificationMeta(
    'normalizedName',
  );
  @override
  late final GeneratedColumn<String> normalizedName = GeneratedColumn<String>(
    'normalized_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('inStock'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    normalizedName,
    displayName,
    status,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'staples';
  @override
  VerificationContext validateIntegrity(
    Insertable<StapleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('normalized_name')) {
      context.handle(
        _normalizedNameMeta,
        normalizedName.isAcceptableOrUnknown(
          data['normalized_name']!,
          _normalizedNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedNameMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StapleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StapleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      normalizedName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_name'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $StaplesTable createAlias(String alias) {
    return $StaplesTable(attachedDatabase, alias);
  }
}

class StapleRow extends DataClass implements Insertable<StapleRow> {
  final String id;
  final String normalizedName;
  final String displayName;
  final String status;
  final DateTime updatedAt;
  const StapleRow({
    required this.id,
    required this.normalizedName,
    required this.displayName,
    required this.status,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['normalized_name'] = Variable<String>(normalizedName);
    map['display_name'] = Variable<String>(displayName);
    map['status'] = Variable<String>(status);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  StaplesCompanion toCompanion(bool nullToAbsent) {
    return StaplesCompanion(
      id: Value(id),
      normalizedName: Value(normalizedName),
      displayName: Value(displayName),
      status: Value(status),
      updatedAt: Value(updatedAt),
    );
  }

  factory StapleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StapleRow(
      id: serializer.fromJson<String>(json['id']),
      normalizedName: serializer.fromJson<String>(json['normalizedName']),
      displayName: serializer.fromJson<String>(json['displayName']),
      status: serializer.fromJson<String>(json['status']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'normalizedName': serializer.toJson<String>(normalizedName),
      'displayName': serializer.toJson<String>(displayName),
      'status': serializer.toJson<String>(status),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  StapleRow copyWith({
    String? id,
    String? normalizedName,
    String? displayName,
    String? status,
    DateTime? updatedAt,
  }) => StapleRow(
    id: id ?? this.id,
    normalizedName: normalizedName ?? this.normalizedName,
    displayName: displayName ?? this.displayName,
    status: status ?? this.status,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  StapleRow copyWithCompanion(StaplesCompanion data) {
    return StapleRow(
      id: data.id.present ? data.id.value : this.id,
      normalizedName: data.normalizedName.present
          ? data.normalizedName.value
          : this.normalizedName,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      status: data.status.present ? data.status.value : this.status,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StapleRow(')
          ..write('id: $id, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('displayName: $displayName, ')
          ..write('status: $status, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, normalizedName, displayName, status, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StapleRow &&
          other.id == this.id &&
          other.normalizedName == this.normalizedName &&
          other.displayName == this.displayName &&
          other.status == this.status &&
          other.updatedAt == this.updatedAt);
}

class StaplesCompanion extends UpdateCompanion<StapleRow> {
  final Value<String> id;
  final Value<String> normalizedName;
  final Value<String> displayName;
  final Value<String> status;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const StaplesCompanion({
    this.id = const Value.absent(),
    this.normalizedName = const Value.absent(),
    this.displayName = const Value.absent(),
    this.status = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StaplesCompanion.insert({
    required String id,
    required String normalizedName,
    required String displayName,
    this.status = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       normalizedName = Value(normalizedName),
       displayName = Value(displayName),
       updatedAt = Value(updatedAt);
  static Insertable<StapleRow> custom({
    Expression<String>? id,
    Expression<String>? normalizedName,
    Expression<String>? displayName,
    Expression<String>? status,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (normalizedName != null) 'normalized_name': normalizedName,
      if (displayName != null) 'display_name': displayName,
      if (status != null) 'status': status,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StaplesCompanion copyWith({
    Value<String>? id,
    Value<String>? normalizedName,
    Value<String>? displayName,
    Value<String>? status,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return StaplesCompanion(
      id: id ?? this.id,
      normalizedName: normalizedName ?? this.normalizedName,
      displayName: displayName ?? this.displayName,
      status: status ?? this.status,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (normalizedName.present) {
      map['normalized_name'] = Variable<String>(normalizedName.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StaplesCompanion(')
          ..write('id: $id, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('displayName: $displayName, ')
          ..write('status: $status, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ManualShoppingItemsTable extends ManualShoppingItems
    with TableInfo<$ManualShoppingItemsTable, ManualShoppingItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ManualShoppingItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _checkedMeta = const VerificationMeta(
    'checked',
  );
  @override
  late final GeneratedColumn<bool> checked = GeneratedColumn<bool>(
    'checked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("checked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    amount,
    unit,
    note,
    createdAt,
    checked,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'manual_shopping_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ManualShoppingItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('checked')) {
      context.handle(
        _checkedMeta,
        checked.isAcceptableOrUnknown(data['checked']!, _checkedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ManualShoppingItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ManualShoppingItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      ),
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      checked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}checked'],
      )!,
    );
  }

  @override
  $ManualShoppingItemsTable createAlias(String alias) {
    return $ManualShoppingItemsTable(attachedDatabase, alias);
  }
}

class ManualShoppingItemRow extends DataClass
    implements Insertable<ManualShoppingItemRow> {
  final String id;
  final String name;
  final double? amount;
  final String? unit;
  final String note;
  final DateTime createdAt;
  final bool checked;
  const ManualShoppingItemRow({
    required this.id,
    required this.name,
    this.amount,
    this.unit,
    required this.note,
    required this.createdAt,
    required this.checked,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    if (!nullToAbsent || unit != null) {
      map['unit'] = Variable<String>(unit);
    }
    map['note'] = Variable<String>(note);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['checked'] = Variable<bool>(checked);
    return map;
  }

  ManualShoppingItemsCompanion toCompanion(bool nullToAbsent) {
    return ManualShoppingItemsCompanion(
      id: Value(id),
      name: Value(name),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      unit: unit == null && nullToAbsent ? const Value.absent() : Value(unit),
      note: Value(note),
      createdAt: Value(createdAt),
      checked: Value(checked),
    );
  }

  factory ManualShoppingItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ManualShoppingItemRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      amount: serializer.fromJson<double?>(json['amount']),
      unit: serializer.fromJson<String?>(json['unit']),
      note: serializer.fromJson<String>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      checked: serializer.fromJson<bool>(json['checked']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'amount': serializer.toJson<double?>(amount),
      'unit': serializer.toJson<String?>(unit),
      'note': serializer.toJson<String>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'checked': serializer.toJson<bool>(checked),
    };
  }

  ManualShoppingItemRow copyWith({
    String? id,
    String? name,
    Value<double?> amount = const Value.absent(),
    Value<String?> unit = const Value.absent(),
    String? note,
    DateTime? createdAt,
    bool? checked,
  }) => ManualShoppingItemRow(
    id: id ?? this.id,
    name: name ?? this.name,
    amount: amount.present ? amount.value : this.amount,
    unit: unit.present ? unit.value : this.unit,
    note: note ?? this.note,
    createdAt: createdAt ?? this.createdAt,
    checked: checked ?? this.checked,
  );
  ManualShoppingItemRow copyWithCompanion(ManualShoppingItemsCompanion data) {
    return ManualShoppingItemRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      amount: data.amount.present ? data.amount.value : this.amount,
      unit: data.unit.present ? data.unit.value : this.unit,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      checked: data.checked.present ? data.checked.value : this.checked,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ManualShoppingItemRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('checked: $checked')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, amount, unit, note, createdAt, checked);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ManualShoppingItemRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.amount == this.amount &&
          other.unit == this.unit &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.checked == this.checked);
}

class ManualShoppingItemsCompanion
    extends UpdateCompanion<ManualShoppingItemRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<double?> amount;
  final Value<String?> unit;
  final Value<String> note;
  final Value<DateTime> createdAt;
  final Value<bool> checked;
  final Value<int> rowid;
  const ManualShoppingItemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.amount = const Value.absent(),
    this.unit = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.checked = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ManualShoppingItemsCompanion.insert({
    required String id,
    required String name,
    this.amount = const Value.absent(),
    this.unit = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    this.checked = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<ManualShoppingItemRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<double>? amount,
    Expression<String>? unit,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<bool>? checked,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (amount != null) 'amount': amount,
      if (unit != null) 'unit': unit,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (checked != null) 'checked': checked,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ManualShoppingItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<double?>? amount,
    Value<String?>? unit,
    Value<String>? note,
    Value<DateTime>? createdAt,
    Value<bool>? checked,
    Value<int>? rowid,
  }) {
    return ManualShoppingItemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      unit: unit ?? this.unit,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      checked: checked ?? this.checked,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (checked.present) {
      map['checked'] = Variable<bool>(checked.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ManualShoppingItemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('checked: $checked, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PerishableProfilesTable extends PerishableProfiles
    with TableInfo<$PerishableProfilesTable, PerishableProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PerishableProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _normalizedNameMeta = const VerificationMeta(
    'normalizedName',
  );
  @override
  late final GeneratedColumn<String> normalizedName = GeneratedColumn<String>(
    'normalized_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _defaultUsableDaysMeta = const VerificationMeta(
    'defaultUsableDays',
  );
  @override
  late final GeneratedColumn<int> defaultUsableDays = GeneratedColumn<int>(
    'default_usable_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _defaultFreshDaysMeta = const VerificationMeta(
    'defaultFreshDays',
  );
  @override
  late final GeneratedColumn<int> defaultFreshDays = GeneratedColumn<int>(
    'default_fresh_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    normalizedName,
    displayName,
    defaultUsableDays,
    defaultFreshDays,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'perishable_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<PerishableProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('normalized_name')) {
      context.handle(
        _normalizedNameMeta,
        normalizedName.isAcceptableOrUnknown(
          data['normalized_name']!,
          _normalizedNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedNameMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('default_usable_days')) {
      context.handle(
        _defaultUsableDaysMeta,
        defaultUsableDays.isAcceptableOrUnknown(
          data['default_usable_days']!,
          _defaultUsableDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_defaultUsableDaysMeta);
    }
    if (data.containsKey('default_fresh_days')) {
      context.handle(
        _defaultFreshDaysMeta,
        defaultFreshDays.isAcceptableOrUnknown(
          data['default_fresh_days']!,
          _defaultFreshDaysMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {normalizedName};
  @override
  PerishableProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PerishableProfileRow(
      normalizedName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_name'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      defaultUsableDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_usable_days'],
      )!,
      defaultFreshDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_fresh_days'],
      ),
    );
  }

  @override
  $PerishableProfilesTable createAlias(String alias) {
    return $PerishableProfilesTable(attachedDatabase, alias);
  }
}

class PerishableProfileRow extends DataClass
    implements Insertable<PerishableProfileRow> {
  final String normalizedName;
  final String displayName;
  final int defaultUsableDays;
  final int? defaultFreshDays;
  const PerishableProfileRow({
    required this.normalizedName,
    required this.displayName,
    required this.defaultUsableDays,
    this.defaultFreshDays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['normalized_name'] = Variable<String>(normalizedName);
    map['display_name'] = Variable<String>(displayName);
    map['default_usable_days'] = Variable<int>(defaultUsableDays);
    if (!nullToAbsent || defaultFreshDays != null) {
      map['default_fresh_days'] = Variable<int>(defaultFreshDays);
    }
    return map;
  }

  PerishableProfilesCompanion toCompanion(bool nullToAbsent) {
    return PerishableProfilesCompanion(
      normalizedName: Value(normalizedName),
      displayName: Value(displayName),
      defaultUsableDays: Value(defaultUsableDays),
      defaultFreshDays: defaultFreshDays == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultFreshDays),
    );
  }

  factory PerishableProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PerishableProfileRow(
      normalizedName: serializer.fromJson<String>(json['normalizedName']),
      displayName: serializer.fromJson<String>(json['displayName']),
      defaultUsableDays: serializer.fromJson<int>(json['defaultUsableDays']),
      defaultFreshDays: serializer.fromJson<int?>(json['defaultFreshDays']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'normalizedName': serializer.toJson<String>(normalizedName),
      'displayName': serializer.toJson<String>(displayName),
      'defaultUsableDays': serializer.toJson<int>(defaultUsableDays),
      'defaultFreshDays': serializer.toJson<int?>(defaultFreshDays),
    };
  }

  PerishableProfileRow copyWith({
    String? normalizedName,
    String? displayName,
    int? defaultUsableDays,
    Value<int?> defaultFreshDays = const Value.absent(),
  }) => PerishableProfileRow(
    normalizedName: normalizedName ?? this.normalizedName,
    displayName: displayName ?? this.displayName,
    defaultUsableDays: defaultUsableDays ?? this.defaultUsableDays,
    defaultFreshDays: defaultFreshDays.present
        ? defaultFreshDays.value
        : this.defaultFreshDays,
  );
  PerishableProfileRow copyWithCompanion(PerishableProfilesCompanion data) {
    return PerishableProfileRow(
      normalizedName: data.normalizedName.present
          ? data.normalizedName.value
          : this.normalizedName,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      defaultUsableDays: data.defaultUsableDays.present
          ? data.defaultUsableDays.value
          : this.defaultUsableDays,
      defaultFreshDays: data.defaultFreshDays.present
          ? data.defaultFreshDays.value
          : this.defaultFreshDays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PerishableProfileRow(')
          ..write('normalizedName: $normalizedName, ')
          ..write('displayName: $displayName, ')
          ..write('defaultUsableDays: $defaultUsableDays, ')
          ..write('defaultFreshDays: $defaultFreshDays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    normalizedName,
    displayName,
    defaultUsableDays,
    defaultFreshDays,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PerishableProfileRow &&
          other.normalizedName == this.normalizedName &&
          other.displayName == this.displayName &&
          other.defaultUsableDays == this.defaultUsableDays &&
          other.defaultFreshDays == this.defaultFreshDays);
}

class PerishableProfilesCompanion
    extends UpdateCompanion<PerishableProfileRow> {
  final Value<String> normalizedName;
  final Value<String> displayName;
  final Value<int> defaultUsableDays;
  final Value<int?> defaultFreshDays;
  final Value<int> rowid;
  const PerishableProfilesCompanion({
    this.normalizedName = const Value.absent(),
    this.displayName = const Value.absent(),
    this.defaultUsableDays = const Value.absent(),
    this.defaultFreshDays = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PerishableProfilesCompanion.insert({
    required String normalizedName,
    required String displayName,
    required int defaultUsableDays,
    this.defaultFreshDays = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : normalizedName = Value(normalizedName),
       displayName = Value(displayName),
       defaultUsableDays = Value(defaultUsableDays);
  static Insertable<PerishableProfileRow> custom({
    Expression<String>? normalizedName,
    Expression<String>? displayName,
    Expression<int>? defaultUsableDays,
    Expression<int>? defaultFreshDays,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (normalizedName != null) 'normalized_name': normalizedName,
      if (displayName != null) 'display_name': displayName,
      if (defaultUsableDays != null) 'default_usable_days': defaultUsableDays,
      if (defaultFreshDays != null) 'default_fresh_days': defaultFreshDays,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PerishableProfilesCompanion copyWith({
    Value<String>? normalizedName,
    Value<String>? displayName,
    Value<int>? defaultUsableDays,
    Value<int?>? defaultFreshDays,
    Value<int>? rowid,
  }) {
    return PerishableProfilesCompanion(
      normalizedName: normalizedName ?? this.normalizedName,
      displayName: displayName ?? this.displayName,
      defaultUsableDays: defaultUsableDays ?? this.defaultUsableDays,
      defaultFreshDays: defaultFreshDays ?? this.defaultFreshDays,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (normalizedName.present) {
      map['normalized_name'] = Variable<String>(normalizedName.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (defaultUsableDays.present) {
      map['default_usable_days'] = Variable<int>(defaultUsableDays.value);
    }
    if (defaultFreshDays.present) {
      map['default_fresh_days'] = Variable<int>(defaultFreshDays.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PerishableProfilesCompanion(')
          ..write('normalizedName: $normalizedName, ')
          ..write('displayName: $displayName, ')
          ..write('defaultUsableDays: $defaultUsableDays, ')
          ..write('defaultFreshDays: $defaultFreshDays, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoryLotsTable extends InventoryLots
    with TableInfo<$InventoryLotsTable, InventoryLotRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryLotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedNameMeta = const VerificationMeta(
    'normalizedName',
  );
  @override
  late final GeneratedColumn<String> normalizedName = GeneratedColumn<String>(
    'normalized_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _boughtOnMeta = const VerificationMeta(
    'boughtOn',
  );
  @override
  late final GeneratedColumn<DateTime> boughtOn = GeneratedColumn<DateTime>(
    'bought_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _freshUntilMeta = const VerificationMeta(
    'freshUntil',
  );
  @override
  late final GeneratedColumn<DateTime> freshUntil = GeneratedColumn<DateTime>(
    'fresh_until',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _usableUntilMeta = const VerificationMeta(
    'usableUntil',
  );
  @override
  late final GeneratedColumn<DateTime> usableUntil = GeneratedColumn<DateTime>(
    'usable_until',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    normalizedName,
    displayName,
    amount,
    unit,
    boughtOn,
    freshUntil,
    usableUntil,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_lots';
  @override
  VerificationContext validateIntegrity(
    Insertable<InventoryLotRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('normalized_name')) {
      context.handle(
        _normalizedNameMeta,
        normalizedName.isAcceptableOrUnknown(
          data['normalized_name']!,
          _normalizedNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedNameMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('bought_on')) {
      context.handle(
        _boughtOnMeta,
        boughtOn.isAcceptableOrUnknown(data['bought_on']!, _boughtOnMeta),
      );
    } else if (isInserting) {
      context.missing(_boughtOnMeta);
    }
    if (data.containsKey('fresh_until')) {
      context.handle(
        _freshUntilMeta,
        freshUntil.isAcceptableOrUnknown(data['fresh_until']!, _freshUntilMeta),
      );
    }
    if (data.containsKey('usable_until')) {
      context.handle(
        _usableUntilMeta,
        usableUntil.isAcceptableOrUnknown(
          data['usable_until']!,
          _usableUntilMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_usableUntilMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryLotRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryLotRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      normalizedName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_name'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      boughtOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}bought_on'],
      )!,
      freshUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fresh_until'],
      ),
      usableUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}usable_until'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
    );
  }

  @override
  $InventoryLotsTable createAlias(String alias) {
    return $InventoryLotsTable(attachedDatabase, alias);
  }
}

class InventoryLotRow extends DataClass implements Insertable<InventoryLotRow> {
  final String id;
  final String normalizedName;
  final String displayName;
  final double amount;
  final String unit;
  final DateTime boughtOn;
  final DateTime? freshUntil;
  final DateTime usableUntil;
  final String note;
  const InventoryLotRow({
    required this.id,
    required this.normalizedName,
    required this.displayName,
    required this.amount,
    required this.unit,
    required this.boughtOn,
    this.freshUntil,
    required this.usableUntil,
    required this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['normalized_name'] = Variable<String>(normalizedName);
    map['display_name'] = Variable<String>(displayName);
    map['amount'] = Variable<double>(amount);
    map['unit'] = Variable<String>(unit);
    map['bought_on'] = Variable<DateTime>(boughtOn);
    if (!nullToAbsent || freshUntil != null) {
      map['fresh_until'] = Variable<DateTime>(freshUntil);
    }
    map['usable_until'] = Variable<DateTime>(usableUntil);
    map['note'] = Variable<String>(note);
    return map;
  }

  InventoryLotsCompanion toCompanion(bool nullToAbsent) {
    return InventoryLotsCompanion(
      id: Value(id),
      normalizedName: Value(normalizedName),
      displayName: Value(displayName),
      amount: Value(amount),
      unit: Value(unit),
      boughtOn: Value(boughtOn),
      freshUntil: freshUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(freshUntil),
      usableUntil: Value(usableUntil),
      note: Value(note),
    );
  }

  factory InventoryLotRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryLotRow(
      id: serializer.fromJson<String>(json['id']),
      normalizedName: serializer.fromJson<String>(json['normalizedName']),
      displayName: serializer.fromJson<String>(json['displayName']),
      amount: serializer.fromJson<double>(json['amount']),
      unit: serializer.fromJson<String>(json['unit']),
      boughtOn: serializer.fromJson<DateTime>(json['boughtOn']),
      freshUntil: serializer.fromJson<DateTime?>(json['freshUntil']),
      usableUntil: serializer.fromJson<DateTime>(json['usableUntil']),
      note: serializer.fromJson<String>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'normalizedName': serializer.toJson<String>(normalizedName),
      'displayName': serializer.toJson<String>(displayName),
      'amount': serializer.toJson<double>(amount),
      'unit': serializer.toJson<String>(unit),
      'boughtOn': serializer.toJson<DateTime>(boughtOn),
      'freshUntil': serializer.toJson<DateTime?>(freshUntil),
      'usableUntil': serializer.toJson<DateTime>(usableUntil),
      'note': serializer.toJson<String>(note),
    };
  }

  InventoryLotRow copyWith({
    String? id,
    String? normalizedName,
    String? displayName,
    double? amount,
    String? unit,
    DateTime? boughtOn,
    Value<DateTime?> freshUntil = const Value.absent(),
    DateTime? usableUntil,
    String? note,
  }) => InventoryLotRow(
    id: id ?? this.id,
    normalizedName: normalizedName ?? this.normalizedName,
    displayName: displayName ?? this.displayName,
    amount: amount ?? this.amount,
    unit: unit ?? this.unit,
    boughtOn: boughtOn ?? this.boughtOn,
    freshUntil: freshUntil.present ? freshUntil.value : this.freshUntil,
    usableUntil: usableUntil ?? this.usableUntil,
    note: note ?? this.note,
  );
  InventoryLotRow copyWithCompanion(InventoryLotsCompanion data) {
    return InventoryLotRow(
      id: data.id.present ? data.id.value : this.id,
      normalizedName: data.normalizedName.present
          ? data.normalizedName.value
          : this.normalizedName,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      amount: data.amount.present ? data.amount.value : this.amount,
      unit: data.unit.present ? data.unit.value : this.unit,
      boughtOn: data.boughtOn.present ? data.boughtOn.value : this.boughtOn,
      freshUntil: data.freshUntil.present
          ? data.freshUntil.value
          : this.freshUntil,
      usableUntil: data.usableUntil.present
          ? data.usableUntil.value
          : this.usableUntil,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryLotRow(')
          ..write('id: $id, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('displayName: $displayName, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('boughtOn: $boughtOn, ')
          ..write('freshUntil: $freshUntil, ')
          ..write('usableUntil: $usableUntil, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    normalizedName,
    displayName,
    amount,
    unit,
    boughtOn,
    freshUntil,
    usableUntil,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryLotRow &&
          other.id == this.id &&
          other.normalizedName == this.normalizedName &&
          other.displayName == this.displayName &&
          other.amount == this.amount &&
          other.unit == this.unit &&
          other.boughtOn == this.boughtOn &&
          other.freshUntil == this.freshUntil &&
          other.usableUntil == this.usableUntil &&
          other.note == this.note);
}

class InventoryLotsCompanion extends UpdateCompanion<InventoryLotRow> {
  final Value<String> id;
  final Value<String> normalizedName;
  final Value<String> displayName;
  final Value<double> amount;
  final Value<String> unit;
  final Value<DateTime> boughtOn;
  final Value<DateTime?> freshUntil;
  final Value<DateTime> usableUntil;
  final Value<String> note;
  final Value<int> rowid;
  const InventoryLotsCompanion({
    this.id = const Value.absent(),
    this.normalizedName = const Value.absent(),
    this.displayName = const Value.absent(),
    this.amount = const Value.absent(),
    this.unit = const Value.absent(),
    this.boughtOn = const Value.absent(),
    this.freshUntil = const Value.absent(),
    this.usableUntil = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoryLotsCompanion.insert({
    required String id,
    required String normalizedName,
    required String displayName,
    required double amount,
    required String unit,
    required DateTime boughtOn,
    this.freshUntil = const Value.absent(),
    required DateTime usableUntil,
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       normalizedName = Value(normalizedName),
       displayName = Value(displayName),
       amount = Value(amount),
       unit = Value(unit),
       boughtOn = Value(boughtOn),
       usableUntil = Value(usableUntil);
  static Insertable<InventoryLotRow> custom({
    Expression<String>? id,
    Expression<String>? normalizedName,
    Expression<String>? displayName,
    Expression<double>? amount,
    Expression<String>? unit,
    Expression<DateTime>? boughtOn,
    Expression<DateTime>? freshUntil,
    Expression<DateTime>? usableUntil,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (normalizedName != null) 'normalized_name': normalizedName,
      if (displayName != null) 'display_name': displayName,
      if (amount != null) 'amount': amount,
      if (unit != null) 'unit': unit,
      if (boughtOn != null) 'bought_on': boughtOn,
      if (freshUntil != null) 'fresh_until': freshUntil,
      if (usableUntil != null) 'usable_until': usableUntil,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoryLotsCompanion copyWith({
    Value<String>? id,
    Value<String>? normalizedName,
    Value<String>? displayName,
    Value<double>? amount,
    Value<String>? unit,
    Value<DateTime>? boughtOn,
    Value<DateTime?>? freshUntil,
    Value<DateTime>? usableUntil,
    Value<String>? note,
    Value<int>? rowid,
  }) {
    return InventoryLotsCompanion(
      id: id ?? this.id,
      normalizedName: normalizedName ?? this.normalizedName,
      displayName: displayName ?? this.displayName,
      amount: amount ?? this.amount,
      unit: unit ?? this.unit,
      boughtOn: boughtOn ?? this.boughtOn,
      freshUntil: freshUntil ?? this.freshUntil,
      usableUntil: usableUntil ?? this.usableUntil,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (normalizedName.present) {
      map['normalized_name'] = Variable<String>(normalizedName.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (boughtOn.present) {
      map['bought_on'] = Variable<DateTime>(boughtOn.value);
    }
    if (freshUntil.present) {
      map['fresh_until'] = Variable<DateTime>(freshUntil.value);
    }
    if (usableUntil.present) {
      map['usable_until'] = Variable<DateTime>(usableUntil.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryLotsCompanion(')
          ..write('id: $id, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('displayName: $displayName, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('boughtOn: $boughtOn, ')
          ..write('freshUntil: $freshUntil, ')
          ..write('usableUntil: $usableUntil, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BatchesTable extends Batches with TableInfo<$BatchesTable, BatchRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BatchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _prepDateMeta = const VerificationMeta(
    'prepDate',
  );
  @override
  late final GeneratedColumn<DateTime> prepDate = GeneratedColumn<DateTime>(
    'prep_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastEdibleDateMeta = const VerificationMeta(
    'lastEdibleDate',
  );
  @override
  late final GeneratedColumn<DateTime> lastEdibleDate =
      GeneratedColumn<DateTime>(
        'last_edible_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    recipeId,
    prepDate,
    lastEdibleDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'batches';
  @override
  VerificationContext validateIntegrity(
    Insertable<BatchRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('prep_date')) {
      context.handle(
        _prepDateMeta,
        prepDate.isAcceptableOrUnknown(data['prep_date']!, _prepDateMeta),
      );
    } else if (isInserting) {
      context.missing(_prepDateMeta);
    }
    if (data.containsKey('last_edible_date')) {
      context.handle(
        _lastEdibleDateMeta,
        lastEdibleDate.isAcceptableOrUnknown(
          data['last_edible_date']!,
          _lastEdibleDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastEdibleDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BatchRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BatchRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      )!,
      prepDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}prep_date'],
      )!,
      lastEdibleDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_edible_date'],
      )!,
    );
  }

  @override
  $BatchesTable createAlias(String alias) {
    return $BatchesTable(attachedDatabase, alias);
  }
}

class BatchRow extends DataClass implements Insertable<BatchRow> {
  final String id;
  final String recipeId;
  final DateTime prepDate;
  final DateTime lastEdibleDate;
  const BatchRow({
    required this.id,
    required this.recipeId,
    required this.prepDate,
    required this.lastEdibleDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['recipe_id'] = Variable<String>(recipeId);
    map['prep_date'] = Variable<DateTime>(prepDate);
    map['last_edible_date'] = Variable<DateTime>(lastEdibleDate);
    return map;
  }

  BatchesCompanion toCompanion(bool nullToAbsent) {
    return BatchesCompanion(
      id: Value(id),
      recipeId: Value(recipeId),
      prepDate: Value(prepDate),
      lastEdibleDate: Value(lastEdibleDate),
    );
  }

  factory BatchRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BatchRow(
      id: serializer.fromJson<String>(json['id']),
      recipeId: serializer.fromJson<String>(json['recipeId']),
      prepDate: serializer.fromJson<DateTime>(json['prepDate']),
      lastEdibleDate: serializer.fromJson<DateTime>(json['lastEdibleDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recipeId': serializer.toJson<String>(recipeId),
      'prepDate': serializer.toJson<DateTime>(prepDate),
      'lastEdibleDate': serializer.toJson<DateTime>(lastEdibleDate),
    };
  }

  BatchRow copyWith({
    String? id,
    String? recipeId,
    DateTime? prepDate,
    DateTime? lastEdibleDate,
  }) => BatchRow(
    id: id ?? this.id,
    recipeId: recipeId ?? this.recipeId,
    prepDate: prepDate ?? this.prepDate,
    lastEdibleDate: lastEdibleDate ?? this.lastEdibleDate,
  );
  BatchRow copyWithCompanion(BatchesCompanion data) {
    return BatchRow(
      id: data.id.present ? data.id.value : this.id,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      prepDate: data.prepDate.present ? data.prepDate.value : this.prepDate,
      lastEdibleDate: data.lastEdibleDate.present
          ? data.lastEdibleDate.value
          : this.lastEdibleDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BatchRow(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('prepDate: $prepDate, ')
          ..write('lastEdibleDate: $lastEdibleDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, recipeId, prepDate, lastEdibleDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BatchRow &&
          other.id == this.id &&
          other.recipeId == this.recipeId &&
          other.prepDate == this.prepDate &&
          other.lastEdibleDate == this.lastEdibleDate);
}

class BatchesCompanion extends UpdateCompanion<BatchRow> {
  final Value<String> id;
  final Value<String> recipeId;
  final Value<DateTime> prepDate;
  final Value<DateTime> lastEdibleDate;
  final Value<int> rowid;
  const BatchesCompanion({
    this.id = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.prepDate = const Value.absent(),
    this.lastEdibleDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BatchesCompanion.insert({
    required String id,
    required String recipeId,
    required DateTime prepDate,
    required DateTime lastEdibleDate,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       recipeId = Value(recipeId),
       prepDate = Value(prepDate),
       lastEdibleDate = Value(lastEdibleDate);
  static Insertable<BatchRow> custom({
    Expression<String>? id,
    Expression<String>? recipeId,
    Expression<DateTime>? prepDate,
    Expression<DateTime>? lastEdibleDate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipeId != null) 'recipe_id': recipeId,
      if (prepDate != null) 'prep_date': prepDate,
      if (lastEdibleDate != null) 'last_edible_date': lastEdibleDate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BatchesCompanion copyWith({
    Value<String>? id,
    Value<String>? recipeId,
    Value<DateTime>? prepDate,
    Value<DateTime>? lastEdibleDate,
    Value<int>? rowid,
  }) {
    return BatchesCompanion(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      prepDate: prepDate ?? this.prepDate,
      lastEdibleDate: lastEdibleDate ?? this.lastEdibleDate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (prepDate.present) {
      map['prep_date'] = Variable<DateTime>(prepDate.value);
    }
    if (lastEdibleDate.present) {
      map['last_edible_date'] = Variable<DateTime>(lastEdibleDate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BatchesCompanion(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('prepDate: $prepDate, ')
          ..write('lastEdibleDate: $lastEdibleDate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealRatingsTable extends MealRatings
    with TableInfo<$MealRatingsTable, MealRatingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealRatingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plannedMealIdMeta = const VerificationMeta(
    'plannedMealId',
  );
  @override
  late final GeneratedColumn<String> plannedMealId = GeneratedColumn<String>(
    'planned_meal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _raterIdMeta = const VerificationMeta(
    'raterId',
  );
  @override
  late final GeneratedColumn<String> raterId = GeneratedColumn<String>(
    'rater_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _starsMeta = const VerificationMeta('stars');
  @override
  late final GeneratedColumn<int> stars = GeneratedColumn<int>(
    'stars',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _ratedAtMeta = const VerificationMeta(
    'ratedAt',
  );
  @override
  late final GeneratedColumn<DateTime> ratedAt = GeneratedColumn<DateTime>(
    'rated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    plannedMealId,
    recipeId,
    raterId,
    stars,
    note,
    ratedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_ratings';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealRatingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('planned_meal_id')) {
      context.handle(
        _plannedMealIdMeta,
        plannedMealId.isAcceptableOrUnknown(
          data['planned_meal_id']!,
          _plannedMealIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plannedMealIdMeta);
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('rater_id')) {
      context.handle(
        _raterIdMeta,
        raterId.isAcceptableOrUnknown(data['rater_id']!, _raterIdMeta),
      );
    }
    if (data.containsKey('stars')) {
      context.handle(
        _starsMeta,
        stars.isAcceptableOrUnknown(data['stars']!, _starsMeta),
      );
    } else if (isInserting) {
      context.missing(_starsMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('rated_at')) {
      context.handle(
        _ratedAtMeta,
        ratedAt.isAcceptableOrUnknown(data['rated_at']!, _ratedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_ratedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealRatingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealRatingRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      plannedMealId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}planned_meal_id'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      )!,
      raterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rater_id'],
      ),
      stars: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stars'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      ratedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}rated_at'],
      )!,
    );
  }

  @override
  $MealRatingsTable createAlias(String alias) {
    return $MealRatingsTable(attachedDatabase, alias);
  }
}

class MealRatingRow extends DataClass implements Insertable<MealRatingRow> {
  final String id;
  final String plannedMealId;
  final String recipeId;
  final String? raterId;
  final int stars;
  final String note;
  final DateTime ratedAt;
  const MealRatingRow({
    required this.id,
    required this.plannedMealId,
    required this.recipeId,
    this.raterId,
    required this.stars,
    required this.note,
    required this.ratedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['planned_meal_id'] = Variable<String>(plannedMealId);
    map['recipe_id'] = Variable<String>(recipeId);
    if (!nullToAbsent || raterId != null) {
      map['rater_id'] = Variable<String>(raterId);
    }
    map['stars'] = Variable<int>(stars);
    map['note'] = Variable<String>(note);
    map['rated_at'] = Variable<DateTime>(ratedAt);
    return map;
  }

  MealRatingsCompanion toCompanion(bool nullToAbsent) {
    return MealRatingsCompanion(
      id: Value(id),
      plannedMealId: Value(plannedMealId),
      recipeId: Value(recipeId),
      raterId: raterId == null && nullToAbsent
          ? const Value.absent()
          : Value(raterId),
      stars: Value(stars),
      note: Value(note),
      ratedAt: Value(ratedAt),
    );
  }

  factory MealRatingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealRatingRow(
      id: serializer.fromJson<String>(json['id']),
      plannedMealId: serializer.fromJson<String>(json['plannedMealId']),
      recipeId: serializer.fromJson<String>(json['recipeId']),
      raterId: serializer.fromJson<String?>(json['raterId']),
      stars: serializer.fromJson<int>(json['stars']),
      note: serializer.fromJson<String>(json['note']),
      ratedAt: serializer.fromJson<DateTime>(json['ratedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'plannedMealId': serializer.toJson<String>(plannedMealId),
      'recipeId': serializer.toJson<String>(recipeId),
      'raterId': serializer.toJson<String?>(raterId),
      'stars': serializer.toJson<int>(stars),
      'note': serializer.toJson<String>(note),
      'ratedAt': serializer.toJson<DateTime>(ratedAt),
    };
  }

  MealRatingRow copyWith({
    String? id,
    String? plannedMealId,
    String? recipeId,
    Value<String?> raterId = const Value.absent(),
    int? stars,
    String? note,
    DateTime? ratedAt,
  }) => MealRatingRow(
    id: id ?? this.id,
    plannedMealId: plannedMealId ?? this.plannedMealId,
    recipeId: recipeId ?? this.recipeId,
    raterId: raterId.present ? raterId.value : this.raterId,
    stars: stars ?? this.stars,
    note: note ?? this.note,
    ratedAt: ratedAt ?? this.ratedAt,
  );
  MealRatingRow copyWithCompanion(MealRatingsCompanion data) {
    return MealRatingRow(
      id: data.id.present ? data.id.value : this.id,
      plannedMealId: data.plannedMealId.present
          ? data.plannedMealId.value
          : this.plannedMealId,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      raterId: data.raterId.present ? data.raterId.value : this.raterId,
      stars: data.stars.present ? data.stars.value : this.stars,
      note: data.note.present ? data.note.value : this.note,
      ratedAt: data.ratedAt.present ? data.ratedAt.value : this.ratedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealRatingRow(')
          ..write('id: $id, ')
          ..write('plannedMealId: $plannedMealId, ')
          ..write('recipeId: $recipeId, ')
          ..write('raterId: $raterId, ')
          ..write('stars: $stars, ')
          ..write('note: $note, ')
          ..write('ratedAt: $ratedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, plannedMealId, recipeId, raterId, stars, note, ratedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealRatingRow &&
          other.id == this.id &&
          other.plannedMealId == this.plannedMealId &&
          other.recipeId == this.recipeId &&
          other.raterId == this.raterId &&
          other.stars == this.stars &&
          other.note == this.note &&
          other.ratedAt == this.ratedAt);
}

class MealRatingsCompanion extends UpdateCompanion<MealRatingRow> {
  final Value<String> id;
  final Value<String> plannedMealId;
  final Value<String> recipeId;
  final Value<String?> raterId;
  final Value<int> stars;
  final Value<String> note;
  final Value<DateTime> ratedAt;
  final Value<int> rowid;
  const MealRatingsCompanion({
    this.id = const Value.absent(),
    this.plannedMealId = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.raterId = const Value.absent(),
    this.stars = const Value.absent(),
    this.note = const Value.absent(),
    this.ratedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealRatingsCompanion.insert({
    required String id,
    required String plannedMealId,
    required String recipeId,
    this.raterId = const Value.absent(),
    required int stars,
    this.note = const Value.absent(),
    required DateTime ratedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       plannedMealId = Value(plannedMealId),
       recipeId = Value(recipeId),
       stars = Value(stars),
       ratedAt = Value(ratedAt);
  static Insertable<MealRatingRow> custom({
    Expression<String>? id,
    Expression<String>? plannedMealId,
    Expression<String>? recipeId,
    Expression<String>? raterId,
    Expression<int>? stars,
    Expression<String>? note,
    Expression<DateTime>? ratedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plannedMealId != null) 'planned_meal_id': plannedMealId,
      if (recipeId != null) 'recipe_id': recipeId,
      if (raterId != null) 'rater_id': raterId,
      if (stars != null) 'stars': stars,
      if (note != null) 'note': note,
      if (ratedAt != null) 'rated_at': ratedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealRatingsCompanion copyWith({
    Value<String>? id,
    Value<String>? plannedMealId,
    Value<String>? recipeId,
    Value<String?>? raterId,
    Value<int>? stars,
    Value<String>? note,
    Value<DateTime>? ratedAt,
    Value<int>? rowid,
  }) {
    return MealRatingsCompanion(
      id: id ?? this.id,
      plannedMealId: plannedMealId ?? this.plannedMealId,
      recipeId: recipeId ?? this.recipeId,
      raterId: raterId ?? this.raterId,
      stars: stars ?? this.stars,
      note: note ?? this.note,
      ratedAt: ratedAt ?? this.ratedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (plannedMealId.present) {
      map['planned_meal_id'] = Variable<String>(plannedMealId.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (raterId.present) {
      map['rater_id'] = Variable<String>(raterId.value);
    }
    if (stars.present) {
      map['stars'] = Variable<int>(stars.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (ratedAt.present) {
      map['rated_at'] = Variable<DateTime>(ratedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealRatingsCompanion(')
          ..write('id: $id, ')
          ..write('plannedMealId: $plannedMealId, ')
          ..write('recipeId: $recipeId, ')
          ..write('raterId: $raterId, ')
          ..write('stars: $stars, ')
          ..write('note: $note, ')
          ..write('ratedAt: $ratedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $RecipesTable recipes = $RecipesTable(this);
  late final $IngredientsTable ingredients = $IngredientsTable(this);
  late final $RecipeStepsTable recipeSteps = $RecipeStepsTable(this);
  late final $PlannedMealsTable plannedMeals = $PlannedMealsTable(this);
  late final $ShoppingItemsTable shoppingItems = $ShoppingItemsTable(this);
  late final $ShopClosedWeekdaysTable shopClosedWeekdays =
      $ShopClosedWeekdaysTable(this);
  late final $ShopClosedDatesTable shopClosedDates = $ShopClosedDatesTable(
    this,
  );
  late final $InventoryItemsTable inventoryItems = $InventoryItemsTable(this);
  late final $MealEndTimesTable mealEndTimes = $MealEndTimesTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $GeneratorSettingsTablesTable generatorSettingsTables =
      $GeneratorSettingsTablesTable(this);
  late final $GeneratorDayProfilesTablesTable generatorDayProfilesTables =
      $GeneratorDayProfilesTablesTable(this);
  late final $GeneratorTemplatesTablesTable generatorTemplatesTables =
      $GeneratorTemplatesTablesTable(this);
  late final $StaplesTable staples = $StaplesTable(this);
  late final $ManualShoppingItemsTable manualShoppingItems =
      $ManualShoppingItemsTable(this);
  late final $PerishableProfilesTable perishableProfiles =
      $PerishableProfilesTable(this);
  late final $InventoryLotsTable inventoryLots = $InventoryLotsTable(this);
  late final $BatchesTable batches = $BatchesTable(this);
  late final $MealRatingsTable mealRatings = $MealRatingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    recipes,
    ingredients,
    recipeSteps,
    plannedMeals,
    shoppingItems,
    shopClosedWeekdays,
    shopClosedDates,
    inventoryItems,
    mealEndTimes,
    appSettings,
    generatorSettingsTables,
    generatorDayProfilesTables,
    generatorTemplatesTables,
    staples,
    manualShoppingItems,
    perishableProfiles,
    inventoryLots,
    batches,
    mealRatings,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'recipes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('ingredients', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'recipes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recipe_steps', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'recipes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('planned_meals', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$RecipesTableCreateCompanionBuilder =
    RecipesCompanion Function({
      required String id,
      Value<int> schemaVersion,
      required String title,
      Value<String> description,
      Value<int> servings,
      Value<int> prepMinutes,
      Value<int> cookMinutes,
      Value<String> coursesJson,
      Value<String> tagsJson,
      Value<String?> photoPath,
      Value<String?> source,
      Value<bool> cooked,
      required DateTime createdAt,
      Value<String> role,
      Value<bool> standalone,
      Value<String> prepType,
      Value<int?> shelfLifeDays,
      Value<int> mealsPerBatch,
      Value<String?> sharedFamilyId,
      Value<int> rowid,
    });
typedef $$RecipesTableUpdateCompanionBuilder =
    RecipesCompanion Function({
      Value<String> id,
      Value<int> schemaVersion,
      Value<String> title,
      Value<String> description,
      Value<int> servings,
      Value<int> prepMinutes,
      Value<int> cookMinutes,
      Value<String> coursesJson,
      Value<String> tagsJson,
      Value<String?> photoPath,
      Value<String?> source,
      Value<bool> cooked,
      Value<DateTime> createdAt,
      Value<String> role,
      Value<bool> standalone,
      Value<String> prepType,
      Value<int?> shelfLifeDays,
      Value<int> mealsPerBatch,
      Value<String?> sharedFamilyId,
      Value<int> rowid,
    });

final class $$RecipesTableReferences
    extends BaseReferences<_$AppDatabase, $RecipesTable, RecipeRow> {
  $$RecipesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$IngredientsTable, List<IngredientRow>>
  _ingredientsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.ingredients,
    aliasName: 'recipes__id__ingredients__recipe_id',
  );

  $$IngredientsTableProcessedTableManager get ingredientsRefs {
    final manager = $$IngredientsTableTableManager(
      $_db,
      $_db.ingredients,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ingredientsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RecipeStepsTable, List<RecipeStepRow>>
  _recipeStepsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.recipeSteps,
    aliasName: 'recipes__id__recipe_steps__recipe_id',
  );

  $$RecipeStepsTableProcessedTableManager get recipeStepsRefs {
    final manager = $$RecipeStepsTableTableManager(
      $_db,
      $_db.recipeSteps,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_recipeStepsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PlannedMealsTable, List<PlannedMealRow>>
  _plannedMealsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.plannedMeals,
    aliasName: 'recipes__id__planned_meals__recipe_id',
  );

  $$PlannedMealsTableProcessedTableManager get plannedMealsRefs {
    final manager = $$PlannedMealsTableTableManager(
      $_db,
      $_db.plannedMeals,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_plannedMealsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RecipesTableFilterComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get prepMinutes => $composableBuilder(
    column: $table.prepMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cookMinutes => $composableBuilder(
    column: $table.cookMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coursesJson => $composableBuilder(
    column: $table.coursesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get cooked => $composableBuilder(
    column: $table.cooked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get standalone => $composableBuilder(
    column: $table.standalone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prepType => $composableBuilder(
    column: $table.prepType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get shelfLifeDays => $composableBuilder(
    column: $table.shelfLifeDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mealsPerBatch => $composableBuilder(
    column: $table.mealsPerBatch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sharedFamilyId => $composableBuilder(
    column: $table.sharedFamilyId,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> ingredientsRefs(
    Expression<bool> Function($$IngredientsTableFilterComposer f) f,
  ) {
    final $$IngredientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ingredients,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableFilterComposer(
            $db: $db,
            $table: $db.ingredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recipeStepsRefs(
    Expression<bool> Function($$RecipeStepsTableFilterComposer f) f,
  ) {
    final $$RecipeStepsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeSteps,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeStepsTableFilterComposer(
            $db: $db,
            $table: $db.recipeSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> plannedMealsRefs(
    Expression<bool> Function($$PlannedMealsTableFilterComposer f) f,
  ) {
    final $$PlannedMealsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.plannedMeals,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlannedMealsTableFilterComposer(
            $db: $db,
            $table: $db.plannedMeals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecipesTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get prepMinutes => $composableBuilder(
    column: $table.prepMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cookMinutes => $composableBuilder(
    column: $table.cookMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coursesJson => $composableBuilder(
    column: $table.coursesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get cooked => $composableBuilder(
    column: $table.cooked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get standalone => $composableBuilder(
    column: $table.standalone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prepType => $composableBuilder(
    column: $table.prepType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get shelfLifeDays => $composableBuilder(
    column: $table.shelfLifeDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mealsPerBatch => $composableBuilder(
    column: $table.mealsPerBatch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sharedFamilyId => $composableBuilder(
    column: $table.sharedFamilyId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecipesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get servings =>
      $composableBuilder(column: $table.servings, builder: (column) => column);

  GeneratedColumn<int> get prepMinutes => $composableBuilder(
    column: $table.prepMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cookMinutes => $composableBuilder(
    column: $table.cookMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coursesJson => $composableBuilder(
    column: $table.coursesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<bool> get cooked =>
      $composableBuilder(column: $table.cooked, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<bool> get standalone => $composableBuilder(
    column: $table.standalone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get prepType =>
      $composableBuilder(column: $table.prepType, builder: (column) => column);

  GeneratedColumn<int> get shelfLifeDays => $composableBuilder(
    column: $table.shelfLifeDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mealsPerBatch => $composableBuilder(
    column: $table.mealsPerBatch,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sharedFamilyId => $composableBuilder(
    column: $table.sharedFamilyId,
    builder: (column) => column,
  );

  Expression<T> ingredientsRefs<T extends Object>(
    Expression<T> Function($$IngredientsTableAnnotationComposer a) f,
  ) {
    final $$IngredientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ingredients,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableAnnotationComposer(
            $db: $db,
            $table: $db.ingredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> recipeStepsRefs<T extends Object>(
    Expression<T> Function($$RecipeStepsTableAnnotationComposer a) f,
  ) {
    final $$RecipeStepsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeSteps,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeStepsTableAnnotationComposer(
            $db: $db,
            $table: $db.recipeSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> plannedMealsRefs<T extends Object>(
    Expression<T> Function($$PlannedMealsTableAnnotationComposer a) f,
  ) {
    final $$PlannedMealsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.plannedMeals,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlannedMealsTableAnnotationComposer(
            $db: $db,
            $table: $db.plannedMeals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecipesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipesTable,
          RecipeRow,
          $$RecipesTableFilterComposer,
          $$RecipesTableOrderingComposer,
          $$RecipesTableAnnotationComposer,
          $$RecipesTableCreateCompanionBuilder,
          $$RecipesTableUpdateCompanionBuilder,
          (RecipeRow, $$RecipesTableReferences),
          RecipeRow,
          PrefetchHooks Function({
            bool ingredientsRefs,
            bool recipeStepsRefs,
            bool plannedMealsRefs,
          })
        > {
  $$RecipesTableTableManager(_$AppDatabase db, $RecipesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> servings = const Value.absent(),
                Value<int> prepMinutes = const Value.absent(),
                Value<int> cookMinutes = const Value.absent(),
                Value<String> coursesJson = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<bool> cooked = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<bool> standalone = const Value.absent(),
                Value<String> prepType = const Value.absent(),
                Value<int?> shelfLifeDays = const Value.absent(),
                Value<int> mealsPerBatch = const Value.absent(),
                Value<String?> sharedFamilyId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipesCompanion(
                id: id,
                schemaVersion: schemaVersion,
                title: title,
                description: description,
                servings: servings,
                prepMinutes: prepMinutes,
                cookMinutes: cookMinutes,
                coursesJson: coursesJson,
                tagsJson: tagsJson,
                photoPath: photoPath,
                source: source,
                cooked: cooked,
                createdAt: createdAt,
                role: role,
                standalone: standalone,
                prepType: prepType,
                shelfLifeDays: shelfLifeDays,
                mealsPerBatch: mealsPerBatch,
                sharedFamilyId: sharedFamilyId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<int> schemaVersion = const Value.absent(),
                required String title,
                Value<String> description = const Value.absent(),
                Value<int> servings = const Value.absent(),
                Value<int> prepMinutes = const Value.absent(),
                Value<int> cookMinutes = const Value.absent(),
                Value<String> coursesJson = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<bool> cooked = const Value.absent(),
                required DateTime createdAt,
                Value<String> role = const Value.absent(),
                Value<bool> standalone = const Value.absent(),
                Value<String> prepType = const Value.absent(),
                Value<int?> shelfLifeDays = const Value.absent(),
                Value<int> mealsPerBatch = const Value.absent(),
                Value<String?> sharedFamilyId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipesCompanion.insert(
                id: id,
                schemaVersion: schemaVersion,
                title: title,
                description: description,
                servings: servings,
                prepMinutes: prepMinutes,
                cookMinutes: cookMinutes,
                coursesJson: coursesJson,
                tagsJson: tagsJson,
                photoPath: photoPath,
                source: source,
                cooked: cooked,
                createdAt: createdAt,
                role: role,
                standalone: standalone,
                prepType: prepType,
                shelfLifeDays: shelfLifeDays,
                mealsPerBatch: mealsPerBatch,
                sharedFamilyId: sharedFamilyId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecipesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                ingredientsRefs = false,
                recipeStepsRefs = false,
                plannedMealsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (ingredientsRefs) db.ingredients,
                    if (recipeStepsRefs) db.recipeSteps,
                    if (plannedMealsRefs) db.plannedMeals,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (ingredientsRefs)
                        await $_getPrefetchedData<
                          RecipeRow,
                          $RecipesTable,
                          IngredientRow
                        >(
                          currentTable: table,
                          referencedTable: $$RecipesTableReferences
                              ._ingredientsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecipesTableReferences(
                                db,
                                table,
                                p0,
                              ).ingredientsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.recipeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (recipeStepsRefs)
                        await $_getPrefetchedData<
                          RecipeRow,
                          $RecipesTable,
                          RecipeStepRow
                        >(
                          currentTable: table,
                          referencedTable: $$RecipesTableReferences
                              ._recipeStepsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecipesTableReferences(
                                db,
                                table,
                                p0,
                              ).recipeStepsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.recipeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (plannedMealsRefs)
                        await $_getPrefetchedData<
                          RecipeRow,
                          $RecipesTable,
                          PlannedMealRow
                        >(
                          currentTable: table,
                          referencedTable: $$RecipesTableReferences
                              ._plannedMealsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecipesTableReferences(
                                db,
                                table,
                                p0,
                              ).plannedMealsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.recipeId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RecipesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipesTable,
      RecipeRow,
      $$RecipesTableFilterComposer,
      $$RecipesTableOrderingComposer,
      $$RecipesTableAnnotationComposer,
      $$RecipesTableCreateCompanionBuilder,
      $$RecipesTableUpdateCompanionBuilder,
      (RecipeRow, $$RecipesTableReferences),
      RecipeRow,
      PrefetchHooks Function({
        bool ingredientsRefs,
        bool recipeStepsRefs,
        bool plannedMealsRefs,
      })
    >;
typedef $$IngredientsTableCreateCompanionBuilder =
    IngredientsCompanion Function({
      Value<int> id,
      required String recipeId,
      required int sortOrder,
      Value<String?> groupName,
      required String name,
      required double amount,
      required String unit,
      Value<String> note,
      Value<bool> needsFresh,
    });
typedef $$IngredientsTableUpdateCompanionBuilder =
    IngredientsCompanion Function({
      Value<int> id,
      Value<String> recipeId,
      Value<int> sortOrder,
      Value<String?> groupName,
      Value<String> name,
      Value<double> amount,
      Value<String> unit,
      Value<String> note,
      Value<bool> needsFresh,
    });

final class $$IngredientsTableReferences
    extends BaseReferences<_$AppDatabase, $IngredientsTable, IngredientRow> {
  $$IngredientsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.recipes.createAlias('ingredients__recipe_id__recipes__id');

  $$RecipesTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<String>('recipe_id')!;

    final manager = $$RecipesTableTableManager(
      $_db,
      $_db.recipes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$IngredientsTableFilterComposer
    extends Composer<_$AppDatabase, $IngredientsTable> {
  $$IngredientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get groupName => $composableBuilder(
    column: $table.groupName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get needsFresh => $composableBuilder(
    column: $table.needsFresh,
    builder: (column) => ColumnFilters(column),
  );

  $$RecipesTableFilterComposer get recipeId {
    final $$RecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableFilterComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IngredientsTableOrderingComposer
    extends Composer<_$AppDatabase, $IngredientsTable> {
  $$IngredientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get groupName => $composableBuilder(
    column: $table.groupName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get needsFresh => $composableBuilder(
    column: $table.needsFresh,
    builder: (column) => ColumnOrderings(column),
  );

  $$RecipesTableOrderingComposer get recipeId {
    final $$RecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableOrderingComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IngredientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $IngredientsTable> {
  $$IngredientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get groupName =>
      $composableBuilder(column: $table.groupName, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get needsFresh => $composableBuilder(
    column: $table.needsFresh,
    builder: (column) => column,
  );

  $$RecipesTableAnnotationComposer get recipeId {
    final $$RecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IngredientsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IngredientsTable,
          IngredientRow,
          $$IngredientsTableFilterComposer,
          $$IngredientsTableOrderingComposer,
          $$IngredientsTableAnnotationComposer,
          $$IngredientsTableCreateCompanionBuilder,
          $$IngredientsTableUpdateCompanionBuilder,
          (IngredientRow, $$IngredientsTableReferences),
          IngredientRow,
          PrefetchHooks Function({bool recipeId})
        > {
  $$IngredientsTableTableManager(_$AppDatabase db, $IngredientsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IngredientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IngredientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IngredientsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> recipeId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String?> groupName = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<bool> needsFresh = const Value.absent(),
              }) => IngredientsCompanion(
                id: id,
                recipeId: recipeId,
                sortOrder: sortOrder,
                groupName: groupName,
                name: name,
                amount: amount,
                unit: unit,
                note: note,
                needsFresh: needsFresh,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String recipeId,
                required int sortOrder,
                Value<String?> groupName = const Value.absent(),
                required String name,
                required double amount,
                required String unit,
                Value<String> note = const Value.absent(),
                Value<bool> needsFresh = const Value.absent(),
              }) => IngredientsCompanion.insert(
                id: id,
                recipeId: recipeId,
                sortOrder: sortOrder,
                groupName: groupName,
                name: name,
                amount: amount,
                unit: unit,
                note: note,
                needsFresh: needsFresh,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$IngredientsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (recipeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.recipeId,
                                referencedTable: $$IngredientsTableReferences
                                    ._recipeIdTable(db),
                                referencedColumn: $$IngredientsTableReferences
                                    ._recipeIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$IngredientsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IngredientsTable,
      IngredientRow,
      $$IngredientsTableFilterComposer,
      $$IngredientsTableOrderingComposer,
      $$IngredientsTableAnnotationComposer,
      $$IngredientsTableCreateCompanionBuilder,
      $$IngredientsTableUpdateCompanionBuilder,
      (IngredientRow, $$IngredientsTableReferences),
      IngredientRow,
      PrefetchHooks Function({bool recipeId})
    >;
typedef $$RecipeStepsTableCreateCompanionBuilder =
    RecipeStepsCompanion Function({
      Value<int> id,
      required String recipeId,
      required int stepOrder,
      required String stepText,
      Value<int?> timerMinutes,
    });
typedef $$RecipeStepsTableUpdateCompanionBuilder =
    RecipeStepsCompanion Function({
      Value<int> id,
      Value<String> recipeId,
      Value<int> stepOrder,
      Value<String> stepText,
      Value<int?> timerMinutes,
    });

final class $$RecipeStepsTableReferences
    extends BaseReferences<_$AppDatabase, $RecipeStepsTable, RecipeStepRow> {
  $$RecipeStepsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.recipes.createAlias('recipe_steps__recipe_id__recipes__id');

  $$RecipesTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<String>('recipe_id')!;

    final manager = $$RecipesTableTableManager(
      $_db,
      $_db.recipes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecipeStepsTableFilterComposer
    extends Composer<_$AppDatabase, $RecipeStepsTable> {
  $$RecipeStepsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stepOrder => $composableBuilder(
    column: $table.stepOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stepText => $composableBuilder(
    column: $table.stepText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timerMinutes => $composableBuilder(
    column: $table.timerMinutes,
    builder: (column) => ColumnFilters(column),
  );

  $$RecipesTableFilterComposer get recipeId {
    final $$RecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableFilterComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeStepsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipeStepsTable> {
  $$RecipeStepsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stepOrder => $composableBuilder(
    column: $table.stepOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stepText => $composableBuilder(
    column: $table.stepText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timerMinutes => $composableBuilder(
    column: $table.timerMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  $$RecipesTableOrderingComposer get recipeId {
    final $$RecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableOrderingComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeStepsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipeStepsTable> {
  $$RecipeStepsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get stepOrder =>
      $composableBuilder(column: $table.stepOrder, builder: (column) => column);

  GeneratedColumn<String> get stepText =>
      $composableBuilder(column: $table.stepText, builder: (column) => column);

  GeneratedColumn<int> get timerMinutes => $composableBuilder(
    column: $table.timerMinutes,
    builder: (column) => column,
  );

  $$RecipesTableAnnotationComposer get recipeId {
    final $$RecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeStepsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipeStepsTable,
          RecipeStepRow,
          $$RecipeStepsTableFilterComposer,
          $$RecipeStepsTableOrderingComposer,
          $$RecipeStepsTableAnnotationComposer,
          $$RecipeStepsTableCreateCompanionBuilder,
          $$RecipeStepsTableUpdateCompanionBuilder,
          (RecipeStepRow, $$RecipeStepsTableReferences),
          RecipeStepRow,
          PrefetchHooks Function({bool recipeId})
        > {
  $$RecipeStepsTableTableManager(_$AppDatabase db, $RecipeStepsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipeStepsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipeStepsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipeStepsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> recipeId = const Value.absent(),
                Value<int> stepOrder = const Value.absent(),
                Value<String> stepText = const Value.absent(),
                Value<int?> timerMinutes = const Value.absent(),
              }) => RecipeStepsCompanion(
                id: id,
                recipeId: recipeId,
                stepOrder: stepOrder,
                stepText: stepText,
                timerMinutes: timerMinutes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String recipeId,
                required int stepOrder,
                required String stepText,
                Value<int?> timerMinutes = const Value.absent(),
              }) => RecipeStepsCompanion.insert(
                id: id,
                recipeId: recipeId,
                stepOrder: stepOrder,
                stepText: stepText,
                timerMinutes: timerMinutes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecipeStepsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (recipeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.recipeId,
                                referencedTable: $$RecipeStepsTableReferences
                                    ._recipeIdTable(db),
                                referencedColumn: $$RecipeStepsTableReferences
                                    ._recipeIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RecipeStepsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipeStepsTable,
      RecipeStepRow,
      $$RecipeStepsTableFilterComposer,
      $$RecipeStepsTableOrderingComposer,
      $$RecipeStepsTableAnnotationComposer,
      $$RecipeStepsTableCreateCompanionBuilder,
      $$RecipeStepsTableUpdateCompanionBuilder,
      (RecipeStepRow, $$RecipeStepsTableReferences),
      RecipeStepRow,
      PrefetchHooks Function({bool recipeId})
    >;
typedef $$PlannedMealsTableCreateCompanionBuilder =
    PlannedMealsCompanion Function({
      required String id,
      Value<int> schemaVersion,
      required String date,
      required String slot,
      Value<String?> recipeId,
      Value<String?> customTitle,
      Value<bool> locked,
      Value<int> servings,
      Value<bool> turnedOutWell,
      Value<DateTime?> outcomeMarkedAt,
      Value<DateTime?> ingredientsDeductedAt,
      Value<String> role,
      Value<String?> batchId,
      Value<bool> isLeftover,
      Value<int> rowid,
    });
typedef $$PlannedMealsTableUpdateCompanionBuilder =
    PlannedMealsCompanion Function({
      Value<String> id,
      Value<int> schemaVersion,
      Value<String> date,
      Value<String> slot,
      Value<String?> recipeId,
      Value<String?> customTitle,
      Value<bool> locked,
      Value<int> servings,
      Value<bool> turnedOutWell,
      Value<DateTime?> outcomeMarkedAt,
      Value<DateTime?> ingredientsDeductedAt,
      Value<String> role,
      Value<String?> batchId,
      Value<bool> isLeftover,
      Value<int> rowid,
    });

final class $$PlannedMealsTableReferences
    extends BaseReferences<_$AppDatabase, $PlannedMealsTable, PlannedMealRow> {
  $$PlannedMealsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.recipes.createAlias('planned_meals__recipe_id__recipes__id');

  $$RecipesTableProcessedTableManager? get recipeId {
    final $_column = $_itemColumn<String>('recipe_id');
    if ($_column == null) return null;
    final manager = $$RecipesTableTableManager(
      $_db,
      $_db.recipes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PlannedMealsTableFilterComposer
    extends Composer<_$AppDatabase, $PlannedMealsTable> {
  $$PlannedMealsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customTitle => $composableBuilder(
    column: $table.customTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get locked => $composableBuilder(
    column: $table.locked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get turnedOutWell => $composableBuilder(
    column: $table.turnedOutWell,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get outcomeMarkedAt => $composableBuilder(
    column: $table.outcomeMarkedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ingredientsDeductedAt => $composableBuilder(
    column: $table.ingredientsDeductedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLeftover => $composableBuilder(
    column: $table.isLeftover,
    builder: (column) => ColumnFilters(column),
  );

  $$RecipesTableFilterComposer get recipeId {
    final $$RecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableFilterComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlannedMealsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlannedMealsTable> {
  $$PlannedMealsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customTitle => $composableBuilder(
    column: $table.customTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get locked => $composableBuilder(
    column: $table.locked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get turnedOutWell => $composableBuilder(
    column: $table.turnedOutWell,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get outcomeMarkedAt => $composableBuilder(
    column: $table.outcomeMarkedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ingredientsDeductedAt => $composableBuilder(
    column: $table.ingredientsDeductedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLeftover => $composableBuilder(
    column: $table.isLeftover,
    builder: (column) => ColumnOrderings(column),
  );

  $$RecipesTableOrderingComposer get recipeId {
    final $$RecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableOrderingComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlannedMealsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlannedMealsTable> {
  $$PlannedMealsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  GeneratedColumn<String> get customTitle => $composableBuilder(
    column: $table.customTitle,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get locked =>
      $composableBuilder(column: $table.locked, builder: (column) => column);

  GeneratedColumn<int> get servings =>
      $composableBuilder(column: $table.servings, builder: (column) => column);

  GeneratedColumn<bool> get turnedOutWell => $composableBuilder(
    column: $table.turnedOutWell,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get outcomeMarkedAt => $composableBuilder(
    column: $table.outcomeMarkedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get ingredientsDeductedAt => $composableBuilder(
    column: $table.ingredientsDeductedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get batchId =>
      $composableBuilder(column: $table.batchId, builder: (column) => column);

  GeneratedColumn<bool> get isLeftover => $composableBuilder(
    column: $table.isLeftover,
    builder: (column) => column,
  );

  $$RecipesTableAnnotationComposer get recipeId {
    final $$RecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlannedMealsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlannedMealsTable,
          PlannedMealRow,
          $$PlannedMealsTableFilterComposer,
          $$PlannedMealsTableOrderingComposer,
          $$PlannedMealsTableAnnotationComposer,
          $$PlannedMealsTableCreateCompanionBuilder,
          $$PlannedMealsTableUpdateCompanionBuilder,
          (PlannedMealRow, $$PlannedMealsTableReferences),
          PlannedMealRow,
          PrefetchHooks Function({bool recipeId})
        > {
  $$PlannedMealsTableTableManager(_$AppDatabase db, $PlannedMealsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlannedMealsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlannedMealsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlannedMealsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> slot = const Value.absent(),
                Value<String?> recipeId = const Value.absent(),
                Value<String?> customTitle = const Value.absent(),
                Value<bool> locked = const Value.absent(),
                Value<int> servings = const Value.absent(),
                Value<bool> turnedOutWell = const Value.absent(),
                Value<DateTime?> outcomeMarkedAt = const Value.absent(),
                Value<DateTime?> ingredientsDeductedAt = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String?> batchId = const Value.absent(),
                Value<bool> isLeftover = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlannedMealsCompanion(
                id: id,
                schemaVersion: schemaVersion,
                date: date,
                slot: slot,
                recipeId: recipeId,
                customTitle: customTitle,
                locked: locked,
                servings: servings,
                turnedOutWell: turnedOutWell,
                outcomeMarkedAt: outcomeMarkedAt,
                ingredientsDeductedAt: ingredientsDeductedAt,
                role: role,
                batchId: batchId,
                isLeftover: isLeftover,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<int> schemaVersion = const Value.absent(),
                required String date,
                required String slot,
                Value<String?> recipeId = const Value.absent(),
                Value<String?> customTitle = const Value.absent(),
                Value<bool> locked = const Value.absent(),
                Value<int> servings = const Value.absent(),
                Value<bool> turnedOutWell = const Value.absent(),
                Value<DateTime?> outcomeMarkedAt = const Value.absent(),
                Value<DateTime?> ingredientsDeductedAt = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String?> batchId = const Value.absent(),
                Value<bool> isLeftover = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlannedMealsCompanion.insert(
                id: id,
                schemaVersion: schemaVersion,
                date: date,
                slot: slot,
                recipeId: recipeId,
                customTitle: customTitle,
                locked: locked,
                servings: servings,
                turnedOutWell: turnedOutWell,
                outcomeMarkedAt: outcomeMarkedAt,
                ingredientsDeductedAt: ingredientsDeductedAt,
                role: role,
                batchId: batchId,
                isLeftover: isLeftover,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PlannedMealsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (recipeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.recipeId,
                                referencedTable: $$PlannedMealsTableReferences
                                    ._recipeIdTable(db),
                                referencedColumn: $$PlannedMealsTableReferences
                                    ._recipeIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PlannedMealsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlannedMealsTable,
      PlannedMealRow,
      $$PlannedMealsTableFilterComposer,
      $$PlannedMealsTableOrderingComposer,
      $$PlannedMealsTableAnnotationComposer,
      $$PlannedMealsTableCreateCompanionBuilder,
      $$PlannedMealsTableUpdateCompanionBuilder,
      (PlannedMealRow, $$PlannedMealsTableReferences),
      PlannedMealRow,
      PrefetchHooks Function({bool recipeId})
    >;
typedef $$ShoppingItemsTableCreateCompanionBuilder =
    ShoppingItemsCompanion Function({
      required String id,
      Value<int> schemaVersion,
      required String name,
      required double amount,
      required String unit,
      Value<bool> checked,
      Value<String?> sourceDate,
      Value<int> rowid,
    });
typedef $$ShoppingItemsTableUpdateCompanionBuilder =
    ShoppingItemsCompanion Function({
      Value<String> id,
      Value<int> schemaVersion,
      Value<String> name,
      Value<double> amount,
      Value<String> unit,
      Value<bool> checked,
      Value<String?> sourceDate,
      Value<int> rowid,
    });

class $$ShoppingItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ShoppingItemsTable> {
  $$ShoppingItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get checked => $composableBuilder(
    column: $table.checked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceDate => $composableBuilder(
    column: $table.sourceDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShoppingItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShoppingItemsTable> {
  $$ShoppingItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get checked => $composableBuilder(
    column: $table.checked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceDate => $composableBuilder(
    column: $table.sourceDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShoppingItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShoppingItemsTable> {
  $$ShoppingItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<bool> get checked =>
      $composableBuilder(column: $table.checked, builder: (column) => column);

  GeneratedColumn<String> get sourceDate => $composableBuilder(
    column: $table.sourceDate,
    builder: (column) => column,
  );
}

class $$ShoppingItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShoppingItemsTable,
          ShoppingItemRow,
          $$ShoppingItemsTableFilterComposer,
          $$ShoppingItemsTableOrderingComposer,
          $$ShoppingItemsTableAnnotationComposer,
          $$ShoppingItemsTableCreateCompanionBuilder,
          $$ShoppingItemsTableUpdateCompanionBuilder,
          (
            ShoppingItemRow,
            BaseReferences<_$AppDatabase, $ShoppingItemsTable, ShoppingItemRow>,
          ),
          ShoppingItemRow,
          PrefetchHooks Function()
        > {
  $$ShoppingItemsTableTableManager(_$AppDatabase db, $ShoppingItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShoppingItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShoppingItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShoppingItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<bool> checked = const Value.absent(),
                Value<String?> sourceDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShoppingItemsCompanion(
                id: id,
                schemaVersion: schemaVersion,
                name: name,
                amount: amount,
                unit: unit,
                checked: checked,
                sourceDate: sourceDate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<int> schemaVersion = const Value.absent(),
                required String name,
                required double amount,
                required String unit,
                Value<bool> checked = const Value.absent(),
                Value<String?> sourceDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShoppingItemsCompanion.insert(
                id: id,
                schemaVersion: schemaVersion,
                name: name,
                amount: amount,
                unit: unit,
                checked: checked,
                sourceDate: sourceDate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShoppingItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShoppingItemsTable,
      ShoppingItemRow,
      $$ShoppingItemsTableFilterComposer,
      $$ShoppingItemsTableOrderingComposer,
      $$ShoppingItemsTableAnnotationComposer,
      $$ShoppingItemsTableCreateCompanionBuilder,
      $$ShoppingItemsTableUpdateCompanionBuilder,
      (
        ShoppingItemRow,
        BaseReferences<_$AppDatabase, $ShoppingItemsTable, ShoppingItemRow>,
      ),
      ShoppingItemRow,
      PrefetchHooks Function()
    >;
typedef $$ShopClosedWeekdaysTableCreateCompanionBuilder =
    ShopClosedWeekdaysCompanion Function({Value<int> weekday});
typedef $$ShopClosedWeekdaysTableUpdateCompanionBuilder =
    ShopClosedWeekdaysCompanion Function({Value<int> weekday});

class $$ShopClosedWeekdaysTableFilterComposer
    extends Composer<_$AppDatabase, $ShopClosedWeekdaysTable> {
  $$ShopClosedWeekdaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShopClosedWeekdaysTableOrderingComposer
    extends Composer<_$AppDatabase, $ShopClosedWeekdaysTable> {
  $$ShopClosedWeekdaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShopClosedWeekdaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShopClosedWeekdaysTable> {
  $$ShopClosedWeekdaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);
}

class $$ShopClosedWeekdaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShopClosedWeekdaysTable,
          ShopClosedWeekdayRow,
          $$ShopClosedWeekdaysTableFilterComposer,
          $$ShopClosedWeekdaysTableOrderingComposer,
          $$ShopClosedWeekdaysTableAnnotationComposer,
          $$ShopClosedWeekdaysTableCreateCompanionBuilder,
          $$ShopClosedWeekdaysTableUpdateCompanionBuilder,
          (
            ShopClosedWeekdayRow,
            BaseReferences<
              _$AppDatabase,
              $ShopClosedWeekdaysTable,
              ShopClosedWeekdayRow
            >,
          ),
          ShopClosedWeekdayRow,
          PrefetchHooks Function()
        > {
  $$ShopClosedWeekdaysTableTableManager(
    _$AppDatabase db,
    $ShopClosedWeekdaysTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShopClosedWeekdaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShopClosedWeekdaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShopClosedWeekdaysTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({Value<int> weekday = const Value.absent()}) =>
                  ShopClosedWeekdaysCompanion(weekday: weekday),
          createCompanionCallback:
              ({Value<int> weekday = const Value.absent()}) =>
                  ShopClosedWeekdaysCompanion.insert(weekday: weekday),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShopClosedWeekdaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShopClosedWeekdaysTable,
      ShopClosedWeekdayRow,
      $$ShopClosedWeekdaysTableFilterComposer,
      $$ShopClosedWeekdaysTableOrderingComposer,
      $$ShopClosedWeekdaysTableAnnotationComposer,
      $$ShopClosedWeekdaysTableCreateCompanionBuilder,
      $$ShopClosedWeekdaysTableUpdateCompanionBuilder,
      (
        ShopClosedWeekdayRow,
        BaseReferences<
          _$AppDatabase,
          $ShopClosedWeekdaysTable,
          ShopClosedWeekdayRow
        >,
      ),
      ShopClosedWeekdayRow,
      PrefetchHooks Function()
    >;
typedef $$ShopClosedDatesTableCreateCompanionBuilder =
    ShopClosedDatesCompanion Function({
      required String id,
      required String date,
      Value<String?> name,
      Value<int> rowid,
    });
typedef $$ShopClosedDatesTableUpdateCompanionBuilder =
    ShopClosedDatesCompanion Function({
      Value<String> id,
      Value<String> date,
      Value<String?> name,
      Value<int> rowid,
    });

class $$ShopClosedDatesTableFilterComposer
    extends Composer<_$AppDatabase, $ShopClosedDatesTable> {
  $$ShopClosedDatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShopClosedDatesTableOrderingComposer
    extends Composer<_$AppDatabase, $ShopClosedDatesTable> {
  $$ShopClosedDatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShopClosedDatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShopClosedDatesTable> {
  $$ShopClosedDatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);
}

class $$ShopClosedDatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShopClosedDatesTable,
          ShopClosedDateRow,
          $$ShopClosedDatesTableFilterComposer,
          $$ShopClosedDatesTableOrderingComposer,
          $$ShopClosedDatesTableAnnotationComposer,
          $$ShopClosedDatesTableCreateCompanionBuilder,
          $$ShopClosedDatesTableUpdateCompanionBuilder,
          (
            ShopClosedDateRow,
            BaseReferences<
              _$AppDatabase,
              $ShopClosedDatesTable,
              ShopClosedDateRow
            >,
          ),
          ShopClosedDateRow,
          PrefetchHooks Function()
        > {
  $$ShopClosedDatesTableTableManager(
    _$AppDatabase db,
    $ShopClosedDatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShopClosedDatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShopClosedDatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShopClosedDatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShopClosedDatesCompanion(
                id: id,
                date: date,
                name: name,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String date,
                Value<String?> name = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShopClosedDatesCompanion.insert(
                id: id,
                date: date,
                name: name,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShopClosedDatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShopClosedDatesTable,
      ShopClosedDateRow,
      $$ShopClosedDatesTableFilterComposer,
      $$ShopClosedDatesTableOrderingComposer,
      $$ShopClosedDatesTableAnnotationComposer,
      $$ShopClosedDatesTableCreateCompanionBuilder,
      $$ShopClosedDatesTableUpdateCompanionBuilder,
      (
        ShopClosedDateRow,
        BaseReferences<_$AppDatabase, $ShopClosedDatesTable, ShopClosedDateRow>,
      ),
      ShopClosedDateRow,
      PrefetchHooks Function()
    >;
typedef $$InventoryItemsTableCreateCompanionBuilder =
    InventoryItemsCompanion Function({
      required String id,
      Value<int> schemaVersion,
      required String name,
      required double amount,
      required String unit,
      Value<String> note,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$InventoryItemsTableUpdateCompanionBuilder =
    InventoryItemsCompanion Function({
      Value<String> id,
      Value<int> schemaVersion,
      Value<String> name,
      Value<double> amount,
      Value<String> unit,
      Value<String> note,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$InventoryItemsTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryItemsTable> {
  $$InventoryItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InventoryItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryItemsTable> {
  $$InventoryItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InventoryItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryItemsTable> {
  $$InventoryItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$InventoryItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InventoryItemsTable,
          InventoryItemRow,
          $$InventoryItemsTableFilterComposer,
          $$InventoryItemsTableOrderingComposer,
          $$InventoryItemsTableAnnotationComposer,
          $$InventoryItemsTableCreateCompanionBuilder,
          $$InventoryItemsTableUpdateCompanionBuilder,
          (
            InventoryItemRow,
            BaseReferences<
              _$AppDatabase,
              $InventoryItemsTable,
              InventoryItemRow
            >,
          ),
          InventoryItemRow,
          PrefetchHooks Function()
        > {
  $$InventoryItemsTableTableManager(
    _$AppDatabase db,
    $InventoryItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InventoryItemsCompanion(
                id: id,
                schemaVersion: schemaVersion,
                name: name,
                amount: amount,
                unit: unit,
                note: note,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<int> schemaVersion = const Value.absent(),
                required String name,
                required double amount,
                required String unit,
                Value<String> note = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => InventoryItemsCompanion.insert(
                id: id,
                schemaVersion: schemaVersion,
                name: name,
                amount: amount,
                unit: unit,
                note: note,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InventoryItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InventoryItemsTable,
      InventoryItemRow,
      $$InventoryItemsTableFilterComposer,
      $$InventoryItemsTableOrderingComposer,
      $$InventoryItemsTableAnnotationComposer,
      $$InventoryItemsTableCreateCompanionBuilder,
      $$InventoryItemsTableUpdateCompanionBuilder,
      (
        InventoryItemRow,
        BaseReferences<_$AppDatabase, $InventoryItemsTable, InventoryItemRow>,
      ),
      InventoryItemRow,
      PrefetchHooks Function()
    >;
typedef $$MealEndTimesTableCreateCompanionBuilder =
    MealEndTimesCompanion Function({
      required String slot,
      required int hour,
      required int minute,
      Value<int> rowid,
    });
typedef $$MealEndTimesTableUpdateCompanionBuilder =
    MealEndTimesCompanion Function({
      Value<String> slot,
      Value<int> hour,
      Value<int> minute,
      Value<int> rowid,
    });

class $$MealEndTimesTableFilterComposer
    extends Composer<_$AppDatabase, $MealEndTimesTable> {
  $$MealEndTimesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MealEndTimesTableOrderingComposer
    extends Composer<_$AppDatabase, $MealEndTimesTable> {
  $$MealEndTimesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MealEndTimesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealEndTimesTable> {
  $$MealEndTimesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  GeneratedColumn<int> get hour =>
      $composableBuilder(column: $table.hour, builder: (column) => column);

  GeneratedColumn<int> get minute =>
      $composableBuilder(column: $table.minute, builder: (column) => column);
}

class $$MealEndTimesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealEndTimesTable,
          MealEndTimeRow,
          $$MealEndTimesTableFilterComposer,
          $$MealEndTimesTableOrderingComposer,
          $$MealEndTimesTableAnnotationComposer,
          $$MealEndTimesTableCreateCompanionBuilder,
          $$MealEndTimesTableUpdateCompanionBuilder,
          (
            MealEndTimeRow,
            BaseReferences<_$AppDatabase, $MealEndTimesTable, MealEndTimeRow>,
          ),
          MealEndTimeRow,
          PrefetchHooks Function()
        > {
  $$MealEndTimesTableTableManager(_$AppDatabase db, $MealEndTimesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealEndTimesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealEndTimesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealEndTimesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> slot = const Value.absent(),
                Value<int> hour = const Value.absent(),
                Value<int> minute = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealEndTimesCompanion(
                slot: slot,
                hour: hour,
                minute: minute,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String slot,
                required int hour,
                required int minute,
                Value<int> rowid = const Value.absent(),
              }) => MealEndTimesCompanion.insert(
                slot: slot,
                hour: hour,
                minute: minute,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MealEndTimesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealEndTimesTable,
      MealEndTimeRow,
      $$MealEndTimesTableFilterComposer,
      $$MealEndTimesTableOrderingComposer,
      $$MealEndTimesTableAnnotationComposer,
      $$MealEndTimesTableCreateCompanionBuilder,
      $$MealEndTimesTableUpdateCompanionBuilder,
      (
        MealEndTimeRow,
        BaseReferences<_$AppDatabase, $MealEndTimesTable, MealEndTimeRow>,
      ),
      MealEndTimeRow,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSettingRow,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSettingRow,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
          ),
          AppSettingRow,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSettingRow,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSettingRow,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
      ),
      AppSettingRow,
      PrefetchHooks Function()
    >;
typedef $$GeneratorSettingsTablesTableCreateCompanionBuilder =
    GeneratorSettingsTablesCompanion Function({
      Value<int> id,
      required int repetitionWindowDays,
    });
typedef $$GeneratorSettingsTablesTableUpdateCompanionBuilder =
    GeneratorSettingsTablesCompanion Function({
      Value<int> id,
      Value<int> repetitionWindowDays,
    });

class $$GeneratorSettingsTablesTableFilterComposer
    extends Composer<_$AppDatabase, $GeneratorSettingsTablesTable> {
  $$GeneratorSettingsTablesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repetitionWindowDays => $composableBuilder(
    column: $table.repetitionWindowDays,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GeneratorSettingsTablesTableOrderingComposer
    extends Composer<_$AppDatabase, $GeneratorSettingsTablesTable> {
  $$GeneratorSettingsTablesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repetitionWindowDays => $composableBuilder(
    column: $table.repetitionWindowDays,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GeneratorSettingsTablesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GeneratorSettingsTablesTable> {
  $$GeneratorSettingsTablesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get repetitionWindowDays => $composableBuilder(
    column: $table.repetitionWindowDays,
    builder: (column) => column,
  );
}

class $$GeneratorSettingsTablesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GeneratorSettingsTablesTable,
          GeneratorSettingRow,
          $$GeneratorSettingsTablesTableFilterComposer,
          $$GeneratorSettingsTablesTableOrderingComposer,
          $$GeneratorSettingsTablesTableAnnotationComposer,
          $$GeneratorSettingsTablesTableCreateCompanionBuilder,
          $$GeneratorSettingsTablesTableUpdateCompanionBuilder,
          (
            GeneratorSettingRow,
            BaseReferences<
              _$AppDatabase,
              $GeneratorSettingsTablesTable,
              GeneratorSettingRow
            >,
          ),
          GeneratorSettingRow,
          PrefetchHooks Function()
        > {
  $$GeneratorSettingsTablesTableTableManager(
    _$AppDatabase db,
    $GeneratorSettingsTablesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GeneratorSettingsTablesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$GeneratorSettingsTablesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$GeneratorSettingsTablesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> repetitionWindowDays = const Value.absent(),
              }) => GeneratorSettingsTablesCompanion(
                id: id,
                repetitionWindowDays: repetitionWindowDays,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int repetitionWindowDays,
              }) => GeneratorSettingsTablesCompanion.insert(
                id: id,
                repetitionWindowDays: repetitionWindowDays,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GeneratorSettingsTablesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GeneratorSettingsTablesTable,
      GeneratorSettingRow,
      $$GeneratorSettingsTablesTableFilterComposer,
      $$GeneratorSettingsTablesTableOrderingComposer,
      $$GeneratorSettingsTablesTableAnnotationComposer,
      $$GeneratorSettingsTablesTableCreateCompanionBuilder,
      $$GeneratorSettingsTablesTableUpdateCompanionBuilder,
      (
        GeneratorSettingRow,
        BaseReferences<
          _$AppDatabase,
          $GeneratorSettingsTablesTable,
          GeneratorSettingRow
        >,
      ),
      GeneratorSettingRow,
      PrefetchHooks Function()
    >;
typedef $$GeneratorDayProfilesTablesTableCreateCompanionBuilder =
    GeneratorDayProfilesTablesCompanion Function({
      Value<int> weekday,
      required String mode,
      Value<String> lunchRolesJson,
      Value<String> dinnerRolesJson,
    });
typedef $$GeneratorDayProfilesTablesTableUpdateCompanionBuilder =
    GeneratorDayProfilesTablesCompanion Function({
      Value<int> weekday,
      Value<String> mode,
      Value<String> lunchRolesJson,
      Value<String> dinnerRolesJson,
    });

class $$GeneratorDayProfilesTablesTableFilterComposer
    extends Composer<_$AppDatabase, $GeneratorDayProfilesTablesTable> {
  $$GeneratorDayProfilesTablesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lunchRolesJson => $composableBuilder(
    column: $table.lunchRolesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dinnerRolesJson => $composableBuilder(
    column: $table.dinnerRolesJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GeneratorDayProfilesTablesTableOrderingComposer
    extends Composer<_$AppDatabase, $GeneratorDayProfilesTablesTable> {
  $$GeneratorDayProfilesTablesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lunchRolesJson => $composableBuilder(
    column: $table.lunchRolesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dinnerRolesJson => $composableBuilder(
    column: $table.dinnerRolesJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GeneratorDayProfilesTablesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GeneratorDayProfilesTablesTable> {
  $$GeneratorDayProfilesTablesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get lunchRolesJson => $composableBuilder(
    column: $table.lunchRolesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dinnerRolesJson => $composableBuilder(
    column: $table.dinnerRolesJson,
    builder: (column) => column,
  );
}

class $$GeneratorDayProfilesTablesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GeneratorDayProfilesTablesTable,
          GeneratorDayProfileRow,
          $$GeneratorDayProfilesTablesTableFilterComposer,
          $$GeneratorDayProfilesTablesTableOrderingComposer,
          $$GeneratorDayProfilesTablesTableAnnotationComposer,
          $$GeneratorDayProfilesTablesTableCreateCompanionBuilder,
          $$GeneratorDayProfilesTablesTableUpdateCompanionBuilder,
          (
            GeneratorDayProfileRow,
            BaseReferences<
              _$AppDatabase,
              $GeneratorDayProfilesTablesTable,
              GeneratorDayProfileRow
            >,
          ),
          GeneratorDayProfileRow,
          PrefetchHooks Function()
        > {
  $$GeneratorDayProfilesTablesTableTableManager(
    _$AppDatabase db,
    $GeneratorDayProfilesTablesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GeneratorDayProfilesTablesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$GeneratorDayProfilesTablesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$GeneratorDayProfilesTablesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> weekday = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String> lunchRolesJson = const Value.absent(),
                Value<String> dinnerRolesJson = const Value.absent(),
              }) => GeneratorDayProfilesTablesCompanion(
                weekday: weekday,
                mode: mode,
                lunchRolesJson: lunchRolesJson,
                dinnerRolesJson: dinnerRolesJson,
              ),
          createCompanionCallback:
              ({
                Value<int> weekday = const Value.absent(),
                required String mode,
                Value<String> lunchRolesJson = const Value.absent(),
                Value<String> dinnerRolesJson = const Value.absent(),
              }) => GeneratorDayProfilesTablesCompanion.insert(
                weekday: weekday,
                mode: mode,
                lunchRolesJson: lunchRolesJson,
                dinnerRolesJson: dinnerRolesJson,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GeneratorDayProfilesTablesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GeneratorDayProfilesTablesTable,
      GeneratorDayProfileRow,
      $$GeneratorDayProfilesTablesTableFilterComposer,
      $$GeneratorDayProfilesTablesTableOrderingComposer,
      $$GeneratorDayProfilesTablesTableAnnotationComposer,
      $$GeneratorDayProfilesTablesTableCreateCompanionBuilder,
      $$GeneratorDayProfilesTablesTableUpdateCompanionBuilder,
      (
        GeneratorDayProfileRow,
        BaseReferences<
          _$AppDatabase,
          $GeneratorDayProfilesTablesTable,
          GeneratorDayProfileRow
        >,
      ),
      GeneratorDayProfileRow,
      PrefetchHooks Function()
    >;
typedef $$GeneratorTemplatesTablesTableCreateCompanionBuilder =
    GeneratorTemplatesTablesCompanion Function({
      Value<int> id,
      required int weekday,
      required String slot,
      required String recipeId,
    });
typedef $$GeneratorTemplatesTablesTableUpdateCompanionBuilder =
    GeneratorTemplatesTablesCompanion Function({
      Value<int> id,
      Value<int> weekday,
      Value<String> slot,
      Value<String> recipeId,
    });

class $$GeneratorTemplatesTablesTableFilterComposer
    extends Composer<_$AppDatabase, $GeneratorTemplatesTablesTable> {
  $$GeneratorTemplatesTablesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GeneratorTemplatesTablesTableOrderingComposer
    extends Composer<_$AppDatabase, $GeneratorTemplatesTablesTable> {
  $$GeneratorTemplatesTablesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GeneratorTemplatesTablesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GeneratorTemplatesTablesTable> {
  $$GeneratorTemplatesTablesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);

  GeneratedColumn<String> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  GeneratedColumn<String> get recipeId =>
      $composableBuilder(column: $table.recipeId, builder: (column) => column);
}

class $$GeneratorTemplatesTablesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GeneratorTemplatesTablesTable,
          GeneratorTemplateRow,
          $$GeneratorTemplatesTablesTableFilterComposer,
          $$GeneratorTemplatesTablesTableOrderingComposer,
          $$GeneratorTemplatesTablesTableAnnotationComposer,
          $$GeneratorTemplatesTablesTableCreateCompanionBuilder,
          $$GeneratorTemplatesTablesTableUpdateCompanionBuilder,
          (
            GeneratorTemplateRow,
            BaseReferences<
              _$AppDatabase,
              $GeneratorTemplatesTablesTable,
              GeneratorTemplateRow
            >,
          ),
          GeneratorTemplateRow,
          PrefetchHooks Function()
        > {
  $$GeneratorTemplatesTablesTableTableManager(
    _$AppDatabase db,
    $GeneratorTemplatesTablesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GeneratorTemplatesTablesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$GeneratorTemplatesTablesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$GeneratorTemplatesTablesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> weekday = const Value.absent(),
                Value<String> slot = const Value.absent(),
                Value<String> recipeId = const Value.absent(),
              }) => GeneratorTemplatesTablesCompanion(
                id: id,
                weekday: weekday,
                slot: slot,
                recipeId: recipeId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int weekday,
                required String slot,
                required String recipeId,
              }) => GeneratorTemplatesTablesCompanion.insert(
                id: id,
                weekday: weekday,
                slot: slot,
                recipeId: recipeId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GeneratorTemplatesTablesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GeneratorTemplatesTablesTable,
      GeneratorTemplateRow,
      $$GeneratorTemplatesTablesTableFilterComposer,
      $$GeneratorTemplatesTablesTableOrderingComposer,
      $$GeneratorTemplatesTablesTableAnnotationComposer,
      $$GeneratorTemplatesTablesTableCreateCompanionBuilder,
      $$GeneratorTemplatesTablesTableUpdateCompanionBuilder,
      (
        GeneratorTemplateRow,
        BaseReferences<
          _$AppDatabase,
          $GeneratorTemplatesTablesTable,
          GeneratorTemplateRow
        >,
      ),
      GeneratorTemplateRow,
      PrefetchHooks Function()
    >;
typedef $$StaplesTableCreateCompanionBuilder =
    StaplesCompanion Function({
      required String id,
      required String normalizedName,
      required String displayName,
      Value<String> status,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$StaplesTableUpdateCompanionBuilder =
    StaplesCompanion Function({
      Value<String> id,
      Value<String> normalizedName,
      Value<String> displayName,
      Value<String> status,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$StaplesTableFilterComposer
    extends Composer<_$AppDatabase, $StaplesTable> {
  $$StaplesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StaplesTableOrderingComposer
    extends Composer<_$AppDatabase, $StaplesTable> {
  $$StaplesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StaplesTableAnnotationComposer
    extends Composer<_$AppDatabase, $StaplesTable> {
  $$StaplesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$StaplesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StaplesTable,
          StapleRow,
          $$StaplesTableFilterComposer,
          $$StaplesTableOrderingComposer,
          $$StaplesTableAnnotationComposer,
          $$StaplesTableCreateCompanionBuilder,
          $$StaplesTableUpdateCompanionBuilder,
          (StapleRow, BaseReferences<_$AppDatabase, $StaplesTable, StapleRow>),
          StapleRow,
          PrefetchHooks Function()
        > {
  $$StaplesTableTableManager(_$AppDatabase db, $StaplesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StaplesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StaplesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StaplesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> normalizedName = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StaplesCompanion(
                id: id,
                normalizedName: normalizedName,
                displayName: displayName,
                status: status,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String normalizedName,
                required String displayName,
                Value<String> status = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => StaplesCompanion.insert(
                id: id,
                normalizedName: normalizedName,
                displayName: displayName,
                status: status,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StaplesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StaplesTable,
      StapleRow,
      $$StaplesTableFilterComposer,
      $$StaplesTableOrderingComposer,
      $$StaplesTableAnnotationComposer,
      $$StaplesTableCreateCompanionBuilder,
      $$StaplesTableUpdateCompanionBuilder,
      (StapleRow, BaseReferences<_$AppDatabase, $StaplesTable, StapleRow>),
      StapleRow,
      PrefetchHooks Function()
    >;
typedef $$ManualShoppingItemsTableCreateCompanionBuilder =
    ManualShoppingItemsCompanion Function({
      required String id,
      required String name,
      Value<double?> amount,
      Value<String?> unit,
      Value<String> note,
      required DateTime createdAt,
      Value<bool> checked,
      Value<int> rowid,
    });
typedef $$ManualShoppingItemsTableUpdateCompanionBuilder =
    ManualShoppingItemsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<double?> amount,
      Value<String?> unit,
      Value<String> note,
      Value<DateTime> createdAt,
      Value<bool> checked,
      Value<int> rowid,
    });

class $$ManualShoppingItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ManualShoppingItemsTable> {
  $$ManualShoppingItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get checked => $composableBuilder(
    column: $table.checked,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ManualShoppingItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ManualShoppingItemsTable> {
  $$ManualShoppingItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get checked => $composableBuilder(
    column: $table.checked,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ManualShoppingItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ManualShoppingItemsTable> {
  $$ManualShoppingItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get checked =>
      $composableBuilder(column: $table.checked, builder: (column) => column);
}

class $$ManualShoppingItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ManualShoppingItemsTable,
          ManualShoppingItemRow,
          $$ManualShoppingItemsTableFilterComposer,
          $$ManualShoppingItemsTableOrderingComposer,
          $$ManualShoppingItemsTableAnnotationComposer,
          $$ManualShoppingItemsTableCreateCompanionBuilder,
          $$ManualShoppingItemsTableUpdateCompanionBuilder,
          (
            ManualShoppingItemRow,
            BaseReferences<
              _$AppDatabase,
              $ManualShoppingItemsTable,
              ManualShoppingItemRow
            >,
          ),
          ManualShoppingItemRow,
          PrefetchHooks Function()
        > {
  $$ManualShoppingItemsTableTableManager(
    _$AppDatabase db,
    $ManualShoppingItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ManualShoppingItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ManualShoppingItemsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ManualShoppingItemsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> checked = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ManualShoppingItemsCompanion(
                id: id,
                name: name,
                amount: amount,
                unit: unit,
                note: note,
                createdAt: createdAt,
                checked: checked,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<double?> amount = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<String> note = const Value.absent(),
                required DateTime createdAt,
                Value<bool> checked = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ManualShoppingItemsCompanion.insert(
                id: id,
                name: name,
                amount: amount,
                unit: unit,
                note: note,
                createdAt: createdAt,
                checked: checked,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ManualShoppingItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ManualShoppingItemsTable,
      ManualShoppingItemRow,
      $$ManualShoppingItemsTableFilterComposer,
      $$ManualShoppingItemsTableOrderingComposer,
      $$ManualShoppingItemsTableAnnotationComposer,
      $$ManualShoppingItemsTableCreateCompanionBuilder,
      $$ManualShoppingItemsTableUpdateCompanionBuilder,
      (
        ManualShoppingItemRow,
        BaseReferences<
          _$AppDatabase,
          $ManualShoppingItemsTable,
          ManualShoppingItemRow
        >,
      ),
      ManualShoppingItemRow,
      PrefetchHooks Function()
    >;
typedef $$PerishableProfilesTableCreateCompanionBuilder =
    PerishableProfilesCompanion Function({
      required String normalizedName,
      required String displayName,
      required int defaultUsableDays,
      Value<int?> defaultFreshDays,
      Value<int> rowid,
    });
typedef $$PerishableProfilesTableUpdateCompanionBuilder =
    PerishableProfilesCompanion Function({
      Value<String> normalizedName,
      Value<String> displayName,
      Value<int> defaultUsableDays,
      Value<int?> defaultFreshDays,
      Value<int> rowid,
    });

class $$PerishableProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $PerishableProfilesTable> {
  $$PerishableProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultUsableDays => $composableBuilder(
    column: $table.defaultUsableDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultFreshDays => $composableBuilder(
    column: $table.defaultFreshDays,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PerishableProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $PerishableProfilesTable> {
  $$PerishableProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultUsableDays => $composableBuilder(
    column: $table.defaultUsableDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultFreshDays => $composableBuilder(
    column: $table.defaultFreshDays,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PerishableProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PerishableProfilesTable> {
  $$PerishableProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultUsableDays => $composableBuilder(
    column: $table.defaultUsableDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultFreshDays => $composableBuilder(
    column: $table.defaultFreshDays,
    builder: (column) => column,
  );
}

class $$PerishableProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PerishableProfilesTable,
          PerishableProfileRow,
          $$PerishableProfilesTableFilterComposer,
          $$PerishableProfilesTableOrderingComposer,
          $$PerishableProfilesTableAnnotationComposer,
          $$PerishableProfilesTableCreateCompanionBuilder,
          $$PerishableProfilesTableUpdateCompanionBuilder,
          (
            PerishableProfileRow,
            BaseReferences<
              _$AppDatabase,
              $PerishableProfilesTable,
              PerishableProfileRow
            >,
          ),
          PerishableProfileRow,
          PrefetchHooks Function()
        > {
  $$PerishableProfilesTableTableManager(
    _$AppDatabase db,
    $PerishableProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PerishableProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PerishableProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PerishableProfilesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> normalizedName = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<int> defaultUsableDays = const Value.absent(),
                Value<int?> defaultFreshDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PerishableProfilesCompanion(
                normalizedName: normalizedName,
                displayName: displayName,
                defaultUsableDays: defaultUsableDays,
                defaultFreshDays: defaultFreshDays,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String normalizedName,
                required String displayName,
                required int defaultUsableDays,
                Value<int?> defaultFreshDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PerishableProfilesCompanion.insert(
                normalizedName: normalizedName,
                displayName: displayName,
                defaultUsableDays: defaultUsableDays,
                defaultFreshDays: defaultFreshDays,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PerishableProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PerishableProfilesTable,
      PerishableProfileRow,
      $$PerishableProfilesTableFilterComposer,
      $$PerishableProfilesTableOrderingComposer,
      $$PerishableProfilesTableAnnotationComposer,
      $$PerishableProfilesTableCreateCompanionBuilder,
      $$PerishableProfilesTableUpdateCompanionBuilder,
      (
        PerishableProfileRow,
        BaseReferences<
          _$AppDatabase,
          $PerishableProfilesTable,
          PerishableProfileRow
        >,
      ),
      PerishableProfileRow,
      PrefetchHooks Function()
    >;
typedef $$InventoryLotsTableCreateCompanionBuilder =
    InventoryLotsCompanion Function({
      required String id,
      required String normalizedName,
      required String displayName,
      required double amount,
      required String unit,
      required DateTime boughtOn,
      Value<DateTime?> freshUntil,
      required DateTime usableUntil,
      Value<String> note,
      Value<int> rowid,
    });
typedef $$InventoryLotsTableUpdateCompanionBuilder =
    InventoryLotsCompanion Function({
      Value<String> id,
      Value<String> normalizedName,
      Value<String> displayName,
      Value<double> amount,
      Value<String> unit,
      Value<DateTime> boughtOn,
      Value<DateTime?> freshUntil,
      Value<DateTime> usableUntil,
      Value<String> note,
      Value<int> rowid,
    });

class $$InventoryLotsTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryLotsTable> {
  $$InventoryLotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get boughtOn => $composableBuilder(
    column: $table.boughtOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get freshUntil => $composableBuilder(
    column: $table.freshUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get usableUntil => $composableBuilder(
    column: $table.usableUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InventoryLotsTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryLotsTable> {
  $$InventoryLotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get boughtOn => $composableBuilder(
    column: $table.boughtOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get freshUntil => $composableBuilder(
    column: $table.freshUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get usableUntil => $composableBuilder(
    column: $table.usableUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InventoryLotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryLotsTable> {
  $$InventoryLotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<DateTime> get boughtOn =>
      $composableBuilder(column: $table.boughtOn, builder: (column) => column);

  GeneratedColumn<DateTime> get freshUntil => $composableBuilder(
    column: $table.freshUntil,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get usableUntil => $composableBuilder(
    column: $table.usableUntil,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$InventoryLotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InventoryLotsTable,
          InventoryLotRow,
          $$InventoryLotsTableFilterComposer,
          $$InventoryLotsTableOrderingComposer,
          $$InventoryLotsTableAnnotationComposer,
          $$InventoryLotsTableCreateCompanionBuilder,
          $$InventoryLotsTableUpdateCompanionBuilder,
          (
            InventoryLotRow,
            BaseReferences<_$AppDatabase, $InventoryLotsTable, InventoryLotRow>,
          ),
          InventoryLotRow,
          PrefetchHooks Function()
        > {
  $$InventoryLotsTableTableManager(_$AppDatabase db, $InventoryLotsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryLotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryLotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryLotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> normalizedName = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<DateTime> boughtOn = const Value.absent(),
                Value<DateTime?> freshUntil = const Value.absent(),
                Value<DateTime> usableUntil = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InventoryLotsCompanion(
                id: id,
                normalizedName: normalizedName,
                displayName: displayName,
                amount: amount,
                unit: unit,
                boughtOn: boughtOn,
                freshUntil: freshUntil,
                usableUntil: usableUntil,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String normalizedName,
                required String displayName,
                required double amount,
                required String unit,
                required DateTime boughtOn,
                Value<DateTime?> freshUntil = const Value.absent(),
                required DateTime usableUntil,
                Value<String> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InventoryLotsCompanion.insert(
                id: id,
                normalizedName: normalizedName,
                displayName: displayName,
                amount: amount,
                unit: unit,
                boughtOn: boughtOn,
                freshUntil: freshUntil,
                usableUntil: usableUntil,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InventoryLotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InventoryLotsTable,
      InventoryLotRow,
      $$InventoryLotsTableFilterComposer,
      $$InventoryLotsTableOrderingComposer,
      $$InventoryLotsTableAnnotationComposer,
      $$InventoryLotsTableCreateCompanionBuilder,
      $$InventoryLotsTableUpdateCompanionBuilder,
      (
        InventoryLotRow,
        BaseReferences<_$AppDatabase, $InventoryLotsTable, InventoryLotRow>,
      ),
      InventoryLotRow,
      PrefetchHooks Function()
    >;
typedef $$BatchesTableCreateCompanionBuilder =
    BatchesCompanion Function({
      required String id,
      required String recipeId,
      required DateTime prepDate,
      required DateTime lastEdibleDate,
      Value<int> rowid,
    });
typedef $$BatchesTableUpdateCompanionBuilder =
    BatchesCompanion Function({
      Value<String> id,
      Value<String> recipeId,
      Value<DateTime> prepDate,
      Value<DateTime> lastEdibleDate,
      Value<int> rowid,
    });

class $$BatchesTableFilterComposer
    extends Composer<_$AppDatabase, $BatchesTable> {
  $$BatchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get prepDate => $composableBuilder(
    column: $table.prepDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastEdibleDate => $composableBuilder(
    column: $table.lastEdibleDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BatchesTableOrderingComposer
    extends Composer<_$AppDatabase, $BatchesTable> {
  $$BatchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get prepDate => $composableBuilder(
    column: $table.prepDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastEdibleDate => $composableBuilder(
    column: $table.lastEdibleDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BatchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BatchesTable> {
  $$BatchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get recipeId =>
      $composableBuilder(column: $table.recipeId, builder: (column) => column);

  GeneratedColumn<DateTime> get prepDate =>
      $composableBuilder(column: $table.prepDate, builder: (column) => column);

  GeneratedColumn<DateTime> get lastEdibleDate => $composableBuilder(
    column: $table.lastEdibleDate,
    builder: (column) => column,
  );
}

class $$BatchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BatchesTable,
          BatchRow,
          $$BatchesTableFilterComposer,
          $$BatchesTableOrderingComposer,
          $$BatchesTableAnnotationComposer,
          $$BatchesTableCreateCompanionBuilder,
          $$BatchesTableUpdateCompanionBuilder,
          (BatchRow, BaseReferences<_$AppDatabase, $BatchesTable, BatchRow>),
          BatchRow,
          PrefetchHooks Function()
        > {
  $$BatchesTableTableManager(_$AppDatabase db, $BatchesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BatchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BatchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BatchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> recipeId = const Value.absent(),
                Value<DateTime> prepDate = const Value.absent(),
                Value<DateTime> lastEdibleDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BatchesCompanion(
                id: id,
                recipeId: recipeId,
                prepDate: prepDate,
                lastEdibleDate: lastEdibleDate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String recipeId,
                required DateTime prepDate,
                required DateTime lastEdibleDate,
                Value<int> rowid = const Value.absent(),
              }) => BatchesCompanion.insert(
                id: id,
                recipeId: recipeId,
                prepDate: prepDate,
                lastEdibleDate: lastEdibleDate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BatchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BatchesTable,
      BatchRow,
      $$BatchesTableFilterComposer,
      $$BatchesTableOrderingComposer,
      $$BatchesTableAnnotationComposer,
      $$BatchesTableCreateCompanionBuilder,
      $$BatchesTableUpdateCompanionBuilder,
      (BatchRow, BaseReferences<_$AppDatabase, $BatchesTable, BatchRow>),
      BatchRow,
      PrefetchHooks Function()
    >;
typedef $$MealRatingsTableCreateCompanionBuilder =
    MealRatingsCompanion Function({
      required String id,
      required String plannedMealId,
      required String recipeId,
      Value<String?> raterId,
      required int stars,
      Value<String> note,
      required DateTime ratedAt,
      Value<int> rowid,
    });
typedef $$MealRatingsTableUpdateCompanionBuilder =
    MealRatingsCompanion Function({
      Value<String> id,
      Value<String> plannedMealId,
      Value<String> recipeId,
      Value<String?> raterId,
      Value<int> stars,
      Value<String> note,
      Value<DateTime> ratedAt,
      Value<int> rowid,
    });

class $$MealRatingsTableFilterComposer
    extends Composer<_$AppDatabase, $MealRatingsTable> {
  $$MealRatingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plannedMealId => $composableBuilder(
    column: $table.plannedMealId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get raterId => $composableBuilder(
    column: $table.raterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stars => $composableBuilder(
    column: $table.stars,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ratedAt => $composableBuilder(
    column: $table.ratedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MealRatingsTableOrderingComposer
    extends Composer<_$AppDatabase, $MealRatingsTable> {
  $$MealRatingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plannedMealId => $composableBuilder(
    column: $table.plannedMealId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get raterId => $composableBuilder(
    column: $table.raterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stars => $composableBuilder(
    column: $table.stars,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ratedAt => $composableBuilder(
    column: $table.ratedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MealRatingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealRatingsTable> {
  $$MealRatingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get plannedMealId => $composableBuilder(
    column: $table.plannedMealId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recipeId =>
      $composableBuilder(column: $table.recipeId, builder: (column) => column);

  GeneratedColumn<String> get raterId =>
      $composableBuilder(column: $table.raterId, builder: (column) => column);

  GeneratedColumn<int> get stars =>
      $composableBuilder(column: $table.stars, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get ratedAt =>
      $composableBuilder(column: $table.ratedAt, builder: (column) => column);
}

class $$MealRatingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealRatingsTable,
          MealRatingRow,
          $$MealRatingsTableFilterComposer,
          $$MealRatingsTableOrderingComposer,
          $$MealRatingsTableAnnotationComposer,
          $$MealRatingsTableCreateCompanionBuilder,
          $$MealRatingsTableUpdateCompanionBuilder,
          (
            MealRatingRow,
            BaseReferences<_$AppDatabase, $MealRatingsTable, MealRatingRow>,
          ),
          MealRatingRow,
          PrefetchHooks Function()
        > {
  $$MealRatingsTableTableManager(_$AppDatabase db, $MealRatingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealRatingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealRatingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealRatingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> plannedMealId = const Value.absent(),
                Value<String> recipeId = const Value.absent(),
                Value<String?> raterId = const Value.absent(),
                Value<int> stars = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<DateTime> ratedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealRatingsCompanion(
                id: id,
                plannedMealId: plannedMealId,
                recipeId: recipeId,
                raterId: raterId,
                stars: stars,
                note: note,
                ratedAt: ratedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String plannedMealId,
                required String recipeId,
                Value<String?> raterId = const Value.absent(),
                required int stars,
                Value<String> note = const Value.absent(),
                required DateTime ratedAt,
                Value<int> rowid = const Value.absent(),
              }) => MealRatingsCompanion.insert(
                id: id,
                plannedMealId: plannedMealId,
                recipeId: recipeId,
                raterId: raterId,
                stars: stars,
                note: note,
                ratedAt: ratedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MealRatingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealRatingsTable,
      MealRatingRow,
      $$MealRatingsTableFilterComposer,
      $$MealRatingsTableOrderingComposer,
      $$MealRatingsTableAnnotationComposer,
      $$MealRatingsTableCreateCompanionBuilder,
      $$MealRatingsTableUpdateCompanionBuilder,
      (
        MealRatingRow,
        BaseReferences<_$AppDatabase, $MealRatingsTable, MealRatingRow>,
      ),
      MealRatingRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$RecipesTableTableManager get recipes =>
      $$RecipesTableTableManager(_db, _db.recipes);
  $$IngredientsTableTableManager get ingredients =>
      $$IngredientsTableTableManager(_db, _db.ingredients);
  $$RecipeStepsTableTableManager get recipeSteps =>
      $$RecipeStepsTableTableManager(_db, _db.recipeSteps);
  $$PlannedMealsTableTableManager get plannedMeals =>
      $$PlannedMealsTableTableManager(_db, _db.plannedMeals);
  $$ShoppingItemsTableTableManager get shoppingItems =>
      $$ShoppingItemsTableTableManager(_db, _db.shoppingItems);
  $$ShopClosedWeekdaysTableTableManager get shopClosedWeekdays =>
      $$ShopClosedWeekdaysTableTableManager(_db, _db.shopClosedWeekdays);
  $$ShopClosedDatesTableTableManager get shopClosedDates =>
      $$ShopClosedDatesTableTableManager(_db, _db.shopClosedDates);
  $$InventoryItemsTableTableManager get inventoryItems =>
      $$InventoryItemsTableTableManager(_db, _db.inventoryItems);
  $$MealEndTimesTableTableManager get mealEndTimes =>
      $$MealEndTimesTableTableManager(_db, _db.mealEndTimes);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$GeneratorSettingsTablesTableTableManager get generatorSettingsTables =>
      $$GeneratorSettingsTablesTableTableManager(
        _db,
        _db.generatorSettingsTables,
      );
  $$GeneratorDayProfilesTablesTableTableManager
  get generatorDayProfilesTables =>
      $$GeneratorDayProfilesTablesTableTableManager(
        _db,
        _db.generatorDayProfilesTables,
      );
  $$GeneratorTemplatesTablesTableTableManager get generatorTemplatesTables =>
      $$GeneratorTemplatesTablesTableTableManager(
        _db,
        _db.generatorTemplatesTables,
      );
  $$StaplesTableTableManager get staples =>
      $$StaplesTableTableManager(_db, _db.staples);
  $$ManualShoppingItemsTableTableManager get manualShoppingItems =>
      $$ManualShoppingItemsTableTableManager(_db, _db.manualShoppingItems);
  $$PerishableProfilesTableTableManager get perishableProfiles =>
      $$PerishableProfilesTableTableManager(_db, _db.perishableProfiles);
  $$InventoryLotsTableTableManager get inventoryLots =>
      $$InventoryLotsTableTableManager(_db, _db.inventoryLots);
  $$BatchesTableTableManager get batches =>
      $$BatchesTableTableManager(_db, _db.batches);
  $$MealRatingsTableTableManager get mealRatings =>
      $$MealRatingsTableTableManager(_db, _db.mealRatings);
}
