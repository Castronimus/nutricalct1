// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class FoodCart extends Table with TableInfo<FoodCart, FoodCartTable> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  FoodCart(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _carbohydratesMeta = const VerificationMeta(
    'carbohydrates',
  );
  late final GeneratedColumn<double> carbohydrates = GeneratedColumn<double>(
    'carbohydrates',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _measurementMeta = const VerificationMeta(
    'measurement',
  );
  late final GeneratedColumn<String> measurement = GeneratedColumn<String>(
    'measurement',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _proteinsMeta = const VerificationMeta(
    'proteins',
  );
  late final GeneratedColumn<double> proteins = GeneratedColumn<double>(
    'proteins',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _caloriesMeta = const VerificationMeta(
    'calories',
  );
  late final GeneratedColumn<double> calories = GeneratedColumn<double>(
    'calories',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _fatMeta = const VerificationMeta('fat');
  late final GeneratedColumn<double> fat = GeneratedColumn<double>(
    'fat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    carbohydrates,
    amount,
    measurement,
    proteins,
    calories,
    fat,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_cart';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodCartTable> instance, {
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
    if (data.containsKey('carbohydrates')) {
      context.handle(
        _carbohydratesMeta,
        carbohydrates.isAcceptableOrUnknown(
          data['carbohydrates']!,
          _carbohydratesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_carbohydratesMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('measurement')) {
      context.handle(
        _measurementMeta,
        measurement.isAcceptableOrUnknown(
          data['measurement']!,
          _measurementMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measurementMeta);
    }
    if (data.containsKey('proteins')) {
      context.handle(
        _proteinsMeta,
        proteins.isAcceptableOrUnknown(data['proteins']!, _proteinsMeta),
      );
    } else if (isInserting) {
      context.missing(_proteinsMeta);
    }
    if (data.containsKey('calories')) {
      context.handle(
        _caloriesMeta,
        calories.isAcceptableOrUnknown(data['calories']!, _caloriesMeta),
      );
    } else if (isInserting) {
      context.missing(_caloriesMeta);
    }
    if (data.containsKey('fat')) {
      context.handle(
        _fatMeta,
        fat.isAcceptableOrUnknown(data['fat']!, _fatMeta),
      );
    } else if (isInserting) {
      context.missing(_fatMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodCartTable map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodCartTable(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      carbohydrates: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbohydrates'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      measurement: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measurement'],
      )!,
      proteins: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}proteins'],
      )!,
      calories: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calories'],
      )!,
      fat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat'],
      )!,
    );
  }

  @override
  FoodCart createAlias(String alias) {
    return FoodCart(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class FoodCartTable extends DataClass implements Insertable<FoodCartTable> {
  final int id;
  final String name;
  final double carbohydrates;
  final double amount;
  final String measurement;
  final double proteins;
  final double calories;
  final double fat;
  const FoodCartTable({
    required this.id,
    required this.name,
    required this.carbohydrates,
    required this.amount,
    required this.measurement,
    required this.proteins,
    required this.calories,
    required this.fat,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['carbohydrates'] = Variable<double>(carbohydrates);
    map['amount'] = Variable<double>(amount);
    map['measurement'] = Variable<String>(measurement);
    map['proteins'] = Variable<double>(proteins);
    map['calories'] = Variable<double>(calories);
    map['fat'] = Variable<double>(fat);
    return map;
  }

  FoodCartCompanion toCompanion(bool nullToAbsent) {
    return FoodCartCompanion(
      id: Value(id),
      name: Value(name),
      carbohydrates: Value(carbohydrates),
      amount: Value(amount),
      measurement: Value(measurement),
      proteins: Value(proteins),
      calories: Value(calories),
      fat: Value(fat),
    );
  }

  factory FoodCartTable.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodCartTable(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      carbohydrates: serializer.fromJson<double>(json['carbohydrates']),
      amount: serializer.fromJson<double>(json['amount']),
      measurement: serializer.fromJson<String>(json['measurement']),
      proteins: serializer.fromJson<double>(json['proteins']),
      calories: serializer.fromJson<double>(json['calories']),
      fat: serializer.fromJson<double>(json['fat']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'carbohydrates': serializer.toJson<double>(carbohydrates),
      'amount': serializer.toJson<double>(amount),
      'measurement': serializer.toJson<String>(measurement),
      'proteins': serializer.toJson<double>(proteins),
      'calories': serializer.toJson<double>(calories),
      'fat': serializer.toJson<double>(fat),
    };
  }

  FoodCartTable copyWith({
    int? id,
    String? name,
    double? carbohydrates,
    double? amount,
    String? measurement,
    double? proteins,
    double? calories,
    double? fat,
  }) => FoodCartTable(
    id: id ?? this.id,
    name: name ?? this.name,
    carbohydrates: carbohydrates ?? this.carbohydrates,
    amount: amount ?? this.amount,
    measurement: measurement ?? this.measurement,
    proteins: proteins ?? this.proteins,
    calories: calories ?? this.calories,
    fat: fat ?? this.fat,
  );
  FoodCartTable copyWithCompanion(FoodCartCompanion data) {
    return FoodCartTable(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      carbohydrates: data.carbohydrates.present
          ? data.carbohydrates.value
          : this.carbohydrates,
      amount: data.amount.present ? data.amount.value : this.amount,
      measurement: data.measurement.present
          ? data.measurement.value
          : this.measurement,
      proteins: data.proteins.present ? data.proteins.value : this.proteins,
      calories: data.calories.present ? data.calories.value : this.calories,
      fat: data.fat.present ? data.fat.value : this.fat,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodCartTable(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('carbohydrates: $carbohydrates, ')
          ..write('amount: $amount, ')
          ..write('measurement: $measurement, ')
          ..write('proteins: $proteins, ')
          ..write('calories: $calories, ')
          ..write('fat: $fat')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    carbohydrates,
    amount,
    measurement,
    proteins,
    calories,
    fat,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodCartTable &&
          other.id == this.id &&
          other.name == this.name &&
          other.carbohydrates == this.carbohydrates &&
          other.amount == this.amount &&
          other.measurement == this.measurement &&
          other.proteins == this.proteins &&
          other.calories == this.calories &&
          other.fat == this.fat);
}

class FoodCartCompanion extends UpdateCompanion<FoodCartTable> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> carbohydrates;
  final Value<double> amount;
  final Value<String> measurement;
  final Value<double> proteins;
  final Value<double> calories;
  final Value<double> fat;
  const FoodCartCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.carbohydrates = const Value.absent(),
    this.amount = const Value.absent(),
    this.measurement = const Value.absent(),
    this.proteins = const Value.absent(),
    this.calories = const Value.absent(),
    this.fat = const Value.absent(),
  });
  FoodCartCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required double carbohydrates,
    required double amount,
    required String measurement,
    required double proteins,
    required double calories,
    required double fat,
  }) : name = Value(name),
       carbohydrates = Value(carbohydrates),
       amount = Value(amount),
       measurement = Value(measurement),
       proteins = Value(proteins),
       calories = Value(calories),
       fat = Value(fat);
  static Insertable<FoodCartTable> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? carbohydrates,
    Expression<double>? amount,
    Expression<String>? measurement,
    Expression<double>? proteins,
    Expression<double>? calories,
    Expression<double>? fat,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (carbohydrates != null) 'carbohydrates': carbohydrates,
      if (amount != null) 'amount': amount,
      if (measurement != null) 'measurement': measurement,
      if (proteins != null) 'proteins': proteins,
      if (calories != null) 'calories': calories,
      if (fat != null) 'fat': fat,
    });
  }

  FoodCartCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<double>? carbohydrates,
    Value<double>? amount,
    Value<String>? measurement,
    Value<double>? proteins,
    Value<double>? calories,
    Value<double>? fat,
  }) {
    return FoodCartCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      carbohydrates: carbohydrates ?? this.carbohydrates,
      amount: amount ?? this.amount,
      measurement: measurement ?? this.measurement,
      proteins: proteins ?? this.proteins,
      calories: calories ?? this.calories,
      fat: fat ?? this.fat,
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
    if (carbohydrates.present) {
      map['carbohydrates'] = Variable<double>(carbohydrates.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (measurement.present) {
      map['measurement'] = Variable<String>(measurement.value);
    }
    if (proteins.present) {
      map['proteins'] = Variable<double>(proteins.value);
    }
    if (calories.present) {
      map['calories'] = Variable<double>(calories.value);
    }
    if (fat.present) {
      map['fat'] = Variable<double>(fat.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodCartCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('carbohydrates: $carbohydrates, ')
          ..write('amount: $amount, ')
          ..write('measurement: $measurement, ')
          ..write('proteins: $proteins, ')
          ..write('calories: $calories, ')
          ..write('fat: $fat')
          ..write(')'))
        .toString();
  }
}

class FoodList extends Table with TableInfo<FoodList, FoodListTable> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  FoodList(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _measurementMeta = const VerificationMeta(
    'measurement',
  );
  late final GeneratedColumn<String> measurement = GeneratedColumn<String>(
    'measurement',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _equalsToThisCarbMeta = const VerificationMeta(
    'equalsToThisCarb',
  );
  late final GeneratedColumn<double> equalsToThisCarb = GeneratedColumn<double>(
    'equals_to_this_carb',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _equalsToThisProtMeta = const VerificationMeta(
    'equalsToThisProt',
  );
  late final GeneratedColumn<double> equalsToThisProt = GeneratedColumn<double>(
    'equals_to_this_prot',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _equalsToThisCaloMeta = const VerificationMeta(
    'equalsToThisCalo',
  );
  late final GeneratedColumn<double> equalsToThisCalo = GeneratedColumn<double>(
    'equals_to_this_calo',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _equalsToThisFatMeta = const VerificationMeta(
    'equalsToThisFat',
  );
  late final GeneratedColumn<double> equalsToThisFat = GeneratedColumn<double>(
    'equals_to_this_fat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _typeOfFoodMeta = const VerificationMeta(
    'typeOfFood',
  );
  late final GeneratedColumn<String> typeOfFood = GeneratedColumn<String>(
    'type_of_food',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _oneCupMeta = const VerificationMeta('oneCup');
  late final GeneratedColumn<double> oneCup = GeneratedColumn<double>(
    'one_cup',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _oneUnitMeta = const VerificationMeta(
    'oneUnit',
  );
  late final GeneratedColumn<double> oneUnit = GeneratedColumn<double>(
    'one_unit',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _onePackMeta = const VerificationMeta(
    'onePack',
  );
  late final GeneratedColumn<double> onePack = GeneratedColumn<double>(
    'one_pack',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    name,
    amount,
    measurement,
    equalsToThisCarb,
    equalsToThisProt,
    equalsToThisCalo,
    equalsToThisFat,
    typeOfFood,
    oneCup,
    oneUnit,
    onePack,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_list';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodListTable> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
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
    if (data.containsKey('measurement')) {
      context.handle(
        _measurementMeta,
        measurement.isAcceptableOrUnknown(
          data['measurement']!,
          _measurementMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measurementMeta);
    }
    if (data.containsKey('equals_to_this_carb')) {
      context.handle(
        _equalsToThisCarbMeta,
        equalsToThisCarb.isAcceptableOrUnknown(
          data['equals_to_this_carb']!,
          _equalsToThisCarbMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_equalsToThisCarbMeta);
    }
    if (data.containsKey('equals_to_this_prot')) {
      context.handle(
        _equalsToThisProtMeta,
        equalsToThisProt.isAcceptableOrUnknown(
          data['equals_to_this_prot']!,
          _equalsToThisProtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_equalsToThisProtMeta);
    }
    if (data.containsKey('equals_to_this_calo')) {
      context.handle(
        _equalsToThisCaloMeta,
        equalsToThisCalo.isAcceptableOrUnknown(
          data['equals_to_this_calo']!,
          _equalsToThisCaloMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_equalsToThisCaloMeta);
    }
    if (data.containsKey('equals_to_this_fat')) {
      context.handle(
        _equalsToThisFatMeta,
        equalsToThisFat.isAcceptableOrUnknown(
          data['equals_to_this_fat']!,
          _equalsToThisFatMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_equalsToThisFatMeta);
    }
    if (data.containsKey('type_of_food')) {
      context.handle(
        _typeOfFoodMeta,
        typeOfFood.isAcceptableOrUnknown(
          data['type_of_food']!,
          _typeOfFoodMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_typeOfFoodMeta);
    }
    if (data.containsKey('one_cup')) {
      context.handle(
        _oneCupMeta,
        oneCup.isAcceptableOrUnknown(data['one_cup']!, _oneCupMeta),
      );
    }
    if (data.containsKey('one_unit')) {
      context.handle(
        _oneUnitMeta,
        oneUnit.isAcceptableOrUnknown(data['one_unit']!, _oneUnitMeta),
      );
    }
    if (data.containsKey('one_pack')) {
      context.handle(
        _onePackMeta,
        onePack.isAcceptableOrUnknown(data['one_pack']!, _onePackMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {name};
  @override
  FoodListTable map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodListTable(
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      measurement: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measurement'],
      )!,
      equalsToThisCarb: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}equals_to_this_carb'],
      )!,
      equalsToThisProt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}equals_to_this_prot'],
      )!,
      equalsToThisCalo: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}equals_to_this_calo'],
      )!,
      equalsToThisFat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}equals_to_this_fat'],
      )!,
      typeOfFood: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_of_food'],
      )!,
      oneCup: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}one_cup'],
      ),
      oneUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}one_unit'],
      ),
      onePack: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}one_pack'],
      ),
    );
  }

  @override
  FoodList createAlias(String alias) {
    return FoodList(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class FoodListTable extends DataClass implements Insertable<FoodListTable> {
  final String name;
  final double amount;
  final String measurement;
  final double equalsToThisCarb;
  final double equalsToThisProt;
  final double equalsToThisCalo;
  final double equalsToThisFat;
  final String typeOfFood;
  final double? oneCup;
  final double? oneUnit;
  final double? onePack;
  const FoodListTable({
    required this.name,
    required this.amount,
    required this.measurement,
    required this.equalsToThisCarb,
    required this.equalsToThisProt,
    required this.equalsToThisCalo,
    required this.equalsToThisFat,
    required this.typeOfFood,
    this.oneCup,
    this.oneUnit,
    this.onePack,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['name'] = Variable<String>(name);
    map['amount'] = Variable<double>(amount);
    map['measurement'] = Variable<String>(measurement);
    map['equals_to_this_carb'] = Variable<double>(equalsToThisCarb);
    map['equals_to_this_prot'] = Variable<double>(equalsToThisProt);
    map['equals_to_this_calo'] = Variable<double>(equalsToThisCalo);
    map['equals_to_this_fat'] = Variable<double>(equalsToThisFat);
    map['type_of_food'] = Variable<String>(typeOfFood);
    if (!nullToAbsent || oneCup != null) {
      map['one_cup'] = Variable<double>(oneCup);
    }
    if (!nullToAbsent || oneUnit != null) {
      map['one_unit'] = Variable<double>(oneUnit);
    }
    if (!nullToAbsent || onePack != null) {
      map['one_pack'] = Variable<double>(onePack);
    }
    return map;
  }

  FoodListCompanion toCompanion(bool nullToAbsent) {
    return FoodListCompanion(
      name: Value(name),
      amount: Value(amount),
      measurement: Value(measurement),
      equalsToThisCarb: Value(equalsToThisCarb),
      equalsToThisProt: Value(equalsToThisProt),
      equalsToThisCalo: Value(equalsToThisCalo),
      equalsToThisFat: Value(equalsToThisFat),
      typeOfFood: Value(typeOfFood),
      oneCup: oneCup == null && nullToAbsent
          ? const Value.absent()
          : Value(oneCup),
      oneUnit: oneUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(oneUnit),
      onePack: onePack == null && nullToAbsent
          ? const Value.absent()
          : Value(onePack),
    );
  }

  factory FoodListTable.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodListTable(
      name: serializer.fromJson<String>(json['name']),
      amount: serializer.fromJson<double>(json['amount']),
      measurement: serializer.fromJson<String>(json['measurement']),
      equalsToThisCarb: serializer.fromJson<double>(
        json['equals_to_this_carb'],
      ),
      equalsToThisProt: serializer.fromJson<double>(
        json['equals_to_this_prot'],
      ),
      equalsToThisCalo: serializer.fromJson<double>(
        json['equals_to_this_calo'],
      ),
      equalsToThisFat: serializer.fromJson<double>(json['equals_to_this_fat']),
      typeOfFood: serializer.fromJson<String>(json['type_of_food']),
      oneCup: serializer.fromJson<double?>(json['one_cup']),
      oneUnit: serializer.fromJson<double?>(json['one_unit']),
      onePack: serializer.fromJson<double?>(json['one_pack']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'name': serializer.toJson<String>(name),
      'amount': serializer.toJson<double>(amount),
      'measurement': serializer.toJson<String>(measurement),
      'equals_to_this_carb': serializer.toJson<double>(equalsToThisCarb),
      'equals_to_this_prot': serializer.toJson<double>(equalsToThisProt),
      'equals_to_this_calo': serializer.toJson<double>(equalsToThisCalo),
      'equals_to_this_fat': serializer.toJson<double>(equalsToThisFat),
      'type_of_food': serializer.toJson<String>(typeOfFood),
      'one_cup': serializer.toJson<double?>(oneCup),
      'one_unit': serializer.toJson<double?>(oneUnit),
      'one_pack': serializer.toJson<double?>(onePack),
    };
  }

  FoodListTable copyWith({
    String? name,
    double? amount,
    String? measurement,
    double? equalsToThisCarb,
    double? equalsToThisProt,
    double? equalsToThisCalo,
    double? equalsToThisFat,
    String? typeOfFood,
    Value<double?> oneCup = const Value.absent(),
    Value<double?> oneUnit = const Value.absent(),
    Value<double?> onePack = const Value.absent(),
  }) => FoodListTable(
    name: name ?? this.name,
    amount: amount ?? this.amount,
    measurement: measurement ?? this.measurement,
    equalsToThisCarb: equalsToThisCarb ?? this.equalsToThisCarb,
    equalsToThisProt: equalsToThisProt ?? this.equalsToThisProt,
    equalsToThisCalo: equalsToThisCalo ?? this.equalsToThisCalo,
    equalsToThisFat: equalsToThisFat ?? this.equalsToThisFat,
    typeOfFood: typeOfFood ?? this.typeOfFood,
    oneCup: oneCup.present ? oneCup.value : this.oneCup,
    oneUnit: oneUnit.present ? oneUnit.value : this.oneUnit,
    onePack: onePack.present ? onePack.value : this.onePack,
  );
  FoodListTable copyWithCompanion(FoodListCompanion data) {
    return FoodListTable(
      name: data.name.present ? data.name.value : this.name,
      amount: data.amount.present ? data.amount.value : this.amount,
      measurement: data.measurement.present
          ? data.measurement.value
          : this.measurement,
      equalsToThisCarb: data.equalsToThisCarb.present
          ? data.equalsToThisCarb.value
          : this.equalsToThisCarb,
      equalsToThisProt: data.equalsToThisProt.present
          ? data.equalsToThisProt.value
          : this.equalsToThisProt,
      equalsToThisCalo: data.equalsToThisCalo.present
          ? data.equalsToThisCalo.value
          : this.equalsToThisCalo,
      equalsToThisFat: data.equalsToThisFat.present
          ? data.equalsToThisFat.value
          : this.equalsToThisFat,
      typeOfFood: data.typeOfFood.present
          ? data.typeOfFood.value
          : this.typeOfFood,
      oneCup: data.oneCup.present ? data.oneCup.value : this.oneCup,
      oneUnit: data.oneUnit.present ? data.oneUnit.value : this.oneUnit,
      onePack: data.onePack.present ? data.onePack.value : this.onePack,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodListTable(')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('measurement: $measurement, ')
          ..write('equalsToThisCarb: $equalsToThisCarb, ')
          ..write('equalsToThisProt: $equalsToThisProt, ')
          ..write('equalsToThisCalo: $equalsToThisCalo, ')
          ..write('equalsToThisFat: $equalsToThisFat, ')
          ..write('typeOfFood: $typeOfFood, ')
          ..write('oneCup: $oneCup, ')
          ..write('oneUnit: $oneUnit, ')
          ..write('onePack: $onePack')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    name,
    amount,
    measurement,
    equalsToThisCarb,
    equalsToThisProt,
    equalsToThisCalo,
    equalsToThisFat,
    typeOfFood,
    oneCup,
    oneUnit,
    onePack,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodListTable &&
          other.name == this.name &&
          other.amount == this.amount &&
          other.measurement == this.measurement &&
          other.equalsToThisCarb == this.equalsToThisCarb &&
          other.equalsToThisProt == this.equalsToThisProt &&
          other.equalsToThisCalo == this.equalsToThisCalo &&
          other.equalsToThisFat == this.equalsToThisFat &&
          other.typeOfFood == this.typeOfFood &&
          other.oneCup == this.oneCup &&
          other.oneUnit == this.oneUnit &&
          other.onePack == this.onePack);
}

class FoodListCompanion extends UpdateCompanion<FoodListTable> {
  final Value<String> name;
  final Value<double> amount;
  final Value<String> measurement;
  final Value<double> equalsToThisCarb;
  final Value<double> equalsToThisProt;
  final Value<double> equalsToThisCalo;
  final Value<double> equalsToThisFat;
  final Value<String> typeOfFood;
  final Value<double?> oneCup;
  final Value<double?> oneUnit;
  final Value<double?> onePack;
  final Value<int> rowid;
  const FoodListCompanion({
    this.name = const Value.absent(),
    this.amount = const Value.absent(),
    this.measurement = const Value.absent(),
    this.equalsToThisCarb = const Value.absent(),
    this.equalsToThisProt = const Value.absent(),
    this.equalsToThisCalo = const Value.absent(),
    this.equalsToThisFat = const Value.absent(),
    this.typeOfFood = const Value.absent(),
    this.oneCup = const Value.absent(),
    this.oneUnit = const Value.absent(),
    this.onePack = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodListCompanion.insert({
    required String name,
    required double amount,
    required String measurement,
    required double equalsToThisCarb,
    required double equalsToThisProt,
    required double equalsToThisCalo,
    required double equalsToThisFat,
    required String typeOfFood,
    this.oneCup = const Value.absent(),
    this.oneUnit = const Value.absent(),
    this.onePack = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name),
       amount = Value(amount),
       measurement = Value(measurement),
       equalsToThisCarb = Value(equalsToThisCarb),
       equalsToThisProt = Value(equalsToThisProt),
       equalsToThisCalo = Value(equalsToThisCalo),
       equalsToThisFat = Value(equalsToThisFat),
       typeOfFood = Value(typeOfFood);
  static Insertable<FoodListTable> custom({
    Expression<String>? name,
    Expression<double>? amount,
    Expression<String>? measurement,
    Expression<double>? equalsToThisCarb,
    Expression<double>? equalsToThisProt,
    Expression<double>? equalsToThisCalo,
    Expression<double>? equalsToThisFat,
    Expression<String>? typeOfFood,
    Expression<double>? oneCup,
    Expression<double>? oneUnit,
    Expression<double>? onePack,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (name != null) 'name': name,
      if (amount != null) 'amount': amount,
      if (measurement != null) 'measurement': measurement,
      if (equalsToThisCarb != null) 'equals_to_this_carb': equalsToThisCarb,
      if (equalsToThisProt != null) 'equals_to_this_prot': equalsToThisProt,
      if (equalsToThisCalo != null) 'equals_to_this_calo': equalsToThisCalo,
      if (equalsToThisFat != null) 'equals_to_this_fat': equalsToThisFat,
      if (typeOfFood != null) 'type_of_food': typeOfFood,
      if (oneCup != null) 'one_cup': oneCup,
      if (oneUnit != null) 'one_unit': oneUnit,
      if (onePack != null) 'one_pack': onePack,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodListCompanion copyWith({
    Value<String>? name,
    Value<double>? amount,
    Value<String>? measurement,
    Value<double>? equalsToThisCarb,
    Value<double>? equalsToThisProt,
    Value<double>? equalsToThisCalo,
    Value<double>? equalsToThisFat,
    Value<String>? typeOfFood,
    Value<double?>? oneCup,
    Value<double?>? oneUnit,
    Value<double?>? onePack,
    Value<int>? rowid,
  }) {
    return FoodListCompanion(
      name: name ?? this.name,
      amount: amount ?? this.amount,
      measurement: measurement ?? this.measurement,
      equalsToThisCarb: equalsToThisCarb ?? this.equalsToThisCarb,
      equalsToThisProt: equalsToThisProt ?? this.equalsToThisProt,
      equalsToThisCalo: equalsToThisCalo ?? this.equalsToThisCalo,
      equalsToThisFat: equalsToThisFat ?? this.equalsToThisFat,
      typeOfFood: typeOfFood ?? this.typeOfFood,
      oneCup: oneCup ?? this.oneCup,
      oneUnit: oneUnit ?? this.oneUnit,
      onePack: onePack ?? this.onePack,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (measurement.present) {
      map['measurement'] = Variable<String>(measurement.value);
    }
    if (equalsToThisCarb.present) {
      map['equals_to_this_carb'] = Variable<double>(equalsToThisCarb.value);
    }
    if (equalsToThisProt.present) {
      map['equals_to_this_prot'] = Variable<double>(equalsToThisProt.value);
    }
    if (equalsToThisCalo.present) {
      map['equals_to_this_calo'] = Variable<double>(equalsToThisCalo.value);
    }
    if (equalsToThisFat.present) {
      map['equals_to_this_fat'] = Variable<double>(equalsToThisFat.value);
    }
    if (typeOfFood.present) {
      map['type_of_food'] = Variable<String>(typeOfFood.value);
    }
    if (oneCup.present) {
      map['one_cup'] = Variable<double>(oneCup.value);
    }
    if (oneUnit.present) {
      map['one_unit'] = Variable<double>(oneUnit.value);
    }
    if (onePack.present) {
      map['one_pack'] = Variable<double>(onePack.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodListCompanion(')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('measurement: $measurement, ')
          ..write('equalsToThisCarb: $equalsToThisCarb, ')
          ..write('equalsToThisProt: $equalsToThisProt, ')
          ..write('equalsToThisCalo: $equalsToThisCalo, ')
          ..write('equalsToThisFat: $equalsToThisFat, ')
          ..write('typeOfFood: $typeOfFood, ')
          ..write('oneCup: $oneCup, ')
          ..write('oneUnit: $oneUnit, ')
          ..write('onePack: $onePack, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Dates extends Table with TableInfo<Dates, DatesTable> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Dates(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _timeMeta = const VerificationMeta('time');
  late final GeneratedColumn<String> time = GeneratedColumn<String>(
    'time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _foodsMeta = const VerificationMeta('foods');
  late final GeneratedColumn<String> foods = GeneratedColumn<String>(
    'foods',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _carbohydratesMeta = const VerificationMeta(
    'carbohydrates',
  );
  late final GeneratedColumn<double> carbohydrates = GeneratedColumn<double>(
    'carbohydrates',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _proteinsMeta = const VerificationMeta(
    'proteins',
  );
  late final GeneratedColumn<double> proteins = GeneratedColumn<double>(
    'proteins',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _caloriesMeta = const VerificationMeta(
    'calories',
  );
  late final GeneratedColumn<double> calories = GeneratedColumn<double>(
    'calories',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _fatMeta = const VerificationMeta('fat');
  late final GeneratedColumn<double> fat = GeneratedColumn<double>(
    'fat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    day,
    time,
    foods,
    carbohydrates,
    proteins,
    calories,
    fat,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dates';
  @override
  VerificationContext validateIntegrity(
    Insertable<DatesTable> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('time')) {
      context.handle(
        _timeMeta,
        time.isAcceptableOrUnknown(data['time']!, _timeMeta),
      );
    } else if (isInserting) {
      context.missing(_timeMeta);
    }
    if (data.containsKey('foods')) {
      context.handle(
        _foodsMeta,
        foods.isAcceptableOrUnknown(data['foods']!, _foodsMeta),
      );
    } else if (isInserting) {
      context.missing(_foodsMeta);
    }
    if (data.containsKey('carbohydrates')) {
      context.handle(
        _carbohydratesMeta,
        carbohydrates.isAcceptableOrUnknown(
          data['carbohydrates']!,
          _carbohydratesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_carbohydratesMeta);
    }
    if (data.containsKey('proteins')) {
      context.handle(
        _proteinsMeta,
        proteins.isAcceptableOrUnknown(data['proteins']!, _proteinsMeta),
      );
    } else if (isInserting) {
      context.missing(_proteinsMeta);
    }
    if (data.containsKey('calories')) {
      context.handle(
        _caloriesMeta,
        calories.isAcceptableOrUnknown(data['calories']!, _caloriesMeta),
      );
    } else if (isInserting) {
      context.missing(_caloriesMeta);
    }
    if (data.containsKey('fat')) {
      context.handle(
        _fatMeta,
        fat.isAcceptableOrUnknown(data['fat']!, _fatMeta),
      );
    } else if (isInserting) {
      context.missing(_fatMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DatesTable map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DatesTable(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      time: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time'],
      )!,
      foods: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foods'],
      )!,
      carbohydrates: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbohydrates'],
      )!,
      proteins: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}proteins'],
      )!,
      calories: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calories'],
      )!,
      fat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat'],
      )!,
    );
  }

  @override
  Dates createAlias(String alias) {
    return Dates(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class DatesTable extends DataClass implements Insertable<DatesTable> {
  final int id;
  final String day;
  final String time;
  final String foods;
  final double carbohydrates;
  final double proteins;
  final double calories;
  final double fat;
  const DatesTable({
    required this.id,
    required this.day,
    required this.time,
    required this.foods,
    required this.carbohydrates,
    required this.proteins,
    required this.calories,
    required this.fat,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['day'] = Variable<String>(day);
    map['time'] = Variable<String>(time);
    map['foods'] = Variable<String>(foods);
    map['carbohydrates'] = Variable<double>(carbohydrates);
    map['proteins'] = Variable<double>(proteins);
    map['calories'] = Variable<double>(calories);
    map['fat'] = Variable<double>(fat);
    return map;
  }

  DatesCompanion toCompanion(bool nullToAbsent) {
    return DatesCompanion(
      id: Value(id),
      day: Value(day),
      time: Value(time),
      foods: Value(foods),
      carbohydrates: Value(carbohydrates),
      proteins: Value(proteins),
      calories: Value(calories),
      fat: Value(fat),
    );
  }

  factory DatesTable.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DatesTable(
      id: serializer.fromJson<int>(json['id']),
      day: serializer.fromJson<String>(json['day']),
      time: serializer.fromJson<String>(json['time']),
      foods: serializer.fromJson<String>(json['foods']),
      carbohydrates: serializer.fromJson<double>(json['carbohydrates']),
      proteins: serializer.fromJson<double>(json['proteins']),
      calories: serializer.fromJson<double>(json['calories']),
      fat: serializer.fromJson<double>(json['fat']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'day': serializer.toJson<String>(day),
      'time': serializer.toJson<String>(time),
      'foods': serializer.toJson<String>(foods),
      'carbohydrates': serializer.toJson<double>(carbohydrates),
      'proteins': serializer.toJson<double>(proteins),
      'calories': serializer.toJson<double>(calories),
      'fat': serializer.toJson<double>(fat),
    };
  }

  DatesTable copyWith({
    int? id,
    String? day,
    String? time,
    String? foods,
    double? carbohydrates,
    double? proteins,
    double? calories,
    double? fat,
  }) => DatesTable(
    id: id ?? this.id,
    day: day ?? this.day,
    time: time ?? this.time,
    foods: foods ?? this.foods,
    carbohydrates: carbohydrates ?? this.carbohydrates,
    proteins: proteins ?? this.proteins,
    calories: calories ?? this.calories,
    fat: fat ?? this.fat,
  );
  DatesTable copyWithCompanion(DatesCompanion data) {
    return DatesTable(
      id: data.id.present ? data.id.value : this.id,
      day: data.day.present ? data.day.value : this.day,
      time: data.time.present ? data.time.value : this.time,
      foods: data.foods.present ? data.foods.value : this.foods,
      carbohydrates: data.carbohydrates.present
          ? data.carbohydrates.value
          : this.carbohydrates,
      proteins: data.proteins.present ? data.proteins.value : this.proteins,
      calories: data.calories.present ? data.calories.value : this.calories,
      fat: data.fat.present ? data.fat.value : this.fat,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DatesTable(')
          ..write('id: $id, ')
          ..write('day: $day, ')
          ..write('time: $time, ')
          ..write('foods: $foods, ')
          ..write('carbohydrates: $carbohydrates, ')
          ..write('proteins: $proteins, ')
          ..write('calories: $calories, ')
          ..write('fat: $fat')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, day, time, foods, carbohydrates, proteins, calories, fat);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DatesTable &&
          other.id == this.id &&
          other.day == this.day &&
          other.time == this.time &&
          other.foods == this.foods &&
          other.carbohydrates == this.carbohydrates &&
          other.proteins == this.proteins &&
          other.calories == this.calories &&
          other.fat == this.fat);
}

class DatesCompanion extends UpdateCompanion<DatesTable> {
  final Value<int> id;
  final Value<String> day;
  final Value<String> time;
  final Value<String> foods;
  final Value<double> carbohydrates;
  final Value<double> proteins;
  final Value<double> calories;
  final Value<double> fat;
  const DatesCompanion({
    this.id = const Value.absent(),
    this.day = const Value.absent(),
    this.time = const Value.absent(),
    this.foods = const Value.absent(),
    this.carbohydrates = const Value.absent(),
    this.proteins = const Value.absent(),
    this.calories = const Value.absent(),
    this.fat = const Value.absent(),
  });
  DatesCompanion.insert({
    this.id = const Value.absent(),
    required String day,
    required String time,
    required String foods,
    required double carbohydrates,
    required double proteins,
    required double calories,
    required double fat,
  }) : day = Value(day),
       time = Value(time),
       foods = Value(foods),
       carbohydrates = Value(carbohydrates),
       proteins = Value(proteins),
       calories = Value(calories),
       fat = Value(fat);
  static Insertable<DatesTable> custom({
    Expression<int>? id,
    Expression<String>? day,
    Expression<String>? time,
    Expression<String>? foods,
    Expression<double>? carbohydrates,
    Expression<double>? proteins,
    Expression<double>? calories,
    Expression<double>? fat,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (day != null) 'day': day,
      if (time != null) 'time': time,
      if (foods != null) 'foods': foods,
      if (carbohydrates != null) 'carbohydrates': carbohydrates,
      if (proteins != null) 'proteins': proteins,
      if (calories != null) 'calories': calories,
      if (fat != null) 'fat': fat,
    });
  }

  DatesCompanion copyWith({
    Value<int>? id,
    Value<String>? day,
    Value<String>? time,
    Value<String>? foods,
    Value<double>? carbohydrates,
    Value<double>? proteins,
    Value<double>? calories,
    Value<double>? fat,
  }) {
    return DatesCompanion(
      id: id ?? this.id,
      day: day ?? this.day,
      time: time ?? this.time,
      foods: foods ?? this.foods,
      carbohydrates: carbohydrates ?? this.carbohydrates,
      proteins: proteins ?? this.proteins,
      calories: calories ?? this.calories,
      fat: fat ?? this.fat,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (time.present) {
      map['time'] = Variable<String>(time.value);
    }
    if (foods.present) {
      map['foods'] = Variable<String>(foods.value);
    }
    if (carbohydrates.present) {
      map['carbohydrates'] = Variable<double>(carbohydrates.value);
    }
    if (proteins.present) {
      map['proteins'] = Variable<double>(proteins.value);
    }
    if (calories.present) {
      map['calories'] = Variable<double>(calories.value);
    }
    if (fat.present) {
      map['fat'] = Variable<double>(fat.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DatesCompanion(')
          ..write('id: $id, ')
          ..write('day: $day, ')
          ..write('time: $time, ')
          ..write('foods: $foods, ')
          ..write('carbohydrates: $carbohydrates, ')
          ..write('proteins: $proteins, ')
          ..write('calories: $calories, ')
          ..write('fat: $fat')
          ..write(')'))
        .toString();
  }
}

class User extends Table with TableInfo<User, UserTable> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  User(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _photoMeta = const VerificationMeta('photo');
  late final GeneratedColumn<String> photo = GeneratedColumn<String>(
    'photo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _ratioMeta = const VerificationMeta('ratio');
  late final GeneratedColumn<double> ratio = GeneratedColumn<double>(
    'ratio',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _sensibilityMeta = const VerificationMeta(
    'sensibility',
  );
  late final GeneratedColumn<double> sensibility = GeneratedColumn<double>(
    'sensibility',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, photo, ratio, sensibility];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserTable> instance, {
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
    if (data.containsKey('photo')) {
      context.handle(
        _photoMeta,
        photo.isAcceptableOrUnknown(data['photo']!, _photoMeta),
      );
    }
    if (data.containsKey('ratio')) {
      context.handle(
        _ratioMeta,
        ratio.isAcceptableOrUnknown(data['ratio']!, _ratioMeta),
      );
    }
    if (data.containsKey('sensibility')) {
      context.handle(
        _sensibilityMeta,
        sensibility.isAcceptableOrUnknown(
          data['sensibility']!,
          _sensibilityMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserTable map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserTable(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      photo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo'],
      ),
      ratio: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ratio'],
      ),
      sensibility: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sensibility'],
      ),
    );
  }

  @override
  User createAlias(String alias) {
    return User(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class UserTable extends DataClass implements Insertable<UserTable> {
  final int id;
  final String name;
  final String? photo;
  final double? ratio;
  final double? sensibility;
  const UserTable({
    required this.id,
    required this.name,
    this.photo,
    this.ratio,
    this.sensibility,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || photo != null) {
      map['photo'] = Variable<String>(photo);
    }
    if (!nullToAbsent || ratio != null) {
      map['ratio'] = Variable<double>(ratio);
    }
    if (!nullToAbsent || sensibility != null) {
      map['sensibility'] = Variable<double>(sensibility);
    }
    return map;
  }

  UserCompanion toCompanion(bool nullToAbsent) {
    return UserCompanion(
      id: Value(id),
      name: Value(name),
      photo: photo == null && nullToAbsent
          ? const Value.absent()
          : Value(photo),
      ratio: ratio == null && nullToAbsent
          ? const Value.absent()
          : Value(ratio),
      sensibility: sensibility == null && nullToAbsent
          ? const Value.absent()
          : Value(sensibility),
    );
  }

  factory UserTable.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserTable(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      photo: serializer.fromJson<String?>(json['photo']),
      ratio: serializer.fromJson<double?>(json['ratio']),
      sensibility: serializer.fromJson<double?>(json['sensibility']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'photo': serializer.toJson<String?>(photo),
      'ratio': serializer.toJson<double?>(ratio),
      'sensibility': serializer.toJson<double?>(sensibility),
    };
  }

  UserTable copyWith({
    int? id,
    String? name,
    Value<String?> photo = const Value.absent(),
    Value<double?> ratio = const Value.absent(),
    Value<double?> sensibility = const Value.absent(),
  }) => UserTable(
    id: id ?? this.id,
    name: name ?? this.name,
    photo: photo.present ? photo.value : this.photo,
    ratio: ratio.present ? ratio.value : this.ratio,
    sensibility: sensibility.present ? sensibility.value : this.sensibility,
  );
  UserTable copyWithCompanion(UserCompanion data) {
    return UserTable(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      photo: data.photo.present ? data.photo.value : this.photo,
      ratio: data.ratio.present ? data.ratio.value : this.ratio,
      sensibility: data.sensibility.present
          ? data.sensibility.value
          : this.sensibility,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserTable(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('photo: $photo, ')
          ..write('ratio: $ratio, ')
          ..write('sensibility: $sensibility')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, photo, ratio, sensibility);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserTable &&
          other.id == this.id &&
          other.name == this.name &&
          other.photo == this.photo &&
          other.ratio == this.ratio &&
          other.sensibility == this.sensibility);
}

class UserCompanion extends UpdateCompanion<UserTable> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> photo;
  final Value<double?> ratio;
  final Value<double?> sensibility;
  const UserCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.photo = const Value.absent(),
    this.ratio = const Value.absent(),
    this.sensibility = const Value.absent(),
  });
  UserCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.photo = const Value.absent(),
    this.ratio = const Value.absent(),
    this.sensibility = const Value.absent(),
  }) : name = Value(name);
  static Insertable<UserTable> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? photo,
    Expression<double>? ratio,
    Expression<double>? sensibility,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (photo != null) 'photo': photo,
      if (ratio != null) 'ratio': ratio,
      if (sensibility != null) 'sensibility': sensibility,
    });
  }

  UserCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? photo,
    Value<double?>? ratio,
    Value<double?>? sensibility,
  }) {
    return UserCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      photo: photo ?? this.photo,
      ratio: ratio ?? this.ratio,
      sensibility: sensibility ?? this.sensibility,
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
    if (photo.present) {
      map['photo'] = Variable<String>(photo.value);
    }
    if (ratio.present) {
      map['ratio'] = Variable<double>(ratio.value);
    }
    if (sensibility.present) {
      map['sensibility'] = Variable<double>(sensibility.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('photo: $photo, ')
          ..write('ratio: $ratio, ')
          ..write('sensibility: $sensibility')
          ..write(')'))
        .toString();
  }
}

class InsulinReminders extends Table
    with TableInfo<InsulinReminders, InsulinRemindersTable> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  InsulinReminders(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _hourMeta = const VerificationMeta('hour');
  late final GeneratedColumn<int> hour = GeneratedColumn<int>(
    'hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _minuteMeta = const VerificationMeta('minute');
  late final GeneratedColumn<int> minute = GeneratedColumn<int>(
    'minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _insulinTypeMeta = const VerificationMeta(
    'insulinType',
  );
  late final GeneratedColumn<String> insulinType = GeneratedColumn<String>(
    'insulin_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _doseMeta = const VerificationMeta('dose');
  late final GeneratedColumn<double> dose = GeneratedColumn<double>(
    'dose',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    hour,
    minute,
    enabled,
    insulinType,
    dose,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'insulin_reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<InsulinRemindersTable> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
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
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('insulin_type')) {
      context.handle(
        _insulinTypeMeta,
        insulinType.isAcceptableOrUnknown(
          data['insulin_type']!,
          _insulinTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_insulinTypeMeta);
    }
    if (data.containsKey('dose')) {
      context.handle(
        _doseMeta,
        dose.isAcceptableOrUnknown(data['dose']!, _doseMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InsulinRemindersTable map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InsulinRemindersTable(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      hour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hour'],
      )!,
      minute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minute'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      insulinType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}insulin_type'],
      )!,
      dose: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dose'],
      ),
    );
  }

  @override
  InsulinReminders createAlias(String alias) {
    return InsulinReminders(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class InsulinRemindersTable extends DataClass
    implements Insertable<InsulinRemindersTable> {
  final int id;
  final String title;
  final int hour;
  final int minute;
  final bool enabled;
  final String insulinType;

  /// ej: rapida, basal, correccion, otra
  final double? dose;
  const InsulinRemindersTable({
    required this.id,
    required this.title,
    required this.hour,
    required this.minute,
    required this.enabled,
    required this.insulinType,
    this.dose,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['hour'] = Variable<int>(hour);
    map['minute'] = Variable<int>(minute);
    map['enabled'] = Variable<bool>(enabled);
    map['insulin_type'] = Variable<String>(insulinType);
    if (!nullToAbsent || dose != null) {
      map['dose'] = Variable<double>(dose);
    }
    return map;
  }

  InsulinRemindersCompanion toCompanion(bool nullToAbsent) {
    return InsulinRemindersCompanion(
      id: Value(id),
      title: Value(title),
      hour: Value(hour),
      minute: Value(minute),
      enabled: Value(enabled),
      insulinType: Value(insulinType),
      dose: dose == null && nullToAbsent ? const Value.absent() : Value(dose),
    );
  }

  factory InsulinRemindersTable.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InsulinRemindersTable(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      hour: serializer.fromJson<int>(json['hour']),
      minute: serializer.fromJson<int>(json['minute']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      insulinType: serializer.fromJson<String>(json['insulin_type']),
      dose: serializer.fromJson<double?>(json['dose']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'hour': serializer.toJson<int>(hour),
      'minute': serializer.toJson<int>(minute),
      'enabled': serializer.toJson<bool>(enabled),
      'insulin_type': serializer.toJson<String>(insulinType),
      'dose': serializer.toJson<double?>(dose),
    };
  }

  InsulinRemindersTable copyWith({
    int? id,
    String? title,
    int? hour,
    int? minute,
    bool? enabled,
    String? insulinType,
    Value<double?> dose = const Value.absent(),
  }) => InsulinRemindersTable(
    id: id ?? this.id,
    title: title ?? this.title,
    hour: hour ?? this.hour,
    minute: minute ?? this.minute,
    enabled: enabled ?? this.enabled,
    insulinType: insulinType ?? this.insulinType,
    dose: dose.present ? dose.value : this.dose,
  );
  InsulinRemindersTable copyWithCompanion(InsulinRemindersCompanion data) {
    return InsulinRemindersTable(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      hour: data.hour.present ? data.hour.value : this.hour,
      minute: data.minute.present ? data.minute.value : this.minute,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      insulinType: data.insulinType.present
          ? data.insulinType.value
          : this.insulinType,
      dose: data.dose.present ? data.dose.value : this.dose,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InsulinRemindersTable(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute, ')
          ..write('enabled: $enabled, ')
          ..write('insulinType: $insulinType, ')
          ..write('dose: $dose')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, hour, minute, enabled, insulinType, dose);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InsulinRemindersTable &&
          other.id == this.id &&
          other.title == this.title &&
          other.hour == this.hour &&
          other.minute == this.minute &&
          other.enabled == this.enabled &&
          other.insulinType == this.insulinType &&
          other.dose == this.dose);
}

class InsulinRemindersCompanion extends UpdateCompanion<InsulinRemindersTable> {
  final Value<int> id;
  final Value<String> title;
  final Value<int> hour;
  final Value<int> minute;
  final Value<bool> enabled;
  final Value<String> insulinType;
  final Value<double?> dose;
  const InsulinRemindersCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.hour = const Value.absent(),
    this.minute = const Value.absent(),
    this.enabled = const Value.absent(),
    this.insulinType = const Value.absent(),
    this.dose = const Value.absent(),
  });
  InsulinRemindersCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required int hour,
    required int minute,
    this.enabled = const Value.absent(),
    required String insulinType,
    this.dose = const Value.absent(),
  }) : title = Value(title),
       hour = Value(hour),
       minute = Value(minute),
       insulinType = Value(insulinType);
  static Insertable<InsulinRemindersTable> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<int>? hour,
    Expression<int>? minute,
    Expression<bool>? enabled,
    Expression<String>? insulinType,
    Expression<double>? dose,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (hour != null) 'hour': hour,
      if (minute != null) 'minute': minute,
      if (enabled != null) 'enabled': enabled,
      if (insulinType != null) 'insulin_type': insulinType,
      if (dose != null) 'dose': dose,
    });
  }

  InsulinRemindersCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<int>? hour,
    Value<int>? minute,
    Value<bool>? enabled,
    Value<String>? insulinType,
    Value<double?>? dose,
  }) {
    return InsulinRemindersCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      enabled: enabled ?? this.enabled,
      insulinType: insulinType ?? this.insulinType,
      dose: dose ?? this.dose,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (hour.present) {
      map['hour'] = Variable<int>(hour.value);
    }
    if (minute.present) {
      map['minute'] = Variable<int>(minute.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (insulinType.present) {
      map['insulin_type'] = Variable<String>(insulinType.value);
    }
    if (dose.present) {
      map['dose'] = Variable<double>(dose.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InsulinRemindersCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute, ')
          ..write('enabled: $enabled, ')
          ..write('insulinType: $insulinType, ')
          ..write('dose: $dose')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final FoodCart foodCart = FoodCart(this);
  late final FoodList foodList = FoodList(this);
  late final Dates dates = Dates(this);
  late final User user = User(this);
  late final InsulinReminders insulinReminders = InsulinReminders(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    foodCart,
    foodList,
    dates,
    user,
    insulinReminders,
  ];
}

typedef $FoodCartCreateCompanionBuilder =
    FoodCartCompanion Function({
      Value<int> id,
      required String name,
      required double carbohydrates,
      required double amount,
      required String measurement,
      required double proteins,
      required double calories,
      required double fat,
    });
typedef $FoodCartUpdateCompanionBuilder =
    FoodCartCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<double> carbohydrates,
      Value<double> amount,
      Value<String> measurement,
      Value<double> proteins,
      Value<double> calories,
      Value<double> fat,
    });

class $FoodCartFilterComposer extends Composer<_$AppDatabase, FoodCart> {
  $FoodCartFilterComposer({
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

  ColumnFilters<double> get carbohydrates => $composableBuilder(
    column: $table.carbohydrates,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get measurement => $composableBuilder(
    column: $table.measurement,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteins => $composableBuilder(
    column: $table.proteins,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get calories => $composableBuilder(
    column: $table.calories,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnFilters(column),
  );
}

class $FoodCartOrderingComposer extends Composer<_$AppDatabase, FoodCart> {
  $FoodCartOrderingComposer({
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

  ColumnOrderings<double> get carbohydrates => $composableBuilder(
    column: $table.carbohydrates,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measurement => $composableBuilder(
    column: $table.measurement,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteins => $composableBuilder(
    column: $table.proteins,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get calories => $composableBuilder(
    column: $table.calories,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnOrderings(column),
  );
}

class $FoodCartAnnotationComposer extends Composer<_$AppDatabase, FoodCart> {
  $FoodCartAnnotationComposer({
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

  GeneratedColumn<double> get carbohydrates => $composableBuilder(
    column: $table.carbohydrates,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get measurement => $composableBuilder(
    column: $table.measurement,
    builder: (column) => column,
  );

  GeneratedColumn<double> get proteins =>
      $composableBuilder(column: $table.proteins, builder: (column) => column);

  GeneratedColumn<double> get calories =>
      $composableBuilder(column: $table.calories, builder: (column) => column);

  GeneratedColumn<double> get fat =>
      $composableBuilder(column: $table.fat, builder: (column) => column);
}

class $FoodCartTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          FoodCart,
          FoodCartTable,
          $FoodCartFilterComposer,
          $FoodCartOrderingComposer,
          $FoodCartAnnotationComposer,
          $FoodCartCreateCompanionBuilder,
          $FoodCartUpdateCompanionBuilder,
          (
            FoodCartTable,
            BaseReferences<_$AppDatabase, FoodCart, FoodCartTable>,
          ),
          FoodCartTable,
          PrefetchHooks Function()
        > {
  $FoodCartTableManager(_$AppDatabase db, FoodCart table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $FoodCartFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $FoodCartOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $FoodCartAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> carbohydrates = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> measurement = const Value.absent(),
                Value<double> proteins = const Value.absent(),
                Value<double> calories = const Value.absent(),
                Value<double> fat = const Value.absent(),
              }) => FoodCartCompanion(
                id: id,
                name: name,
                carbohydrates: carbohydrates,
                amount: amount,
                measurement: measurement,
                proteins: proteins,
                calories: calories,
                fat: fat,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required double carbohydrates,
                required double amount,
                required String measurement,
                required double proteins,
                required double calories,
                required double fat,
              }) => FoodCartCompanion.insert(
                id: id,
                name: name,
                carbohydrates: carbohydrates,
                amount: amount,
                measurement: measurement,
                proteins: proteins,
                calories: calories,
                fat: fat,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $FoodCartProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      FoodCart,
      FoodCartTable,
      $FoodCartFilterComposer,
      $FoodCartOrderingComposer,
      $FoodCartAnnotationComposer,
      $FoodCartCreateCompanionBuilder,
      $FoodCartUpdateCompanionBuilder,
      (FoodCartTable, BaseReferences<_$AppDatabase, FoodCart, FoodCartTable>),
      FoodCartTable,
      PrefetchHooks Function()
    >;
typedef $FoodListCreateCompanionBuilder =
    FoodListCompanion Function({
      required String name,
      required double amount,
      required String measurement,
      required double equalsToThisCarb,
      required double equalsToThisProt,
      required double equalsToThisCalo,
      required double equalsToThisFat,
      required String typeOfFood,
      Value<double?> oneCup,
      Value<double?> oneUnit,
      Value<double?> onePack,
      Value<int> rowid,
    });
typedef $FoodListUpdateCompanionBuilder =
    FoodListCompanion Function({
      Value<String> name,
      Value<double> amount,
      Value<String> measurement,
      Value<double> equalsToThisCarb,
      Value<double> equalsToThisProt,
      Value<double> equalsToThisCalo,
      Value<double> equalsToThisFat,
      Value<String> typeOfFood,
      Value<double?> oneCup,
      Value<double?> oneUnit,
      Value<double?> onePack,
      Value<int> rowid,
    });

class $FoodListFilterComposer extends Composer<_$AppDatabase, FoodList> {
  $FoodListFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get measurement => $composableBuilder(
    column: $table.measurement,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get equalsToThisCarb => $composableBuilder(
    column: $table.equalsToThisCarb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get equalsToThisProt => $composableBuilder(
    column: $table.equalsToThisProt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get equalsToThisCalo => $composableBuilder(
    column: $table.equalsToThisCalo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get equalsToThisFat => $composableBuilder(
    column: $table.equalsToThisFat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeOfFood => $composableBuilder(
    column: $table.typeOfFood,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get oneCup => $composableBuilder(
    column: $table.oneCup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get oneUnit => $composableBuilder(
    column: $table.oneUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get onePack => $composableBuilder(
    column: $table.onePack,
    builder: (column) => ColumnFilters(column),
  );
}

class $FoodListOrderingComposer extends Composer<_$AppDatabase, FoodList> {
  $FoodListOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measurement => $composableBuilder(
    column: $table.measurement,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get equalsToThisCarb => $composableBuilder(
    column: $table.equalsToThisCarb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get equalsToThisProt => $composableBuilder(
    column: $table.equalsToThisProt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get equalsToThisCalo => $composableBuilder(
    column: $table.equalsToThisCalo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get equalsToThisFat => $composableBuilder(
    column: $table.equalsToThisFat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeOfFood => $composableBuilder(
    column: $table.typeOfFood,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get oneCup => $composableBuilder(
    column: $table.oneCup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get oneUnit => $composableBuilder(
    column: $table.oneUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get onePack => $composableBuilder(
    column: $table.onePack,
    builder: (column) => ColumnOrderings(column),
  );
}

class $FoodListAnnotationComposer extends Composer<_$AppDatabase, FoodList> {
  $FoodListAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get measurement => $composableBuilder(
    column: $table.measurement,
    builder: (column) => column,
  );

  GeneratedColumn<double> get equalsToThisCarb => $composableBuilder(
    column: $table.equalsToThisCarb,
    builder: (column) => column,
  );

  GeneratedColumn<double> get equalsToThisProt => $composableBuilder(
    column: $table.equalsToThisProt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get equalsToThisCalo => $composableBuilder(
    column: $table.equalsToThisCalo,
    builder: (column) => column,
  );

  GeneratedColumn<double> get equalsToThisFat => $composableBuilder(
    column: $table.equalsToThisFat,
    builder: (column) => column,
  );

  GeneratedColumn<String> get typeOfFood => $composableBuilder(
    column: $table.typeOfFood,
    builder: (column) => column,
  );

  GeneratedColumn<double> get oneCup =>
      $composableBuilder(column: $table.oneCup, builder: (column) => column);

  GeneratedColumn<double> get oneUnit =>
      $composableBuilder(column: $table.oneUnit, builder: (column) => column);

  GeneratedColumn<double> get onePack =>
      $composableBuilder(column: $table.onePack, builder: (column) => column);
}

class $FoodListTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          FoodList,
          FoodListTable,
          $FoodListFilterComposer,
          $FoodListOrderingComposer,
          $FoodListAnnotationComposer,
          $FoodListCreateCompanionBuilder,
          $FoodListUpdateCompanionBuilder,
          (
            FoodListTable,
            BaseReferences<_$AppDatabase, FoodList, FoodListTable>,
          ),
          FoodListTable,
          PrefetchHooks Function()
        > {
  $FoodListTableManager(_$AppDatabase db, FoodList table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $FoodListFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $FoodListOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $FoodListAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> name = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> measurement = const Value.absent(),
                Value<double> equalsToThisCarb = const Value.absent(),
                Value<double> equalsToThisProt = const Value.absent(),
                Value<double> equalsToThisCalo = const Value.absent(),
                Value<double> equalsToThisFat = const Value.absent(),
                Value<String> typeOfFood = const Value.absent(),
                Value<double?> oneCup = const Value.absent(),
                Value<double?> oneUnit = const Value.absent(),
                Value<double?> onePack = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodListCompanion(
                name: name,
                amount: amount,
                measurement: measurement,
                equalsToThisCarb: equalsToThisCarb,
                equalsToThisProt: equalsToThisProt,
                equalsToThisCalo: equalsToThisCalo,
                equalsToThisFat: equalsToThisFat,
                typeOfFood: typeOfFood,
                oneCup: oneCup,
                oneUnit: oneUnit,
                onePack: onePack,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String name,
                required double amount,
                required String measurement,
                required double equalsToThisCarb,
                required double equalsToThisProt,
                required double equalsToThisCalo,
                required double equalsToThisFat,
                required String typeOfFood,
                Value<double?> oneCup = const Value.absent(),
                Value<double?> oneUnit = const Value.absent(),
                Value<double?> onePack = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodListCompanion.insert(
                name: name,
                amount: amount,
                measurement: measurement,
                equalsToThisCarb: equalsToThisCarb,
                equalsToThisProt: equalsToThisProt,
                equalsToThisCalo: equalsToThisCalo,
                equalsToThisFat: equalsToThisFat,
                typeOfFood: typeOfFood,
                oneCup: oneCup,
                oneUnit: oneUnit,
                onePack: onePack,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $FoodListProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      FoodList,
      FoodListTable,
      $FoodListFilterComposer,
      $FoodListOrderingComposer,
      $FoodListAnnotationComposer,
      $FoodListCreateCompanionBuilder,
      $FoodListUpdateCompanionBuilder,
      (FoodListTable, BaseReferences<_$AppDatabase, FoodList, FoodListTable>),
      FoodListTable,
      PrefetchHooks Function()
    >;
typedef $DatesCreateCompanionBuilder =
    DatesCompanion Function({
      Value<int> id,
      required String day,
      required String time,
      required String foods,
      required double carbohydrates,
      required double proteins,
      required double calories,
      required double fat,
    });
typedef $DatesUpdateCompanionBuilder =
    DatesCompanion Function({
      Value<int> id,
      Value<String> day,
      Value<String> time,
      Value<String> foods,
      Value<double> carbohydrates,
      Value<double> proteins,
      Value<double> calories,
      Value<double> fat,
    });

class $DatesFilterComposer extends Composer<_$AppDatabase, Dates> {
  $DatesFilterComposer({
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

  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foods => $composableBuilder(
    column: $table.foods,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbohydrates => $composableBuilder(
    column: $table.carbohydrates,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteins => $composableBuilder(
    column: $table.proteins,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get calories => $composableBuilder(
    column: $table.calories,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnFilters(column),
  );
}

class $DatesOrderingComposer extends Composer<_$AppDatabase, Dates> {
  $DatesOrderingComposer({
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

  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foods => $composableBuilder(
    column: $table.foods,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbohydrates => $composableBuilder(
    column: $table.carbohydrates,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteins => $composableBuilder(
    column: $table.proteins,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get calories => $composableBuilder(
    column: $table.calories,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnOrderings(column),
  );
}

class $DatesAnnotationComposer extends Composer<_$AppDatabase, Dates> {
  $DatesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<String> get time =>
      $composableBuilder(column: $table.time, builder: (column) => column);

  GeneratedColumn<String> get foods =>
      $composableBuilder(column: $table.foods, builder: (column) => column);

  GeneratedColumn<double> get carbohydrates => $composableBuilder(
    column: $table.carbohydrates,
    builder: (column) => column,
  );

  GeneratedColumn<double> get proteins =>
      $composableBuilder(column: $table.proteins, builder: (column) => column);

  GeneratedColumn<double> get calories =>
      $composableBuilder(column: $table.calories, builder: (column) => column);

  GeneratedColumn<double> get fat =>
      $composableBuilder(column: $table.fat, builder: (column) => column);
}

class $DatesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Dates,
          DatesTable,
          $DatesFilterComposer,
          $DatesOrderingComposer,
          $DatesAnnotationComposer,
          $DatesCreateCompanionBuilder,
          $DatesUpdateCompanionBuilder,
          (DatesTable, BaseReferences<_$AppDatabase, Dates, DatesTable>),
          DatesTable,
          PrefetchHooks Function()
        > {
  $DatesTableManager(_$AppDatabase db, Dates table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $DatesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $DatesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $DatesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> day = const Value.absent(),
                Value<String> time = const Value.absent(),
                Value<String> foods = const Value.absent(),
                Value<double> carbohydrates = const Value.absent(),
                Value<double> proteins = const Value.absent(),
                Value<double> calories = const Value.absent(),
                Value<double> fat = const Value.absent(),
              }) => DatesCompanion(
                id: id,
                day: day,
                time: time,
                foods: foods,
                carbohydrates: carbohydrates,
                proteins: proteins,
                calories: calories,
                fat: fat,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String day,
                required String time,
                required String foods,
                required double carbohydrates,
                required double proteins,
                required double calories,
                required double fat,
              }) => DatesCompanion.insert(
                id: id,
                day: day,
                time: time,
                foods: foods,
                carbohydrates: carbohydrates,
                proteins: proteins,
                calories: calories,
                fat: fat,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $DatesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Dates,
      DatesTable,
      $DatesFilterComposer,
      $DatesOrderingComposer,
      $DatesAnnotationComposer,
      $DatesCreateCompanionBuilder,
      $DatesUpdateCompanionBuilder,
      (DatesTable, BaseReferences<_$AppDatabase, Dates, DatesTable>),
      DatesTable,
      PrefetchHooks Function()
    >;
typedef $UserCreateCompanionBuilder =
    UserCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> photo,
      Value<double?> ratio,
      Value<double?> sensibility,
    });
typedef $UserUpdateCompanionBuilder =
    UserCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> photo,
      Value<double?> ratio,
      Value<double?> sensibility,
    });

class $UserFilterComposer extends Composer<_$AppDatabase, User> {
  $UserFilterComposer({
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

  ColumnFilters<String> get photo => $composableBuilder(
    column: $table.photo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ratio => $composableBuilder(
    column: $table.ratio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sensibility => $composableBuilder(
    column: $table.sensibility,
    builder: (column) => ColumnFilters(column),
  );
}

class $UserOrderingComposer extends Composer<_$AppDatabase, User> {
  $UserOrderingComposer({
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

  ColumnOrderings<String> get photo => $composableBuilder(
    column: $table.photo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ratio => $composableBuilder(
    column: $table.ratio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sensibility => $composableBuilder(
    column: $table.sensibility,
    builder: (column) => ColumnOrderings(column),
  );
}

class $UserAnnotationComposer extends Composer<_$AppDatabase, User> {
  $UserAnnotationComposer({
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

  GeneratedColumn<String> get photo =>
      $composableBuilder(column: $table.photo, builder: (column) => column);

  GeneratedColumn<double> get ratio =>
      $composableBuilder(column: $table.ratio, builder: (column) => column);

  GeneratedColumn<double> get sensibility => $composableBuilder(
    column: $table.sensibility,
    builder: (column) => column,
  );
}

class $UserTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          User,
          UserTable,
          $UserFilterComposer,
          $UserOrderingComposer,
          $UserAnnotationComposer,
          $UserCreateCompanionBuilder,
          $UserUpdateCompanionBuilder,
          (UserTable, BaseReferences<_$AppDatabase, User, UserTable>),
          UserTable,
          PrefetchHooks Function()
        > {
  $UserTableManager(_$AppDatabase db, User table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $UserFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $UserOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $UserAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> photo = const Value.absent(),
                Value<double?> ratio = const Value.absent(),
                Value<double?> sensibility = const Value.absent(),
              }) => UserCompanion(
                id: id,
                name: name,
                photo: photo,
                ratio: ratio,
                sensibility: sensibility,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> photo = const Value.absent(),
                Value<double?> ratio = const Value.absent(),
                Value<double?> sensibility = const Value.absent(),
              }) => UserCompanion.insert(
                id: id,
                name: name,
                photo: photo,
                ratio: ratio,
                sensibility: sensibility,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $UserProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      User,
      UserTable,
      $UserFilterComposer,
      $UserOrderingComposer,
      $UserAnnotationComposer,
      $UserCreateCompanionBuilder,
      $UserUpdateCompanionBuilder,
      (UserTable, BaseReferences<_$AppDatabase, User, UserTable>),
      UserTable,
      PrefetchHooks Function()
    >;
typedef $InsulinRemindersCreateCompanionBuilder =
    InsulinRemindersCompanion Function({
      Value<int> id,
      required String title,
      required int hour,
      required int minute,
      Value<bool> enabled,
      required String insulinType,
      Value<double?> dose,
    });
typedef $InsulinRemindersUpdateCompanionBuilder =
    InsulinRemindersCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<int> hour,
      Value<int> minute,
      Value<bool> enabled,
      Value<String> insulinType,
      Value<double?> dose,
    });

class $InsulinRemindersFilterComposer
    extends Composer<_$AppDatabase, InsulinReminders> {
  $InsulinRemindersFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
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

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get insulinType => $composableBuilder(
    column: $table.insulinType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnFilters(column),
  );
}

class $InsulinRemindersOrderingComposer
    extends Composer<_$AppDatabase, InsulinReminders> {
  $InsulinRemindersOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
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

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get insulinType => $composableBuilder(
    column: $table.insulinType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnOrderings(column),
  );
}

class $InsulinRemindersAnnotationComposer
    extends Composer<_$AppDatabase, InsulinReminders> {
  $InsulinRemindersAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get hour =>
      $composableBuilder(column: $table.hour, builder: (column) => column);

  GeneratedColumn<int> get minute =>
      $composableBuilder(column: $table.minute, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<String> get insulinType => $composableBuilder(
    column: $table.insulinType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dose =>
      $composableBuilder(column: $table.dose, builder: (column) => column);
}

class $InsulinRemindersTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          InsulinReminders,
          InsulinRemindersTable,
          $InsulinRemindersFilterComposer,
          $InsulinRemindersOrderingComposer,
          $InsulinRemindersAnnotationComposer,
          $InsulinRemindersCreateCompanionBuilder,
          $InsulinRemindersUpdateCompanionBuilder,
          (
            InsulinRemindersTable,
            BaseReferences<
              _$AppDatabase,
              InsulinReminders,
              InsulinRemindersTable
            >,
          ),
          InsulinRemindersTable,
          PrefetchHooks Function()
        > {
  $InsulinRemindersTableManager(_$AppDatabase db, InsulinReminders table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $InsulinRemindersFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $InsulinRemindersOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $InsulinRemindersAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> hour = const Value.absent(),
                Value<int> minute = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<String> insulinType = const Value.absent(),
                Value<double?> dose = const Value.absent(),
              }) => InsulinRemindersCompanion(
                id: id,
                title: title,
                hour: hour,
                minute: minute,
                enabled: enabled,
                insulinType: insulinType,
                dose: dose,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required int hour,
                required int minute,
                Value<bool> enabled = const Value.absent(),
                required String insulinType,
                Value<double?> dose = const Value.absent(),
              }) => InsulinRemindersCompanion.insert(
                id: id,
                title: title,
                hour: hour,
                minute: minute,
                enabled: enabled,
                insulinType: insulinType,
                dose: dose,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $InsulinRemindersProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      InsulinReminders,
      InsulinRemindersTable,
      $InsulinRemindersFilterComposer,
      $InsulinRemindersOrderingComposer,
      $InsulinRemindersAnnotationComposer,
      $InsulinRemindersCreateCompanionBuilder,
      $InsulinRemindersUpdateCompanionBuilder,
      (
        InsulinRemindersTable,
        BaseReferences<_$AppDatabase, InsulinReminders, InsulinRemindersTable>,
      ),
      InsulinRemindersTable,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $FoodCartTableManager get foodCart =>
      $FoodCartTableManager(_db, _db.foodCart);
  $FoodListTableManager get foodList =>
      $FoodListTableManager(_db, _db.foodList);
  $DatesTableManager get dates => $DatesTableManager(_db, _db.dates);
  $UserTableManager get user => $UserTableManager(_db, _db.user);
  $InsulinRemindersTableManager get insulinReminders =>
      $InsulinRemindersTableManager(_db, _db.insulinReminders);
}
