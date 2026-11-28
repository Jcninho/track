// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FoodsTableTable extends FoodsTable
    with TableInfo<$FoodsTableTable, FoodsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kcalPer100gMeta = const VerificationMeta(
    'kcalPer100g',
  );
  @override
  late final GeneratedColumn<double> kcalPer100g = GeneratedColumn<double>(
    'kcal_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinPer100gMeta = const VerificationMeta(
    'proteinPer100g',
  );
  @override
  late final GeneratedColumn<double> proteinPer100g = GeneratedColumn<double>(
    'protein_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carbsPer100gMeta = const VerificationMeta(
    'carbsPer100g',
  );
  @override
  late final GeneratedColumn<double> carbsPer100g = GeneratedColumn<double>(
    'carbs_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fatPer100gMeta = const VerificationMeta(
    'fatPer100g',
  );
  @override
  late final GeneratedColumn<double> fatPer100g = GeneratedColumn<double>(
    'fat_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    kcalPer100g,
    proteinPer100g,
    carbsPer100g,
    fatPer100g,
    category,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'foods';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('kcal_per100g')) {
      context.handle(
        _kcalPer100gMeta,
        kcalPer100g.isAcceptableOrUnknown(
          data['kcal_per100g']!,
          _kcalPer100gMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_kcalPer100gMeta);
    }
    if (data.containsKey('protein_per100g')) {
      context.handle(
        _proteinPer100gMeta,
        proteinPer100g.isAcceptableOrUnknown(
          data['protein_per100g']!,
          _proteinPer100gMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_proteinPer100gMeta);
    }
    if (data.containsKey('carbs_per100g')) {
      context.handle(
        _carbsPer100gMeta,
        carbsPer100g.isAcceptableOrUnknown(
          data['carbs_per100g']!,
          _carbsPer100gMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_carbsPer100gMeta);
    }
    if (data.containsKey('fat_per100g')) {
      context.handle(
        _fatPer100gMeta,
        fatPer100g.isAcceptableOrUnknown(data['fat_per100g']!, _fatPer100gMeta),
      );
    } else if (isInserting) {
      context.missing(_fatPer100gMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      kcalPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal_per100g'],
      )!,
      proteinPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_per100g'],
      )!,
      carbsPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs_per100g'],
      )!,
      fatPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_per100g'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
    );
  }

  @override
  $FoodsTableTable createAlias(String alias) {
    return $FoodsTableTable(attachedDatabase, alias);
  }
}

class FoodsTableData extends DataClass implements Insertable<FoodsTableData> {
  final int id;
  final String name;
  final double kcalPer100g;
  final double proteinPer100g;
  final double carbsPer100g;
  final double fatPer100g;
  final String category;
  const FoodsTableData({
    required this.id,
    required this.name,
    required this.kcalPer100g,
    required this.proteinPer100g,
    required this.carbsPer100g,
    required this.fatPer100g,
    required this.category,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['kcal_per100g'] = Variable<double>(kcalPer100g);
    map['protein_per100g'] = Variable<double>(proteinPer100g);
    map['carbs_per100g'] = Variable<double>(carbsPer100g);
    map['fat_per100g'] = Variable<double>(fatPer100g);
    map['category'] = Variable<String>(category);
    return map;
  }

  FoodsTableCompanion toCompanion(bool nullToAbsent) {
    return FoodsTableCompanion(
      id: Value(id),
      name: Value(name),
      kcalPer100g: Value(kcalPer100g),
      proteinPer100g: Value(proteinPer100g),
      carbsPer100g: Value(carbsPer100g),
      fatPer100g: Value(fatPer100g),
      category: Value(category),
    );
  }

  factory FoodsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodsTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      kcalPer100g: serializer.fromJson<double>(json['kcalPer100g']),
      proteinPer100g: serializer.fromJson<double>(json['proteinPer100g']),
      carbsPer100g: serializer.fromJson<double>(json['carbsPer100g']),
      fatPer100g: serializer.fromJson<double>(json['fatPer100g']),
      category: serializer.fromJson<String>(json['category']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'kcalPer100g': serializer.toJson<double>(kcalPer100g),
      'proteinPer100g': serializer.toJson<double>(proteinPer100g),
      'carbsPer100g': serializer.toJson<double>(carbsPer100g),
      'fatPer100g': serializer.toJson<double>(fatPer100g),
      'category': serializer.toJson<String>(category),
    };
  }

  FoodsTableData copyWith({
    int? id,
    String? name,
    double? kcalPer100g,
    double? proteinPer100g,
    double? carbsPer100g,
    double? fatPer100g,
    String? category,
  }) => FoodsTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    kcalPer100g: kcalPer100g ?? this.kcalPer100g,
    proteinPer100g: proteinPer100g ?? this.proteinPer100g,
    carbsPer100g: carbsPer100g ?? this.carbsPer100g,
    fatPer100g: fatPer100g ?? this.fatPer100g,
    category: category ?? this.category,
  );
  FoodsTableData copyWithCompanion(FoodsTableCompanion data) {
    return FoodsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      kcalPer100g: data.kcalPer100g.present
          ? data.kcalPer100g.value
          : this.kcalPer100g,
      proteinPer100g: data.proteinPer100g.present
          ? data.proteinPer100g.value
          : this.proteinPer100g,
      carbsPer100g: data.carbsPer100g.present
          ? data.carbsPer100g.value
          : this.carbsPer100g,
      fatPer100g: data.fatPer100g.present
          ? data.fatPer100g.value
          : this.fatPer100g,
      category: data.category.present ? data.category.value : this.category,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kcalPer100g: $kcalPer100g, ')
          ..write('proteinPer100g: $proteinPer100g, ')
          ..write('carbsPer100g: $carbsPer100g, ')
          ..write('fatPer100g: $fatPer100g, ')
          ..write('category: $category')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    kcalPer100g,
    proteinPer100g,
    carbsPer100g,
    fatPer100g,
    category,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.kcalPer100g == this.kcalPer100g &&
          other.proteinPer100g == this.proteinPer100g &&
          other.carbsPer100g == this.carbsPer100g &&
          other.fatPer100g == this.fatPer100g &&
          other.category == this.category);
}

class FoodsTableCompanion extends UpdateCompanion<FoodsTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> kcalPer100g;
  final Value<double> proteinPer100g;
  final Value<double> carbsPer100g;
  final Value<double> fatPer100g;
  final Value<String> category;
  const FoodsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.kcalPer100g = const Value.absent(),
    this.proteinPer100g = const Value.absent(),
    this.carbsPer100g = const Value.absent(),
    this.fatPer100g = const Value.absent(),
    this.category = const Value.absent(),
  });
  FoodsTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required double kcalPer100g,
    required double proteinPer100g,
    required double carbsPer100g,
    required double fatPer100g,
    required String category,
  }) : name = Value(name),
       kcalPer100g = Value(kcalPer100g),
       proteinPer100g = Value(proteinPer100g),
       carbsPer100g = Value(carbsPer100g),
       fatPer100g = Value(fatPer100g),
       category = Value(category);
  static Insertable<FoodsTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? kcalPer100g,
    Expression<double>? proteinPer100g,
    Expression<double>? carbsPer100g,
    Expression<double>? fatPer100g,
    Expression<String>? category,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (kcalPer100g != null) 'kcal_per100g': kcalPer100g,
      if (proteinPer100g != null) 'protein_per100g': proteinPer100g,
      if (carbsPer100g != null) 'carbs_per100g': carbsPer100g,
      if (fatPer100g != null) 'fat_per100g': fatPer100g,
      if (category != null) 'category': category,
    });
  }

  FoodsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<double>? kcalPer100g,
    Value<double>? proteinPer100g,
    Value<double>? carbsPer100g,
    Value<double>? fatPer100g,
    Value<String>? category,
  }) {
    return FoodsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      kcalPer100g: kcalPer100g ?? this.kcalPer100g,
      proteinPer100g: proteinPer100g ?? this.proteinPer100g,
      carbsPer100g: carbsPer100g ?? this.carbsPer100g,
      fatPer100g: fatPer100g ?? this.fatPer100g,
      category: category ?? this.category,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (kcalPer100g.present) {
      map['kcal_per100g'] = Variable<double>(kcalPer100g.value);
    }
    if (proteinPer100g.present) {
      map['protein_per100g'] = Variable<double>(proteinPer100g.value);
    }
    if (carbsPer100g.present) {
      map['carbs_per100g'] = Variable<double>(carbsPer100g.value);
    }
    if (fatPer100g.present) {
      map['fat_per100g'] = Variable<double>(fatPer100g.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kcalPer100g: $kcalPer100g, ')
          ..write('proteinPer100g: $proteinPer100g, ')
          ..write('carbsPer100g: $carbsPer100g, ')
          ..write('fatPer100g: $fatPer100g, ')
          ..write('category: $category')
          ..write(')'))
        .toString();
  }
}

class $ComposedDishesTableTable extends ComposedDishesTable
    with TableInfo<$ComposedDishesTableTable, ComposedDishesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComposedDishesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [id, name, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'composed_dishes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ComposedDishesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ComposedDishesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ComposedDishesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ComposedDishesTableTable createAlias(String alias) {
    return $ComposedDishesTableTable(attachedDatabase, alias);
  }
}

class ComposedDishesTableData extends DataClass
    implements Insertable<ComposedDishesTableData> {
  final int id;
  final String name;
  final DateTime createdAt;
  const ComposedDishesTableData({
    required this.id,
    required this.name,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ComposedDishesTableCompanion toCompanion(bool nullToAbsent) {
    return ComposedDishesTableCompanion(
      id: Value(id),
      name: Value(name),
      createdAt: Value(createdAt),
    );
  }

  factory ComposedDishesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ComposedDishesTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ComposedDishesTableData copyWith({
    int? id,
    String? name,
    DateTime? createdAt,
  }) => ComposedDishesTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    createdAt: createdAt ?? this.createdAt,
  );
  ComposedDishesTableData copyWithCompanion(ComposedDishesTableCompanion data) {
    return ComposedDishesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ComposedDishesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ComposedDishesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAt == this.createdAt);
}

class ComposedDishesTableCompanion
    extends UpdateCompanion<ComposedDishesTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> createdAt;
  const ComposedDishesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ComposedDishesTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime createdAt,
  }) : name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<ComposedDishesTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ComposedDishesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? createdAt,
  }) {
    return ComposedDishesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComposedDishesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ComposedDishItemsTableTable extends ComposedDishItemsTable
    with TableInfo<$ComposedDishItemsTableTable, ComposedDishItemsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComposedDishItemsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dishIdMeta = const VerificationMeta('dishId');
  @override
  late final GeneratedColumn<int> dishId = GeneratedColumn<int>(
    'dish_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES composed_dishes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<int> foodId = GeneratedColumn<int>(
    'food_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES foods (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<double> grams = GeneratedColumn<double>(
    'grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, dishId, foodId, grams];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'composed_dish_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ComposedDishItemsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dish_id')) {
      context.handle(
        _dishIdMeta,
        dishId.isAcceptableOrUnknown(data['dish_id']!, _dishIdMeta),
      );
    } else if (isInserting) {
      context.missing(_dishIdMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_foodIdMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
        _gramsMeta,
        grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta),
      );
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ComposedDishItemsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ComposedDishItemsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dishId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dish_id'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}food_id'],
      )!,
      grams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grams'],
      )!,
    );
  }

  @override
  $ComposedDishItemsTableTable createAlias(String alias) {
    return $ComposedDishItemsTableTable(attachedDatabase, alias);
  }
}

class ComposedDishItemsTableData extends DataClass
    implements Insertable<ComposedDishItemsTableData> {
  final int id;
  final int dishId;
  final int foodId;
  final double grams;
  const ComposedDishItemsTableData({
    required this.id,
    required this.dishId,
    required this.foodId,
    required this.grams,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['dish_id'] = Variable<int>(dishId);
    map['food_id'] = Variable<int>(foodId);
    map['grams'] = Variable<double>(grams);
    return map;
  }

  ComposedDishItemsTableCompanion toCompanion(bool nullToAbsent) {
    return ComposedDishItemsTableCompanion(
      id: Value(id),
      dishId: Value(dishId),
      foodId: Value(foodId),
      grams: Value(grams),
    );
  }

  factory ComposedDishItemsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ComposedDishItemsTableData(
      id: serializer.fromJson<int>(json['id']),
      dishId: serializer.fromJson<int>(json['dishId']),
      foodId: serializer.fromJson<int>(json['foodId']),
      grams: serializer.fromJson<double>(json['grams']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dishId': serializer.toJson<int>(dishId),
      'foodId': serializer.toJson<int>(foodId),
      'grams': serializer.toJson<double>(grams),
    };
  }

  ComposedDishItemsTableData copyWith({
    int? id,
    int? dishId,
    int? foodId,
    double? grams,
  }) => ComposedDishItemsTableData(
    id: id ?? this.id,
    dishId: dishId ?? this.dishId,
    foodId: foodId ?? this.foodId,
    grams: grams ?? this.grams,
  );
  ComposedDishItemsTableData copyWithCompanion(
    ComposedDishItemsTableCompanion data,
  ) {
    return ComposedDishItemsTableData(
      id: data.id.present ? data.id.value : this.id,
      dishId: data.dishId.present ? data.dishId.value : this.dishId,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      grams: data.grams.present ? data.grams.value : this.grams,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ComposedDishItemsTableData(')
          ..write('id: $id, ')
          ..write('dishId: $dishId, ')
          ..write('foodId: $foodId, ')
          ..write('grams: $grams')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, dishId, foodId, grams);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ComposedDishItemsTableData &&
          other.id == this.id &&
          other.dishId == this.dishId &&
          other.foodId == this.foodId &&
          other.grams == this.grams);
}

class ComposedDishItemsTableCompanion
    extends UpdateCompanion<ComposedDishItemsTableData> {
  final Value<int> id;
  final Value<int> dishId;
  final Value<int> foodId;
  final Value<double> grams;
  const ComposedDishItemsTableCompanion({
    this.id = const Value.absent(),
    this.dishId = const Value.absent(),
    this.foodId = const Value.absent(),
    this.grams = const Value.absent(),
  });
  ComposedDishItemsTableCompanion.insert({
    this.id = const Value.absent(),
    required int dishId,
    required int foodId,
    required double grams,
  }) : dishId = Value(dishId),
       foodId = Value(foodId),
       grams = Value(grams);
  static Insertable<ComposedDishItemsTableData> custom({
    Expression<int>? id,
    Expression<int>? dishId,
    Expression<int>? foodId,
    Expression<double>? grams,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dishId != null) 'dish_id': dishId,
      if (foodId != null) 'food_id': foodId,
      if (grams != null) 'grams': grams,
    });
  }

  ComposedDishItemsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? dishId,
    Value<int>? foodId,
    Value<double>? grams,
  }) {
    return ComposedDishItemsTableCompanion(
      id: id ?? this.id,
      dishId: dishId ?? this.dishId,
      foodId: foodId ?? this.foodId,
      grams: grams ?? this.grams,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dishId.present) {
      map['dish_id'] = Variable<int>(dishId.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<int>(foodId.value);
    }
    if (grams.present) {
      map['grams'] = Variable<double>(grams.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComposedDishItemsTableCompanion(')
          ..write('id: $id, ')
          ..write('dishId: $dishId, ')
          ..write('foodId: $foodId, ')
          ..write('grams: $grams')
          ..write(')'))
        .toString();
  }
}

class $MealEntriesTableTable extends MealEntriesTable
    with TableInfo<$MealEntriesTableTable, MealEntriesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealEntriesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<int> foodId = GeneratedColumn<int>(
    'food_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES foods (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<double> grams = GeneratedColumn<double>(
    'grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealTypeMeta = const VerificationMeta(
    'mealType',
  );
  @override
  late final GeneratedColumn<String> mealType = GeneratedColumn<String>(
    'meal_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _consumedAtMeta = const VerificationMeta(
    'consumedAt',
  );
  @override
  late final GeneratedColumn<DateTime> consumedAt = GeneratedColumn<DateTime>(
    'consumed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    foodId,
    grams,
    mealType,
    consumedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealEntriesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_foodIdMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
        _gramsMeta,
        grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta),
      );
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    if (data.containsKey('meal_type')) {
      context.handle(
        _mealTypeMeta,
        mealType.isAcceptableOrUnknown(data['meal_type']!, _mealTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mealTypeMeta);
    }
    if (data.containsKey('consumed_at')) {
      context.handle(
        _consumedAtMeta,
        consumedAt.isAcceptableOrUnknown(data['consumed_at']!, _consumedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_consumedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealEntriesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealEntriesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}food_id'],
      )!,
      grams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grams'],
      )!,
      mealType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_type'],
      )!,
      consumedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}consumed_at'],
      )!,
    );
  }

  @override
  $MealEntriesTableTable createAlias(String alias) {
    return $MealEntriesTableTable(attachedDatabase, alias);
  }
}

class MealEntriesTableData extends DataClass
    implements Insertable<MealEntriesTableData> {
  final int id;
  final int foodId;
  final double grams;
  final String mealType;
  final DateTime consumedAt;
  const MealEntriesTableData({
    required this.id,
    required this.foodId,
    required this.grams,
    required this.mealType,
    required this.consumedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['food_id'] = Variable<int>(foodId);
    map['grams'] = Variable<double>(grams);
    map['meal_type'] = Variable<String>(mealType);
    map['consumed_at'] = Variable<DateTime>(consumedAt);
    return map;
  }

  MealEntriesTableCompanion toCompanion(bool nullToAbsent) {
    return MealEntriesTableCompanion(
      id: Value(id),
      foodId: Value(foodId),
      grams: Value(grams),
      mealType: Value(mealType),
      consumedAt: Value(consumedAt),
    );
  }

  factory MealEntriesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealEntriesTableData(
      id: serializer.fromJson<int>(json['id']),
      foodId: serializer.fromJson<int>(json['foodId']),
      grams: serializer.fromJson<double>(json['grams']),
      mealType: serializer.fromJson<String>(json['mealType']),
      consumedAt: serializer.fromJson<DateTime>(json['consumedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'foodId': serializer.toJson<int>(foodId),
      'grams': serializer.toJson<double>(grams),
      'mealType': serializer.toJson<String>(mealType),
      'consumedAt': serializer.toJson<DateTime>(consumedAt),
    };
  }

  MealEntriesTableData copyWith({
    int? id,
    int? foodId,
    double? grams,
    String? mealType,
    DateTime? consumedAt,
  }) => MealEntriesTableData(
    id: id ?? this.id,
    foodId: foodId ?? this.foodId,
    grams: grams ?? this.grams,
    mealType: mealType ?? this.mealType,
    consumedAt: consumedAt ?? this.consumedAt,
  );
  MealEntriesTableData copyWithCompanion(MealEntriesTableCompanion data) {
    return MealEntriesTableData(
      id: data.id.present ? data.id.value : this.id,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      grams: data.grams.present ? data.grams.value : this.grams,
      mealType: data.mealType.present ? data.mealType.value : this.mealType,
      consumedAt: data.consumedAt.present
          ? data.consumedAt.value
          : this.consumedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealEntriesTableData(')
          ..write('id: $id, ')
          ..write('foodId: $foodId, ')
          ..write('grams: $grams, ')
          ..write('mealType: $mealType, ')
          ..write('consumedAt: $consumedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, foodId, grams, mealType, consumedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealEntriesTableData &&
          other.id == this.id &&
          other.foodId == this.foodId &&
          other.grams == this.grams &&
          other.mealType == this.mealType &&
          other.consumedAt == this.consumedAt);
}

class MealEntriesTableCompanion extends UpdateCompanion<MealEntriesTableData> {
  final Value<int> id;
  final Value<int> foodId;
  final Value<double> grams;
  final Value<String> mealType;
  final Value<DateTime> consumedAt;
  const MealEntriesTableCompanion({
    this.id = const Value.absent(),
    this.foodId = const Value.absent(),
    this.grams = const Value.absent(),
    this.mealType = const Value.absent(),
    this.consumedAt = const Value.absent(),
  });
  MealEntriesTableCompanion.insert({
    this.id = const Value.absent(),
    required int foodId,
    required double grams,
    required String mealType,
    required DateTime consumedAt,
  }) : foodId = Value(foodId),
       grams = Value(grams),
       mealType = Value(mealType),
       consumedAt = Value(consumedAt);
  static Insertable<MealEntriesTableData> custom({
    Expression<int>? id,
    Expression<int>? foodId,
    Expression<double>? grams,
    Expression<String>? mealType,
    Expression<DateTime>? consumedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (foodId != null) 'food_id': foodId,
      if (grams != null) 'grams': grams,
      if (mealType != null) 'meal_type': mealType,
      if (consumedAt != null) 'consumed_at': consumedAt,
    });
  }

  MealEntriesTableCompanion copyWith({
    Value<int>? id,
    Value<int>? foodId,
    Value<double>? grams,
    Value<String>? mealType,
    Value<DateTime>? consumedAt,
  }) {
    return MealEntriesTableCompanion(
      id: id ?? this.id,
      foodId: foodId ?? this.foodId,
      grams: grams ?? this.grams,
      mealType: mealType ?? this.mealType,
      consumedAt: consumedAt ?? this.consumedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<int>(foodId.value);
    }
    if (grams.present) {
      map['grams'] = Variable<double>(grams.value);
    }
    if (mealType.present) {
      map['meal_type'] = Variable<String>(mealType.value);
    }
    if (consumedAt.present) {
      map['consumed_at'] = Variable<DateTime>(consumedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealEntriesTableCompanion(')
          ..write('id: $id, ')
          ..write('foodId: $foodId, ')
          ..write('grams: $grams, ')
          ..write('mealType: $mealType, ')
          ..write('consumedAt: $consumedAt')
          ..write(')'))
        .toString();
  }
}

class $DailySettingsTableTable extends DailySettingsTable
    with TableInfo<$DailySettingsTableTable, DailySettingsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailySettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dailyGoalKcalMeta = const VerificationMeta(
    'dailyGoalKcal',
  );
  @override
  late final GeneratedColumn<double> dailyGoalKcal = GeneratedColumn<double>(
    'daily_goal_kcal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(2100.0),
  );
  static const VerificationMeta _waterTargetGlassesMeta =
      const VerificationMeta('waterTargetGlasses');
  @override
  late final GeneratedColumn<int> waterTargetGlasses = GeneratedColumn<int>(
    'water_target_glasses',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(8),
  );
  static const VerificationMeta _glassVolumeMlMeta = const VerificationMeta(
    'glassVolumeMl',
  );
  @override
  late final GeneratedColumn<int> glassVolumeMl = GeneratedColumn<int>(
    'glass_volume_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(250),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dailyGoalKcal,
    waterTargetGlasses,
    glassVolumeMl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailySettingsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('daily_goal_kcal')) {
      context.handle(
        _dailyGoalKcalMeta,
        dailyGoalKcal.isAcceptableOrUnknown(
          data['daily_goal_kcal']!,
          _dailyGoalKcalMeta,
        ),
      );
    }
    if (data.containsKey('water_target_glasses')) {
      context.handle(
        _waterTargetGlassesMeta,
        waterTargetGlasses.isAcceptableOrUnknown(
          data['water_target_glasses']!,
          _waterTargetGlassesMeta,
        ),
      );
    }
    if (data.containsKey('glass_volume_ml')) {
      context.handle(
        _glassVolumeMlMeta,
        glassVolumeMl.isAcceptableOrUnknown(
          data['glass_volume_ml']!,
          _glassVolumeMlMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailySettingsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailySettingsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dailyGoalKcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}daily_goal_kcal'],
      )!,
      waterTargetGlasses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_target_glasses'],
      )!,
      glassVolumeMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}glass_volume_ml'],
      )!,
    );
  }

  @override
  $DailySettingsTableTable createAlias(String alias) {
    return $DailySettingsTableTable(attachedDatabase, alias);
  }
}

class DailySettingsTableData extends DataClass
    implements Insertable<DailySettingsTableData> {
  final int id;
  final double dailyGoalKcal;
  final int waterTargetGlasses;
  final int glassVolumeMl;
  const DailySettingsTableData({
    required this.id,
    required this.dailyGoalKcal,
    required this.waterTargetGlasses,
    required this.glassVolumeMl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['daily_goal_kcal'] = Variable<double>(dailyGoalKcal);
    map['water_target_glasses'] = Variable<int>(waterTargetGlasses);
    map['glass_volume_ml'] = Variable<int>(glassVolumeMl);
    return map;
  }

  DailySettingsTableCompanion toCompanion(bool nullToAbsent) {
    return DailySettingsTableCompanion(
      id: Value(id),
      dailyGoalKcal: Value(dailyGoalKcal),
      waterTargetGlasses: Value(waterTargetGlasses),
      glassVolumeMl: Value(glassVolumeMl),
    );
  }

  factory DailySettingsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailySettingsTableData(
      id: serializer.fromJson<int>(json['id']),
      dailyGoalKcal: serializer.fromJson<double>(json['dailyGoalKcal']),
      waterTargetGlasses: serializer.fromJson<int>(json['waterTargetGlasses']),
      glassVolumeMl: serializer.fromJson<int>(json['glassVolumeMl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dailyGoalKcal': serializer.toJson<double>(dailyGoalKcal),
      'waterTargetGlasses': serializer.toJson<int>(waterTargetGlasses),
      'glassVolumeMl': serializer.toJson<int>(glassVolumeMl),
    };
  }

  DailySettingsTableData copyWith({
    int? id,
    double? dailyGoalKcal,
    int? waterTargetGlasses,
    int? glassVolumeMl,
  }) => DailySettingsTableData(
    id: id ?? this.id,
    dailyGoalKcal: dailyGoalKcal ?? this.dailyGoalKcal,
    waterTargetGlasses: waterTargetGlasses ?? this.waterTargetGlasses,
    glassVolumeMl: glassVolumeMl ?? this.glassVolumeMl,
  );
  DailySettingsTableData copyWithCompanion(DailySettingsTableCompanion data) {
    return DailySettingsTableData(
      id: data.id.present ? data.id.value : this.id,
      dailyGoalKcal: data.dailyGoalKcal.present
          ? data.dailyGoalKcal.value
          : this.dailyGoalKcal,
      waterTargetGlasses: data.waterTargetGlasses.present
          ? data.waterTargetGlasses.value
          : this.waterTargetGlasses,
      glassVolumeMl: data.glassVolumeMl.present
          ? data.glassVolumeMl.value
          : this.glassVolumeMl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailySettingsTableData(')
          ..write('id: $id, ')
          ..write('dailyGoalKcal: $dailyGoalKcal, ')
          ..write('waterTargetGlasses: $waterTargetGlasses, ')
          ..write('glassVolumeMl: $glassVolumeMl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, dailyGoalKcal, waterTargetGlasses, glassVolumeMl);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailySettingsTableData &&
          other.id == this.id &&
          other.dailyGoalKcal == this.dailyGoalKcal &&
          other.waterTargetGlasses == this.waterTargetGlasses &&
          other.glassVolumeMl == this.glassVolumeMl);
}

class DailySettingsTableCompanion
    extends UpdateCompanion<DailySettingsTableData> {
  final Value<int> id;
  final Value<double> dailyGoalKcal;
  final Value<int> waterTargetGlasses;
  final Value<int> glassVolumeMl;
  const DailySettingsTableCompanion({
    this.id = const Value.absent(),
    this.dailyGoalKcal = const Value.absent(),
    this.waterTargetGlasses = const Value.absent(),
    this.glassVolumeMl = const Value.absent(),
  });
  DailySettingsTableCompanion.insert({
    this.id = const Value.absent(),
    this.dailyGoalKcal = const Value.absent(),
    this.waterTargetGlasses = const Value.absent(),
    this.glassVolumeMl = const Value.absent(),
  });
  static Insertable<DailySettingsTableData> custom({
    Expression<int>? id,
    Expression<double>? dailyGoalKcal,
    Expression<int>? waterTargetGlasses,
    Expression<int>? glassVolumeMl,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dailyGoalKcal != null) 'daily_goal_kcal': dailyGoalKcal,
      if (waterTargetGlasses != null)
        'water_target_glasses': waterTargetGlasses,
      if (glassVolumeMl != null) 'glass_volume_ml': glassVolumeMl,
    });
  }

  DailySettingsTableCompanion copyWith({
    Value<int>? id,
    Value<double>? dailyGoalKcal,
    Value<int>? waterTargetGlasses,
    Value<int>? glassVolumeMl,
  }) {
    return DailySettingsTableCompanion(
      id: id ?? this.id,
      dailyGoalKcal: dailyGoalKcal ?? this.dailyGoalKcal,
      waterTargetGlasses: waterTargetGlasses ?? this.waterTargetGlasses,
      glassVolumeMl: glassVolumeMl ?? this.glassVolumeMl,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dailyGoalKcal.present) {
      map['daily_goal_kcal'] = Variable<double>(dailyGoalKcal.value);
    }
    if (waterTargetGlasses.present) {
      map['water_target_glasses'] = Variable<int>(waterTargetGlasses.value);
    }
    if (glassVolumeMl.present) {
      map['glass_volume_ml'] = Variable<int>(glassVolumeMl.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailySettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('dailyGoalKcal: $dailyGoalKcal, ')
          ..write('waterTargetGlasses: $waterTargetGlasses, ')
          ..write('glassVolumeMl: $glassVolumeMl')
          ..write(')'))
        .toString();
  }
}

class $WaterLogsTableTable extends WaterLogsTable
    with TableInfo<$WaterLogsTableTable, WaterLogsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WaterLogsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayDateMeta = const VerificationMeta(
    'dayDate',
  );
  @override
  late final GeneratedColumn<DateTime> dayDate = GeneratedColumn<DateTime>(
    'day_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _glassesMeta = const VerificationMeta(
    'glasses',
  );
  @override
  late final GeneratedColumn<int> glasses = GeneratedColumn<int>(
    'glasses',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [dayDate, glasses];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'water_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<WaterLogsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day_date')) {
      context.handle(
        _dayDateMeta,
        dayDate.isAcceptableOrUnknown(data['day_date']!, _dayDateMeta),
      );
    } else if (isInserting) {
      context.missing(_dayDateMeta);
    }
    if (data.containsKey('glasses')) {
      context.handle(
        _glassesMeta,
        glasses.isAcceptableOrUnknown(data['glasses']!, _glassesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {dayDate};
  @override
  WaterLogsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WaterLogsTableData(
      dayDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}day_date'],
      )!,
      glasses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}glasses'],
      )!,
    );
  }

  @override
  $WaterLogsTableTable createAlias(String alias) {
    return $WaterLogsTableTable(attachedDatabase, alias);
  }
}

class WaterLogsTableData extends DataClass
    implements Insertable<WaterLogsTableData> {
  final DateTime dayDate;
  final int glasses;
  const WaterLogsTableData({required this.dayDate, required this.glasses});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day_date'] = Variable<DateTime>(dayDate);
    map['glasses'] = Variable<int>(glasses);
    return map;
  }

  WaterLogsTableCompanion toCompanion(bool nullToAbsent) {
    return WaterLogsTableCompanion(
      dayDate: Value(dayDate),
      glasses: Value(glasses),
    );
  }

  factory WaterLogsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WaterLogsTableData(
      dayDate: serializer.fromJson<DateTime>(json['dayDate']),
      glasses: serializer.fromJson<int>(json['glasses']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dayDate': serializer.toJson<DateTime>(dayDate),
      'glasses': serializer.toJson<int>(glasses),
    };
  }

  WaterLogsTableData copyWith({DateTime? dayDate, int? glasses}) =>
      WaterLogsTableData(
        dayDate: dayDate ?? this.dayDate,
        glasses: glasses ?? this.glasses,
      );
  WaterLogsTableData copyWithCompanion(WaterLogsTableCompanion data) {
    return WaterLogsTableData(
      dayDate: data.dayDate.present ? data.dayDate.value : this.dayDate,
      glasses: data.glasses.present ? data.glasses.value : this.glasses,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WaterLogsTableData(')
          ..write('dayDate: $dayDate, ')
          ..write('glasses: $glasses')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(dayDate, glasses);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaterLogsTableData &&
          other.dayDate == this.dayDate &&
          other.glasses == this.glasses);
}

class WaterLogsTableCompanion extends UpdateCompanion<WaterLogsTableData> {
  final Value<DateTime> dayDate;
  final Value<int> glasses;
  final Value<int> rowid;
  const WaterLogsTableCompanion({
    this.dayDate = const Value.absent(),
    this.glasses = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WaterLogsTableCompanion.insert({
    required DateTime dayDate,
    this.glasses = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : dayDate = Value(dayDate);
  static Insertable<WaterLogsTableData> custom({
    Expression<DateTime>? dayDate,
    Expression<int>? glasses,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (dayDate != null) 'day_date': dayDate,
      if (glasses != null) 'glasses': glasses,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WaterLogsTableCompanion copyWith({
    Value<DateTime>? dayDate,
    Value<int>? glasses,
    Value<int>? rowid,
  }) {
    return WaterLogsTableCompanion(
      dayDate: dayDate ?? this.dayDate,
      glasses: glasses ?? this.glasses,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dayDate.present) {
      map['day_date'] = Variable<DateTime>(dayDate.value);
    }
    if (glasses.present) {
      map['glasses'] = Variable<int>(glasses.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WaterLogsTableCompanion(')
          ..write('dayDate: $dayDate, ')
          ..write('glasses: $glasses, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserProfilesTableTable extends UserProfilesTable
    with TableInfo<$UserProfilesTableTable, UserProfilesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sexMeta = const VerificationMeta('sex');
  @override
  late final GeneratedColumn<String> sex = GeneratedColumn<String>(
    'sex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('male'),
  );
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
    'age',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(28),
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(70.0),
  );
  static const VerificationMeta _heightCmMeta = const VerificationMeta(
    'heightCm',
  );
  @override
  late final GeneratedColumn<double> heightCm = GeneratedColumn<double>(
    'height_cm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(175.0),
  );
  static const VerificationMeta _activityLevelMeta = const VerificationMeta(
    'activityLevel',
  );
  @override
  late final GeneratedColumn<String> activityLevel = GeneratedColumn<String>(
    'activity_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('light'),
  );
  static const VerificationMeta _weightGoalMeta = const VerificationMeta(
    'weightGoal',
  );
  @override
  late final GeneratedColumn<String> weightGoal = GeneratedColumn<String>(
    'weight_goal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('maintain'),
  );
  static const VerificationMeta _customDailyGoalKcalMeta =
      const VerificationMeta('customDailyGoalKcal');
  @override
  late final GeneratedColumn<double> customDailyGoalKcal =
      GeneratedColumn<double>(
        'custom_daily_goal_kcal',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sex,
    age,
    weightKg,
    heightCm,
    activityLevel,
    weightGoal,
    customDailyGoalKcal,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfilesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sex')) {
      context.handle(
        _sexMeta,
        sex.isAcceptableOrUnknown(data['sex']!, _sexMeta),
      );
    }
    if (data.containsKey('age')) {
      context.handle(
        _ageMeta,
        age.isAcceptableOrUnknown(data['age']!, _ageMeta),
      );
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('height_cm')) {
      context.handle(
        _heightCmMeta,
        heightCm.isAcceptableOrUnknown(data['height_cm']!, _heightCmMeta),
      );
    }
    if (data.containsKey('activity_level')) {
      context.handle(
        _activityLevelMeta,
        activityLevel.isAcceptableOrUnknown(
          data['activity_level']!,
          _activityLevelMeta,
        ),
      );
    }
    if (data.containsKey('weight_goal')) {
      context.handle(
        _weightGoalMeta,
        weightGoal.isAcceptableOrUnknown(data['weight_goal']!, _weightGoalMeta),
      );
    }
    if (data.containsKey('custom_daily_goal_kcal')) {
      context.handle(
        _customDailyGoalKcalMeta,
        customDailyGoalKcal.isAcceptableOrUnknown(
          data['custom_daily_goal_kcal']!,
          _customDailyGoalKcalMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfilesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfilesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sex'],
      )!,
      age: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      )!,
      heightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_cm'],
      )!,
      activityLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity_level'],
      )!,
      weightGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weight_goal'],
      )!,
      customDailyGoalKcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}custom_daily_goal_kcal'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $UserProfilesTableTable createAlias(String alias) {
    return $UserProfilesTableTable(attachedDatabase, alias);
  }
}

class UserProfilesTableData extends DataClass
    implements Insertable<UserProfilesTableData> {
  final int id;
  final String sex;
  final int age;
  final double weightKg;
  final double heightCm;
  final String activityLevel;
  final String weightGoal;
  final double? customDailyGoalKcal;
  final DateTime? updatedAt;
  const UserProfilesTableData({
    required this.id,
    required this.sex,
    required this.age,
    required this.weightKg,
    required this.heightCm,
    required this.activityLevel,
    required this.weightGoal,
    this.customDailyGoalKcal,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sex'] = Variable<String>(sex);
    map['age'] = Variable<int>(age);
    map['weight_kg'] = Variable<double>(weightKg);
    map['height_cm'] = Variable<double>(heightCm);
    map['activity_level'] = Variable<String>(activityLevel);
    map['weight_goal'] = Variable<String>(weightGoal);
    if (!nullToAbsent || customDailyGoalKcal != null) {
      map['custom_daily_goal_kcal'] = Variable<double>(customDailyGoalKcal);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  UserProfilesTableCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesTableCompanion(
      id: Value(id),
      sex: Value(sex),
      age: Value(age),
      weightKg: Value(weightKg),
      heightCm: Value(heightCm),
      activityLevel: Value(activityLevel),
      weightGoal: Value(weightGoal),
      customDailyGoalKcal: customDailyGoalKcal == null && nullToAbsent
          ? const Value.absent()
          : Value(customDailyGoalKcal),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory UserProfilesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfilesTableData(
      id: serializer.fromJson<int>(json['id']),
      sex: serializer.fromJson<String>(json['sex']),
      age: serializer.fromJson<int>(json['age']),
      weightKg: serializer.fromJson<double>(json['weightKg']),
      heightCm: serializer.fromJson<double>(json['heightCm']),
      activityLevel: serializer.fromJson<String>(json['activityLevel']),
      weightGoal: serializer.fromJson<String>(json['weightGoal']),
      customDailyGoalKcal: serializer.fromJson<double?>(
        json['customDailyGoalKcal'],
      ),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sex': serializer.toJson<String>(sex),
      'age': serializer.toJson<int>(age),
      'weightKg': serializer.toJson<double>(weightKg),
      'heightCm': serializer.toJson<double>(heightCm),
      'activityLevel': serializer.toJson<String>(activityLevel),
      'weightGoal': serializer.toJson<String>(weightGoal),
      'customDailyGoalKcal': serializer.toJson<double?>(customDailyGoalKcal),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  UserProfilesTableData copyWith({
    int? id,
    String? sex,
    int? age,
    double? weightKg,
    double? heightCm,
    String? activityLevel,
    String? weightGoal,
    Value<double?> customDailyGoalKcal = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
  }) => UserProfilesTableData(
    id: id ?? this.id,
    sex: sex ?? this.sex,
    age: age ?? this.age,
    weightKg: weightKg ?? this.weightKg,
    heightCm: heightCm ?? this.heightCm,
    activityLevel: activityLevel ?? this.activityLevel,
    weightGoal: weightGoal ?? this.weightGoal,
    customDailyGoalKcal: customDailyGoalKcal.present
        ? customDailyGoalKcal.value
        : this.customDailyGoalKcal,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  UserProfilesTableData copyWithCompanion(UserProfilesTableCompanion data) {
    return UserProfilesTableData(
      id: data.id.present ? data.id.value : this.id,
      sex: data.sex.present ? data.sex.value : this.sex,
      age: data.age.present ? data.age.value : this.age,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      activityLevel: data.activityLevel.present
          ? data.activityLevel.value
          : this.activityLevel,
      weightGoal: data.weightGoal.present
          ? data.weightGoal.value
          : this.weightGoal,
      customDailyGoalKcal: data.customDailyGoalKcal.present
          ? data.customDailyGoalKcal.value
          : this.customDailyGoalKcal,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesTableData(')
          ..write('id: $id, ')
          ..write('sex: $sex, ')
          ..write('age: $age, ')
          ..write('weightKg: $weightKg, ')
          ..write('heightCm: $heightCm, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('weightGoal: $weightGoal, ')
          ..write('customDailyGoalKcal: $customDailyGoalKcal, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sex,
    age,
    weightKg,
    heightCm,
    activityLevel,
    weightGoal,
    customDailyGoalKcal,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfilesTableData &&
          other.id == this.id &&
          other.sex == this.sex &&
          other.age == this.age &&
          other.weightKg == this.weightKg &&
          other.heightCm == this.heightCm &&
          other.activityLevel == this.activityLevel &&
          other.weightGoal == this.weightGoal &&
          other.customDailyGoalKcal == this.customDailyGoalKcal &&
          other.updatedAt == this.updatedAt);
}

class UserProfilesTableCompanion
    extends UpdateCompanion<UserProfilesTableData> {
  final Value<int> id;
  final Value<String> sex;
  final Value<int> age;
  final Value<double> weightKg;
  final Value<double> heightCm;
  final Value<String> activityLevel;
  final Value<String> weightGoal;
  final Value<double?> customDailyGoalKcal;
  final Value<DateTime?> updatedAt;
  const UserProfilesTableCompanion({
    this.id = const Value.absent(),
    this.sex = const Value.absent(),
    this.age = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.weightGoal = const Value.absent(),
    this.customDailyGoalKcal = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UserProfilesTableCompanion.insert({
    this.id = const Value.absent(),
    this.sex = const Value.absent(),
    this.age = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.weightGoal = const Value.absent(),
    this.customDailyGoalKcal = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<UserProfilesTableData> custom({
    Expression<int>? id,
    Expression<String>? sex,
    Expression<int>? age,
    Expression<double>? weightKg,
    Expression<double>? heightCm,
    Expression<String>? activityLevel,
    Expression<String>? weightGoal,
    Expression<double>? customDailyGoalKcal,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sex != null) 'sex': sex,
      if (age != null) 'age': age,
      if (weightKg != null) 'weight_kg': weightKg,
      if (heightCm != null) 'height_cm': heightCm,
      if (activityLevel != null) 'activity_level': activityLevel,
      if (weightGoal != null) 'weight_goal': weightGoal,
      if (customDailyGoalKcal != null)
        'custom_daily_goal_kcal': customDailyGoalKcal,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UserProfilesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? sex,
    Value<int>? age,
    Value<double>? weightKg,
    Value<double>? heightCm,
    Value<String>? activityLevel,
    Value<String>? weightGoal,
    Value<double?>? customDailyGoalKcal,
    Value<DateTime?>? updatedAt,
  }) {
    return UserProfilesTableCompanion(
      id: id ?? this.id,
      sex: sex ?? this.sex,
      age: age ?? this.age,
      weightKg: weightKg ?? this.weightKg,
      heightCm: heightCm ?? this.heightCm,
      activityLevel: activityLevel ?? this.activityLevel,
      weightGoal: weightGoal ?? this.weightGoal,
      customDailyGoalKcal: customDailyGoalKcal ?? this.customDailyGoalKcal,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sex.present) {
      map['sex'] = Variable<String>(sex.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (heightCm.present) {
      map['height_cm'] = Variable<double>(heightCm.value);
    }
    if (activityLevel.present) {
      map['activity_level'] = Variable<String>(activityLevel.value);
    }
    if (weightGoal.present) {
      map['weight_goal'] = Variable<String>(weightGoal.value);
    }
    if (customDailyGoalKcal.present) {
      map['custom_daily_goal_kcal'] = Variable<double>(
        customDailyGoalKcal.value,
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesTableCompanion(')
          ..write('id: $id, ')
          ..write('sex: $sex, ')
          ..write('age: $age, ')
          ..write('weightKg: $weightKg, ')
          ..write('heightCm: $heightCm, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('weightGoal: $weightGoal, ')
          ..write('customDailyGoalKcal: $customDailyGoalKcal, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FoodsTableTable foodsTable = $FoodsTableTable(this);
  late final $ComposedDishesTableTable composedDishesTable =
      $ComposedDishesTableTable(this);
  late final $ComposedDishItemsTableTable composedDishItemsTable =
      $ComposedDishItemsTableTable(this);
  late final $MealEntriesTableTable mealEntriesTable = $MealEntriesTableTable(
    this,
  );
  late final $DailySettingsTableTable dailySettingsTable =
      $DailySettingsTableTable(this);
  late final $WaterLogsTableTable waterLogsTable = $WaterLogsTableTable(this);
  late final $UserProfilesTableTable userProfilesTable =
      $UserProfilesTableTable(this);
  late final FoodDao foodDao = FoodDao(this as AppDatabase);
  late final ComposedDishDao composedDishDao = ComposedDishDao(
    this as AppDatabase,
  );
  late final MealDao mealDao = MealDao(this as AppDatabase);
  late final SettingsAndWaterDao settingsAndWaterDao = SettingsAndWaterDao(
    this as AppDatabase,
  );
  late final UserProfileDao userProfileDao = UserProfileDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    foodsTable,
    composedDishesTable,
    composedDishItemsTable,
    mealEntriesTable,
    dailySettingsTable,
    waterLogsTable,
    userProfilesTable,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'composed_dishes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('composed_dish_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'foods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('composed_dish_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'foods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('meal_entries', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$FoodsTableTableCreateCompanionBuilder = FoodsTableCompanion Function({
  Value<int> id,
  required String name,
  required double kcalPer100g,
  required double proteinPer100g,
  required double carbsPer100g,
  required double fatPer100g,
  required String category,
});
typedef $$FoodsTableTableUpdateCompanionBuilder = FoodsTableCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<double> kcalPer100g,
  Value<double> proteinPer100g,
  Value<double> carbsPer100g,
  Value<double> fatPer100g,
  Value<String> category,
});

final class $$FoodsTableTableReferences
    extends BaseReferences<_$AppDatabase, $FoodsTableTable, FoodsTableData> {
  $$FoodsTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $ComposedDishItemsTableTable,
    List<ComposedDishItemsTableData>
  >
  _composedDishItemsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.composedDishItemsTable,
        aliasName: 'foods__id__composed_dish_items__food_id',
      );

  $$ComposedDishItemsTableTableProcessedTableManager
  get composedDishItemsTableRefs {
    final manager = $$ComposedDishItemsTableTableTableManager(
      $_db,
      $_db.composedDishItemsTable,
    ).filter((f) => f.foodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _composedDishItemsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MealEntriesTableTable, List<MealEntriesTableData>>
  _mealEntriesTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealEntriesTable,
    aliasName: 'foods__id__meal_entries__food_id',
  );

  $$MealEntriesTableTableProcessedTableManager get mealEntriesTableRefs {
    final manager = $$MealEntriesTableTableTableManager(
      $_db,
      $_db.mealEntriesTable,
    ).filter((f) => f.foodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mealEntriesTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FoodsTableTableFilterComposer
    extends Composer<_$AppDatabase, $FoodsTableTable> {
  $$FoodsTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcalPer100g => $composableBuilder(
    column: $table.kcalPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinPer100g => $composableBuilder(
    column: $table.proteinPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbsPer100g => $composableBuilder(
    column: $table.carbsPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatPer100g => $composableBuilder(
    column: $table.fatPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> composedDishItemsTableRefs(
    Expression<bool> Function($$ComposedDishItemsTableTableFilterComposer f) f,
  ) {
    final $$ComposedDishItemsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.composedDishItemsTable,
          getReferencedColumn: (t) => t.foodId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComposedDishItemsTableTableFilterComposer(
                $db: $db,
                $table: $db.composedDishItemsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> mealEntriesTableRefs(
    Expression<bool> Function($$MealEntriesTableTableFilterComposer f) f,
  ) {
    final $$MealEntriesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealEntriesTable,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealEntriesTableTableFilterComposer(
            $db: $db,
            $table: $db.mealEntriesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodsTableTable> {
  $$FoodsTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcalPer100g => $composableBuilder(
    column: $table.kcalPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinPer100g => $composableBuilder(
    column: $table.proteinPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbsPer100g => $composableBuilder(
    column: $table.carbsPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatPer100g => $composableBuilder(
    column: $table.fatPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FoodsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodsTableTable> {
  $$FoodsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get kcalPer100g => $composableBuilder(
    column: $table.kcalPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get proteinPer100g => $composableBuilder(
    column: $table.proteinPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get carbsPer100g => $composableBuilder(
    column: $table.carbsPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fatPer100g => $composableBuilder(
    column: $table.fatPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  Expression<T> composedDishItemsTableRefs<T extends Object>(
    Expression<T> Function($$ComposedDishItemsTableTableAnnotationComposer a) f,
  ) {
    final $$ComposedDishItemsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.composedDishItemsTable,
          getReferencedColumn: (t) => t.foodId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComposedDishItemsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.composedDishItemsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> mealEntriesTableRefs<T extends Object>(
    Expression<T> Function($$MealEntriesTableTableAnnotationComposer a) f,
  ) {
    final $$MealEntriesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealEntriesTable,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealEntriesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.mealEntriesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodsTableTable,
          FoodsTableData,
          $$FoodsTableTableFilterComposer,
          $$FoodsTableTableOrderingComposer,
          $$FoodsTableTableAnnotationComposer,
          $$FoodsTableTableCreateCompanionBuilder,
          $$FoodsTableTableUpdateCompanionBuilder,
          (FoodsTableData, $$FoodsTableTableReferences),
          FoodsTableData,
          PrefetchHooks Function({
            bool composedDishItemsTableRefs,
            bool mealEntriesTableRefs,
          })
        > {
  $$FoodsTableTableTableManager(_$AppDatabase db, $FoodsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> kcalPer100g = const Value.absent(),
                Value<double> proteinPer100g = const Value.absent(),
                Value<double> carbsPer100g = const Value.absent(),
                Value<double> fatPer100g = const Value.absent(),
                Value<String> category = const Value.absent(),
              }) => FoodsTableCompanion(
                id: id,
                name: name,
                kcalPer100g: kcalPer100g,
                proteinPer100g: proteinPer100g,
                carbsPer100g: carbsPer100g,
                fatPer100g: fatPer100g,
                category: category,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required double kcalPer100g,
                required double proteinPer100g,
                required double carbsPer100g,
                required double fatPer100g,
                required String category,
              }) => FoodsTableCompanion.insert(
                id: id,
                name: name,
                kcalPer100g: kcalPer100g,
                proteinPer100g: proteinPer100g,
                carbsPer100g: carbsPer100g,
                fatPer100g: fatPer100g,
                category: category,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FoodsTableTable, FoodsTableData>(table),
                  $$FoodsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                composedDishItemsTableRefs = false,
                mealEntriesTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (composedDishItemsTableRefs) db.composedDishItemsTable,
                    if (mealEntriesTableRefs) db.mealEntriesTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (composedDishItemsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          FoodsTableData,
                          $FoodsTableTable,
                          ComposedDishItemsTableData,
                          $ComposedDishItemsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$FoodsTableTableReferences
                              ._composedDishItemsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FoodsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).composedDishItemsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'food_id',
                          typedResults: items,
                        ),
                      if (mealEntriesTableRefs)
                        await $_getPrefetchedDataByColumns<
                          FoodsTableData,
                          $FoodsTableTable,
                          MealEntriesTableData,
                          $MealEntriesTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$FoodsTableTableReferences
                              ._mealEntriesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FoodsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).mealEntriesTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'food_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$FoodsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodsTableTable,
      FoodsTableData,
      $$FoodsTableTableFilterComposer,
      $$FoodsTableTableOrderingComposer,
      $$FoodsTableTableAnnotationComposer,
      $$FoodsTableTableCreateCompanionBuilder,
      $$FoodsTableTableUpdateCompanionBuilder,
      (FoodsTableData, $$FoodsTableTableReferences),
      FoodsTableData,
      PrefetchHooks Function({
        bool composedDishItemsTableRefs,
        bool mealEntriesTableRefs,
      })
    >;
typedef $$ComposedDishesTableTableCreateCompanionBuilder =
    ComposedDishesTableCompanion Function({
      Value<int> id,
      required String name,
      required DateTime createdAt,
    });
typedef $$ComposedDishesTableTableUpdateCompanionBuilder =
    ComposedDishesTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> createdAt,
    });

final class $$ComposedDishesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ComposedDishesTableTable,
          ComposedDishesTableData
        > {
  $$ComposedDishesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $ComposedDishItemsTableTable,
    List<ComposedDishItemsTableData>
  >
  _composedDishItemsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.composedDishItemsTable,
        aliasName: 'composed_dishes__id__composed_dish_items__dish_id',
      );

  $$ComposedDishItemsTableTableProcessedTableManager
  get composedDishItemsTableRefs {
    final manager = $$ComposedDishItemsTableTableTableManager(
      $_db,
      $_db.composedDishItemsTable,
    ).filter((f) => f.dishId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _composedDishItemsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ComposedDishesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ComposedDishesTableTable> {
  $$ComposedDishesTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> composedDishItemsTableRefs(
    Expression<bool> Function($$ComposedDishItemsTableTableFilterComposer f) f,
  ) {
    final $$ComposedDishItemsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.composedDishItemsTable,
          getReferencedColumn: (t) => t.dishId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComposedDishItemsTableTableFilterComposer(
                $db: $db,
                $table: $db.composedDishItemsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ComposedDishesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ComposedDishesTableTable> {
  $$ComposedDishesTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ComposedDishesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComposedDishesTableTable> {
  $$ComposedDishesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> composedDishItemsTableRefs<T extends Object>(
    Expression<T> Function($$ComposedDishItemsTableTableAnnotationComposer a) f,
  ) {
    final $$ComposedDishItemsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.composedDishItemsTable,
          getReferencedColumn: (t) => t.dishId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComposedDishItemsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.composedDishItemsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ComposedDishesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComposedDishesTableTable,
          ComposedDishesTableData,
          $$ComposedDishesTableTableFilterComposer,
          $$ComposedDishesTableTableOrderingComposer,
          $$ComposedDishesTableTableAnnotationComposer,
          $$ComposedDishesTableTableCreateCompanionBuilder,
          $$ComposedDishesTableTableUpdateCompanionBuilder,
          (ComposedDishesTableData, $$ComposedDishesTableTableReferences),
          ComposedDishesTableData,
          PrefetchHooks Function({bool composedDishItemsTableRefs})
        > {
  $$ComposedDishesTableTableTableManager(
    _$AppDatabase db,
    $ComposedDishesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComposedDishesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ComposedDishesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ComposedDishesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ComposedDishesTableCompanion(
                id: id,
                name: name,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime createdAt,
              }) => ComposedDishesTableCompanion.insert(
                id: id,
                name: name,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ComposedDishesTableTable,
                    ComposedDishesTableData
                  >(table),
                  $$ComposedDishesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({composedDishItemsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (composedDishItemsTableRefs) db.composedDishItemsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (composedDishItemsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      ComposedDishesTableData,
                      $ComposedDishesTableTable,
                      ComposedDishItemsTableData,
                      $ComposedDishItemsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$ComposedDishesTableTableReferences
                          ._composedDishItemsTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ComposedDishesTableTableReferences(
                            db,
                            table,
                            p0,
                          ).composedDishItemsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'dish_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ComposedDishesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComposedDishesTableTable,
      ComposedDishesTableData,
      $$ComposedDishesTableTableFilterComposer,
      $$ComposedDishesTableTableOrderingComposer,
      $$ComposedDishesTableTableAnnotationComposer,
      $$ComposedDishesTableTableCreateCompanionBuilder,
      $$ComposedDishesTableTableUpdateCompanionBuilder,
      (ComposedDishesTableData, $$ComposedDishesTableTableReferences),
      ComposedDishesTableData,
      PrefetchHooks Function({bool composedDishItemsTableRefs})
    >;
typedef $$ComposedDishItemsTableTableCreateCompanionBuilder =
    ComposedDishItemsTableCompanion Function({
      Value<int> id,
      required int dishId,
      required int foodId,
      required double grams,
    });
typedef $$ComposedDishItemsTableTableUpdateCompanionBuilder =
    ComposedDishItemsTableCompanion Function({
      Value<int> id,
      Value<int> dishId,
      Value<int> foodId,
      Value<double> grams,
    });

final class $$ComposedDishItemsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ComposedDishItemsTableTable,
          ComposedDishItemsTableData
        > {
  $$ComposedDishItemsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ComposedDishesTableTable _dishIdTable(_$AppDatabase db) => db
      .composedDishesTable
      .createAlias('composed_dish_items__dish_id__composed_dishes__id');

  $$ComposedDishesTableTableProcessedTableManager get dishId {
    final $_column = $_itemColumn<int>('dish_id')!;

    final manager = $$ComposedDishesTableTableTableManager(
      $_db,
      $_db.composedDishesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_dishIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $FoodsTableTable _foodIdTable(_$AppDatabase db) =>
      db.foodsTable.createAlias('composed_dish_items__food_id__foods__id');

  $$FoodsTableTableProcessedTableManager get foodId {
    final $_column = $_itemColumn<int>('food_id')!;

    final manager = $$FoodsTableTableTableManager(
      $_db,
      $_db.foodsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_foodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ComposedDishItemsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ComposedDishItemsTableTable> {
  $$ComposedDishItemsTableTableFilterComposer({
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

  ColumnFilters<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnFilters(column),
  );

  $$ComposedDishesTableTableFilterComposer get dishId {
    final $$ComposedDishesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dishId,
      referencedTable: $db.composedDishesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComposedDishesTableTableFilterComposer(
            $db: $db,
            $table: $db.composedDishesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FoodsTableTableFilterComposer get foodId {
    final $$FoodsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foodsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableTableFilterComposer(
            $db: $db,
            $table: $db.foodsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComposedDishItemsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ComposedDishItemsTableTable> {
  $$ComposedDishItemsTableTableOrderingComposer({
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

  ColumnOrderings<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnOrderings(column),
  );

  $$ComposedDishesTableTableOrderingComposer get dishId {
    final $$ComposedDishesTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.dishId,
          referencedTable: $db.composedDishesTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComposedDishesTableTableOrderingComposer(
                $db: $db,
                $table: $db.composedDishesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$FoodsTableTableOrderingComposer get foodId {
    final $$FoodsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foodsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableTableOrderingComposer(
            $db: $db,
            $table: $db.foodsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComposedDishItemsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComposedDishItemsTableTable> {
  $$ComposedDishItemsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  $$ComposedDishesTableTableAnnotationComposer get dishId {
    final $$ComposedDishesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.dishId,
          referencedTable: $db.composedDishesTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComposedDishesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.composedDishesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$FoodsTableTableAnnotationComposer get foodId {
    final $$FoodsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foodsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.foodsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComposedDishItemsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComposedDishItemsTableTable,
          ComposedDishItemsTableData,
          $$ComposedDishItemsTableTableFilterComposer,
          $$ComposedDishItemsTableTableOrderingComposer,
          $$ComposedDishItemsTableTableAnnotationComposer,
          $$ComposedDishItemsTableTableCreateCompanionBuilder,
          $$ComposedDishItemsTableTableUpdateCompanionBuilder,
          (ComposedDishItemsTableData, $$ComposedDishItemsTableTableReferences),
          ComposedDishItemsTableData,
          PrefetchHooks Function({bool dishId, bool foodId})
        > {
  $$ComposedDishItemsTableTableTableManager(
    _$AppDatabase db,
    $ComposedDishItemsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComposedDishItemsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ComposedDishItemsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ComposedDishItemsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> dishId = const Value.absent(),
                Value<int> foodId = const Value.absent(),
                Value<double> grams = const Value.absent(),
              }) => ComposedDishItemsTableCompanion(
                id: id,
                dishId: dishId,
                foodId: foodId,
                grams: grams,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int dishId,
                required int foodId,
                required double grams,
              }) => ComposedDishItemsTableCompanion.insert(
                id: id,
                dishId: dishId,
                foodId: foodId,
                grams: grams,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ComposedDishItemsTableTable,
                    ComposedDishItemsTableData
                  >(table),
                  $$ComposedDishItemsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({dishId = false, foodId = false}) {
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
                    if (dishId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.dishId,
                        referencedTable: $$ComposedDishItemsTableTableReferences
                            ._dishIdTable(db),
                        referencedColumn:
                            $$ComposedDishItemsTableTableReferences
                                ._dishIdTable(db)
                                .id,
                      ) as T;
                    }
                    if (foodId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.foodId,
                        referencedTable: $$ComposedDishItemsTableTableReferences
                            ._foodIdTable(db),
                        referencedColumn:
                            $$ComposedDishItemsTableTableReferences
                                ._foodIdTable(db)
                                .id,
                      ) as T;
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

typedef $$ComposedDishItemsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComposedDishItemsTableTable,
      ComposedDishItemsTableData,
      $$ComposedDishItemsTableTableFilterComposer,
      $$ComposedDishItemsTableTableOrderingComposer,
      $$ComposedDishItemsTableTableAnnotationComposer,
      $$ComposedDishItemsTableTableCreateCompanionBuilder,
      $$ComposedDishItemsTableTableUpdateCompanionBuilder,
      (ComposedDishItemsTableData, $$ComposedDishItemsTableTableReferences),
      ComposedDishItemsTableData,
      PrefetchHooks Function({bool dishId, bool foodId})
    >;
typedef $$MealEntriesTableTableCreateCompanionBuilder =
    MealEntriesTableCompanion Function({
      Value<int> id,
      required int foodId,
      required double grams,
      required String mealType,
      required DateTime consumedAt,
    });
typedef $$MealEntriesTableTableUpdateCompanionBuilder =
    MealEntriesTableCompanion Function({
      Value<int> id,
      Value<int> foodId,
      Value<double> grams,
      Value<String> mealType,
      Value<DateTime> consumedAt,
    });

final class $$MealEntriesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MealEntriesTableTable,
          MealEntriesTableData
        > {
  $$MealEntriesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FoodsTableTable _foodIdTable(_$AppDatabase db) =>
      db.foodsTable.createAlias('meal_entries__food_id__foods__id');

  $$FoodsTableTableProcessedTableManager get foodId {
    final $_column = $_itemColumn<int>('food_id')!;

    final manager = $$FoodsTableTableTableManager(
      $_db,
      $_db.foodsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_foodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MealEntriesTableTableFilterComposer
    extends Composer<_$AppDatabase, $MealEntriesTableTable> {
  $$MealEntriesTableTableFilterComposer({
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

  ColumnFilters<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get consumedAt => $composableBuilder(
    column: $table.consumedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$FoodsTableTableFilterComposer get foodId {
    final $$FoodsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foodsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableTableFilterComposer(
            $db: $db,
            $table: $db.foodsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealEntriesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MealEntriesTableTable> {
  $$MealEntriesTableTableOrderingComposer({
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

  ColumnOrderings<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get consumedAt => $composableBuilder(
    column: $table.consumedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$FoodsTableTableOrderingComposer get foodId {
    final $$FoodsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foodsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableTableOrderingComposer(
            $db: $db,
            $table: $db.foodsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealEntriesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealEntriesTableTable> {
  $$MealEntriesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  GeneratedColumn<String> get mealType =>
      $composableBuilder(column: $table.mealType, builder: (column) => column);

  GeneratedColumn<DateTime> get consumedAt => $composableBuilder(
    column: $table.consumedAt,
    builder: (column) => column,
  );

  $$FoodsTableTableAnnotationComposer get foodId {
    final $$FoodsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foodsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.foodsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealEntriesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealEntriesTableTable,
          MealEntriesTableData,
          $$MealEntriesTableTableFilterComposer,
          $$MealEntriesTableTableOrderingComposer,
          $$MealEntriesTableTableAnnotationComposer,
          $$MealEntriesTableTableCreateCompanionBuilder,
          $$MealEntriesTableTableUpdateCompanionBuilder,
          (MealEntriesTableData, $$MealEntriesTableTableReferences),
          MealEntriesTableData,
          PrefetchHooks Function({bool foodId})
        > {
  $$MealEntriesTableTableTableManager(
    _$AppDatabase db,
    $MealEntriesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealEntriesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealEntriesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealEntriesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> foodId = const Value.absent(),
                Value<double> grams = const Value.absent(),
                Value<String> mealType = const Value.absent(),
                Value<DateTime> consumedAt = const Value.absent(),
              }) => MealEntriesTableCompanion(
                id: id,
                foodId: foodId,
                grams: grams,
                mealType: mealType,
                consumedAt: consumedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int foodId,
                required double grams,
                required String mealType,
                required DateTime consumedAt,
              }) => MealEntriesTableCompanion.insert(
                id: id,
                foodId: foodId,
                grams: grams,
                mealType: mealType,
                consumedAt: consumedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealEntriesTableTable, MealEntriesTableData>(
                    table,
                  ),
                  $$MealEntriesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({foodId = false}) {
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
                    if (foodId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.foodId,
                        referencedTable: $$MealEntriesTableTableReferences
                            ._foodIdTable(db),
                        referencedColumn: $$MealEntriesTableTableReferences
                            ._foodIdTable(db)
                            .id,
                      ) as T;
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

typedef $$MealEntriesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealEntriesTableTable,
      MealEntriesTableData,
      $$MealEntriesTableTableFilterComposer,
      $$MealEntriesTableTableOrderingComposer,
      $$MealEntriesTableTableAnnotationComposer,
      $$MealEntriesTableTableCreateCompanionBuilder,
      $$MealEntriesTableTableUpdateCompanionBuilder,
      (MealEntriesTableData, $$MealEntriesTableTableReferences),
      MealEntriesTableData,
      PrefetchHooks Function({bool foodId})
    >;
typedef $$DailySettingsTableTableCreateCompanionBuilder =
    DailySettingsTableCompanion Function({
      Value<int> id,
      Value<double> dailyGoalKcal,
      Value<int> waterTargetGlasses,
      Value<int> glassVolumeMl,
    });
typedef $$DailySettingsTableTableUpdateCompanionBuilder =
    DailySettingsTableCompanion Function({
      Value<int> id,
      Value<double> dailyGoalKcal,
      Value<int> waterTargetGlasses,
      Value<int> glassVolumeMl,
    });

class $$DailySettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $DailySettingsTableTable> {
  $$DailySettingsTableTableFilterComposer({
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

  ColumnFilters<double> get dailyGoalKcal => $composableBuilder(
    column: $table.dailyGoalKcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterTargetGlasses => $composableBuilder(
    column: $table.waterTargetGlasses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get glassVolumeMl => $composableBuilder(
    column: $table.glassVolumeMl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailySettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DailySettingsTableTable> {
  $$DailySettingsTableTableOrderingComposer({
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

  ColumnOrderings<double> get dailyGoalKcal => $composableBuilder(
    column: $table.dailyGoalKcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterTargetGlasses => $composableBuilder(
    column: $table.waterTargetGlasses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get glassVolumeMl => $composableBuilder(
    column: $table.glassVolumeMl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailySettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailySettingsTableTable> {
  $$DailySettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get dailyGoalKcal => $composableBuilder(
    column: $table.dailyGoalKcal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waterTargetGlasses => $composableBuilder(
    column: $table.waterTargetGlasses,
    builder: (column) => column,
  );

  GeneratedColumn<int> get glassVolumeMl => $composableBuilder(
    column: $table.glassVolumeMl,
    builder: (column) => column,
  );
}

class $$DailySettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailySettingsTableTable,
          DailySettingsTableData,
          $$DailySettingsTableTableFilterComposer,
          $$DailySettingsTableTableOrderingComposer,
          $$DailySettingsTableTableAnnotationComposer,
          $$DailySettingsTableTableCreateCompanionBuilder,
          $$DailySettingsTableTableUpdateCompanionBuilder,
          (
            DailySettingsTableData,
            BaseReferences<
              _$AppDatabase,
              $DailySettingsTableTable,
              DailySettingsTableData
            >,
          ),
          DailySettingsTableData,
          PrefetchHooks Function()
        > {
  $$DailySettingsTableTableTableManager(
    _$AppDatabase db,
    $DailySettingsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailySettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailySettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailySettingsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> dailyGoalKcal = const Value.absent(),
                Value<int> waterTargetGlasses = const Value.absent(),
                Value<int> glassVolumeMl = const Value.absent(),
              }) => DailySettingsTableCompanion(
                id: id,
                dailyGoalKcal: dailyGoalKcal,
                waterTargetGlasses: waterTargetGlasses,
                glassVolumeMl: glassVolumeMl,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> dailyGoalKcal = const Value.absent(),
                Value<int> waterTargetGlasses = const Value.absent(),
                Value<int> glassVolumeMl = const Value.absent(),
              }) => DailySettingsTableCompanion.insert(
                id: id,
                dailyGoalKcal: dailyGoalKcal,
                waterTargetGlasses: waterTargetGlasses,
                glassVolumeMl: glassVolumeMl,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DailySettingsTableTable, DailySettingsTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $DailySettingsTableTable,
                    DailySettingsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailySettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailySettingsTableTable,
      DailySettingsTableData,
      $$DailySettingsTableTableFilterComposer,
      $$DailySettingsTableTableOrderingComposer,
      $$DailySettingsTableTableAnnotationComposer,
      $$DailySettingsTableTableCreateCompanionBuilder,
      $$DailySettingsTableTableUpdateCompanionBuilder,
      (
        DailySettingsTableData,
        BaseReferences<
          _$AppDatabase,
          $DailySettingsTableTable,
          DailySettingsTableData
        >,
      ),
      DailySettingsTableData,
      PrefetchHooks Function()
    >;
typedef $$WaterLogsTableTableCreateCompanionBuilder =
    WaterLogsTableCompanion Function({
      required DateTime dayDate,
      Value<int> glasses,
      Value<int> rowid,
    });
typedef $$WaterLogsTableTableUpdateCompanionBuilder =
    WaterLogsTableCompanion Function({
      Value<DateTime> dayDate,
      Value<int> glasses,
      Value<int> rowid,
    });

class $$WaterLogsTableTableFilterComposer
    extends Composer<_$AppDatabase, $WaterLogsTableTable> {
  $$WaterLogsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get dayDate => $composableBuilder(
    column: $table.dayDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get glasses => $composableBuilder(
    column: $table.glasses,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WaterLogsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $WaterLogsTableTable> {
  $$WaterLogsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get dayDate => $composableBuilder(
    column: $table.dayDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get glasses => $composableBuilder(
    column: $table.glasses,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WaterLogsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $WaterLogsTableTable> {
  $$WaterLogsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get dayDate =>
      $composableBuilder(column: $table.dayDate, builder: (column) => column);

  GeneratedColumn<int> get glasses =>
      $composableBuilder(column: $table.glasses, builder: (column) => column);
}

class $$WaterLogsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WaterLogsTableTable,
          WaterLogsTableData,
          $$WaterLogsTableTableFilterComposer,
          $$WaterLogsTableTableOrderingComposer,
          $$WaterLogsTableTableAnnotationComposer,
          $$WaterLogsTableTableCreateCompanionBuilder,
          $$WaterLogsTableTableUpdateCompanionBuilder,
          (
            WaterLogsTableData,
            BaseReferences<
              _$AppDatabase,
              $WaterLogsTableTable,
              WaterLogsTableData
            >,
          ),
          WaterLogsTableData,
          PrefetchHooks Function()
        > {
  $$WaterLogsTableTableTableManager(
    _$AppDatabase db,
    $WaterLogsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WaterLogsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WaterLogsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WaterLogsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> dayDate = const Value.absent(),
                Value<int> glasses = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterLogsTableCompanion(
                dayDate: dayDate,
                glasses: glasses,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime dayDate,
                Value<int> glasses = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterLogsTableCompanion.insert(
                dayDate: dayDate,
                glasses: glasses,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WaterLogsTableTable, WaterLogsTableData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $WaterLogsTableTable,
                    WaterLogsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WaterLogsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WaterLogsTableTable,
      WaterLogsTableData,
      $$WaterLogsTableTableFilterComposer,
      $$WaterLogsTableTableOrderingComposer,
      $$WaterLogsTableTableAnnotationComposer,
      $$WaterLogsTableTableCreateCompanionBuilder,
      $$WaterLogsTableTableUpdateCompanionBuilder,
      (
        WaterLogsTableData,
        BaseReferences<_$AppDatabase, $WaterLogsTableTable, WaterLogsTableData>,
      ),
      WaterLogsTableData,
      PrefetchHooks Function()
    >;
typedef $$UserProfilesTableTableCreateCompanionBuilder =
    UserProfilesTableCompanion Function({
      Value<int> id,
      Value<String> sex,
      Value<int> age,
      Value<double> weightKg,
      Value<double> heightCm,
      Value<String> activityLevel,
      Value<String> weightGoal,
      Value<double?> customDailyGoalKcal,
      Value<DateTime?> updatedAt,
    });
typedef $$UserProfilesTableTableUpdateCompanionBuilder =
    UserProfilesTableCompanion Function({
      Value<int> id,
      Value<String> sex,
      Value<int> age,
      Value<double> weightKg,
      Value<double> heightCm,
      Value<String> activityLevel,
      Value<String> weightGoal,
      Value<double?> customDailyGoalKcal,
      Value<DateTime?> updatedAt,
    });

class $$UserProfilesTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTableTable> {
  $$UserProfilesTableTableFilterComposer({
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

  ColumnFilters<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weightGoal => $composableBuilder(
    column: $table.weightGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get customDailyGoalKcal => $composableBuilder(
    column: $table.customDailyGoalKcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfilesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTableTable> {
  $$UserProfilesTableTableOrderingComposer({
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

  ColumnOrderings<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weightGoal => $composableBuilder(
    column: $table.weightGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get customDailyGoalKcal => $composableBuilder(
    column: $table.customDailyGoalKcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfilesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTableTable> {
  $$UserProfilesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sex =>
      $composableBuilder(column: $table.sex, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<double> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get weightGoal => $composableBuilder(
    column: $table.weightGoal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get customDailyGoalKcal => $composableBuilder(
    column: $table.customDailyGoalKcal,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserProfilesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTableTable,
          UserProfilesTableData,
          $$UserProfilesTableTableFilterComposer,
          $$UserProfilesTableTableOrderingComposer,
          $$UserProfilesTableTableAnnotationComposer,
          $$UserProfilesTableTableCreateCompanionBuilder,
          $$UserProfilesTableTableUpdateCompanionBuilder,
          (
            UserProfilesTableData,
            BaseReferences<
              _$AppDatabase,
              $UserProfilesTableTable,
              UserProfilesTableData
            >,
          ),
          UserProfilesTableData,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableTableManager(
    _$AppDatabase db,
    $UserProfilesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sex = const Value.absent(),
                Value<int> age = const Value.absent(),
                Value<double> weightKg = const Value.absent(),
                Value<double> heightCm = const Value.absent(),
                Value<String> activityLevel = const Value.absent(),
                Value<String> weightGoal = const Value.absent(),
                Value<double?> customDailyGoalKcal = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => UserProfilesTableCompanion(
                id: id,
                sex: sex,
                age: age,
                weightKg: weightKg,
                heightCm: heightCm,
                activityLevel: activityLevel,
                weightGoal: weightGoal,
                customDailyGoalKcal: customDailyGoalKcal,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sex = const Value.absent(),
                Value<int> age = const Value.absent(),
                Value<double> weightKg = const Value.absent(),
                Value<double> heightCm = const Value.absent(),
                Value<String> activityLevel = const Value.absent(),
                Value<String> weightGoal = const Value.absent(),
                Value<double?> customDailyGoalKcal = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => UserProfilesTableCompanion.insert(
                id: id,
                sex: sex,
                age: age,
                weightKg: weightKg,
                heightCm: heightCm,
                activityLevel: activityLevel,
                weightGoal: weightGoal,
                customDailyGoalKcal: customDailyGoalKcal,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserProfilesTableTable, UserProfilesTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $UserProfilesTableTable,
                    UserProfilesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTableTable,
      UserProfilesTableData,
      $$UserProfilesTableTableFilterComposer,
      $$UserProfilesTableTableOrderingComposer,
      $$UserProfilesTableTableAnnotationComposer,
      $$UserProfilesTableTableCreateCompanionBuilder,
      $$UserProfilesTableTableUpdateCompanionBuilder,
      (
        UserProfilesTableData,
        BaseReferences<
          _$AppDatabase,
          $UserProfilesTableTable,
          UserProfilesTableData
        >,
      ),
      UserProfilesTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FoodsTableTableTableManager get foodsTable =>
      $$FoodsTableTableTableManager(_db, _db.foodsTable);
  $$ComposedDishesTableTableTableManager get composedDishesTable =>
      $$ComposedDishesTableTableTableManager(_db, _db.composedDishesTable);
  $$ComposedDishItemsTableTableTableManager get composedDishItemsTable =>
      $$ComposedDishItemsTableTableTableManager(
        _db,
        _db.composedDishItemsTable,
      );
  $$MealEntriesTableTableTableManager get mealEntriesTable =>
      $$MealEntriesTableTableTableManager(_db, _db.mealEntriesTable);
  $$DailySettingsTableTableTableManager get dailySettingsTable =>
      $$DailySettingsTableTableTableManager(_db, _db.dailySettingsTable);
  $$WaterLogsTableTableTableManager get waterLogsTable =>
      $$WaterLogsTableTableTableManager(_db, _db.waterLogsTable);
  $$UserProfilesTableTableTableManager get userProfilesTable =>
      $$UserProfilesTableTableTableManager(_db, _db.userProfilesTable);
}
