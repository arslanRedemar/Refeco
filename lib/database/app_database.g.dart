// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $IngredientsTableTable extends IngredientsTable
    with TableInfo<$IngredientsTableTable, IngredientsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IngredientsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _caloriesPer100gMeta = const VerificationMeta(
    'caloriesPer100g',
  );
  @override
  late final GeneratedColumn<double> caloriesPer100g = GeneratedColumn<double>(
    'calories_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _carbohydratesPer100gMeta =
      const VerificationMeta('carbohydratesPer100g');
  @override
  late final GeneratedColumn<double> carbohydratesPer100g =
      GeneratedColumn<double>(
        'carbohydrates_per100g',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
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
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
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
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _fiberPer100gMeta = const VerificationMeta(
    'fiberPer100g',
  );
  @override
  late final GeneratedColumn<double> fiberPer100g = GeneratedColumn<double>(
    'fiber_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _sodiumPer100gMeta = const VerificationMeta(
    'sodiumPer100g',
  );
  @override
  late final GeneratedColumn<double> sodiumPer100g = GeneratedColumn<double>(
    'sodium_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _sugarPer100gMeta = const VerificationMeta(
    'sugarPer100g',
  );
  @override
  late final GeneratedColumn<double> sugarPer100g = GeneratedColumn<double>(
    'sugar_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _saturatedFatPer100gMeta =
      const VerificationMeta('saturatedFatPer100g');
  @override
  late final GeneratedColumn<double> saturatedFatPer100g =
      GeneratedColumn<double>(
        'saturated_fat_per100g',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _calciumPer100gMeta = const VerificationMeta(
    'calciumPer100g',
  );
  @override
  late final GeneratedColumn<double> calciumPer100g = GeneratedColumn<double>(
    'calcium_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _ironPer100gMeta = const VerificationMeta(
    'ironPer100g',
  );
  @override
  late final GeneratedColumn<double> ironPer100g = GeneratedColumn<double>(
    'iron_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _potassiumPer100gMeta = const VerificationMeta(
    'potassiumPer100g',
  );
  @override
  late final GeneratedColumn<double> potassiumPer100g = GeneratedColumn<double>(
    'potassium_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _vitaminCPer100gMeta = const VerificationMeta(
    'vitaminCPer100g',
  );
  @override
  late final GeneratedColumn<double> vitaminCPer100g = GeneratedColumn<double>(
    'vitamin_c_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _vitaminAPer100gMeta = const VerificationMeta(
    'vitaminAPer100g',
  );
  @override
  late final GeneratedColumn<double> vitaminAPer100g = GeneratedColumn<double>(
    'vitamin_a_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _vitaminDPer100gMeta = const VerificationMeta(
    'vitaminDPer100g',
  );
  @override
  late final GeneratedColumn<double> vitaminDPer100g = GeneratedColumn<double>(
    'vitamin_d_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _cholesterolPer100gMeta =
      const VerificationMeta('cholesterolPer100g');
  @override
  late final GeneratedColumn<double> cholesterolPer100g =
      GeneratedColumn<double>(
        'cholesterol_per100g',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _transFatPer100gMeta = const VerificationMeta(
    'transFatPer100g',
  );
  @override
  late final GeneratedColumn<double> transFatPer100g = GeneratedColumn<double>(
    'trans_fat_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _zincPer100gMeta = const VerificationMeta(
    'zincPer100g',
  );
  @override
  late final GeneratedColumn<double> zincPer100g = GeneratedColumn<double>(
    'zinc_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _phosphorusPer100gMeta = const VerificationMeta(
    'phosphorusPer100g',
  );
  @override
  late final GeneratedColumn<double> phosphorusPer100g =
      GeneratedColumn<double>(
        'phosphorus_per100g',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _folatePer100gMeta = const VerificationMeta(
    'folatePer100g',
  );
  @override
  late final GeneratedColumn<double> folatePer100g = GeneratedColumn<double>(
    'folate_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _vitaminB12Per100gMeta = const VerificationMeta(
    'vitaminB12Per100g',
  );
  @override
  late final GeneratedColumn<double> vitaminB12Per100g =
      GeneratedColumn<double>(
        'vitamin_b12_per100g',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _gramsPerUnitMeta = const VerificationMeta(
    'gramsPerUnit',
  );
  @override
  late final GeneratedColumn<double> gramsPerUnit = GeneratedColumn<double>(
    'grams_per_unit',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    category,
    unit,
    caloriesPer100g,
    carbohydratesPer100g,
    proteinPer100g,
    fatPer100g,
    fiberPer100g,
    sodiumPer100g,
    sugarPer100g,
    saturatedFatPer100g,
    calciumPer100g,
    ironPer100g,
    potassiumPer100g,
    vitaminCPer100g,
    vitaminAPer100g,
    vitaminDPer100g,
    cholesterolPer100g,
    transFatPer100g,
    zincPer100g,
    phosphorusPer100g,
    folatePer100g,
    vitaminB12Per100g,
    gramsPerUnit,
    imageUrl,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ingredients';
  @override
  VerificationContext validateIntegrity(
    Insertable<IngredientsTableData> instance, {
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
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('calories_per100g')) {
      context.handle(
        _caloriesPer100gMeta,
        caloriesPer100g.isAcceptableOrUnknown(
          data['calories_per100g']!,
          _caloriesPer100gMeta,
        ),
      );
    }
    if (data.containsKey('carbohydrates_per100g')) {
      context.handle(
        _carbohydratesPer100gMeta,
        carbohydratesPer100g.isAcceptableOrUnknown(
          data['carbohydrates_per100g']!,
          _carbohydratesPer100gMeta,
        ),
      );
    }
    if (data.containsKey('protein_per100g')) {
      context.handle(
        _proteinPer100gMeta,
        proteinPer100g.isAcceptableOrUnknown(
          data['protein_per100g']!,
          _proteinPer100gMeta,
        ),
      );
    }
    if (data.containsKey('fat_per100g')) {
      context.handle(
        _fatPer100gMeta,
        fatPer100g.isAcceptableOrUnknown(data['fat_per100g']!, _fatPer100gMeta),
      );
    }
    if (data.containsKey('fiber_per100g')) {
      context.handle(
        _fiberPer100gMeta,
        fiberPer100g.isAcceptableOrUnknown(
          data['fiber_per100g']!,
          _fiberPer100gMeta,
        ),
      );
    }
    if (data.containsKey('sodium_per100g')) {
      context.handle(
        _sodiumPer100gMeta,
        sodiumPer100g.isAcceptableOrUnknown(
          data['sodium_per100g']!,
          _sodiumPer100gMeta,
        ),
      );
    }
    if (data.containsKey('sugar_per100g')) {
      context.handle(
        _sugarPer100gMeta,
        sugarPer100g.isAcceptableOrUnknown(
          data['sugar_per100g']!,
          _sugarPer100gMeta,
        ),
      );
    }
    if (data.containsKey('saturated_fat_per100g')) {
      context.handle(
        _saturatedFatPer100gMeta,
        saturatedFatPer100g.isAcceptableOrUnknown(
          data['saturated_fat_per100g']!,
          _saturatedFatPer100gMeta,
        ),
      );
    }
    if (data.containsKey('calcium_per100g')) {
      context.handle(
        _calciumPer100gMeta,
        calciumPer100g.isAcceptableOrUnknown(
          data['calcium_per100g']!,
          _calciumPer100gMeta,
        ),
      );
    }
    if (data.containsKey('iron_per100g')) {
      context.handle(
        _ironPer100gMeta,
        ironPer100g.isAcceptableOrUnknown(
          data['iron_per100g']!,
          _ironPer100gMeta,
        ),
      );
    }
    if (data.containsKey('potassium_per100g')) {
      context.handle(
        _potassiumPer100gMeta,
        potassiumPer100g.isAcceptableOrUnknown(
          data['potassium_per100g']!,
          _potassiumPer100gMeta,
        ),
      );
    }
    if (data.containsKey('vitamin_c_per100g')) {
      context.handle(
        _vitaminCPer100gMeta,
        vitaminCPer100g.isAcceptableOrUnknown(
          data['vitamin_c_per100g']!,
          _vitaminCPer100gMeta,
        ),
      );
    }
    if (data.containsKey('vitamin_a_per100g')) {
      context.handle(
        _vitaminAPer100gMeta,
        vitaminAPer100g.isAcceptableOrUnknown(
          data['vitamin_a_per100g']!,
          _vitaminAPer100gMeta,
        ),
      );
    }
    if (data.containsKey('vitamin_d_per100g')) {
      context.handle(
        _vitaminDPer100gMeta,
        vitaminDPer100g.isAcceptableOrUnknown(
          data['vitamin_d_per100g']!,
          _vitaminDPer100gMeta,
        ),
      );
    }
    if (data.containsKey('cholesterol_per100g')) {
      context.handle(
        _cholesterolPer100gMeta,
        cholesterolPer100g.isAcceptableOrUnknown(
          data['cholesterol_per100g']!,
          _cholesterolPer100gMeta,
        ),
      );
    }
    if (data.containsKey('trans_fat_per100g')) {
      context.handle(
        _transFatPer100gMeta,
        transFatPer100g.isAcceptableOrUnknown(
          data['trans_fat_per100g']!,
          _transFatPer100gMeta,
        ),
      );
    }
    if (data.containsKey('zinc_per100g')) {
      context.handle(
        _zincPer100gMeta,
        zincPer100g.isAcceptableOrUnknown(
          data['zinc_per100g']!,
          _zincPer100gMeta,
        ),
      );
    }
    if (data.containsKey('phosphorus_per100g')) {
      context.handle(
        _phosphorusPer100gMeta,
        phosphorusPer100g.isAcceptableOrUnknown(
          data['phosphorus_per100g']!,
          _phosphorusPer100gMeta,
        ),
      );
    }
    if (data.containsKey('folate_per100g')) {
      context.handle(
        _folatePer100gMeta,
        folatePer100g.isAcceptableOrUnknown(
          data['folate_per100g']!,
          _folatePer100gMeta,
        ),
      );
    }
    if (data.containsKey('vitamin_b12_per100g')) {
      context.handle(
        _vitaminB12Per100gMeta,
        vitaminB12Per100g.isAcceptableOrUnknown(
          data['vitamin_b12_per100g']!,
          _vitaminB12Per100gMeta,
        ),
      );
    }
    if (data.containsKey('grams_per_unit')) {
      context.handle(
        _gramsPerUnitMeta,
        gramsPerUnit.isAcceptableOrUnknown(
          data['grams_per_unit']!,
          _gramsPerUnitMeta,
        ),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IngredientsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IngredientsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      caloriesPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calories_per100g'],
      )!,
      carbohydratesPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbohydrates_per100g'],
      )!,
      proteinPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_per100g'],
      )!,
      fatPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_per100g'],
      )!,
      fiberPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fiber_per100g'],
      )!,
      sodiumPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sodium_per100g'],
      )!,
      sugarPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sugar_per100g'],
      )!,
      saturatedFatPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saturated_fat_per100g'],
      )!,
      calciumPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calcium_per100g'],
      )!,
      ironPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}iron_per100g'],
      )!,
      potassiumPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}potassium_per100g'],
      )!,
      vitaminCPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vitamin_c_per100g'],
      )!,
      vitaminAPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vitamin_a_per100g'],
      )!,
      vitaminDPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vitamin_d_per100g'],
      )!,
      cholesterolPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cholesterol_per100g'],
      )!,
      transFatPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}trans_fat_per100g'],
      )!,
      zincPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}zinc_per100g'],
      )!,
      phosphorusPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}phosphorus_per100g'],
      )!,
      folatePer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}folate_per100g'],
      )!,
      vitaminB12Per100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vitamin_b12_per100g'],
      )!,
      gramsPerUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grams_per_unit'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $IngredientsTableTable createAlias(String alias) {
    return $IngredientsTableTable(attachedDatabase, alias);
  }
}

class IngredientsTableData extends DataClass
    implements Insertable<IngredientsTableData> {
  final String id;
  final String name;
  final String category;
  final String unit;
  final double caloriesPer100g;
  final double carbohydratesPer100g;
  final double proteinPer100g;
  final double fatPer100g;
  final double fiberPer100g;
  final double sodiumPer100g;
  final double sugarPer100g;
  final double saturatedFatPer100g;
  final double calciumPer100g;
  final double ironPer100g;
  final double potassiumPer100g;
  final double vitaminCPer100g;
  final double vitaminAPer100g;
  final double vitaminDPer100g;
  final double cholesterolPer100g;
  final double transFatPer100g;
  final double zincPer100g;
  final double phosphorusPer100g;
  final double folatePer100g;
  final double vitaminB12Per100g;
  final double? gramsPerUnit;
  final String? imageUrl;
  final DateTime createdAt;
  const IngredientsTableData({
    required this.id,
    required this.name,
    required this.category,
    required this.unit,
    required this.caloriesPer100g,
    required this.carbohydratesPer100g,
    required this.proteinPer100g,
    required this.fatPer100g,
    required this.fiberPer100g,
    required this.sodiumPer100g,
    required this.sugarPer100g,
    required this.saturatedFatPer100g,
    required this.calciumPer100g,
    required this.ironPer100g,
    required this.potassiumPer100g,
    required this.vitaminCPer100g,
    required this.vitaminAPer100g,
    required this.vitaminDPer100g,
    required this.cholesterolPer100g,
    required this.transFatPer100g,
    required this.zincPer100g,
    required this.phosphorusPer100g,
    required this.folatePer100g,
    required this.vitaminB12Per100g,
    this.gramsPerUnit,
    this.imageUrl,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['unit'] = Variable<String>(unit);
    map['calories_per100g'] = Variable<double>(caloriesPer100g);
    map['carbohydrates_per100g'] = Variable<double>(carbohydratesPer100g);
    map['protein_per100g'] = Variable<double>(proteinPer100g);
    map['fat_per100g'] = Variable<double>(fatPer100g);
    map['fiber_per100g'] = Variable<double>(fiberPer100g);
    map['sodium_per100g'] = Variable<double>(sodiumPer100g);
    map['sugar_per100g'] = Variable<double>(sugarPer100g);
    map['saturated_fat_per100g'] = Variable<double>(saturatedFatPer100g);
    map['calcium_per100g'] = Variable<double>(calciumPer100g);
    map['iron_per100g'] = Variable<double>(ironPer100g);
    map['potassium_per100g'] = Variable<double>(potassiumPer100g);
    map['vitamin_c_per100g'] = Variable<double>(vitaminCPer100g);
    map['vitamin_a_per100g'] = Variable<double>(vitaminAPer100g);
    map['vitamin_d_per100g'] = Variable<double>(vitaminDPer100g);
    map['cholesterol_per100g'] = Variable<double>(cholesterolPer100g);
    map['trans_fat_per100g'] = Variable<double>(transFatPer100g);
    map['zinc_per100g'] = Variable<double>(zincPer100g);
    map['phosphorus_per100g'] = Variable<double>(phosphorusPer100g);
    map['folate_per100g'] = Variable<double>(folatePer100g);
    map['vitamin_b12_per100g'] = Variable<double>(vitaminB12Per100g);
    if (!nullToAbsent || gramsPerUnit != null) {
      map['grams_per_unit'] = Variable<double>(gramsPerUnit);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  IngredientsTableCompanion toCompanion(bool nullToAbsent) {
    return IngredientsTableCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      unit: Value(unit),
      caloriesPer100g: Value(caloriesPer100g),
      carbohydratesPer100g: Value(carbohydratesPer100g),
      proteinPer100g: Value(proteinPer100g),
      fatPer100g: Value(fatPer100g),
      fiberPer100g: Value(fiberPer100g),
      sodiumPer100g: Value(sodiumPer100g),
      sugarPer100g: Value(sugarPer100g),
      saturatedFatPer100g: Value(saturatedFatPer100g),
      calciumPer100g: Value(calciumPer100g),
      ironPer100g: Value(ironPer100g),
      potassiumPer100g: Value(potassiumPer100g),
      vitaminCPer100g: Value(vitaminCPer100g),
      vitaminAPer100g: Value(vitaminAPer100g),
      vitaminDPer100g: Value(vitaminDPer100g),
      cholesterolPer100g: Value(cholesterolPer100g),
      transFatPer100g: Value(transFatPer100g),
      zincPer100g: Value(zincPer100g),
      phosphorusPer100g: Value(phosphorusPer100g),
      folatePer100g: Value(folatePer100g),
      vitaminB12Per100g: Value(vitaminB12Per100g),
      gramsPerUnit: gramsPerUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(gramsPerUnit),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      createdAt: Value(createdAt),
    );
  }

  factory IngredientsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IngredientsTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      unit: serializer.fromJson<String>(json['unit']),
      caloriesPer100g: serializer.fromJson<double>(json['caloriesPer100g']),
      carbohydratesPer100g: serializer.fromJson<double>(
        json['carbohydratesPer100g'],
      ),
      proteinPer100g: serializer.fromJson<double>(json['proteinPer100g']),
      fatPer100g: serializer.fromJson<double>(json['fatPer100g']),
      fiberPer100g: serializer.fromJson<double>(json['fiberPer100g']),
      sodiumPer100g: serializer.fromJson<double>(json['sodiumPer100g']),
      sugarPer100g: serializer.fromJson<double>(json['sugarPer100g']),
      saturatedFatPer100g: serializer.fromJson<double>(
        json['saturatedFatPer100g'],
      ),
      calciumPer100g: serializer.fromJson<double>(json['calciumPer100g']),
      ironPer100g: serializer.fromJson<double>(json['ironPer100g']),
      potassiumPer100g: serializer.fromJson<double>(json['potassiumPer100g']),
      vitaminCPer100g: serializer.fromJson<double>(json['vitaminCPer100g']),
      vitaminAPer100g: serializer.fromJson<double>(json['vitaminAPer100g']),
      vitaminDPer100g: serializer.fromJson<double>(json['vitaminDPer100g']),
      cholesterolPer100g: serializer.fromJson<double>(
        json['cholesterolPer100g'],
      ),
      transFatPer100g: serializer.fromJson<double>(json['transFatPer100g']),
      zincPer100g: serializer.fromJson<double>(json['zincPer100g']),
      phosphorusPer100g: serializer.fromJson<double>(json['phosphorusPer100g']),
      folatePer100g: serializer.fromJson<double>(json['folatePer100g']),
      vitaminB12Per100g: serializer.fromJson<double>(json['vitaminB12Per100g']),
      gramsPerUnit: serializer.fromJson<double?>(json['gramsPerUnit']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'unit': serializer.toJson<String>(unit),
      'caloriesPer100g': serializer.toJson<double>(caloriesPer100g),
      'carbohydratesPer100g': serializer.toJson<double>(carbohydratesPer100g),
      'proteinPer100g': serializer.toJson<double>(proteinPer100g),
      'fatPer100g': serializer.toJson<double>(fatPer100g),
      'fiberPer100g': serializer.toJson<double>(fiberPer100g),
      'sodiumPer100g': serializer.toJson<double>(sodiumPer100g),
      'sugarPer100g': serializer.toJson<double>(sugarPer100g),
      'saturatedFatPer100g': serializer.toJson<double>(saturatedFatPer100g),
      'calciumPer100g': serializer.toJson<double>(calciumPer100g),
      'ironPer100g': serializer.toJson<double>(ironPer100g),
      'potassiumPer100g': serializer.toJson<double>(potassiumPer100g),
      'vitaminCPer100g': serializer.toJson<double>(vitaminCPer100g),
      'vitaminAPer100g': serializer.toJson<double>(vitaminAPer100g),
      'vitaminDPer100g': serializer.toJson<double>(vitaminDPer100g),
      'cholesterolPer100g': serializer.toJson<double>(cholesterolPer100g),
      'transFatPer100g': serializer.toJson<double>(transFatPer100g),
      'zincPer100g': serializer.toJson<double>(zincPer100g),
      'phosphorusPer100g': serializer.toJson<double>(phosphorusPer100g),
      'folatePer100g': serializer.toJson<double>(folatePer100g),
      'vitaminB12Per100g': serializer.toJson<double>(vitaminB12Per100g),
      'gramsPerUnit': serializer.toJson<double?>(gramsPerUnit),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  IngredientsTableData copyWith({
    String? id,
    String? name,
    String? category,
    String? unit,
    double? caloriesPer100g,
    double? carbohydratesPer100g,
    double? proteinPer100g,
    double? fatPer100g,
    double? fiberPer100g,
    double? sodiumPer100g,
    double? sugarPer100g,
    double? saturatedFatPer100g,
    double? calciumPer100g,
    double? ironPer100g,
    double? potassiumPer100g,
    double? vitaminCPer100g,
    double? vitaminAPer100g,
    double? vitaminDPer100g,
    double? cholesterolPer100g,
    double? transFatPer100g,
    double? zincPer100g,
    double? phosphorusPer100g,
    double? folatePer100g,
    double? vitaminB12Per100g,
    Value<double?> gramsPerUnit = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    DateTime? createdAt,
  }) => IngredientsTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    unit: unit ?? this.unit,
    caloriesPer100g: caloriesPer100g ?? this.caloriesPer100g,
    carbohydratesPer100g: carbohydratesPer100g ?? this.carbohydratesPer100g,
    proteinPer100g: proteinPer100g ?? this.proteinPer100g,
    fatPer100g: fatPer100g ?? this.fatPer100g,
    fiberPer100g: fiberPer100g ?? this.fiberPer100g,
    sodiumPer100g: sodiumPer100g ?? this.sodiumPer100g,
    sugarPer100g: sugarPer100g ?? this.sugarPer100g,
    saturatedFatPer100g: saturatedFatPer100g ?? this.saturatedFatPer100g,
    calciumPer100g: calciumPer100g ?? this.calciumPer100g,
    ironPer100g: ironPer100g ?? this.ironPer100g,
    potassiumPer100g: potassiumPer100g ?? this.potassiumPer100g,
    vitaminCPer100g: vitaminCPer100g ?? this.vitaminCPer100g,
    vitaminAPer100g: vitaminAPer100g ?? this.vitaminAPer100g,
    vitaminDPer100g: vitaminDPer100g ?? this.vitaminDPer100g,
    cholesterolPer100g: cholesterolPer100g ?? this.cholesterolPer100g,
    transFatPer100g: transFatPer100g ?? this.transFatPer100g,
    zincPer100g: zincPer100g ?? this.zincPer100g,
    phosphorusPer100g: phosphorusPer100g ?? this.phosphorusPer100g,
    folatePer100g: folatePer100g ?? this.folatePer100g,
    vitaminB12Per100g: vitaminB12Per100g ?? this.vitaminB12Per100g,
    gramsPerUnit: gramsPerUnit.present ? gramsPerUnit.value : this.gramsPerUnit,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    createdAt: createdAt ?? this.createdAt,
  );
  IngredientsTableData copyWithCompanion(IngredientsTableCompanion data) {
    return IngredientsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      unit: data.unit.present ? data.unit.value : this.unit,
      caloriesPer100g: data.caloriesPer100g.present
          ? data.caloriesPer100g.value
          : this.caloriesPer100g,
      carbohydratesPer100g: data.carbohydratesPer100g.present
          ? data.carbohydratesPer100g.value
          : this.carbohydratesPer100g,
      proteinPer100g: data.proteinPer100g.present
          ? data.proteinPer100g.value
          : this.proteinPer100g,
      fatPer100g: data.fatPer100g.present
          ? data.fatPer100g.value
          : this.fatPer100g,
      fiberPer100g: data.fiberPer100g.present
          ? data.fiberPer100g.value
          : this.fiberPer100g,
      sodiumPer100g: data.sodiumPer100g.present
          ? data.sodiumPer100g.value
          : this.sodiumPer100g,
      sugarPer100g: data.sugarPer100g.present
          ? data.sugarPer100g.value
          : this.sugarPer100g,
      saturatedFatPer100g: data.saturatedFatPer100g.present
          ? data.saturatedFatPer100g.value
          : this.saturatedFatPer100g,
      calciumPer100g: data.calciumPer100g.present
          ? data.calciumPer100g.value
          : this.calciumPer100g,
      ironPer100g: data.ironPer100g.present
          ? data.ironPer100g.value
          : this.ironPer100g,
      potassiumPer100g: data.potassiumPer100g.present
          ? data.potassiumPer100g.value
          : this.potassiumPer100g,
      vitaminCPer100g: data.vitaminCPer100g.present
          ? data.vitaminCPer100g.value
          : this.vitaminCPer100g,
      vitaminAPer100g: data.vitaminAPer100g.present
          ? data.vitaminAPer100g.value
          : this.vitaminAPer100g,
      vitaminDPer100g: data.vitaminDPer100g.present
          ? data.vitaminDPer100g.value
          : this.vitaminDPer100g,
      cholesterolPer100g: data.cholesterolPer100g.present
          ? data.cholesterolPer100g.value
          : this.cholesterolPer100g,
      transFatPer100g: data.transFatPer100g.present
          ? data.transFatPer100g.value
          : this.transFatPer100g,
      zincPer100g: data.zincPer100g.present
          ? data.zincPer100g.value
          : this.zincPer100g,
      phosphorusPer100g: data.phosphorusPer100g.present
          ? data.phosphorusPer100g.value
          : this.phosphorusPer100g,
      folatePer100g: data.folatePer100g.present
          ? data.folatePer100g.value
          : this.folatePer100g,
      vitaminB12Per100g: data.vitaminB12Per100g.present
          ? data.vitaminB12Per100g.value
          : this.vitaminB12Per100g,
      gramsPerUnit: data.gramsPerUnit.present
          ? data.gramsPerUnit.value
          : this.gramsPerUnit,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IngredientsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('unit: $unit, ')
          ..write('caloriesPer100g: $caloriesPer100g, ')
          ..write('carbohydratesPer100g: $carbohydratesPer100g, ')
          ..write('proteinPer100g: $proteinPer100g, ')
          ..write('fatPer100g: $fatPer100g, ')
          ..write('fiberPer100g: $fiberPer100g, ')
          ..write('sodiumPer100g: $sodiumPer100g, ')
          ..write('sugarPer100g: $sugarPer100g, ')
          ..write('saturatedFatPer100g: $saturatedFatPer100g, ')
          ..write('calciumPer100g: $calciumPer100g, ')
          ..write('ironPer100g: $ironPer100g, ')
          ..write('potassiumPer100g: $potassiumPer100g, ')
          ..write('vitaminCPer100g: $vitaminCPer100g, ')
          ..write('vitaminAPer100g: $vitaminAPer100g, ')
          ..write('vitaminDPer100g: $vitaminDPer100g, ')
          ..write('cholesterolPer100g: $cholesterolPer100g, ')
          ..write('transFatPer100g: $transFatPer100g, ')
          ..write('zincPer100g: $zincPer100g, ')
          ..write('phosphorusPer100g: $phosphorusPer100g, ')
          ..write('folatePer100g: $folatePer100g, ')
          ..write('vitaminB12Per100g: $vitaminB12Per100g, ')
          ..write('gramsPerUnit: $gramsPerUnit, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    category,
    unit,
    caloriesPer100g,
    carbohydratesPer100g,
    proteinPer100g,
    fatPer100g,
    fiberPer100g,
    sodiumPer100g,
    sugarPer100g,
    saturatedFatPer100g,
    calciumPer100g,
    ironPer100g,
    potassiumPer100g,
    vitaminCPer100g,
    vitaminAPer100g,
    vitaminDPer100g,
    cholesterolPer100g,
    transFatPer100g,
    zincPer100g,
    phosphorusPer100g,
    folatePer100g,
    vitaminB12Per100g,
    gramsPerUnit,
    imageUrl,
    createdAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IngredientsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.unit == this.unit &&
          other.caloriesPer100g == this.caloriesPer100g &&
          other.carbohydratesPer100g == this.carbohydratesPer100g &&
          other.proteinPer100g == this.proteinPer100g &&
          other.fatPer100g == this.fatPer100g &&
          other.fiberPer100g == this.fiberPer100g &&
          other.sodiumPer100g == this.sodiumPer100g &&
          other.sugarPer100g == this.sugarPer100g &&
          other.saturatedFatPer100g == this.saturatedFatPer100g &&
          other.calciumPer100g == this.calciumPer100g &&
          other.ironPer100g == this.ironPer100g &&
          other.potassiumPer100g == this.potassiumPer100g &&
          other.vitaminCPer100g == this.vitaminCPer100g &&
          other.vitaminAPer100g == this.vitaminAPer100g &&
          other.vitaminDPer100g == this.vitaminDPer100g &&
          other.cholesterolPer100g == this.cholesterolPer100g &&
          other.transFatPer100g == this.transFatPer100g &&
          other.zincPer100g == this.zincPer100g &&
          other.phosphorusPer100g == this.phosphorusPer100g &&
          other.folatePer100g == this.folatePer100g &&
          other.vitaminB12Per100g == this.vitaminB12Per100g &&
          other.gramsPerUnit == this.gramsPerUnit &&
          other.imageUrl == this.imageUrl &&
          other.createdAt == this.createdAt);
}

class IngredientsTableCompanion extends UpdateCompanion<IngredientsTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> category;
  final Value<String> unit;
  final Value<double> caloriesPer100g;
  final Value<double> carbohydratesPer100g;
  final Value<double> proteinPer100g;
  final Value<double> fatPer100g;
  final Value<double> fiberPer100g;
  final Value<double> sodiumPer100g;
  final Value<double> sugarPer100g;
  final Value<double> saturatedFatPer100g;
  final Value<double> calciumPer100g;
  final Value<double> ironPer100g;
  final Value<double> potassiumPer100g;
  final Value<double> vitaminCPer100g;
  final Value<double> vitaminAPer100g;
  final Value<double> vitaminDPer100g;
  final Value<double> cholesterolPer100g;
  final Value<double> transFatPer100g;
  final Value<double> zincPer100g;
  final Value<double> phosphorusPer100g;
  final Value<double> folatePer100g;
  final Value<double> vitaminB12Per100g;
  final Value<double?> gramsPerUnit;
  final Value<String?> imageUrl;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const IngredientsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.unit = const Value.absent(),
    this.caloriesPer100g = const Value.absent(),
    this.carbohydratesPer100g = const Value.absent(),
    this.proteinPer100g = const Value.absent(),
    this.fatPer100g = const Value.absent(),
    this.fiberPer100g = const Value.absent(),
    this.sodiumPer100g = const Value.absent(),
    this.sugarPer100g = const Value.absent(),
    this.saturatedFatPer100g = const Value.absent(),
    this.calciumPer100g = const Value.absent(),
    this.ironPer100g = const Value.absent(),
    this.potassiumPer100g = const Value.absent(),
    this.vitaminCPer100g = const Value.absent(),
    this.vitaminAPer100g = const Value.absent(),
    this.vitaminDPer100g = const Value.absent(),
    this.cholesterolPer100g = const Value.absent(),
    this.transFatPer100g = const Value.absent(),
    this.zincPer100g = const Value.absent(),
    this.phosphorusPer100g = const Value.absent(),
    this.folatePer100g = const Value.absent(),
    this.vitaminB12Per100g = const Value.absent(),
    this.gramsPerUnit = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IngredientsTableCompanion.insert({
    required String id,
    required String name,
    required String category,
    required String unit,
    this.caloriesPer100g = const Value.absent(),
    this.carbohydratesPer100g = const Value.absent(),
    this.proteinPer100g = const Value.absent(),
    this.fatPer100g = const Value.absent(),
    this.fiberPer100g = const Value.absent(),
    this.sodiumPer100g = const Value.absent(),
    this.sugarPer100g = const Value.absent(),
    this.saturatedFatPer100g = const Value.absent(),
    this.calciumPer100g = const Value.absent(),
    this.ironPer100g = const Value.absent(),
    this.potassiumPer100g = const Value.absent(),
    this.vitaminCPer100g = const Value.absent(),
    this.vitaminAPer100g = const Value.absent(),
    this.vitaminDPer100g = const Value.absent(),
    this.cholesterolPer100g = const Value.absent(),
    this.transFatPer100g = const Value.absent(),
    this.zincPer100g = const Value.absent(),
    this.phosphorusPer100g = const Value.absent(),
    this.folatePer100g = const Value.absent(),
    this.vitaminB12Per100g = const Value.absent(),
    this.gramsPerUnit = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       category = Value(category),
       unit = Value(unit);
  static Insertable<IngredientsTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? unit,
    Expression<double>? caloriesPer100g,
    Expression<double>? carbohydratesPer100g,
    Expression<double>? proteinPer100g,
    Expression<double>? fatPer100g,
    Expression<double>? fiberPer100g,
    Expression<double>? sodiumPer100g,
    Expression<double>? sugarPer100g,
    Expression<double>? saturatedFatPer100g,
    Expression<double>? calciumPer100g,
    Expression<double>? ironPer100g,
    Expression<double>? potassiumPer100g,
    Expression<double>? vitaminCPer100g,
    Expression<double>? vitaminAPer100g,
    Expression<double>? vitaminDPer100g,
    Expression<double>? cholesterolPer100g,
    Expression<double>? transFatPer100g,
    Expression<double>? zincPer100g,
    Expression<double>? phosphorusPer100g,
    Expression<double>? folatePer100g,
    Expression<double>? vitaminB12Per100g,
    Expression<double>? gramsPerUnit,
    Expression<String>? imageUrl,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (unit != null) 'unit': unit,
      if (caloriesPer100g != null) 'calories_per100g': caloriesPer100g,
      if (carbohydratesPer100g != null)
        'carbohydrates_per100g': carbohydratesPer100g,
      if (proteinPer100g != null) 'protein_per100g': proteinPer100g,
      if (fatPer100g != null) 'fat_per100g': fatPer100g,
      if (fiberPer100g != null) 'fiber_per100g': fiberPer100g,
      if (sodiumPer100g != null) 'sodium_per100g': sodiumPer100g,
      if (sugarPer100g != null) 'sugar_per100g': sugarPer100g,
      if (saturatedFatPer100g != null)
        'saturated_fat_per100g': saturatedFatPer100g,
      if (calciumPer100g != null) 'calcium_per100g': calciumPer100g,
      if (ironPer100g != null) 'iron_per100g': ironPer100g,
      if (potassiumPer100g != null) 'potassium_per100g': potassiumPer100g,
      if (vitaminCPer100g != null) 'vitamin_c_per100g': vitaminCPer100g,
      if (vitaminAPer100g != null) 'vitamin_a_per100g': vitaminAPer100g,
      if (vitaminDPer100g != null) 'vitamin_d_per100g': vitaminDPer100g,
      if (cholesterolPer100g != null) 'cholesterol_per100g': cholesterolPer100g,
      if (transFatPer100g != null) 'trans_fat_per100g': transFatPer100g,
      if (zincPer100g != null) 'zinc_per100g': zincPer100g,
      if (phosphorusPer100g != null) 'phosphorus_per100g': phosphorusPer100g,
      if (folatePer100g != null) 'folate_per100g': folatePer100g,
      if (vitaminB12Per100g != null) 'vitamin_b12_per100g': vitaminB12Per100g,
      if (gramsPerUnit != null) 'grams_per_unit': gramsPerUnit,
      if (imageUrl != null) 'image_url': imageUrl,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IngredientsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? category,
    Value<String>? unit,
    Value<double>? caloriesPer100g,
    Value<double>? carbohydratesPer100g,
    Value<double>? proteinPer100g,
    Value<double>? fatPer100g,
    Value<double>? fiberPer100g,
    Value<double>? sodiumPer100g,
    Value<double>? sugarPer100g,
    Value<double>? saturatedFatPer100g,
    Value<double>? calciumPer100g,
    Value<double>? ironPer100g,
    Value<double>? potassiumPer100g,
    Value<double>? vitaminCPer100g,
    Value<double>? vitaminAPer100g,
    Value<double>? vitaminDPer100g,
    Value<double>? cholesterolPer100g,
    Value<double>? transFatPer100g,
    Value<double>? zincPer100g,
    Value<double>? phosphorusPer100g,
    Value<double>? folatePer100g,
    Value<double>? vitaminB12Per100g,
    Value<double?>? gramsPerUnit,
    Value<String?>? imageUrl,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return IngredientsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      unit: unit ?? this.unit,
      caloriesPer100g: caloriesPer100g ?? this.caloriesPer100g,
      carbohydratesPer100g: carbohydratesPer100g ?? this.carbohydratesPer100g,
      proteinPer100g: proteinPer100g ?? this.proteinPer100g,
      fatPer100g: fatPer100g ?? this.fatPer100g,
      fiberPer100g: fiberPer100g ?? this.fiberPer100g,
      sodiumPer100g: sodiumPer100g ?? this.sodiumPer100g,
      sugarPer100g: sugarPer100g ?? this.sugarPer100g,
      saturatedFatPer100g: saturatedFatPer100g ?? this.saturatedFatPer100g,
      calciumPer100g: calciumPer100g ?? this.calciumPer100g,
      ironPer100g: ironPer100g ?? this.ironPer100g,
      potassiumPer100g: potassiumPer100g ?? this.potassiumPer100g,
      vitaminCPer100g: vitaminCPer100g ?? this.vitaminCPer100g,
      vitaminAPer100g: vitaminAPer100g ?? this.vitaminAPer100g,
      vitaminDPer100g: vitaminDPer100g ?? this.vitaminDPer100g,
      cholesterolPer100g: cholesterolPer100g ?? this.cholesterolPer100g,
      transFatPer100g: transFatPer100g ?? this.transFatPer100g,
      zincPer100g: zincPer100g ?? this.zincPer100g,
      phosphorusPer100g: phosphorusPer100g ?? this.phosphorusPer100g,
      folatePer100g: folatePer100g ?? this.folatePer100g,
      vitaminB12Per100g: vitaminB12Per100g ?? this.vitaminB12Per100g,
      gramsPerUnit: gramsPerUnit ?? this.gramsPerUnit,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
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
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (caloriesPer100g.present) {
      map['calories_per100g'] = Variable<double>(caloriesPer100g.value);
    }
    if (carbohydratesPer100g.present) {
      map['carbohydrates_per100g'] = Variable<double>(
        carbohydratesPer100g.value,
      );
    }
    if (proteinPer100g.present) {
      map['protein_per100g'] = Variable<double>(proteinPer100g.value);
    }
    if (fatPer100g.present) {
      map['fat_per100g'] = Variable<double>(fatPer100g.value);
    }
    if (fiberPer100g.present) {
      map['fiber_per100g'] = Variable<double>(fiberPer100g.value);
    }
    if (sodiumPer100g.present) {
      map['sodium_per100g'] = Variable<double>(sodiumPer100g.value);
    }
    if (sugarPer100g.present) {
      map['sugar_per100g'] = Variable<double>(sugarPer100g.value);
    }
    if (saturatedFatPer100g.present) {
      map['saturated_fat_per100g'] = Variable<double>(
        saturatedFatPer100g.value,
      );
    }
    if (calciumPer100g.present) {
      map['calcium_per100g'] = Variable<double>(calciumPer100g.value);
    }
    if (ironPer100g.present) {
      map['iron_per100g'] = Variable<double>(ironPer100g.value);
    }
    if (potassiumPer100g.present) {
      map['potassium_per100g'] = Variable<double>(potassiumPer100g.value);
    }
    if (vitaminCPer100g.present) {
      map['vitamin_c_per100g'] = Variable<double>(vitaminCPer100g.value);
    }
    if (vitaminAPer100g.present) {
      map['vitamin_a_per100g'] = Variable<double>(vitaminAPer100g.value);
    }
    if (vitaminDPer100g.present) {
      map['vitamin_d_per100g'] = Variable<double>(vitaminDPer100g.value);
    }
    if (cholesterolPer100g.present) {
      map['cholesterol_per100g'] = Variable<double>(cholesterolPer100g.value);
    }
    if (transFatPer100g.present) {
      map['trans_fat_per100g'] = Variable<double>(transFatPer100g.value);
    }
    if (zincPer100g.present) {
      map['zinc_per100g'] = Variable<double>(zincPer100g.value);
    }
    if (phosphorusPer100g.present) {
      map['phosphorus_per100g'] = Variable<double>(phosphorusPer100g.value);
    }
    if (folatePer100g.present) {
      map['folate_per100g'] = Variable<double>(folatePer100g.value);
    }
    if (vitaminB12Per100g.present) {
      map['vitamin_b12_per100g'] = Variable<double>(vitaminB12Per100g.value);
    }
    if (gramsPerUnit.present) {
      map['grams_per_unit'] = Variable<double>(gramsPerUnit.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IngredientsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('unit: $unit, ')
          ..write('caloriesPer100g: $caloriesPer100g, ')
          ..write('carbohydratesPer100g: $carbohydratesPer100g, ')
          ..write('proteinPer100g: $proteinPer100g, ')
          ..write('fatPer100g: $fatPer100g, ')
          ..write('fiberPer100g: $fiberPer100g, ')
          ..write('sodiumPer100g: $sodiumPer100g, ')
          ..write('sugarPer100g: $sugarPer100g, ')
          ..write('saturatedFatPer100g: $saturatedFatPer100g, ')
          ..write('calciumPer100g: $calciumPer100g, ')
          ..write('ironPer100g: $ironPer100g, ')
          ..write('potassiumPer100g: $potassiumPer100g, ')
          ..write('vitaminCPer100g: $vitaminCPer100g, ')
          ..write('vitaminAPer100g: $vitaminAPer100g, ')
          ..write('vitaminDPer100g: $vitaminDPer100g, ')
          ..write('cholesterolPer100g: $cholesterolPer100g, ')
          ..write('transFatPer100g: $transFatPer100g, ')
          ..write('zincPer100g: $zincPer100g, ')
          ..write('phosphorusPer100g: $phosphorusPer100g, ')
          ..write('folatePer100g: $folatePer100g, ')
          ..write('vitaminB12Per100g: $vitaminB12Per100g, ')
          ..write('gramsPerUnit: $gramsPerUnit, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FridgeItemsTableTable extends FridgeItemsTable
    with TableInfo<$FridgeItemsTableTable, FridgeItemsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FridgeItemsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ingredientIdMeta = const VerificationMeta(
    'ingredientId',
  );
  @override
  late final GeneratedColumn<String> ingredientId = GeneratedColumn<String>(
    'ingredient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ingredients (id)',
    ),
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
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
  static const VerificationMeta _expirationDateMeta = const VerificationMeta(
    'expirationDate',
  );
  @override
  late final GeneratedColumn<DateTime> expirationDate =
      GeneratedColumn<DateTime>(
        'expiration_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _storageLocationMeta = const VerificationMeta(
    'storageLocation',
  );
  @override
  late final GeneratedColumn<String> storageLocation = GeneratedColumn<String>(
    'storage_location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('refrigerator'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ingredientId,
    quantity,
    unit,
    expirationDate,
    storageLocation,
    notes,
    addedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fridge_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<FridgeItemsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('ingredient_id')) {
      context.handle(
        _ingredientIdMeta,
        ingredientId.isAcceptableOrUnknown(
          data['ingredient_id']!,
          _ingredientIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ingredientIdMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('expiration_date')) {
      context.handle(
        _expirationDateMeta,
        expirationDate.isAcceptableOrUnknown(
          data['expiration_date']!,
          _expirationDateMeta,
        ),
      );
    }
    if (data.containsKey('storage_location')) {
      context.handle(
        _storageLocationMeta,
        storageLocation.isAcceptableOrUnknown(
          data['storage_location']!,
          _storageLocationMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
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
  FridgeItemsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FridgeItemsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      ingredientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ingredient_id'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      expirationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expiration_date'],
      ),
      storageLocation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}storage_location'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $FridgeItemsTableTable createAlias(String alias) {
    return $FridgeItemsTableTable(attachedDatabase, alias);
  }
}

class FridgeItemsTableData extends DataClass
    implements Insertable<FridgeItemsTableData> {
  final String id;
  final String ingredientId;
  final double quantity;
  final String unit;
  final DateTime? expirationDate;
  final String storageLocation;
  final String? notes;
  final DateTime addedAt;
  final DateTime updatedAt;
  const FridgeItemsTableData({
    required this.id,
    required this.ingredientId,
    required this.quantity,
    required this.unit,
    this.expirationDate,
    required this.storageLocation,
    this.notes,
    required this.addedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['ingredient_id'] = Variable<String>(ingredientId);
    map['quantity'] = Variable<double>(quantity);
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || expirationDate != null) {
      map['expiration_date'] = Variable<DateTime>(expirationDate);
    }
    map['storage_location'] = Variable<String>(storageLocation);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['added_at'] = Variable<DateTime>(addedAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  FridgeItemsTableCompanion toCompanion(bool nullToAbsent) {
    return FridgeItemsTableCompanion(
      id: Value(id),
      ingredientId: Value(ingredientId),
      quantity: Value(quantity),
      unit: Value(unit),
      expirationDate: expirationDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expirationDate),
      storageLocation: Value(storageLocation),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      addedAt: Value(addedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory FridgeItemsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FridgeItemsTableData(
      id: serializer.fromJson<String>(json['id']),
      ingredientId: serializer.fromJson<String>(json['ingredientId']),
      quantity: serializer.fromJson<double>(json['quantity']),
      unit: serializer.fromJson<String>(json['unit']),
      expirationDate: serializer.fromJson<DateTime?>(json['expirationDate']),
      storageLocation: serializer.fromJson<String>(json['storageLocation']),
      notes: serializer.fromJson<String?>(json['notes']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ingredientId': serializer.toJson<String>(ingredientId),
      'quantity': serializer.toJson<double>(quantity),
      'unit': serializer.toJson<String>(unit),
      'expirationDate': serializer.toJson<DateTime?>(expirationDate),
      'storageLocation': serializer.toJson<String>(storageLocation),
      'notes': serializer.toJson<String?>(notes),
      'addedAt': serializer.toJson<DateTime>(addedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  FridgeItemsTableData copyWith({
    String? id,
    String? ingredientId,
    double? quantity,
    String? unit,
    Value<DateTime?> expirationDate = const Value.absent(),
    String? storageLocation,
    Value<String?> notes = const Value.absent(),
    DateTime? addedAt,
    DateTime? updatedAt,
  }) => FridgeItemsTableData(
    id: id ?? this.id,
    ingredientId: ingredientId ?? this.ingredientId,
    quantity: quantity ?? this.quantity,
    unit: unit ?? this.unit,
    expirationDate: expirationDate.present
        ? expirationDate.value
        : this.expirationDate,
    storageLocation: storageLocation ?? this.storageLocation,
    notes: notes.present ? notes.value : this.notes,
    addedAt: addedAt ?? this.addedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FridgeItemsTableData copyWithCompanion(FridgeItemsTableCompanion data) {
    return FridgeItemsTableData(
      id: data.id.present ? data.id.value : this.id,
      ingredientId: data.ingredientId.present
          ? data.ingredientId.value
          : this.ingredientId,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      expirationDate: data.expirationDate.present
          ? data.expirationDate.value
          : this.expirationDate,
      storageLocation: data.storageLocation.present
          ? data.storageLocation.value
          : this.storageLocation,
      notes: data.notes.present ? data.notes.value : this.notes,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FridgeItemsTableData(')
          ..write('id: $id, ')
          ..write('ingredientId: $ingredientId, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('expirationDate: $expirationDate, ')
          ..write('storageLocation: $storageLocation, ')
          ..write('notes: $notes, ')
          ..write('addedAt: $addedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ingredientId,
    quantity,
    unit,
    expirationDate,
    storageLocation,
    notes,
    addedAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FridgeItemsTableData &&
          other.id == this.id &&
          other.ingredientId == this.ingredientId &&
          other.quantity == this.quantity &&
          other.unit == this.unit &&
          other.expirationDate == this.expirationDate &&
          other.storageLocation == this.storageLocation &&
          other.notes == this.notes &&
          other.addedAt == this.addedAt &&
          other.updatedAt == this.updatedAt);
}

class FridgeItemsTableCompanion extends UpdateCompanion<FridgeItemsTableData> {
  final Value<String> id;
  final Value<String> ingredientId;
  final Value<double> quantity;
  final Value<String> unit;
  final Value<DateTime?> expirationDate;
  final Value<String> storageLocation;
  final Value<String?> notes;
  final Value<DateTime> addedAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const FridgeItemsTableCompanion({
    this.id = const Value.absent(),
    this.ingredientId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.expirationDate = const Value.absent(),
    this.storageLocation = const Value.absent(),
    this.notes = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FridgeItemsTableCompanion.insert({
    required String id,
    required String ingredientId,
    required double quantity,
    required String unit,
    this.expirationDate = const Value.absent(),
    this.storageLocation = const Value.absent(),
    this.notes = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       ingredientId = Value(ingredientId),
       quantity = Value(quantity),
       unit = Value(unit);
  static Insertable<FridgeItemsTableData> custom({
    Expression<String>? id,
    Expression<String>? ingredientId,
    Expression<double>? quantity,
    Expression<String>? unit,
    Expression<DateTime>? expirationDate,
    Expression<String>? storageLocation,
    Expression<String>? notes,
    Expression<DateTime>? addedAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ingredientId != null) 'ingredient_id': ingredientId,
      if (quantity != null) 'quantity': quantity,
      if (unit != null) 'unit': unit,
      if (expirationDate != null) 'expiration_date': expirationDate,
      if (storageLocation != null) 'storage_location': storageLocation,
      if (notes != null) 'notes': notes,
      if (addedAt != null) 'added_at': addedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FridgeItemsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? ingredientId,
    Value<double>? quantity,
    Value<String>? unit,
    Value<DateTime?>? expirationDate,
    Value<String>? storageLocation,
    Value<String?>? notes,
    Value<DateTime>? addedAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return FridgeItemsTableCompanion(
      id: id ?? this.id,
      ingredientId: ingredientId ?? this.ingredientId,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      expirationDate: expirationDate ?? this.expirationDate,
      storageLocation: storageLocation ?? this.storageLocation,
      notes: notes ?? this.notes,
      addedAt: addedAt ?? this.addedAt,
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
    if (ingredientId.present) {
      map['ingredient_id'] = Variable<String>(ingredientId.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (expirationDate.present) {
      map['expiration_date'] = Variable<DateTime>(expirationDate.value);
    }
    if (storageLocation.present) {
      map['storage_location'] = Variable<String>(storageLocation.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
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
    return (StringBuffer('FridgeItemsTableCompanion(')
          ..write('id: $id, ')
          ..write('ingredientId: $ingredientId, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('expirationDate: $expirationDate, ')
          ..write('storageLocation: $storageLocation, ')
          ..write('notes: $notes, ')
          ..write('addedAt: $addedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FridgeLeftoversTableTable extends FridgeLeftoversTable
    with TableInfo<$FridgeLeftoversTableTable, FridgeLeftoversTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FridgeLeftoversTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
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
  static const VerificationMeta _expirationDateMeta = const VerificationMeta(
    'expirationDate',
  );
  @override
  late final GeneratedColumn<DateTime> expirationDate =
      GeneratedColumn<DateTime>(
        'expiration_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _storageLocationMeta = const VerificationMeta(
    'storageLocation',
  );
  @override
  late final GeneratedColumn<String> storageLocation = GeneratedColumn<String>(
    'storage_location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('refrigerator'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkedRecipeIdMeta = const VerificationMeta(
    'linkedRecipeId',
  );
  @override
  late final GeneratedColumn<String> linkedRecipeId = GeneratedColumn<String>(
    'linked_recipe_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _manualCaloriesMeta = const VerificationMeta(
    'manualCalories',
  );
  @override
  late final GeneratedColumn<double> manualCalories = GeneratedColumn<double>(
    'manual_calories',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _manualProteinMeta = const VerificationMeta(
    'manualProtein',
  );
  @override
  late final GeneratedColumn<double> manualProtein = GeneratedColumn<double>(
    'manual_protein',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _manualCarbohydratesMeta =
      const VerificationMeta('manualCarbohydrates');
  @override
  late final GeneratedColumn<double> manualCarbohydrates =
      GeneratedColumn<double>(
        'manual_carbohydrates',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _manualFatMeta = const VerificationMeta(
    'manualFat',
  );
  @override
  late final GeneratedColumn<double> manualFat = GeneratedColumn<double>(
    'manual_fat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    quantity,
    unit,
    expirationDate,
    storageLocation,
    notes,
    linkedRecipeId,
    manualCalories,
    manualProtein,
    manualCarbohydrates,
    manualFat,
    addedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fridge_leftovers';
  @override
  VerificationContext validateIntegrity(
    Insertable<FridgeLeftoversTableData> instance, {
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
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('expiration_date')) {
      context.handle(
        _expirationDateMeta,
        expirationDate.isAcceptableOrUnknown(
          data['expiration_date']!,
          _expirationDateMeta,
        ),
      );
    }
    if (data.containsKey('storage_location')) {
      context.handle(
        _storageLocationMeta,
        storageLocation.isAcceptableOrUnknown(
          data['storage_location']!,
          _storageLocationMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('linked_recipe_id')) {
      context.handle(
        _linkedRecipeIdMeta,
        linkedRecipeId.isAcceptableOrUnknown(
          data['linked_recipe_id']!,
          _linkedRecipeIdMeta,
        ),
      );
    }
    if (data.containsKey('manual_calories')) {
      context.handle(
        _manualCaloriesMeta,
        manualCalories.isAcceptableOrUnknown(
          data['manual_calories']!,
          _manualCaloriesMeta,
        ),
      );
    }
    if (data.containsKey('manual_protein')) {
      context.handle(
        _manualProteinMeta,
        manualProtein.isAcceptableOrUnknown(
          data['manual_protein']!,
          _manualProteinMeta,
        ),
      );
    }
    if (data.containsKey('manual_carbohydrates')) {
      context.handle(
        _manualCarbohydratesMeta,
        manualCarbohydrates.isAcceptableOrUnknown(
          data['manual_carbohydrates']!,
          _manualCarbohydratesMeta,
        ),
      );
    }
    if (data.containsKey('manual_fat')) {
      context.handle(
        _manualFatMeta,
        manualFat.isAcceptableOrUnknown(data['manual_fat']!, _manualFatMeta),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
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
  FridgeLeftoversTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FridgeLeftoversTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      expirationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expiration_date'],
      ),
      storageLocation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}storage_location'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      linkedRecipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_recipe_id'],
      ),
      manualCalories: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}manual_calories'],
      ),
      manualProtein: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}manual_protein'],
      ),
      manualCarbohydrates: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}manual_carbohydrates'],
      ),
      manualFat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}manual_fat'],
      ),
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $FridgeLeftoversTableTable createAlias(String alias) {
    return $FridgeLeftoversTableTable(attachedDatabase, alias);
  }
}

class FridgeLeftoversTableData extends DataClass
    implements Insertable<FridgeLeftoversTableData> {
  final String id;
  final String name;
  final double quantity;
  final String unit;
  final DateTime? expirationDate;
  final String storageLocation;
  final String? notes;

  /// 연결된 레시피 ID (nullable). 설정 시 해당 레시피의 영양소 데이터를 사용.
  final String? linkedRecipeId;

  /// 수동 입력 영양소 (레시피 미연결 시 사용)
  final double? manualCalories;
  final double? manualProtein;
  final double? manualCarbohydrates;
  final double? manualFat;
  final DateTime addedAt;
  final DateTime updatedAt;
  const FridgeLeftoversTableData({
    required this.id,
    required this.name,
    required this.quantity,
    required this.unit,
    this.expirationDate,
    required this.storageLocation,
    this.notes,
    this.linkedRecipeId,
    this.manualCalories,
    this.manualProtein,
    this.manualCarbohydrates,
    this.manualFat,
    required this.addedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['quantity'] = Variable<double>(quantity);
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || expirationDate != null) {
      map['expiration_date'] = Variable<DateTime>(expirationDate);
    }
    map['storage_location'] = Variable<String>(storageLocation);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || linkedRecipeId != null) {
      map['linked_recipe_id'] = Variable<String>(linkedRecipeId);
    }
    if (!nullToAbsent || manualCalories != null) {
      map['manual_calories'] = Variable<double>(manualCalories);
    }
    if (!nullToAbsent || manualProtein != null) {
      map['manual_protein'] = Variable<double>(manualProtein);
    }
    if (!nullToAbsent || manualCarbohydrates != null) {
      map['manual_carbohydrates'] = Variable<double>(manualCarbohydrates);
    }
    if (!nullToAbsent || manualFat != null) {
      map['manual_fat'] = Variable<double>(manualFat);
    }
    map['added_at'] = Variable<DateTime>(addedAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  FridgeLeftoversTableCompanion toCompanion(bool nullToAbsent) {
    return FridgeLeftoversTableCompanion(
      id: Value(id),
      name: Value(name),
      quantity: Value(quantity),
      unit: Value(unit),
      expirationDate: expirationDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expirationDate),
      storageLocation: Value(storageLocation),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      linkedRecipeId: linkedRecipeId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedRecipeId),
      manualCalories: manualCalories == null && nullToAbsent
          ? const Value.absent()
          : Value(manualCalories),
      manualProtein: manualProtein == null && nullToAbsent
          ? const Value.absent()
          : Value(manualProtein),
      manualCarbohydrates: manualCarbohydrates == null && nullToAbsent
          ? const Value.absent()
          : Value(manualCarbohydrates),
      manualFat: manualFat == null && nullToAbsent
          ? const Value.absent()
          : Value(manualFat),
      addedAt: Value(addedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory FridgeLeftoversTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FridgeLeftoversTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      quantity: serializer.fromJson<double>(json['quantity']),
      unit: serializer.fromJson<String>(json['unit']),
      expirationDate: serializer.fromJson<DateTime?>(json['expirationDate']),
      storageLocation: serializer.fromJson<String>(json['storageLocation']),
      notes: serializer.fromJson<String?>(json['notes']),
      linkedRecipeId: serializer.fromJson<String?>(json['linkedRecipeId']),
      manualCalories: serializer.fromJson<double?>(json['manualCalories']),
      manualProtein: serializer.fromJson<double?>(json['manualProtein']),
      manualCarbohydrates: serializer.fromJson<double?>(
        json['manualCarbohydrates'],
      ),
      manualFat: serializer.fromJson<double?>(json['manualFat']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'quantity': serializer.toJson<double>(quantity),
      'unit': serializer.toJson<String>(unit),
      'expirationDate': serializer.toJson<DateTime?>(expirationDate),
      'storageLocation': serializer.toJson<String>(storageLocation),
      'notes': serializer.toJson<String?>(notes),
      'linkedRecipeId': serializer.toJson<String?>(linkedRecipeId),
      'manualCalories': serializer.toJson<double?>(manualCalories),
      'manualProtein': serializer.toJson<double?>(manualProtein),
      'manualCarbohydrates': serializer.toJson<double?>(manualCarbohydrates),
      'manualFat': serializer.toJson<double?>(manualFat),
      'addedAt': serializer.toJson<DateTime>(addedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  FridgeLeftoversTableData copyWith({
    String? id,
    String? name,
    double? quantity,
    String? unit,
    Value<DateTime?> expirationDate = const Value.absent(),
    String? storageLocation,
    Value<String?> notes = const Value.absent(),
    Value<String?> linkedRecipeId = const Value.absent(),
    Value<double?> manualCalories = const Value.absent(),
    Value<double?> manualProtein = const Value.absent(),
    Value<double?> manualCarbohydrates = const Value.absent(),
    Value<double?> manualFat = const Value.absent(),
    DateTime? addedAt,
    DateTime? updatedAt,
  }) => FridgeLeftoversTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    quantity: quantity ?? this.quantity,
    unit: unit ?? this.unit,
    expirationDate: expirationDate.present
        ? expirationDate.value
        : this.expirationDate,
    storageLocation: storageLocation ?? this.storageLocation,
    notes: notes.present ? notes.value : this.notes,
    linkedRecipeId: linkedRecipeId.present
        ? linkedRecipeId.value
        : this.linkedRecipeId,
    manualCalories: manualCalories.present
        ? manualCalories.value
        : this.manualCalories,
    manualProtein: manualProtein.present
        ? manualProtein.value
        : this.manualProtein,
    manualCarbohydrates: manualCarbohydrates.present
        ? manualCarbohydrates.value
        : this.manualCarbohydrates,
    manualFat: manualFat.present ? manualFat.value : this.manualFat,
    addedAt: addedAt ?? this.addedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FridgeLeftoversTableData copyWithCompanion(
    FridgeLeftoversTableCompanion data,
  ) {
    return FridgeLeftoversTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      expirationDate: data.expirationDate.present
          ? data.expirationDate.value
          : this.expirationDate,
      storageLocation: data.storageLocation.present
          ? data.storageLocation.value
          : this.storageLocation,
      notes: data.notes.present ? data.notes.value : this.notes,
      linkedRecipeId: data.linkedRecipeId.present
          ? data.linkedRecipeId.value
          : this.linkedRecipeId,
      manualCalories: data.manualCalories.present
          ? data.manualCalories.value
          : this.manualCalories,
      manualProtein: data.manualProtein.present
          ? data.manualProtein.value
          : this.manualProtein,
      manualCarbohydrates: data.manualCarbohydrates.present
          ? data.manualCarbohydrates.value
          : this.manualCarbohydrates,
      manualFat: data.manualFat.present ? data.manualFat.value : this.manualFat,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FridgeLeftoversTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('expirationDate: $expirationDate, ')
          ..write('storageLocation: $storageLocation, ')
          ..write('notes: $notes, ')
          ..write('linkedRecipeId: $linkedRecipeId, ')
          ..write('manualCalories: $manualCalories, ')
          ..write('manualProtein: $manualProtein, ')
          ..write('manualCarbohydrates: $manualCarbohydrates, ')
          ..write('manualFat: $manualFat, ')
          ..write('addedAt: $addedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    quantity,
    unit,
    expirationDate,
    storageLocation,
    notes,
    linkedRecipeId,
    manualCalories,
    manualProtein,
    manualCarbohydrates,
    manualFat,
    addedAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FridgeLeftoversTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.quantity == this.quantity &&
          other.unit == this.unit &&
          other.expirationDate == this.expirationDate &&
          other.storageLocation == this.storageLocation &&
          other.notes == this.notes &&
          other.linkedRecipeId == this.linkedRecipeId &&
          other.manualCalories == this.manualCalories &&
          other.manualProtein == this.manualProtein &&
          other.manualCarbohydrates == this.manualCarbohydrates &&
          other.manualFat == this.manualFat &&
          other.addedAt == this.addedAt &&
          other.updatedAt == this.updatedAt);
}

class FridgeLeftoversTableCompanion
    extends UpdateCompanion<FridgeLeftoversTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<double> quantity;
  final Value<String> unit;
  final Value<DateTime?> expirationDate;
  final Value<String> storageLocation;
  final Value<String?> notes;
  final Value<String?> linkedRecipeId;
  final Value<double?> manualCalories;
  final Value<double?> manualProtein;
  final Value<double?> manualCarbohydrates;
  final Value<double?> manualFat;
  final Value<DateTime> addedAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const FridgeLeftoversTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.expirationDate = const Value.absent(),
    this.storageLocation = const Value.absent(),
    this.notes = const Value.absent(),
    this.linkedRecipeId = const Value.absent(),
    this.manualCalories = const Value.absent(),
    this.manualProtein = const Value.absent(),
    this.manualCarbohydrates = const Value.absent(),
    this.manualFat = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FridgeLeftoversTableCompanion.insert({
    required String id,
    required String name,
    required double quantity,
    required String unit,
    this.expirationDate = const Value.absent(),
    this.storageLocation = const Value.absent(),
    this.notes = const Value.absent(),
    this.linkedRecipeId = const Value.absent(),
    this.manualCalories = const Value.absent(),
    this.manualProtein = const Value.absent(),
    this.manualCarbohydrates = const Value.absent(),
    this.manualFat = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       quantity = Value(quantity),
       unit = Value(unit);
  static Insertable<FridgeLeftoversTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<double>? quantity,
    Expression<String>? unit,
    Expression<DateTime>? expirationDate,
    Expression<String>? storageLocation,
    Expression<String>? notes,
    Expression<String>? linkedRecipeId,
    Expression<double>? manualCalories,
    Expression<double>? manualProtein,
    Expression<double>? manualCarbohydrates,
    Expression<double>? manualFat,
    Expression<DateTime>? addedAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (quantity != null) 'quantity': quantity,
      if (unit != null) 'unit': unit,
      if (expirationDate != null) 'expiration_date': expirationDate,
      if (storageLocation != null) 'storage_location': storageLocation,
      if (notes != null) 'notes': notes,
      if (linkedRecipeId != null) 'linked_recipe_id': linkedRecipeId,
      if (manualCalories != null) 'manual_calories': manualCalories,
      if (manualProtein != null) 'manual_protein': manualProtein,
      if (manualCarbohydrates != null)
        'manual_carbohydrates': manualCarbohydrates,
      if (manualFat != null) 'manual_fat': manualFat,
      if (addedAt != null) 'added_at': addedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FridgeLeftoversTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<double>? quantity,
    Value<String>? unit,
    Value<DateTime?>? expirationDate,
    Value<String>? storageLocation,
    Value<String?>? notes,
    Value<String?>? linkedRecipeId,
    Value<double?>? manualCalories,
    Value<double?>? manualProtein,
    Value<double?>? manualCarbohydrates,
    Value<double?>? manualFat,
    Value<DateTime>? addedAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return FridgeLeftoversTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      expirationDate: expirationDate ?? this.expirationDate,
      storageLocation: storageLocation ?? this.storageLocation,
      notes: notes ?? this.notes,
      linkedRecipeId: linkedRecipeId ?? this.linkedRecipeId,
      manualCalories: manualCalories ?? this.manualCalories,
      manualProtein: manualProtein ?? this.manualProtein,
      manualCarbohydrates: manualCarbohydrates ?? this.manualCarbohydrates,
      manualFat: manualFat ?? this.manualFat,
      addedAt: addedAt ?? this.addedAt,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (expirationDate.present) {
      map['expiration_date'] = Variable<DateTime>(expirationDate.value);
    }
    if (storageLocation.present) {
      map['storage_location'] = Variable<String>(storageLocation.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (linkedRecipeId.present) {
      map['linked_recipe_id'] = Variable<String>(linkedRecipeId.value);
    }
    if (manualCalories.present) {
      map['manual_calories'] = Variable<double>(manualCalories.value);
    }
    if (manualProtein.present) {
      map['manual_protein'] = Variable<double>(manualProtein.value);
    }
    if (manualCarbohydrates.present) {
      map['manual_carbohydrates'] = Variable<double>(manualCarbohydrates.value);
    }
    if (manualFat.present) {
      map['manual_fat'] = Variable<double>(manualFat.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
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
    return (StringBuffer('FridgeLeftoversTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('expirationDate: $expirationDate, ')
          ..write('storageLocation: $storageLocation, ')
          ..write('notes: $notes, ')
          ..write('linkedRecipeId: $linkedRecipeId, ')
          ..write('manualCalories: $manualCalories, ')
          ..write('manualProtein: $manualProtein, ')
          ..write('manualCarbohydrates: $manualCarbohydrates, ')
          ..write('manualFat: $manualFat, ')
          ..write('addedAt: $addedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecipesTableTable extends RecipesTable
    with TableInfo<$RecipesTableTable, RecipesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipesTableTable(this.attachedDatabase, [this._alias]);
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
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _cookingTimeMinutesMeta =
      const VerificationMeta('cookingTimeMinutes');
  @override
  late final GeneratedColumn<int> cookingTimeMinutes = GeneratedColumn<int>(
    'cooking_time_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _instructionsMeta = const VerificationMeta(
    'instructions',
  );
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
    'instructions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tagsMeta = const VerificationMeta('tags');
  @override
  late final GeneratedColumn<String> tags = GeneratedColumn<String>(
    'tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isUserCreatedMeta = const VerificationMeta(
    'isUserCreated',
  );
  @override
  late final GeneratedColumn<bool> isUserCreated = GeneratedColumn<bool>(
    'is_user_created',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_user_created" IN (0, 1))',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    category,
    mealType,
    servings,
    cookingTimeMinutes,
    instructions,
    tags,
    imageUrl,
    isUserCreated,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipes';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipesTableData> instance, {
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
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('meal_type')) {
      context.handle(
        _mealTypeMeta,
        mealType.isAcceptableOrUnknown(data['meal_type']!, _mealTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mealTypeMeta);
    }
    if (data.containsKey('servings')) {
      context.handle(
        _servingsMeta,
        servings.isAcceptableOrUnknown(data['servings']!, _servingsMeta),
      );
    }
    if (data.containsKey('cooking_time_minutes')) {
      context.handle(
        _cookingTimeMinutesMeta,
        cookingTimeMinutes.isAcceptableOrUnknown(
          data['cooking_time_minutes']!,
          _cookingTimeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('instructions')) {
      context.handle(
        _instructionsMeta,
        instructions.isAcceptableOrUnknown(
          data['instructions']!,
          _instructionsMeta,
        ),
      );
    }
    if (data.containsKey('tags')) {
      context.handle(
        _tagsMeta,
        tags.isAcceptableOrUnknown(data['tags']!, _tagsMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('is_user_created')) {
      context.handle(
        _isUserCreatedMeta,
        isUserCreated.isAcceptableOrUnknown(
          data['is_user_created']!,
          _isUserCreatedMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      mealType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_type'],
      )!,
      servings: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servings'],
      )!,
      cookingTimeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cooking_time_minutes'],
      )!,
      instructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instructions'],
      )!,
      tags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      isUserCreated: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_user_created'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $RecipesTableTable createAlias(String alias) {
    return $RecipesTableTable(attachedDatabase, alias);
  }
}

class RecipesTableData extends DataClass
    implements Insertable<RecipesTableData> {
  final String id;
  final String name;
  final String description;
  final String category;
  final String mealType;
  final int servings;
  final int cookingTimeMinutes;
  final String instructions;
  final String tags;
  final String? imageUrl;
  final bool isUserCreated;
  final DateTime createdAt;
  const RecipesTableData({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.mealType,
    required this.servings,
    required this.cookingTimeMinutes,
    required this.instructions,
    required this.tags,
    this.imageUrl,
    required this.isUserCreated,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['category'] = Variable<String>(category);
    map['meal_type'] = Variable<String>(mealType);
    map['servings'] = Variable<int>(servings);
    map['cooking_time_minutes'] = Variable<int>(cookingTimeMinutes);
    map['instructions'] = Variable<String>(instructions);
    map['tags'] = Variable<String>(tags);
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    map['is_user_created'] = Variable<bool>(isUserCreated);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RecipesTableCompanion toCompanion(bool nullToAbsent) {
    return RecipesTableCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      category: Value(category),
      mealType: Value(mealType),
      servings: Value(servings),
      cookingTimeMinutes: Value(cookingTimeMinutes),
      instructions: Value(instructions),
      tags: Value(tags),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      isUserCreated: Value(isUserCreated),
      createdAt: Value(createdAt),
    );
  }

  factory RecipesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipesTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      category: serializer.fromJson<String>(json['category']),
      mealType: serializer.fromJson<String>(json['mealType']),
      servings: serializer.fromJson<int>(json['servings']),
      cookingTimeMinutes: serializer.fromJson<int>(json['cookingTimeMinutes']),
      instructions: serializer.fromJson<String>(json['instructions']),
      tags: serializer.fromJson<String>(json['tags']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      isUserCreated: serializer.fromJson<bool>(json['isUserCreated']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'category': serializer.toJson<String>(category),
      'mealType': serializer.toJson<String>(mealType),
      'servings': serializer.toJson<int>(servings),
      'cookingTimeMinutes': serializer.toJson<int>(cookingTimeMinutes),
      'instructions': serializer.toJson<String>(instructions),
      'tags': serializer.toJson<String>(tags),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'isUserCreated': serializer.toJson<bool>(isUserCreated),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RecipesTableData copyWith({
    String? id,
    String? name,
    String? description,
    String? category,
    String? mealType,
    int? servings,
    int? cookingTimeMinutes,
    String? instructions,
    String? tags,
    Value<String?> imageUrl = const Value.absent(),
    bool? isUserCreated,
    DateTime? createdAt,
  }) => RecipesTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    category: category ?? this.category,
    mealType: mealType ?? this.mealType,
    servings: servings ?? this.servings,
    cookingTimeMinutes: cookingTimeMinutes ?? this.cookingTimeMinutes,
    instructions: instructions ?? this.instructions,
    tags: tags ?? this.tags,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    isUserCreated: isUserCreated ?? this.isUserCreated,
    createdAt: createdAt ?? this.createdAt,
  );
  RecipesTableData copyWithCompanion(RecipesTableCompanion data) {
    return RecipesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      category: data.category.present ? data.category.value : this.category,
      mealType: data.mealType.present ? data.mealType.value : this.mealType,
      servings: data.servings.present ? data.servings.value : this.servings,
      cookingTimeMinutes: data.cookingTimeMinutes.present
          ? data.cookingTimeMinutes.value
          : this.cookingTimeMinutes,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
      tags: data.tags.present ? data.tags.value : this.tags,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      isUserCreated: data.isUserCreated.present
          ? data.isUserCreated.value
          : this.isUserCreated,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('mealType: $mealType, ')
          ..write('servings: $servings, ')
          ..write('cookingTimeMinutes: $cookingTimeMinutes, ')
          ..write('instructions: $instructions, ')
          ..write('tags: $tags, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('isUserCreated: $isUserCreated, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    category,
    mealType,
    servings,
    cookingTimeMinutes,
    instructions,
    tags,
    imageUrl,
    isUserCreated,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.category == this.category &&
          other.mealType == this.mealType &&
          other.servings == this.servings &&
          other.cookingTimeMinutes == this.cookingTimeMinutes &&
          other.instructions == this.instructions &&
          other.tags == this.tags &&
          other.imageUrl == this.imageUrl &&
          other.isUserCreated == this.isUserCreated &&
          other.createdAt == this.createdAt);
}

class RecipesTableCompanion extends UpdateCompanion<RecipesTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> description;
  final Value<String> category;
  final Value<String> mealType;
  final Value<int> servings;
  final Value<int> cookingTimeMinutes;
  final Value<String> instructions;
  final Value<String> tags;
  final Value<String?> imageUrl;
  final Value<bool> isUserCreated;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const RecipesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.mealType = const Value.absent(),
    this.servings = const Value.absent(),
    this.cookingTimeMinutes = const Value.absent(),
    this.instructions = const Value.absent(),
    this.tags = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.isUserCreated = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipesTableCompanion.insert({
    required String id,
    required String name,
    this.description = const Value.absent(),
    required String category,
    required String mealType,
    this.servings = const Value.absent(),
    this.cookingTimeMinutes = const Value.absent(),
    this.instructions = const Value.absent(),
    this.tags = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.isUserCreated = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       category = Value(category),
       mealType = Value(mealType);
  static Insertable<RecipesTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? category,
    Expression<String>? mealType,
    Expression<int>? servings,
    Expression<int>? cookingTimeMinutes,
    Expression<String>? instructions,
    Expression<String>? tags,
    Expression<String>? imageUrl,
    Expression<bool>? isUserCreated,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (category != null) 'category': category,
      if (mealType != null) 'meal_type': mealType,
      if (servings != null) 'servings': servings,
      if (cookingTimeMinutes != null)
        'cooking_time_minutes': cookingTimeMinutes,
      if (instructions != null) 'instructions': instructions,
      if (tags != null) 'tags': tags,
      if (imageUrl != null) 'image_url': imageUrl,
      if (isUserCreated != null) 'is_user_created': isUserCreated,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? description,
    Value<String>? category,
    Value<String>? mealType,
    Value<int>? servings,
    Value<int>? cookingTimeMinutes,
    Value<String>? instructions,
    Value<String>? tags,
    Value<String?>? imageUrl,
    Value<bool>? isUserCreated,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return RecipesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      mealType: mealType ?? this.mealType,
      servings: servings ?? this.servings,
      cookingTimeMinutes: cookingTimeMinutes ?? this.cookingTimeMinutes,
      instructions: instructions ?? this.instructions,
      tags: tags ?? this.tags,
      imageUrl: imageUrl ?? this.imageUrl,
      isUserCreated: isUserCreated ?? this.isUserCreated,
      createdAt: createdAt ?? this.createdAt,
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
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (mealType.present) {
      map['meal_type'] = Variable<String>(mealType.value);
    }
    if (servings.present) {
      map['servings'] = Variable<int>(servings.value);
    }
    if (cookingTimeMinutes.present) {
      map['cooking_time_minutes'] = Variable<int>(cookingTimeMinutes.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(tags.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (isUserCreated.present) {
      map['is_user_created'] = Variable<bool>(isUserCreated.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('mealType: $mealType, ')
          ..write('servings: $servings, ')
          ..write('cookingTimeMinutes: $cookingTimeMinutes, ')
          ..write('instructions: $instructions, ')
          ..write('tags: $tags, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('isUserCreated: $isUserCreated, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecipeIngredientsTableTable extends RecipeIngredientsTable
    with TableInfo<$RecipeIngredientsTableTable, RecipeIngredientsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeIngredientsTableTable(this.attachedDatabase, [this._alias]);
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recipes (id)',
    ),
  );
  static const VerificationMeta _ingredientIdMeta = const VerificationMeta(
    'ingredientId',
  );
  @override
  late final GeneratedColumn<String> ingredientId = GeneratedColumn<String>(
    'ingredient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ingredients (id)',
    ),
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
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
  static const VerificationMeta _isOptionalMeta = const VerificationMeta(
    'isOptional',
  );
  @override
  late final GeneratedColumn<bool> isOptional = GeneratedColumn<bool>(
    'is_optional',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_optional" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    recipeId,
    ingredientId,
    quantity,
    unit,
    isOptional,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe_ingredients';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipeIngredientsTableData> instance, {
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
    if (data.containsKey('ingredient_id')) {
      context.handle(
        _ingredientIdMeta,
        ingredientId.isAcceptableOrUnknown(
          data['ingredient_id']!,
          _ingredientIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ingredientIdMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('is_optional')) {
      context.handle(
        _isOptionalMeta,
        isOptional.isAcceptableOrUnknown(data['is_optional']!, _isOptionalMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipeIngredientsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeIngredientsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      )!,
      ingredientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ingredient_id'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      isOptional: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_optional'],
      )!,
    );
  }

  @override
  $RecipeIngredientsTableTable createAlias(String alias) {
    return $RecipeIngredientsTableTable(attachedDatabase, alias);
  }
}

class RecipeIngredientsTableData extends DataClass
    implements Insertable<RecipeIngredientsTableData> {
  final String id;
  final String recipeId;
  final String ingredientId;
  final double quantity;
  final String unit;
  final bool isOptional;
  const RecipeIngredientsTableData({
    required this.id,
    required this.recipeId,
    required this.ingredientId,
    required this.quantity,
    required this.unit,
    required this.isOptional,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['recipe_id'] = Variable<String>(recipeId);
    map['ingredient_id'] = Variable<String>(ingredientId);
    map['quantity'] = Variable<double>(quantity);
    map['unit'] = Variable<String>(unit);
    map['is_optional'] = Variable<bool>(isOptional);
    return map;
  }

  RecipeIngredientsTableCompanion toCompanion(bool nullToAbsent) {
    return RecipeIngredientsTableCompanion(
      id: Value(id),
      recipeId: Value(recipeId),
      ingredientId: Value(ingredientId),
      quantity: Value(quantity),
      unit: Value(unit),
      isOptional: Value(isOptional),
    );
  }

  factory RecipeIngredientsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeIngredientsTableData(
      id: serializer.fromJson<String>(json['id']),
      recipeId: serializer.fromJson<String>(json['recipeId']),
      ingredientId: serializer.fromJson<String>(json['ingredientId']),
      quantity: serializer.fromJson<double>(json['quantity']),
      unit: serializer.fromJson<String>(json['unit']),
      isOptional: serializer.fromJson<bool>(json['isOptional']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recipeId': serializer.toJson<String>(recipeId),
      'ingredientId': serializer.toJson<String>(ingredientId),
      'quantity': serializer.toJson<double>(quantity),
      'unit': serializer.toJson<String>(unit),
      'isOptional': serializer.toJson<bool>(isOptional),
    };
  }

  RecipeIngredientsTableData copyWith({
    String? id,
    String? recipeId,
    String? ingredientId,
    double? quantity,
    String? unit,
    bool? isOptional,
  }) => RecipeIngredientsTableData(
    id: id ?? this.id,
    recipeId: recipeId ?? this.recipeId,
    ingredientId: ingredientId ?? this.ingredientId,
    quantity: quantity ?? this.quantity,
    unit: unit ?? this.unit,
    isOptional: isOptional ?? this.isOptional,
  );
  RecipeIngredientsTableData copyWithCompanion(
    RecipeIngredientsTableCompanion data,
  ) {
    return RecipeIngredientsTableData(
      id: data.id.present ? data.id.value : this.id,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      ingredientId: data.ingredientId.present
          ? data.ingredientId.value
          : this.ingredientId,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      isOptional: data.isOptional.present
          ? data.isOptional.value
          : this.isOptional,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeIngredientsTableData(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('ingredientId: $ingredientId, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('isOptional: $isOptional')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, recipeId, ingredientId, quantity, unit, isOptional);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeIngredientsTableData &&
          other.id == this.id &&
          other.recipeId == this.recipeId &&
          other.ingredientId == this.ingredientId &&
          other.quantity == this.quantity &&
          other.unit == this.unit &&
          other.isOptional == this.isOptional);
}

class RecipeIngredientsTableCompanion
    extends UpdateCompanion<RecipeIngredientsTableData> {
  final Value<String> id;
  final Value<String> recipeId;
  final Value<String> ingredientId;
  final Value<double> quantity;
  final Value<String> unit;
  final Value<bool> isOptional;
  final Value<int> rowid;
  const RecipeIngredientsTableCompanion({
    this.id = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.ingredientId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.isOptional = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipeIngredientsTableCompanion.insert({
    required String id,
    required String recipeId,
    required String ingredientId,
    required double quantity,
    required String unit,
    this.isOptional = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       recipeId = Value(recipeId),
       ingredientId = Value(ingredientId),
       quantity = Value(quantity),
       unit = Value(unit);
  static Insertable<RecipeIngredientsTableData> custom({
    Expression<String>? id,
    Expression<String>? recipeId,
    Expression<String>? ingredientId,
    Expression<double>? quantity,
    Expression<String>? unit,
    Expression<bool>? isOptional,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipeId != null) 'recipe_id': recipeId,
      if (ingredientId != null) 'ingredient_id': ingredientId,
      if (quantity != null) 'quantity': quantity,
      if (unit != null) 'unit': unit,
      if (isOptional != null) 'is_optional': isOptional,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipeIngredientsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? recipeId,
    Value<String>? ingredientId,
    Value<double>? quantity,
    Value<String>? unit,
    Value<bool>? isOptional,
    Value<int>? rowid,
  }) {
    return RecipeIngredientsTableCompanion(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      ingredientId: ingredientId ?? this.ingredientId,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      isOptional: isOptional ?? this.isOptional,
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
    if (ingredientId.present) {
      map['ingredient_id'] = Variable<String>(ingredientId.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (isOptional.present) {
      map['is_optional'] = Variable<bool>(isOptional.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeIngredientsTableCompanion(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('ingredientId: $ingredientId, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('isOptional: $isOptional, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NutritionInfoTableTable extends NutritionInfoTable
    with TableInfo<$NutritionInfoTableTable, NutritionInfoTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NutritionInfoTableTable(this.attachedDatabase, [this._alias]);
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recipes (id)',
    ),
  );
  static const VerificationMeta _caloriesMeta = const VerificationMeta(
    'calories',
  );
  @override
  late final GeneratedColumn<double> calories = GeneratedColumn<double>(
    'calories',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _carbohydratesMeta = const VerificationMeta(
    'carbohydrates',
  );
  @override
  late final GeneratedColumn<double> carbohydrates = GeneratedColumn<double>(
    'carbohydrates',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _proteinMeta = const VerificationMeta(
    'protein',
  );
  @override
  late final GeneratedColumn<double> protein = GeneratedColumn<double>(
    'protein',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _fatMeta = const VerificationMeta('fat');
  @override
  late final GeneratedColumn<double> fat = GeneratedColumn<double>(
    'fat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _fiberMeta = const VerificationMeta('fiber');
  @override
  late final GeneratedColumn<double> fiber = GeneratedColumn<double>(
    'fiber',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _sugarMeta = const VerificationMeta('sugar');
  @override
  late final GeneratedColumn<double> sugar = GeneratedColumn<double>(
    'sugar',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _saturatedFatMeta = const VerificationMeta(
    'saturatedFat',
  );
  @override
  late final GeneratedColumn<double> saturatedFat = GeneratedColumn<double>(
    'saturated_fat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _transFatMeta = const VerificationMeta(
    'transFat',
  );
  @override
  late final GeneratedColumn<double> transFat = GeneratedColumn<double>(
    'trans_fat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _cholesterolMeta = const VerificationMeta(
    'cholesterol',
  );
  @override
  late final GeneratedColumn<double> cholesterol = GeneratedColumn<double>(
    'cholesterol',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _sodiumMeta = const VerificationMeta('sodium');
  @override
  late final GeneratedColumn<double> sodium = GeneratedColumn<double>(
    'sodium',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _potassiumMeta = const VerificationMeta(
    'potassium',
  );
  @override
  late final GeneratedColumn<double> potassium = GeneratedColumn<double>(
    'potassium',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _calciumMeta = const VerificationMeta(
    'calcium',
  );
  @override
  late final GeneratedColumn<double> calcium = GeneratedColumn<double>(
    'calcium',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _ironMeta = const VerificationMeta('iron');
  @override
  late final GeneratedColumn<double> iron = GeneratedColumn<double>(
    'iron',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _vitaminAMeta = const VerificationMeta(
    'vitaminA',
  );
  @override
  late final GeneratedColumn<double> vitaminA = GeneratedColumn<double>(
    'vitamin_a',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _vitaminCMeta = const VerificationMeta(
    'vitaminC',
  );
  @override
  late final GeneratedColumn<double> vitaminC = GeneratedColumn<double>(
    'vitamin_c',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _vitaminDMeta = const VerificationMeta(
    'vitaminD',
  );
  @override
  late final GeneratedColumn<double> vitaminD = GeneratedColumn<double>(
    'vitamin_d',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _zincMeta = const VerificationMeta('zinc');
  @override
  late final GeneratedColumn<double> zinc = GeneratedColumn<double>(
    'zinc',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _phosphorusMeta = const VerificationMeta(
    'phosphorus',
  );
  @override
  late final GeneratedColumn<double> phosphorus = GeneratedColumn<double>(
    'phosphorus',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _folateMeta = const VerificationMeta('folate');
  @override
  late final GeneratedColumn<double> folate = GeneratedColumn<double>(
    'folate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _vitaminB12Meta = const VerificationMeta(
    'vitaminB12',
  );
  @override
  late final GeneratedColumn<double> vitaminB12 = GeneratedColumn<double>(
    'vitamin_b12',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    recipeId,
    calories,
    carbohydrates,
    protein,
    fat,
    fiber,
    sugar,
    saturatedFat,
    transFat,
    cholesterol,
    sodium,
    potassium,
    calcium,
    iron,
    vitaminA,
    vitaminC,
    vitaminD,
    zinc,
    phosphorus,
    folate,
    vitaminB12,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nutrition_info';
  @override
  VerificationContext validateIntegrity(
    Insertable<NutritionInfoTableData> instance, {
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
    if (data.containsKey('calories')) {
      context.handle(
        _caloriesMeta,
        calories.isAcceptableOrUnknown(data['calories']!, _caloriesMeta),
      );
    }
    if (data.containsKey('carbohydrates')) {
      context.handle(
        _carbohydratesMeta,
        carbohydrates.isAcceptableOrUnknown(
          data['carbohydrates']!,
          _carbohydratesMeta,
        ),
      );
    }
    if (data.containsKey('protein')) {
      context.handle(
        _proteinMeta,
        protein.isAcceptableOrUnknown(data['protein']!, _proteinMeta),
      );
    }
    if (data.containsKey('fat')) {
      context.handle(
        _fatMeta,
        fat.isAcceptableOrUnknown(data['fat']!, _fatMeta),
      );
    }
    if (data.containsKey('fiber')) {
      context.handle(
        _fiberMeta,
        fiber.isAcceptableOrUnknown(data['fiber']!, _fiberMeta),
      );
    }
    if (data.containsKey('sugar')) {
      context.handle(
        _sugarMeta,
        sugar.isAcceptableOrUnknown(data['sugar']!, _sugarMeta),
      );
    }
    if (data.containsKey('saturated_fat')) {
      context.handle(
        _saturatedFatMeta,
        saturatedFat.isAcceptableOrUnknown(
          data['saturated_fat']!,
          _saturatedFatMeta,
        ),
      );
    }
    if (data.containsKey('trans_fat')) {
      context.handle(
        _transFatMeta,
        transFat.isAcceptableOrUnknown(data['trans_fat']!, _transFatMeta),
      );
    }
    if (data.containsKey('cholesterol')) {
      context.handle(
        _cholesterolMeta,
        cholesterol.isAcceptableOrUnknown(
          data['cholesterol']!,
          _cholesterolMeta,
        ),
      );
    }
    if (data.containsKey('sodium')) {
      context.handle(
        _sodiumMeta,
        sodium.isAcceptableOrUnknown(data['sodium']!, _sodiumMeta),
      );
    }
    if (data.containsKey('potassium')) {
      context.handle(
        _potassiumMeta,
        potassium.isAcceptableOrUnknown(data['potassium']!, _potassiumMeta),
      );
    }
    if (data.containsKey('calcium')) {
      context.handle(
        _calciumMeta,
        calcium.isAcceptableOrUnknown(data['calcium']!, _calciumMeta),
      );
    }
    if (data.containsKey('iron')) {
      context.handle(
        _ironMeta,
        iron.isAcceptableOrUnknown(data['iron']!, _ironMeta),
      );
    }
    if (data.containsKey('vitamin_a')) {
      context.handle(
        _vitaminAMeta,
        vitaminA.isAcceptableOrUnknown(data['vitamin_a']!, _vitaminAMeta),
      );
    }
    if (data.containsKey('vitamin_c')) {
      context.handle(
        _vitaminCMeta,
        vitaminC.isAcceptableOrUnknown(data['vitamin_c']!, _vitaminCMeta),
      );
    }
    if (data.containsKey('vitamin_d')) {
      context.handle(
        _vitaminDMeta,
        vitaminD.isAcceptableOrUnknown(data['vitamin_d']!, _vitaminDMeta),
      );
    }
    if (data.containsKey('zinc')) {
      context.handle(
        _zincMeta,
        zinc.isAcceptableOrUnknown(data['zinc']!, _zincMeta),
      );
    }
    if (data.containsKey('phosphorus')) {
      context.handle(
        _phosphorusMeta,
        phosphorus.isAcceptableOrUnknown(data['phosphorus']!, _phosphorusMeta),
      );
    }
    if (data.containsKey('folate')) {
      context.handle(
        _folateMeta,
        folate.isAcceptableOrUnknown(data['folate']!, _folateMeta),
      );
    }
    if (data.containsKey('vitamin_b12')) {
      context.handle(
        _vitaminB12Meta,
        vitaminB12.isAcceptableOrUnknown(data['vitamin_b12']!, _vitaminB12Meta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NutritionInfoTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NutritionInfoTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      )!,
      calories: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calories'],
      )!,
      carbohydrates: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbohydrates'],
      )!,
      protein: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein'],
      )!,
      fat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat'],
      )!,
      fiber: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fiber'],
      )!,
      sugar: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sugar'],
      )!,
      saturatedFat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saturated_fat'],
      )!,
      transFat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}trans_fat'],
      )!,
      cholesterol: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cholesterol'],
      )!,
      sodium: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sodium'],
      )!,
      potassium: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}potassium'],
      )!,
      calcium: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calcium'],
      )!,
      iron: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}iron'],
      )!,
      vitaminA: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vitamin_a'],
      )!,
      vitaminC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vitamin_c'],
      )!,
      vitaminD: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vitamin_d'],
      )!,
      zinc: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}zinc'],
      )!,
      phosphorus: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}phosphorus'],
      )!,
      folate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}folate'],
      )!,
      vitaminB12: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vitamin_b12'],
      )!,
    );
  }

  @override
  $NutritionInfoTableTable createAlias(String alias) {
    return $NutritionInfoTableTable(attachedDatabase, alias);
  }
}

class NutritionInfoTableData extends DataClass
    implements Insertable<NutritionInfoTableData> {
  final String id;
  final String recipeId;
  final double calories;
  final double carbohydrates;
  final double protein;
  final double fat;
  final double fiber;
  final double sugar;
  final double saturatedFat;
  final double transFat;
  final double cholesterol;
  final double sodium;
  final double potassium;
  final double calcium;
  final double iron;
  final double vitaminA;
  final double vitaminC;
  final double vitaminD;
  final double zinc;
  final double phosphorus;
  final double folate;
  final double vitaminB12;
  const NutritionInfoTableData({
    required this.id,
    required this.recipeId,
    required this.calories,
    required this.carbohydrates,
    required this.protein,
    required this.fat,
    required this.fiber,
    required this.sugar,
    required this.saturatedFat,
    required this.transFat,
    required this.cholesterol,
    required this.sodium,
    required this.potassium,
    required this.calcium,
    required this.iron,
    required this.vitaminA,
    required this.vitaminC,
    required this.vitaminD,
    required this.zinc,
    required this.phosphorus,
    required this.folate,
    required this.vitaminB12,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['recipe_id'] = Variable<String>(recipeId);
    map['calories'] = Variable<double>(calories);
    map['carbohydrates'] = Variable<double>(carbohydrates);
    map['protein'] = Variable<double>(protein);
    map['fat'] = Variable<double>(fat);
    map['fiber'] = Variable<double>(fiber);
    map['sugar'] = Variable<double>(sugar);
    map['saturated_fat'] = Variable<double>(saturatedFat);
    map['trans_fat'] = Variable<double>(transFat);
    map['cholesterol'] = Variable<double>(cholesterol);
    map['sodium'] = Variable<double>(sodium);
    map['potassium'] = Variable<double>(potassium);
    map['calcium'] = Variable<double>(calcium);
    map['iron'] = Variable<double>(iron);
    map['vitamin_a'] = Variable<double>(vitaminA);
    map['vitamin_c'] = Variable<double>(vitaminC);
    map['vitamin_d'] = Variable<double>(vitaminD);
    map['zinc'] = Variable<double>(zinc);
    map['phosphorus'] = Variable<double>(phosphorus);
    map['folate'] = Variable<double>(folate);
    map['vitamin_b12'] = Variable<double>(vitaminB12);
    return map;
  }

  NutritionInfoTableCompanion toCompanion(bool nullToAbsent) {
    return NutritionInfoTableCompanion(
      id: Value(id),
      recipeId: Value(recipeId),
      calories: Value(calories),
      carbohydrates: Value(carbohydrates),
      protein: Value(protein),
      fat: Value(fat),
      fiber: Value(fiber),
      sugar: Value(sugar),
      saturatedFat: Value(saturatedFat),
      transFat: Value(transFat),
      cholesterol: Value(cholesterol),
      sodium: Value(sodium),
      potassium: Value(potassium),
      calcium: Value(calcium),
      iron: Value(iron),
      vitaminA: Value(vitaminA),
      vitaminC: Value(vitaminC),
      vitaminD: Value(vitaminD),
      zinc: Value(zinc),
      phosphorus: Value(phosphorus),
      folate: Value(folate),
      vitaminB12: Value(vitaminB12),
    );
  }

  factory NutritionInfoTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NutritionInfoTableData(
      id: serializer.fromJson<String>(json['id']),
      recipeId: serializer.fromJson<String>(json['recipeId']),
      calories: serializer.fromJson<double>(json['calories']),
      carbohydrates: serializer.fromJson<double>(json['carbohydrates']),
      protein: serializer.fromJson<double>(json['protein']),
      fat: serializer.fromJson<double>(json['fat']),
      fiber: serializer.fromJson<double>(json['fiber']),
      sugar: serializer.fromJson<double>(json['sugar']),
      saturatedFat: serializer.fromJson<double>(json['saturatedFat']),
      transFat: serializer.fromJson<double>(json['transFat']),
      cholesterol: serializer.fromJson<double>(json['cholesterol']),
      sodium: serializer.fromJson<double>(json['sodium']),
      potassium: serializer.fromJson<double>(json['potassium']),
      calcium: serializer.fromJson<double>(json['calcium']),
      iron: serializer.fromJson<double>(json['iron']),
      vitaminA: serializer.fromJson<double>(json['vitaminA']),
      vitaminC: serializer.fromJson<double>(json['vitaminC']),
      vitaminD: serializer.fromJson<double>(json['vitaminD']),
      zinc: serializer.fromJson<double>(json['zinc']),
      phosphorus: serializer.fromJson<double>(json['phosphorus']),
      folate: serializer.fromJson<double>(json['folate']),
      vitaminB12: serializer.fromJson<double>(json['vitaminB12']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recipeId': serializer.toJson<String>(recipeId),
      'calories': serializer.toJson<double>(calories),
      'carbohydrates': serializer.toJson<double>(carbohydrates),
      'protein': serializer.toJson<double>(protein),
      'fat': serializer.toJson<double>(fat),
      'fiber': serializer.toJson<double>(fiber),
      'sugar': serializer.toJson<double>(sugar),
      'saturatedFat': serializer.toJson<double>(saturatedFat),
      'transFat': serializer.toJson<double>(transFat),
      'cholesterol': serializer.toJson<double>(cholesterol),
      'sodium': serializer.toJson<double>(sodium),
      'potassium': serializer.toJson<double>(potassium),
      'calcium': serializer.toJson<double>(calcium),
      'iron': serializer.toJson<double>(iron),
      'vitaminA': serializer.toJson<double>(vitaminA),
      'vitaminC': serializer.toJson<double>(vitaminC),
      'vitaminD': serializer.toJson<double>(vitaminD),
      'zinc': serializer.toJson<double>(zinc),
      'phosphorus': serializer.toJson<double>(phosphorus),
      'folate': serializer.toJson<double>(folate),
      'vitaminB12': serializer.toJson<double>(vitaminB12),
    };
  }

  NutritionInfoTableData copyWith({
    String? id,
    String? recipeId,
    double? calories,
    double? carbohydrates,
    double? protein,
    double? fat,
    double? fiber,
    double? sugar,
    double? saturatedFat,
    double? transFat,
    double? cholesterol,
    double? sodium,
    double? potassium,
    double? calcium,
    double? iron,
    double? vitaminA,
    double? vitaminC,
    double? vitaminD,
    double? zinc,
    double? phosphorus,
    double? folate,
    double? vitaminB12,
  }) => NutritionInfoTableData(
    id: id ?? this.id,
    recipeId: recipeId ?? this.recipeId,
    calories: calories ?? this.calories,
    carbohydrates: carbohydrates ?? this.carbohydrates,
    protein: protein ?? this.protein,
    fat: fat ?? this.fat,
    fiber: fiber ?? this.fiber,
    sugar: sugar ?? this.sugar,
    saturatedFat: saturatedFat ?? this.saturatedFat,
    transFat: transFat ?? this.transFat,
    cholesterol: cholesterol ?? this.cholesterol,
    sodium: sodium ?? this.sodium,
    potassium: potassium ?? this.potassium,
    calcium: calcium ?? this.calcium,
    iron: iron ?? this.iron,
    vitaminA: vitaminA ?? this.vitaminA,
    vitaminC: vitaminC ?? this.vitaminC,
    vitaminD: vitaminD ?? this.vitaminD,
    zinc: zinc ?? this.zinc,
    phosphorus: phosphorus ?? this.phosphorus,
    folate: folate ?? this.folate,
    vitaminB12: vitaminB12 ?? this.vitaminB12,
  );
  NutritionInfoTableData copyWithCompanion(NutritionInfoTableCompanion data) {
    return NutritionInfoTableData(
      id: data.id.present ? data.id.value : this.id,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      calories: data.calories.present ? data.calories.value : this.calories,
      carbohydrates: data.carbohydrates.present
          ? data.carbohydrates.value
          : this.carbohydrates,
      protein: data.protein.present ? data.protein.value : this.protein,
      fat: data.fat.present ? data.fat.value : this.fat,
      fiber: data.fiber.present ? data.fiber.value : this.fiber,
      sugar: data.sugar.present ? data.sugar.value : this.sugar,
      saturatedFat: data.saturatedFat.present
          ? data.saturatedFat.value
          : this.saturatedFat,
      transFat: data.transFat.present ? data.transFat.value : this.transFat,
      cholesterol: data.cholesterol.present
          ? data.cholesterol.value
          : this.cholesterol,
      sodium: data.sodium.present ? data.sodium.value : this.sodium,
      potassium: data.potassium.present ? data.potassium.value : this.potassium,
      calcium: data.calcium.present ? data.calcium.value : this.calcium,
      iron: data.iron.present ? data.iron.value : this.iron,
      vitaminA: data.vitaminA.present ? data.vitaminA.value : this.vitaminA,
      vitaminC: data.vitaminC.present ? data.vitaminC.value : this.vitaminC,
      vitaminD: data.vitaminD.present ? data.vitaminD.value : this.vitaminD,
      zinc: data.zinc.present ? data.zinc.value : this.zinc,
      phosphorus: data.phosphorus.present
          ? data.phosphorus.value
          : this.phosphorus,
      folate: data.folate.present ? data.folate.value : this.folate,
      vitaminB12: data.vitaminB12.present
          ? data.vitaminB12.value
          : this.vitaminB12,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NutritionInfoTableData(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('calories: $calories, ')
          ..write('carbohydrates: $carbohydrates, ')
          ..write('protein: $protein, ')
          ..write('fat: $fat, ')
          ..write('fiber: $fiber, ')
          ..write('sugar: $sugar, ')
          ..write('saturatedFat: $saturatedFat, ')
          ..write('transFat: $transFat, ')
          ..write('cholesterol: $cholesterol, ')
          ..write('sodium: $sodium, ')
          ..write('potassium: $potassium, ')
          ..write('calcium: $calcium, ')
          ..write('iron: $iron, ')
          ..write('vitaminA: $vitaminA, ')
          ..write('vitaminC: $vitaminC, ')
          ..write('vitaminD: $vitaminD, ')
          ..write('zinc: $zinc, ')
          ..write('phosphorus: $phosphorus, ')
          ..write('folate: $folate, ')
          ..write('vitaminB12: $vitaminB12')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    recipeId,
    calories,
    carbohydrates,
    protein,
    fat,
    fiber,
    sugar,
    saturatedFat,
    transFat,
    cholesterol,
    sodium,
    potassium,
    calcium,
    iron,
    vitaminA,
    vitaminC,
    vitaminD,
    zinc,
    phosphorus,
    folate,
    vitaminB12,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NutritionInfoTableData &&
          other.id == this.id &&
          other.recipeId == this.recipeId &&
          other.calories == this.calories &&
          other.carbohydrates == this.carbohydrates &&
          other.protein == this.protein &&
          other.fat == this.fat &&
          other.fiber == this.fiber &&
          other.sugar == this.sugar &&
          other.saturatedFat == this.saturatedFat &&
          other.transFat == this.transFat &&
          other.cholesterol == this.cholesterol &&
          other.sodium == this.sodium &&
          other.potassium == this.potassium &&
          other.calcium == this.calcium &&
          other.iron == this.iron &&
          other.vitaminA == this.vitaminA &&
          other.vitaminC == this.vitaminC &&
          other.vitaminD == this.vitaminD &&
          other.zinc == this.zinc &&
          other.phosphorus == this.phosphorus &&
          other.folate == this.folate &&
          other.vitaminB12 == this.vitaminB12);
}

class NutritionInfoTableCompanion
    extends UpdateCompanion<NutritionInfoTableData> {
  final Value<String> id;
  final Value<String> recipeId;
  final Value<double> calories;
  final Value<double> carbohydrates;
  final Value<double> protein;
  final Value<double> fat;
  final Value<double> fiber;
  final Value<double> sugar;
  final Value<double> saturatedFat;
  final Value<double> transFat;
  final Value<double> cholesterol;
  final Value<double> sodium;
  final Value<double> potassium;
  final Value<double> calcium;
  final Value<double> iron;
  final Value<double> vitaminA;
  final Value<double> vitaminC;
  final Value<double> vitaminD;
  final Value<double> zinc;
  final Value<double> phosphorus;
  final Value<double> folate;
  final Value<double> vitaminB12;
  final Value<int> rowid;
  const NutritionInfoTableCompanion({
    this.id = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.calories = const Value.absent(),
    this.carbohydrates = const Value.absent(),
    this.protein = const Value.absent(),
    this.fat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.sugar = const Value.absent(),
    this.saturatedFat = const Value.absent(),
    this.transFat = const Value.absent(),
    this.cholesterol = const Value.absent(),
    this.sodium = const Value.absent(),
    this.potassium = const Value.absent(),
    this.calcium = const Value.absent(),
    this.iron = const Value.absent(),
    this.vitaminA = const Value.absent(),
    this.vitaminC = const Value.absent(),
    this.vitaminD = const Value.absent(),
    this.zinc = const Value.absent(),
    this.phosphorus = const Value.absent(),
    this.folate = const Value.absent(),
    this.vitaminB12 = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NutritionInfoTableCompanion.insert({
    required String id,
    required String recipeId,
    this.calories = const Value.absent(),
    this.carbohydrates = const Value.absent(),
    this.protein = const Value.absent(),
    this.fat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.sugar = const Value.absent(),
    this.saturatedFat = const Value.absent(),
    this.transFat = const Value.absent(),
    this.cholesterol = const Value.absent(),
    this.sodium = const Value.absent(),
    this.potassium = const Value.absent(),
    this.calcium = const Value.absent(),
    this.iron = const Value.absent(),
    this.vitaminA = const Value.absent(),
    this.vitaminC = const Value.absent(),
    this.vitaminD = const Value.absent(),
    this.zinc = const Value.absent(),
    this.phosphorus = const Value.absent(),
    this.folate = const Value.absent(),
    this.vitaminB12 = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       recipeId = Value(recipeId);
  static Insertable<NutritionInfoTableData> custom({
    Expression<String>? id,
    Expression<String>? recipeId,
    Expression<double>? calories,
    Expression<double>? carbohydrates,
    Expression<double>? protein,
    Expression<double>? fat,
    Expression<double>? fiber,
    Expression<double>? sugar,
    Expression<double>? saturatedFat,
    Expression<double>? transFat,
    Expression<double>? cholesterol,
    Expression<double>? sodium,
    Expression<double>? potassium,
    Expression<double>? calcium,
    Expression<double>? iron,
    Expression<double>? vitaminA,
    Expression<double>? vitaminC,
    Expression<double>? vitaminD,
    Expression<double>? zinc,
    Expression<double>? phosphorus,
    Expression<double>? folate,
    Expression<double>? vitaminB12,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipeId != null) 'recipe_id': recipeId,
      if (calories != null) 'calories': calories,
      if (carbohydrates != null) 'carbohydrates': carbohydrates,
      if (protein != null) 'protein': protein,
      if (fat != null) 'fat': fat,
      if (fiber != null) 'fiber': fiber,
      if (sugar != null) 'sugar': sugar,
      if (saturatedFat != null) 'saturated_fat': saturatedFat,
      if (transFat != null) 'trans_fat': transFat,
      if (cholesterol != null) 'cholesterol': cholesterol,
      if (sodium != null) 'sodium': sodium,
      if (potassium != null) 'potassium': potassium,
      if (calcium != null) 'calcium': calcium,
      if (iron != null) 'iron': iron,
      if (vitaminA != null) 'vitamin_a': vitaminA,
      if (vitaminC != null) 'vitamin_c': vitaminC,
      if (vitaminD != null) 'vitamin_d': vitaminD,
      if (zinc != null) 'zinc': zinc,
      if (phosphorus != null) 'phosphorus': phosphorus,
      if (folate != null) 'folate': folate,
      if (vitaminB12 != null) 'vitamin_b12': vitaminB12,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NutritionInfoTableCompanion copyWith({
    Value<String>? id,
    Value<String>? recipeId,
    Value<double>? calories,
    Value<double>? carbohydrates,
    Value<double>? protein,
    Value<double>? fat,
    Value<double>? fiber,
    Value<double>? sugar,
    Value<double>? saturatedFat,
    Value<double>? transFat,
    Value<double>? cholesterol,
    Value<double>? sodium,
    Value<double>? potassium,
    Value<double>? calcium,
    Value<double>? iron,
    Value<double>? vitaminA,
    Value<double>? vitaminC,
    Value<double>? vitaminD,
    Value<double>? zinc,
    Value<double>? phosphorus,
    Value<double>? folate,
    Value<double>? vitaminB12,
    Value<int>? rowid,
  }) {
    return NutritionInfoTableCompanion(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      calories: calories ?? this.calories,
      carbohydrates: carbohydrates ?? this.carbohydrates,
      protein: protein ?? this.protein,
      fat: fat ?? this.fat,
      fiber: fiber ?? this.fiber,
      sugar: sugar ?? this.sugar,
      saturatedFat: saturatedFat ?? this.saturatedFat,
      transFat: transFat ?? this.transFat,
      cholesterol: cholesterol ?? this.cholesterol,
      sodium: sodium ?? this.sodium,
      potassium: potassium ?? this.potassium,
      calcium: calcium ?? this.calcium,
      iron: iron ?? this.iron,
      vitaminA: vitaminA ?? this.vitaminA,
      vitaminC: vitaminC ?? this.vitaminC,
      vitaminD: vitaminD ?? this.vitaminD,
      zinc: zinc ?? this.zinc,
      phosphorus: phosphorus ?? this.phosphorus,
      folate: folate ?? this.folate,
      vitaminB12: vitaminB12 ?? this.vitaminB12,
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
    if (calories.present) {
      map['calories'] = Variable<double>(calories.value);
    }
    if (carbohydrates.present) {
      map['carbohydrates'] = Variable<double>(carbohydrates.value);
    }
    if (protein.present) {
      map['protein'] = Variable<double>(protein.value);
    }
    if (fat.present) {
      map['fat'] = Variable<double>(fat.value);
    }
    if (fiber.present) {
      map['fiber'] = Variable<double>(fiber.value);
    }
    if (sugar.present) {
      map['sugar'] = Variable<double>(sugar.value);
    }
    if (saturatedFat.present) {
      map['saturated_fat'] = Variable<double>(saturatedFat.value);
    }
    if (transFat.present) {
      map['trans_fat'] = Variable<double>(transFat.value);
    }
    if (cholesterol.present) {
      map['cholesterol'] = Variable<double>(cholesterol.value);
    }
    if (sodium.present) {
      map['sodium'] = Variable<double>(sodium.value);
    }
    if (potassium.present) {
      map['potassium'] = Variable<double>(potassium.value);
    }
    if (calcium.present) {
      map['calcium'] = Variable<double>(calcium.value);
    }
    if (iron.present) {
      map['iron'] = Variable<double>(iron.value);
    }
    if (vitaminA.present) {
      map['vitamin_a'] = Variable<double>(vitaminA.value);
    }
    if (vitaminC.present) {
      map['vitamin_c'] = Variable<double>(vitaminC.value);
    }
    if (vitaminD.present) {
      map['vitamin_d'] = Variable<double>(vitaminD.value);
    }
    if (zinc.present) {
      map['zinc'] = Variable<double>(zinc.value);
    }
    if (phosphorus.present) {
      map['phosphorus'] = Variable<double>(phosphorus.value);
    }
    if (folate.present) {
      map['folate'] = Variable<double>(folate.value);
    }
    if (vitaminB12.present) {
      map['vitamin_b12'] = Variable<double>(vitaminB12.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NutritionInfoTableCompanion(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('calories: $calories, ')
          ..write('carbohydrates: $carbohydrates, ')
          ..write('protein: $protein, ')
          ..write('fat: $fat, ')
          ..write('fiber: $fiber, ')
          ..write('sugar: $sugar, ')
          ..write('saturatedFat: $saturatedFat, ')
          ..write('transFat: $transFat, ')
          ..write('cholesterol: $cholesterol, ')
          ..write('sodium: $sodium, ')
          ..write('potassium: $potassium, ')
          ..write('calcium: $calcium, ')
          ..write('iron: $iron, ')
          ..write('vitaminA: $vitaminA, ')
          ..write('vitaminC: $vitaminC, ')
          ..write('vitaminD: $vitaminD, ')
          ..write('zinc: $zinc, ')
          ..write('phosphorus: $phosphorus, ')
          ..write('folate: $folate, ')
          ..write('vitaminB12: $vitaminB12, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealPlansTableTable extends MealPlansTable
    with TableInfo<$MealPlansTableTable, MealPlansTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealPlansTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    startDate,
    endDate,
    notes,
    isActive,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealPlansTableData> instance, {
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
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealPlansTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealPlansTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MealPlansTableTable createAlias(String alias) {
    return $MealPlansTableTable(attachedDatabase, alias);
  }
}

class MealPlansTableData extends DataClass
    implements Insertable<MealPlansTableData> {
  final String id;
  final String name;
  final DateTime startDate;
  final DateTime endDate;
  final String? notes;
  final bool isActive;
  final DateTime createdAt;
  const MealPlansTableData({
    required this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    this.notes,
    required this.isActive,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MealPlansTableCompanion toCompanion(bool nullToAbsent) {
    return MealPlansTableCompanion(
      id: Value(id),
      name: Value(name),
      startDate: Value(startDate),
      endDate: Value(endDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
    );
  }

  factory MealPlansTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealPlansTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      notes: serializer.fromJson<String?>(json['notes']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'notes': serializer.toJson<String?>(notes),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MealPlansTableData copyWith({
    String? id,
    String? name,
    DateTime? startDate,
    DateTime? endDate,
    Value<String?> notes = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
  }) => MealPlansTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    notes: notes.present ? notes.value : this.notes,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
  );
  MealPlansTableData copyWithCompanion(MealPlansTableCompanion data) {
    return MealPlansTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      notes: data.notes.present ? data.notes.value : this.notes,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealPlansTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, startDate, endDate, notes, isActive, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealPlansTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.notes == this.notes &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt);
}

class MealPlansTableCompanion extends UpdateCompanion<MealPlansTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<String?> notes;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const MealPlansTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealPlansTableCompanion.insert({
    required String id,
    required String name,
    required DateTime startDate,
    required DateTime endDate,
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       startDate = Value(startDate),
       endDate = Value(endDate);
  static Insertable<MealPlansTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? notes,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (notes != null) 'notes': notes,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealPlansTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<String?>? notes,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return MealPlansTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      notes: notes ?? this.notes,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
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
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealPlansTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealPlanEntriesTableTable extends MealPlanEntriesTable
    with TableInfo<$MealPlanEntriesTableTable, MealPlanEntriesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealPlanEntriesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealPlanIdMeta = const VerificationMeta(
    'mealPlanId',
  );
  @override
  late final GeneratedColumn<String> mealPlanId = GeneratedColumn<String>(
    'meal_plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meal_plans (id)',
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
      'REFERENCES recipes (id)',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
  static const VerificationMeta _servingsMeta = const VerificationMeta(
    'servings',
  );
  @override
  late final GeneratedColumn<double> servings = GeneratedColumn<double>(
    'servings',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isConsumedMeta = const VerificationMeta(
    'isConsumed',
  );
  @override
  late final GeneratedColumn<bool> isConsumed = GeneratedColumn<bool>(
    'is_consumed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_consumed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dishRoleMeta = const VerificationMeta(
    'dishRole',
  );
  @override
  late final GeneratedColumn<String> dishRole = GeneratedColumn<String>(
    'dish_role',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _leftoverItemIdMeta = const VerificationMeta(
    'leftoverItemId',
  );
  @override
  late final GeneratedColumn<String> leftoverItemId = GeneratedColumn<String>(
    'leftover_item_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gramQuantityMeta = const VerificationMeta(
    'gramQuantity',
  );
  @override
  late final GeneratedColumn<double> gramQuantity = GeneratedColumn<double>(
    'gram_quantity',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gramsPerServingMeta = const VerificationMeta(
    'gramsPerServing',
  );
  @override
  late final GeneratedColumn<double> gramsPerServing = GeneratedColumn<double>(
    'grams_per_serving',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mealPlanId,
    recipeId,
    date,
    mealType,
    servings,
    notes,
    isConsumed,
    dishRole,
    leftoverItemId,
    gramQuantity,
    gramsPerServing,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_plan_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealPlanEntriesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('meal_plan_id')) {
      context.handle(
        _mealPlanIdMeta,
        mealPlanId.isAcceptableOrUnknown(
          data['meal_plan_id']!,
          _mealPlanIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mealPlanIdMeta);
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('meal_type')) {
      context.handle(
        _mealTypeMeta,
        mealType.isAcceptableOrUnknown(data['meal_type']!, _mealTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mealTypeMeta);
    }
    if (data.containsKey('servings')) {
      context.handle(
        _servingsMeta,
        servings.isAcceptableOrUnknown(data['servings']!, _servingsMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_consumed')) {
      context.handle(
        _isConsumedMeta,
        isConsumed.isAcceptableOrUnknown(data['is_consumed']!, _isConsumedMeta),
      );
    }
    if (data.containsKey('dish_role')) {
      context.handle(
        _dishRoleMeta,
        dishRole.isAcceptableOrUnknown(data['dish_role']!, _dishRoleMeta),
      );
    }
    if (data.containsKey('leftover_item_id')) {
      context.handle(
        _leftoverItemIdMeta,
        leftoverItemId.isAcceptableOrUnknown(
          data['leftover_item_id']!,
          _leftoverItemIdMeta,
        ),
      );
    }
    if (data.containsKey('gram_quantity')) {
      context.handle(
        _gramQuantityMeta,
        gramQuantity.isAcceptableOrUnknown(
          data['gram_quantity']!,
          _gramQuantityMeta,
        ),
      );
    }
    if (data.containsKey('grams_per_serving')) {
      context.handle(
        _gramsPerServingMeta,
        gramsPerServing.isAcceptableOrUnknown(
          data['grams_per_serving']!,
          _gramsPerServingMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealPlanEntriesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealPlanEntriesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      mealPlanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_plan_id'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      mealType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_type'],
      )!,
      servings: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}servings'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isConsumed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_consumed'],
      )!,
      dishRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dish_role'],
      ),
      leftoverItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}leftover_item_id'],
      ),
      gramQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gram_quantity'],
      ),
      gramsPerServing: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grams_per_serving'],
      ),
    );
  }

  @override
  $MealPlanEntriesTableTable createAlias(String alias) {
    return $MealPlanEntriesTableTable(attachedDatabase, alias);
  }
}

class MealPlanEntriesTableData extends DataClass
    implements Insertable<MealPlanEntriesTableData> {
  final String id;
  final String mealPlanId;
  final String recipeId;
  final DateTime date;
  final String mealType;
  final double servings;
  final String? notes;

  /// Whether this meal plan entry has been marked as consumed by the user.
  final bool isConsumed;

  /// Role of the dish within a meal: 'main', 'side', 'dessert', or null (treated as main).
  final String? dishRole;

  /// 남은음식·반찬 항목 ID (nullable). 설정 시 레시피가 아닌 남은음식 entry로 처리됨.
  /// [recipeId] 에도 동일 값을 sentinel로 저장하여 기존 쿼리와 호환성 유지.
  final String? leftoverItemId;

  /// 사용자가 입력한 gram 양 (nullable). 설정 시 gram 모드로 칼로리 계산.
  final double? gramQuantity;

  /// 레시피 1인분의 그람 수 (재료 합산 계산값, nullable).
  final double? gramsPerServing;
  const MealPlanEntriesTableData({
    required this.id,
    required this.mealPlanId,
    required this.recipeId,
    required this.date,
    required this.mealType,
    required this.servings,
    this.notes,
    required this.isConsumed,
    this.dishRole,
    this.leftoverItemId,
    this.gramQuantity,
    this.gramsPerServing,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['meal_plan_id'] = Variable<String>(mealPlanId);
    map['recipe_id'] = Variable<String>(recipeId);
    map['date'] = Variable<DateTime>(date);
    map['meal_type'] = Variable<String>(mealType);
    map['servings'] = Variable<double>(servings);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_consumed'] = Variable<bool>(isConsumed);
    if (!nullToAbsent || dishRole != null) {
      map['dish_role'] = Variable<String>(dishRole);
    }
    if (!nullToAbsent || leftoverItemId != null) {
      map['leftover_item_id'] = Variable<String>(leftoverItemId);
    }
    if (!nullToAbsent || gramQuantity != null) {
      map['gram_quantity'] = Variable<double>(gramQuantity);
    }
    if (!nullToAbsent || gramsPerServing != null) {
      map['grams_per_serving'] = Variable<double>(gramsPerServing);
    }
    return map;
  }

  MealPlanEntriesTableCompanion toCompanion(bool nullToAbsent) {
    return MealPlanEntriesTableCompanion(
      id: Value(id),
      mealPlanId: Value(mealPlanId),
      recipeId: Value(recipeId),
      date: Value(date),
      mealType: Value(mealType),
      servings: Value(servings),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isConsumed: Value(isConsumed),
      dishRole: dishRole == null && nullToAbsent
          ? const Value.absent()
          : Value(dishRole),
      leftoverItemId: leftoverItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(leftoverItemId),
      gramQuantity: gramQuantity == null && nullToAbsent
          ? const Value.absent()
          : Value(gramQuantity),
      gramsPerServing: gramsPerServing == null && nullToAbsent
          ? const Value.absent()
          : Value(gramsPerServing),
    );
  }

  factory MealPlanEntriesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealPlanEntriesTableData(
      id: serializer.fromJson<String>(json['id']),
      mealPlanId: serializer.fromJson<String>(json['mealPlanId']),
      recipeId: serializer.fromJson<String>(json['recipeId']),
      date: serializer.fromJson<DateTime>(json['date']),
      mealType: serializer.fromJson<String>(json['mealType']),
      servings: serializer.fromJson<double>(json['servings']),
      notes: serializer.fromJson<String?>(json['notes']),
      isConsumed: serializer.fromJson<bool>(json['isConsumed']),
      dishRole: serializer.fromJson<String?>(json['dishRole']),
      leftoverItemId: serializer.fromJson<String?>(json['leftoverItemId']),
      gramQuantity: serializer.fromJson<double?>(json['gramQuantity']),
      gramsPerServing: serializer.fromJson<double?>(json['gramsPerServing']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mealPlanId': serializer.toJson<String>(mealPlanId),
      'recipeId': serializer.toJson<String>(recipeId),
      'date': serializer.toJson<DateTime>(date),
      'mealType': serializer.toJson<String>(mealType),
      'servings': serializer.toJson<double>(servings),
      'notes': serializer.toJson<String?>(notes),
      'isConsumed': serializer.toJson<bool>(isConsumed),
      'dishRole': serializer.toJson<String?>(dishRole),
      'leftoverItemId': serializer.toJson<String?>(leftoverItemId),
      'gramQuantity': serializer.toJson<double?>(gramQuantity),
      'gramsPerServing': serializer.toJson<double?>(gramsPerServing),
    };
  }

  MealPlanEntriesTableData copyWith({
    String? id,
    String? mealPlanId,
    String? recipeId,
    DateTime? date,
    String? mealType,
    double? servings,
    Value<String?> notes = const Value.absent(),
    bool? isConsumed,
    Value<String?> dishRole = const Value.absent(),
    Value<String?> leftoverItemId = const Value.absent(),
    Value<double?> gramQuantity = const Value.absent(),
    Value<double?> gramsPerServing = const Value.absent(),
  }) => MealPlanEntriesTableData(
    id: id ?? this.id,
    mealPlanId: mealPlanId ?? this.mealPlanId,
    recipeId: recipeId ?? this.recipeId,
    date: date ?? this.date,
    mealType: mealType ?? this.mealType,
    servings: servings ?? this.servings,
    notes: notes.present ? notes.value : this.notes,
    isConsumed: isConsumed ?? this.isConsumed,
    dishRole: dishRole.present ? dishRole.value : this.dishRole,
    leftoverItemId: leftoverItemId.present
        ? leftoverItemId.value
        : this.leftoverItemId,
    gramQuantity: gramQuantity.present ? gramQuantity.value : this.gramQuantity,
    gramsPerServing: gramsPerServing.present
        ? gramsPerServing.value
        : this.gramsPerServing,
  );
  MealPlanEntriesTableData copyWithCompanion(
    MealPlanEntriesTableCompanion data,
  ) {
    return MealPlanEntriesTableData(
      id: data.id.present ? data.id.value : this.id,
      mealPlanId: data.mealPlanId.present
          ? data.mealPlanId.value
          : this.mealPlanId,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      date: data.date.present ? data.date.value : this.date,
      mealType: data.mealType.present ? data.mealType.value : this.mealType,
      servings: data.servings.present ? data.servings.value : this.servings,
      notes: data.notes.present ? data.notes.value : this.notes,
      isConsumed: data.isConsumed.present
          ? data.isConsumed.value
          : this.isConsumed,
      dishRole: data.dishRole.present ? data.dishRole.value : this.dishRole,
      leftoverItemId: data.leftoverItemId.present
          ? data.leftoverItemId.value
          : this.leftoverItemId,
      gramQuantity: data.gramQuantity.present
          ? data.gramQuantity.value
          : this.gramQuantity,
      gramsPerServing: data.gramsPerServing.present
          ? data.gramsPerServing.value
          : this.gramsPerServing,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealPlanEntriesTableData(')
          ..write('id: $id, ')
          ..write('mealPlanId: $mealPlanId, ')
          ..write('recipeId: $recipeId, ')
          ..write('date: $date, ')
          ..write('mealType: $mealType, ')
          ..write('servings: $servings, ')
          ..write('notes: $notes, ')
          ..write('isConsumed: $isConsumed, ')
          ..write('dishRole: $dishRole, ')
          ..write('leftoverItemId: $leftoverItemId, ')
          ..write('gramQuantity: $gramQuantity, ')
          ..write('gramsPerServing: $gramsPerServing')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    mealPlanId,
    recipeId,
    date,
    mealType,
    servings,
    notes,
    isConsumed,
    dishRole,
    leftoverItemId,
    gramQuantity,
    gramsPerServing,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealPlanEntriesTableData &&
          other.id == this.id &&
          other.mealPlanId == this.mealPlanId &&
          other.recipeId == this.recipeId &&
          other.date == this.date &&
          other.mealType == this.mealType &&
          other.servings == this.servings &&
          other.notes == this.notes &&
          other.isConsumed == this.isConsumed &&
          other.dishRole == this.dishRole &&
          other.leftoverItemId == this.leftoverItemId &&
          other.gramQuantity == this.gramQuantity &&
          other.gramsPerServing == this.gramsPerServing);
}

class MealPlanEntriesTableCompanion
    extends UpdateCompanion<MealPlanEntriesTableData> {
  final Value<String> id;
  final Value<String> mealPlanId;
  final Value<String> recipeId;
  final Value<DateTime> date;
  final Value<String> mealType;
  final Value<double> servings;
  final Value<String?> notes;
  final Value<bool> isConsumed;
  final Value<String?> dishRole;
  final Value<String?> leftoverItemId;
  final Value<double?> gramQuantity;
  final Value<double?> gramsPerServing;
  final Value<int> rowid;
  const MealPlanEntriesTableCompanion({
    this.id = const Value.absent(),
    this.mealPlanId = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.date = const Value.absent(),
    this.mealType = const Value.absent(),
    this.servings = const Value.absent(),
    this.notes = const Value.absent(),
    this.isConsumed = const Value.absent(),
    this.dishRole = const Value.absent(),
    this.leftoverItemId = const Value.absent(),
    this.gramQuantity = const Value.absent(),
    this.gramsPerServing = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealPlanEntriesTableCompanion.insert({
    required String id,
    required String mealPlanId,
    required String recipeId,
    required DateTime date,
    required String mealType,
    this.servings = const Value.absent(),
    this.notes = const Value.absent(),
    this.isConsumed = const Value.absent(),
    this.dishRole = const Value.absent(),
    this.leftoverItemId = const Value.absent(),
    this.gramQuantity = const Value.absent(),
    this.gramsPerServing = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       mealPlanId = Value(mealPlanId),
       recipeId = Value(recipeId),
       date = Value(date),
       mealType = Value(mealType);
  static Insertable<MealPlanEntriesTableData> custom({
    Expression<String>? id,
    Expression<String>? mealPlanId,
    Expression<String>? recipeId,
    Expression<DateTime>? date,
    Expression<String>? mealType,
    Expression<double>? servings,
    Expression<String>? notes,
    Expression<bool>? isConsumed,
    Expression<String>? dishRole,
    Expression<String>? leftoverItemId,
    Expression<double>? gramQuantity,
    Expression<double>? gramsPerServing,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mealPlanId != null) 'meal_plan_id': mealPlanId,
      if (recipeId != null) 'recipe_id': recipeId,
      if (date != null) 'date': date,
      if (mealType != null) 'meal_type': mealType,
      if (servings != null) 'servings': servings,
      if (notes != null) 'notes': notes,
      if (isConsumed != null) 'is_consumed': isConsumed,
      if (dishRole != null) 'dish_role': dishRole,
      if (leftoverItemId != null) 'leftover_item_id': leftoverItemId,
      if (gramQuantity != null) 'gram_quantity': gramQuantity,
      if (gramsPerServing != null) 'grams_per_serving': gramsPerServing,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealPlanEntriesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? mealPlanId,
    Value<String>? recipeId,
    Value<DateTime>? date,
    Value<String>? mealType,
    Value<double>? servings,
    Value<String?>? notes,
    Value<bool>? isConsumed,
    Value<String?>? dishRole,
    Value<String?>? leftoverItemId,
    Value<double?>? gramQuantity,
    Value<double?>? gramsPerServing,
    Value<int>? rowid,
  }) {
    return MealPlanEntriesTableCompanion(
      id: id ?? this.id,
      mealPlanId: mealPlanId ?? this.mealPlanId,
      recipeId: recipeId ?? this.recipeId,
      date: date ?? this.date,
      mealType: mealType ?? this.mealType,
      servings: servings ?? this.servings,
      notes: notes ?? this.notes,
      isConsumed: isConsumed ?? this.isConsumed,
      dishRole: dishRole ?? this.dishRole,
      leftoverItemId: leftoverItemId ?? this.leftoverItemId,
      gramQuantity: gramQuantity ?? this.gramQuantity,
      gramsPerServing: gramsPerServing ?? this.gramsPerServing,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mealPlanId.present) {
      map['meal_plan_id'] = Variable<String>(mealPlanId.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (mealType.present) {
      map['meal_type'] = Variable<String>(mealType.value);
    }
    if (servings.present) {
      map['servings'] = Variable<double>(servings.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isConsumed.present) {
      map['is_consumed'] = Variable<bool>(isConsumed.value);
    }
    if (dishRole.present) {
      map['dish_role'] = Variable<String>(dishRole.value);
    }
    if (leftoverItemId.present) {
      map['leftover_item_id'] = Variable<String>(leftoverItemId.value);
    }
    if (gramQuantity.present) {
      map['gram_quantity'] = Variable<double>(gramQuantity.value);
    }
    if (gramsPerServing.present) {
      map['grams_per_serving'] = Variable<double>(gramsPerServing.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealPlanEntriesTableCompanion(')
          ..write('id: $id, ')
          ..write('mealPlanId: $mealPlanId, ')
          ..write('recipeId: $recipeId, ')
          ..write('date: $date, ')
          ..write('mealType: $mealType, ')
          ..write('servings: $servings, ')
          ..write('notes: $notes, ')
          ..write('isConsumed: $isConsumed, ')
          ..write('dishRole: $dishRole, ')
          ..write('leftoverItemId: $leftoverItemId, ')
          ..write('gramQuantity: $gramQuantity, ')
          ..write('gramsPerServing: $gramsPerServing, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HealthProfilesTableTable extends HealthProfilesTable
    with TableInfo<$HealthProfilesTableTable, HealthProfilesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthProfilesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
    'age',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('unknown'),
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightCmMeta = const VerificationMeta(
    'heightCm',
  );
  @override
  late final GeneratedColumn<double> heightCm = GeneratedColumn<double>(
    'height_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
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
    defaultValue: const Constant('moderate'),
  );
  static const VerificationMeta _healthConditionsMeta = const VerificationMeta(
    'healthConditions',
  );
  @override
  late final GeneratedColumn<String> healthConditions = GeneratedColumn<String>(
    'health_conditions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _dietaryPreferencesMeta =
      const VerificationMeta('dietaryPreferences');
  @override
  late final GeneratedColumn<String> dietaryPreferences =
      GeneratedColumn<String>(
        'dietary_preferences',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _allergiesMeta = const VerificationMeta(
    'allergies',
  );
  @override
  late final GeneratedColumn<String> allergies = GeneratedColumn<String>(
    'allergies',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    age,
    gender,
    weightKg,
    heightCm,
    activityLevel,
    healthConditions,
    dietaryPreferences,
    allergies,
    isActive,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthProfilesTableData> instance, {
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
    if (data.containsKey('age')) {
      context.handle(
        _ageMeta,
        age.isAcceptableOrUnknown(data['age']!, _ageMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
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
    if (data.containsKey('health_conditions')) {
      context.handle(
        _healthConditionsMeta,
        healthConditions.isAcceptableOrUnknown(
          data['health_conditions']!,
          _healthConditionsMeta,
        ),
      );
    }
    if (data.containsKey('dietary_preferences')) {
      context.handle(
        _dietaryPreferencesMeta,
        dietaryPreferences.isAcceptableOrUnknown(
          data['dietary_preferences']!,
          _dietaryPreferencesMeta,
        ),
      );
    }
    if (data.containsKey('allergies')) {
      context.handle(
        _allergiesMeta,
        allergies.isAcceptableOrUnknown(data['allergies']!, _allergiesMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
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
  HealthProfilesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthProfilesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      age: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age'],
      )!,
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      heightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_cm'],
      ),
      activityLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity_level'],
      )!,
      healthConditions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}health_conditions'],
      )!,
      dietaryPreferences: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dietary_preferences'],
      )!,
      allergies: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergies'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $HealthProfilesTableTable createAlias(String alias) {
    return $HealthProfilesTableTable(attachedDatabase, alias);
  }
}

class HealthProfilesTableData extends DataClass
    implements Insertable<HealthProfilesTableData> {
  final String id;
  final String name;
  final int age;
  final String gender;
  final double? weightKg;
  final double? heightCm;
  final String activityLevel;
  final String healthConditions;
  final String dietaryPreferences;
  final String allergies;
  final bool isActive;
  final DateTime updatedAt;
  const HealthProfilesTableData({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    this.weightKg,
    this.heightCm,
    required this.activityLevel,
    required this.healthConditions,
    required this.dietaryPreferences,
    required this.allergies,
    required this.isActive,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['age'] = Variable<int>(age);
    map['gender'] = Variable<String>(gender);
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || heightCm != null) {
      map['height_cm'] = Variable<double>(heightCm);
    }
    map['activity_level'] = Variable<String>(activityLevel);
    map['health_conditions'] = Variable<String>(healthConditions);
    map['dietary_preferences'] = Variable<String>(dietaryPreferences);
    map['allergies'] = Variable<String>(allergies);
    map['is_active'] = Variable<bool>(isActive);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  HealthProfilesTableCompanion toCompanion(bool nullToAbsent) {
    return HealthProfilesTableCompanion(
      id: Value(id),
      name: Value(name),
      age: Value(age),
      gender: Value(gender),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      heightCm: heightCm == null && nullToAbsent
          ? const Value.absent()
          : Value(heightCm),
      activityLevel: Value(activityLevel),
      healthConditions: Value(healthConditions),
      dietaryPreferences: Value(dietaryPreferences),
      allergies: Value(allergies),
      isActive: Value(isActive),
      updatedAt: Value(updatedAt),
    );
  }

  factory HealthProfilesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthProfilesTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      age: serializer.fromJson<int>(json['age']),
      gender: serializer.fromJson<String>(json['gender']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      heightCm: serializer.fromJson<double?>(json['heightCm']),
      activityLevel: serializer.fromJson<String>(json['activityLevel']),
      healthConditions: serializer.fromJson<String>(json['healthConditions']),
      dietaryPreferences: serializer.fromJson<String>(
        json['dietaryPreferences'],
      ),
      allergies: serializer.fromJson<String>(json['allergies']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'age': serializer.toJson<int>(age),
      'gender': serializer.toJson<String>(gender),
      'weightKg': serializer.toJson<double?>(weightKg),
      'heightCm': serializer.toJson<double?>(heightCm),
      'activityLevel': serializer.toJson<String>(activityLevel),
      'healthConditions': serializer.toJson<String>(healthConditions),
      'dietaryPreferences': serializer.toJson<String>(dietaryPreferences),
      'allergies': serializer.toJson<String>(allergies),
      'isActive': serializer.toJson<bool>(isActive),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  HealthProfilesTableData copyWith({
    String? id,
    String? name,
    int? age,
    String? gender,
    Value<double?> weightKg = const Value.absent(),
    Value<double?> heightCm = const Value.absent(),
    String? activityLevel,
    String? healthConditions,
    String? dietaryPreferences,
    String? allergies,
    bool? isActive,
    DateTime? updatedAt,
  }) => HealthProfilesTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    age: age ?? this.age,
    gender: gender ?? this.gender,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    heightCm: heightCm.present ? heightCm.value : this.heightCm,
    activityLevel: activityLevel ?? this.activityLevel,
    healthConditions: healthConditions ?? this.healthConditions,
    dietaryPreferences: dietaryPreferences ?? this.dietaryPreferences,
    allergies: allergies ?? this.allergies,
    isActive: isActive ?? this.isActive,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HealthProfilesTableData copyWithCompanion(HealthProfilesTableCompanion data) {
    return HealthProfilesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      age: data.age.present ? data.age.value : this.age,
      gender: data.gender.present ? data.gender.value : this.gender,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      activityLevel: data.activityLevel.present
          ? data.activityLevel.value
          : this.activityLevel,
      healthConditions: data.healthConditions.present
          ? data.healthConditions.value
          : this.healthConditions,
      dietaryPreferences: data.dietaryPreferences.present
          ? data.dietaryPreferences.value
          : this.dietaryPreferences,
      allergies: data.allergies.present ? data.allergies.value : this.allergies,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthProfilesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('age: $age, ')
          ..write('gender: $gender, ')
          ..write('weightKg: $weightKg, ')
          ..write('heightCm: $heightCm, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('healthConditions: $healthConditions, ')
          ..write('dietaryPreferences: $dietaryPreferences, ')
          ..write('allergies: $allergies, ')
          ..write('isActive: $isActive, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    age,
    gender,
    weightKg,
    heightCm,
    activityLevel,
    healthConditions,
    dietaryPreferences,
    allergies,
    isActive,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthProfilesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.age == this.age &&
          other.gender == this.gender &&
          other.weightKg == this.weightKg &&
          other.heightCm == this.heightCm &&
          other.activityLevel == this.activityLevel &&
          other.healthConditions == this.healthConditions &&
          other.dietaryPreferences == this.dietaryPreferences &&
          other.allergies == this.allergies &&
          other.isActive == this.isActive &&
          other.updatedAt == this.updatedAt);
}

class HealthProfilesTableCompanion
    extends UpdateCompanion<HealthProfilesTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> age;
  final Value<String> gender;
  final Value<double?> weightKg;
  final Value<double?> heightCm;
  final Value<String> activityLevel;
  final Value<String> healthConditions;
  final Value<String> dietaryPreferences;
  final Value<String> allergies;
  final Value<bool> isActive;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const HealthProfilesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.age = const Value.absent(),
    this.gender = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.healthConditions = const Value.absent(),
    this.dietaryPreferences = const Value.absent(),
    this.allergies = const Value.absent(),
    this.isActive = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HealthProfilesTableCompanion.insert({
    required String id,
    required String name,
    this.age = const Value.absent(),
    this.gender = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.healthConditions = const Value.absent(),
    this.dietaryPreferences = const Value.absent(),
    this.allergies = const Value.absent(),
    this.isActive = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<HealthProfilesTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? age,
    Expression<String>? gender,
    Expression<double>? weightKg,
    Expression<double>? heightCm,
    Expression<String>? activityLevel,
    Expression<String>? healthConditions,
    Expression<String>? dietaryPreferences,
    Expression<String>? allergies,
    Expression<bool>? isActive,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (age != null) 'age': age,
      if (gender != null) 'gender': gender,
      if (weightKg != null) 'weight_kg': weightKg,
      if (heightCm != null) 'height_cm': heightCm,
      if (activityLevel != null) 'activity_level': activityLevel,
      if (healthConditions != null) 'health_conditions': healthConditions,
      if (dietaryPreferences != null) 'dietary_preferences': dietaryPreferences,
      if (allergies != null) 'allergies': allergies,
      if (isActive != null) 'is_active': isActive,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HealthProfilesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? age,
    Value<String>? gender,
    Value<double?>? weightKg,
    Value<double?>? heightCm,
    Value<String>? activityLevel,
    Value<String>? healthConditions,
    Value<String>? dietaryPreferences,
    Value<String>? allergies,
    Value<bool>? isActive,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return HealthProfilesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      weightKg: weightKg ?? this.weightKg,
      heightCm: heightCm ?? this.heightCm,
      activityLevel: activityLevel ?? this.activityLevel,
      healthConditions: healthConditions ?? this.healthConditions,
      dietaryPreferences: dietaryPreferences ?? this.dietaryPreferences,
      allergies: allergies ?? this.allergies,
      isActive: isActive ?? this.isActive,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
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
    if (healthConditions.present) {
      map['health_conditions'] = Variable<String>(healthConditions.value);
    }
    if (dietaryPreferences.present) {
      map['dietary_preferences'] = Variable<String>(dietaryPreferences.value);
    }
    if (allergies.present) {
      map['allergies'] = Variable<String>(allergies.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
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
    return (StringBuffer('HealthProfilesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('age: $age, ')
          ..write('gender: $gender, ')
          ..write('weightKg: $weightKg, ')
          ..write('heightCm: $heightCm, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('healthConditions: $healthConditions, ')
          ..write('dietaryPreferences: $dietaryPreferences, ')
          ..write('allergies: $allergies, ')
          ..write('isActive: $isActive, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HealthRestrictionsTableTable extends HealthRestrictionsTable
    with TableInfo<$HealthRestrictionsTableTable, HealthRestrictionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthRestrictionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _healthProfileIdMeta = const VerificationMeta(
    'healthProfileId',
  );
  @override
  late final GeneratedColumn<String> healthProfileId = GeneratedColumn<String>(
    'health_profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES health_profiles (id)',
    ),
  );
  static const VerificationMeta _nutrientKeyMeta = const VerificationMeta(
    'nutrientKey',
  );
  @override
  late final GeneratedColumn<String> nutrientKey = GeneratedColumn<String>(
    'nutrient_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxValueMeta = const VerificationMeta(
    'maxValue',
  );
  @override
  late final GeneratedColumn<double> maxValue = GeneratedColumn<double>(
    'max_value',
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
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    healthProfileId,
    nutrientKey,
    maxValue,
    unit,
    reason,
    isEnabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_restrictions';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthRestrictionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('health_profile_id')) {
      context.handle(
        _healthProfileIdMeta,
        healthProfileId.isAcceptableOrUnknown(
          data['health_profile_id']!,
          _healthProfileIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_healthProfileIdMeta);
    }
    if (data.containsKey('nutrient_key')) {
      context.handle(
        _nutrientKeyMeta,
        nutrientKey.isAcceptableOrUnknown(
          data['nutrient_key']!,
          _nutrientKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nutrientKeyMeta);
    }
    if (data.containsKey('max_value')) {
      context.handle(
        _maxValueMeta,
        maxValue.isAcceptableOrUnknown(data['max_value']!, _maxValueMeta),
      );
    } else if (isInserting) {
      context.missing(_maxValueMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthRestrictionsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthRestrictionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      healthProfileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}health_profile_id'],
      )!,
      nutrientKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nutrient_key'],
      )!,
      maxValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_value'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
    );
  }

  @override
  $HealthRestrictionsTableTable createAlias(String alias) {
    return $HealthRestrictionsTableTable(attachedDatabase, alias);
  }
}

class HealthRestrictionsTableData extends DataClass
    implements Insertable<HealthRestrictionsTableData> {
  final String id;
  final String healthProfileId;
  final String nutrientKey;
  final double maxValue;
  final String unit;
  final String? reason;
  final bool isEnabled;
  const HealthRestrictionsTableData({
    required this.id,
    required this.healthProfileId,
    required this.nutrientKey,
    required this.maxValue,
    required this.unit,
    this.reason,
    required this.isEnabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['health_profile_id'] = Variable<String>(healthProfileId);
    map['nutrient_key'] = Variable<String>(nutrientKey);
    map['max_value'] = Variable<double>(maxValue);
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['is_enabled'] = Variable<bool>(isEnabled);
    return map;
  }

  HealthRestrictionsTableCompanion toCompanion(bool nullToAbsent) {
    return HealthRestrictionsTableCompanion(
      id: Value(id),
      healthProfileId: Value(healthProfileId),
      nutrientKey: Value(nutrientKey),
      maxValue: Value(maxValue),
      unit: Value(unit),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      isEnabled: Value(isEnabled),
    );
  }

  factory HealthRestrictionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthRestrictionsTableData(
      id: serializer.fromJson<String>(json['id']),
      healthProfileId: serializer.fromJson<String>(json['healthProfileId']),
      nutrientKey: serializer.fromJson<String>(json['nutrientKey']),
      maxValue: serializer.fromJson<double>(json['maxValue']),
      unit: serializer.fromJson<String>(json['unit']),
      reason: serializer.fromJson<String?>(json['reason']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'healthProfileId': serializer.toJson<String>(healthProfileId),
      'nutrientKey': serializer.toJson<String>(nutrientKey),
      'maxValue': serializer.toJson<double>(maxValue),
      'unit': serializer.toJson<String>(unit),
      'reason': serializer.toJson<String?>(reason),
      'isEnabled': serializer.toJson<bool>(isEnabled),
    };
  }

  HealthRestrictionsTableData copyWith({
    String? id,
    String? healthProfileId,
    String? nutrientKey,
    double? maxValue,
    String? unit,
    Value<String?> reason = const Value.absent(),
    bool? isEnabled,
  }) => HealthRestrictionsTableData(
    id: id ?? this.id,
    healthProfileId: healthProfileId ?? this.healthProfileId,
    nutrientKey: nutrientKey ?? this.nutrientKey,
    maxValue: maxValue ?? this.maxValue,
    unit: unit ?? this.unit,
    reason: reason.present ? reason.value : this.reason,
    isEnabled: isEnabled ?? this.isEnabled,
  );
  HealthRestrictionsTableData copyWithCompanion(
    HealthRestrictionsTableCompanion data,
  ) {
    return HealthRestrictionsTableData(
      id: data.id.present ? data.id.value : this.id,
      healthProfileId: data.healthProfileId.present
          ? data.healthProfileId.value
          : this.healthProfileId,
      nutrientKey: data.nutrientKey.present
          ? data.nutrientKey.value
          : this.nutrientKey,
      maxValue: data.maxValue.present ? data.maxValue.value : this.maxValue,
      unit: data.unit.present ? data.unit.value : this.unit,
      reason: data.reason.present ? data.reason.value : this.reason,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthRestrictionsTableData(')
          ..write('id: $id, ')
          ..write('healthProfileId: $healthProfileId, ')
          ..write('nutrientKey: $nutrientKey, ')
          ..write('maxValue: $maxValue, ')
          ..write('unit: $unit, ')
          ..write('reason: $reason, ')
          ..write('isEnabled: $isEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    healthProfileId,
    nutrientKey,
    maxValue,
    unit,
    reason,
    isEnabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthRestrictionsTableData &&
          other.id == this.id &&
          other.healthProfileId == this.healthProfileId &&
          other.nutrientKey == this.nutrientKey &&
          other.maxValue == this.maxValue &&
          other.unit == this.unit &&
          other.reason == this.reason &&
          other.isEnabled == this.isEnabled);
}

class HealthRestrictionsTableCompanion
    extends UpdateCompanion<HealthRestrictionsTableData> {
  final Value<String> id;
  final Value<String> healthProfileId;
  final Value<String> nutrientKey;
  final Value<double> maxValue;
  final Value<String> unit;
  final Value<String?> reason;
  final Value<bool> isEnabled;
  final Value<int> rowid;
  const HealthRestrictionsTableCompanion({
    this.id = const Value.absent(),
    this.healthProfileId = const Value.absent(),
    this.nutrientKey = const Value.absent(),
    this.maxValue = const Value.absent(),
    this.unit = const Value.absent(),
    this.reason = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HealthRestrictionsTableCompanion.insert({
    required String id,
    required String healthProfileId,
    required String nutrientKey,
    required double maxValue,
    required String unit,
    this.reason = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       healthProfileId = Value(healthProfileId),
       nutrientKey = Value(nutrientKey),
       maxValue = Value(maxValue),
       unit = Value(unit);
  static Insertable<HealthRestrictionsTableData> custom({
    Expression<String>? id,
    Expression<String>? healthProfileId,
    Expression<String>? nutrientKey,
    Expression<double>? maxValue,
    Expression<String>? unit,
    Expression<String>? reason,
    Expression<bool>? isEnabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (healthProfileId != null) 'health_profile_id': healthProfileId,
      if (nutrientKey != null) 'nutrient_key': nutrientKey,
      if (maxValue != null) 'max_value': maxValue,
      if (unit != null) 'unit': unit,
      if (reason != null) 'reason': reason,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HealthRestrictionsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? healthProfileId,
    Value<String>? nutrientKey,
    Value<double>? maxValue,
    Value<String>? unit,
    Value<String?>? reason,
    Value<bool>? isEnabled,
    Value<int>? rowid,
  }) {
    return HealthRestrictionsTableCompanion(
      id: id ?? this.id,
      healthProfileId: healthProfileId ?? this.healthProfileId,
      nutrientKey: nutrientKey ?? this.nutrientKey,
      maxValue: maxValue ?? this.maxValue,
      unit: unit ?? this.unit,
      reason: reason ?? this.reason,
      isEnabled: isEnabled ?? this.isEnabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (healthProfileId.present) {
      map['health_profile_id'] = Variable<String>(healthProfileId.value);
    }
    if (nutrientKey.present) {
      map['nutrient_key'] = Variable<String>(nutrientKey.value);
    }
    if (maxValue.present) {
      map['max_value'] = Variable<double>(maxValue.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthRestrictionsTableCompanion(')
          ..write('id: $id, ')
          ..write('healthProfileId: $healthProfileId, ')
          ..write('nutrientKey: $nutrientKey, ')
          ..write('maxValue: $maxValue, ')
          ..write('unit: $unit, ')
          ..write('reason: $reason, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserNutritionGoalsTableTable extends UserNutritionGoalsTable
    with TableInfo<$UserNutritionGoalsTableTable, UserNutritionGoalsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserNutritionGoalsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nutrientKeyMeta = const VerificationMeta(
    'nutrientKey',
  );
  @override
  late final GeneratedColumn<String> nutrientKey = GeneratedColumn<String>(
    'nutrient_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customGoalValueMeta = const VerificationMeta(
    'customGoalValue',
  );
  @override
  late final GeneratedColumn<double> customGoalValue = GeneratedColumn<double>(
    'custom_goal_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    nutrientKey,
    customGoalValue,
    isEnabled,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_nutrition_goals_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserNutritionGoalsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('nutrient_key')) {
      context.handle(
        _nutrientKeyMeta,
        nutrientKey.isAcceptableOrUnknown(
          data['nutrient_key']!,
          _nutrientKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nutrientKeyMeta);
    }
    if (data.containsKey('custom_goal_value')) {
      context.handle(
        _customGoalValueMeta,
        customGoalValue.isAcceptableOrUnknown(
          data['custom_goal_value']!,
          _customGoalValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customGoalValueMeta);
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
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
  Set<GeneratedColumn> get $primaryKey => {nutrientKey};
  @override
  UserNutritionGoalsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserNutritionGoalsTableData(
      nutrientKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nutrient_key'],
      )!,
      customGoalValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}custom_goal_value'],
      )!,
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserNutritionGoalsTableTable createAlias(String alias) {
    return $UserNutritionGoalsTableTable(attachedDatabase, alias);
  }
}

class UserNutritionGoalsTableData extends DataClass
    implements Insertable<UserNutritionGoalsTableData> {
  /// Nutrient key that acts as the primary key (e.g. 'calories', 'sodium').
  final String nutrientKey;

  /// User-defined target value for the nutrient.
  final double customGoalValue;

  /// Whether this override is currently active.
  /// When false, the automatic profile-based goal is used instead.
  final bool isEnabled;

  /// Timestamp of the last modification.
  final DateTime updatedAt;
  const UserNutritionGoalsTableData({
    required this.nutrientKey,
    required this.customGoalValue,
    required this.isEnabled,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['nutrient_key'] = Variable<String>(nutrientKey);
    map['custom_goal_value'] = Variable<double>(customGoalValue);
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserNutritionGoalsTableCompanion toCompanion(bool nullToAbsent) {
    return UserNutritionGoalsTableCompanion(
      nutrientKey: Value(nutrientKey),
      customGoalValue: Value(customGoalValue),
      isEnabled: Value(isEnabled),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserNutritionGoalsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserNutritionGoalsTableData(
      nutrientKey: serializer.fromJson<String>(json['nutrientKey']),
      customGoalValue: serializer.fromJson<double>(json['customGoalValue']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'nutrientKey': serializer.toJson<String>(nutrientKey),
      'customGoalValue': serializer.toJson<double>(customGoalValue),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserNutritionGoalsTableData copyWith({
    String? nutrientKey,
    double? customGoalValue,
    bool? isEnabled,
    DateTime? updatedAt,
  }) => UserNutritionGoalsTableData(
    nutrientKey: nutrientKey ?? this.nutrientKey,
    customGoalValue: customGoalValue ?? this.customGoalValue,
    isEnabled: isEnabled ?? this.isEnabled,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserNutritionGoalsTableData copyWithCompanion(
    UserNutritionGoalsTableCompanion data,
  ) {
    return UserNutritionGoalsTableData(
      nutrientKey: data.nutrientKey.present
          ? data.nutrientKey.value
          : this.nutrientKey,
      customGoalValue: data.customGoalValue.present
          ? data.customGoalValue.value
          : this.customGoalValue,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserNutritionGoalsTableData(')
          ..write('nutrientKey: $nutrientKey, ')
          ..write('customGoalValue: $customGoalValue, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(nutrientKey, customGoalValue, isEnabled, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserNutritionGoalsTableData &&
          other.nutrientKey == this.nutrientKey &&
          other.customGoalValue == this.customGoalValue &&
          other.isEnabled == this.isEnabled &&
          other.updatedAt == this.updatedAt);
}

class UserNutritionGoalsTableCompanion
    extends UpdateCompanion<UserNutritionGoalsTableData> {
  final Value<String> nutrientKey;
  final Value<double> customGoalValue;
  final Value<bool> isEnabled;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserNutritionGoalsTableCompanion({
    this.nutrientKey = const Value.absent(),
    this.customGoalValue = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserNutritionGoalsTableCompanion.insert({
    required String nutrientKey,
    required double customGoalValue,
    this.isEnabled = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : nutrientKey = Value(nutrientKey),
       customGoalValue = Value(customGoalValue),
       updatedAt = Value(updatedAt);
  static Insertable<UserNutritionGoalsTableData> custom({
    Expression<String>? nutrientKey,
    Expression<double>? customGoalValue,
    Expression<bool>? isEnabled,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (nutrientKey != null) 'nutrient_key': nutrientKey,
      if (customGoalValue != null) 'custom_goal_value': customGoalValue,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserNutritionGoalsTableCompanion copyWith({
    Value<String>? nutrientKey,
    Value<double>? customGoalValue,
    Value<bool>? isEnabled,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserNutritionGoalsTableCompanion(
      nutrientKey: nutrientKey ?? this.nutrientKey,
      customGoalValue: customGoalValue ?? this.customGoalValue,
      isEnabled: isEnabled ?? this.isEnabled,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (nutrientKey.present) {
      map['nutrient_key'] = Variable<String>(nutrientKey.value);
    }
    if (customGoalValue.present) {
      map['custom_goal_value'] = Variable<double>(customGoalValue.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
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
    return (StringBuffer('UserNutritionGoalsTableCompanion(')
          ..write('nutrientKey: $nutrientKey, ')
          ..write('customGoalValue: $customGoalValue, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UsersTableTable extends UsersTable
    with TableInfo<$UsersTableTable, UsersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _passwordHashMeta = const VerificationMeta(
    'passwordHash',
  );
  @override
  late final GeneratedColumn<String> passwordHash = GeneratedColumn<String>(
    'password_hash',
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    email,
    passwordHash,
    name,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UsersTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('password_hash')) {
      context.handle(
        _passwordHashMeta,
        passwordHash.isAcceptableOrUnknown(
          data['password_hash']!,
          _passwordHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordHashMeta);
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
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UsersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UsersTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      passwordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_hash'],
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
  $UsersTableTable createAlias(String alias) {
    return $UsersTableTable(attachedDatabase, alias);
  }
}

class UsersTableData extends DataClass implements Insertable<UsersTableData> {
  /// Unique user identifier (UUID v4 for local, Firebase UID when migrated).
  final String id;

  /// User's email address — used as the login key and must be unique.
  final String email;

  /// SHA-256 hash of the user's password.
  final String passwordHash;

  /// Display name chosen by the user.
  final String name;

  /// Timestamp when the account was created.
  final DateTime createdAt;
  const UsersTableData({
    required this.id,
    required this.email,
    required this.passwordHash,
    required this.name,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['email'] = Variable<String>(email);
    map['password_hash'] = Variable<String>(passwordHash);
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  UsersTableCompanion toCompanion(bool nullToAbsent) {
    return UsersTableCompanion(
      id: Value(id),
      email: Value(email),
      passwordHash: Value(passwordHash),
      name: Value(name),
      createdAt: Value(createdAt),
    );
  }

  factory UsersTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UsersTableData(
      id: serializer.fromJson<String>(json['id']),
      email: serializer.fromJson<String>(json['email']),
      passwordHash: serializer.fromJson<String>(json['passwordHash']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'email': serializer.toJson<String>(email),
      'passwordHash': serializer.toJson<String>(passwordHash),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  UsersTableData copyWith({
    String? id,
    String? email,
    String? passwordHash,
    String? name,
    DateTime? createdAt,
  }) => UsersTableData(
    id: id ?? this.id,
    email: email ?? this.email,
    passwordHash: passwordHash ?? this.passwordHash,
    name: name ?? this.name,
    createdAt: createdAt ?? this.createdAt,
  );
  UsersTableData copyWithCompanion(UsersTableCompanion data) {
    return UsersTableData(
      id: data.id.present ? data.id.value : this.id,
      email: data.email.present ? data.email.value : this.email,
      passwordHash: data.passwordHash.present
          ? data.passwordHash.value
          : this.passwordHash,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UsersTableData(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, email, passwordHash, name, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UsersTableData &&
          other.id == this.id &&
          other.email == this.email &&
          other.passwordHash == this.passwordHash &&
          other.name == this.name &&
          other.createdAt == this.createdAt);
}

class UsersTableCompanion extends UpdateCompanion<UsersTableData> {
  final Value<String> id;
  final Value<String> email;
  final Value<String> passwordHash;
  final Value<String> name;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const UsersTableCompanion({
    this.id = const Value.absent(),
    this.email = const Value.absent(),
    this.passwordHash = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersTableCompanion.insert({
    required String id,
    required String email,
    required String passwordHash,
    required String name,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       email = Value(email),
       passwordHash = Value(passwordHash),
       name = Value(name);
  static Insertable<UsersTableData> custom({
    Expression<String>? id,
    Expression<String>? email,
    Expression<String>? passwordHash,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (email != null) 'email': email,
      if (passwordHash != null) 'password_hash': passwordHash,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersTableCompanion copyWith({
    Value<String>? id,
    Value<String>? email,
    Value<String>? passwordHash,
    Value<String>? name,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return UsersTableCompanion(
      id: id ?? this.id,
      email: email ?? this.email,
      passwordHash: passwordHash ?? this.passwordHash,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (passwordHash.present) {
      map['password_hash'] = Variable<String>(passwordHash.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersTableCompanion(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IngredientPricesTableTable extends IngredientPricesTable
    with TableInfo<$IngredientPricesTableTable, IngredientPricesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IngredientPricesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ingredientNameMeta = const VerificationMeta(
    'ingredientName',
  );
  @override
  late final GeneratedColumn<String> ingredientName = GeneratedColumn<String>(
    'ingredient_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pricePerUnitMeta = const VerificationMeta(
    'pricePerUnit',
  );
  @override
  late final GeneratedColumn<double> pricePerUnit = GeneratedColumn<double>(
    'price_per_unit',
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
  static const VerificationMeta _unitSizeMeta = const VerificationMeta(
    'unitSize',
  );
  @override
  late final GeneratedColumn<double> unitSize = GeneratedColumn<double>(
    'unit_size',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isUserDefinedMeta = const VerificationMeta(
    'isUserDefined',
  );
  @override
  late final GeneratedColumn<bool> isUserDefined = GeneratedColumn<bool>(
    'is_user_defined',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_user_defined" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    ingredientName,
    pricePerUnit,
    unit,
    unitSize,
    isUserDefined,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ingredient_prices';
  @override
  VerificationContext validateIntegrity(
    Insertable<IngredientPricesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ingredient_name')) {
      context.handle(
        _ingredientNameMeta,
        ingredientName.isAcceptableOrUnknown(
          data['ingredient_name']!,
          _ingredientNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ingredientNameMeta);
    }
    if (data.containsKey('price_per_unit')) {
      context.handle(
        _pricePerUnitMeta,
        pricePerUnit.isAcceptableOrUnknown(
          data['price_per_unit']!,
          _pricePerUnitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pricePerUnitMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('unit_size')) {
      context.handle(
        _unitSizeMeta,
        unitSize.isAcceptableOrUnknown(data['unit_size']!, _unitSizeMeta),
      );
    } else if (isInserting) {
      context.missing(_unitSizeMeta);
    }
    if (data.containsKey('is_user_defined')) {
      context.handle(
        _isUserDefinedMeta,
        isUserDefined.isAcceptableOrUnknown(
          data['is_user_defined']!,
          _isUserDefinedMeta,
        ),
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
  Set<GeneratedColumn> get $primaryKey => {ingredientName};
  @override
  IngredientPricesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IngredientPricesTableData(
      ingredientName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ingredient_name'],
      )!,
      pricePerUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price_per_unit'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      unitSize: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}unit_size'],
      )!,
      isUserDefined: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_user_defined'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $IngredientPricesTableTable createAlias(String alias) {
    return $IngredientPricesTableTable(attachedDatabase, alias);
  }
}

class IngredientPricesTableData extends DataClass
    implements Insertable<IngredientPricesTableData> {
  /// Korean normalized ingredient name — serves as the primary key.
  final String ingredientName;

  /// Price per [unitSize] units (Korean Won).
  final double pricePerUnit;

  /// Unit of measurement: 'g', 'ml', or '개'.
  final String unit;

  /// The quantity that [pricePerUnit] covers (e.g. 100 means per 100 g).
  final double unitSize;

  /// True when this row was created or modified by the user.
  final bool isUserDefined;

  /// Last modification timestamp in milliseconds since epoch.
  final int updatedAt;
  const IngredientPricesTableData({
    required this.ingredientName,
    required this.pricePerUnit,
    required this.unit,
    required this.unitSize,
    required this.isUserDefined,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ingredient_name'] = Variable<String>(ingredientName);
    map['price_per_unit'] = Variable<double>(pricePerUnit);
    map['unit'] = Variable<String>(unit);
    map['unit_size'] = Variable<double>(unitSize);
    map['is_user_defined'] = Variable<bool>(isUserDefined);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  IngredientPricesTableCompanion toCompanion(bool nullToAbsent) {
    return IngredientPricesTableCompanion(
      ingredientName: Value(ingredientName),
      pricePerUnit: Value(pricePerUnit),
      unit: Value(unit),
      unitSize: Value(unitSize),
      isUserDefined: Value(isUserDefined),
      updatedAt: Value(updatedAt),
    );
  }

  factory IngredientPricesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IngredientPricesTableData(
      ingredientName: serializer.fromJson<String>(json['ingredientName']),
      pricePerUnit: serializer.fromJson<double>(json['pricePerUnit']),
      unit: serializer.fromJson<String>(json['unit']),
      unitSize: serializer.fromJson<double>(json['unitSize']),
      isUserDefined: serializer.fromJson<bool>(json['isUserDefined']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ingredientName': serializer.toJson<String>(ingredientName),
      'pricePerUnit': serializer.toJson<double>(pricePerUnit),
      'unit': serializer.toJson<String>(unit),
      'unitSize': serializer.toJson<double>(unitSize),
      'isUserDefined': serializer.toJson<bool>(isUserDefined),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  IngredientPricesTableData copyWith({
    String? ingredientName,
    double? pricePerUnit,
    String? unit,
    double? unitSize,
    bool? isUserDefined,
    int? updatedAt,
  }) => IngredientPricesTableData(
    ingredientName: ingredientName ?? this.ingredientName,
    pricePerUnit: pricePerUnit ?? this.pricePerUnit,
    unit: unit ?? this.unit,
    unitSize: unitSize ?? this.unitSize,
    isUserDefined: isUserDefined ?? this.isUserDefined,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  IngredientPricesTableData copyWithCompanion(
    IngredientPricesTableCompanion data,
  ) {
    return IngredientPricesTableData(
      ingredientName: data.ingredientName.present
          ? data.ingredientName.value
          : this.ingredientName,
      pricePerUnit: data.pricePerUnit.present
          ? data.pricePerUnit.value
          : this.pricePerUnit,
      unit: data.unit.present ? data.unit.value : this.unit,
      unitSize: data.unitSize.present ? data.unitSize.value : this.unitSize,
      isUserDefined: data.isUserDefined.present
          ? data.isUserDefined.value
          : this.isUserDefined,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IngredientPricesTableData(')
          ..write('ingredientName: $ingredientName, ')
          ..write('pricePerUnit: $pricePerUnit, ')
          ..write('unit: $unit, ')
          ..write('unitSize: $unitSize, ')
          ..write('isUserDefined: $isUserDefined, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    ingredientName,
    pricePerUnit,
    unit,
    unitSize,
    isUserDefined,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IngredientPricesTableData &&
          other.ingredientName == this.ingredientName &&
          other.pricePerUnit == this.pricePerUnit &&
          other.unit == this.unit &&
          other.unitSize == this.unitSize &&
          other.isUserDefined == this.isUserDefined &&
          other.updatedAt == this.updatedAt);
}

class IngredientPricesTableCompanion
    extends UpdateCompanion<IngredientPricesTableData> {
  final Value<String> ingredientName;
  final Value<double> pricePerUnit;
  final Value<String> unit;
  final Value<double> unitSize;
  final Value<bool> isUserDefined;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const IngredientPricesTableCompanion({
    this.ingredientName = const Value.absent(),
    this.pricePerUnit = const Value.absent(),
    this.unit = const Value.absent(),
    this.unitSize = const Value.absent(),
    this.isUserDefined = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IngredientPricesTableCompanion.insert({
    required String ingredientName,
    required double pricePerUnit,
    required String unit,
    required double unitSize,
    this.isUserDefined = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : ingredientName = Value(ingredientName),
       pricePerUnit = Value(pricePerUnit),
       unit = Value(unit),
       unitSize = Value(unitSize),
       updatedAt = Value(updatedAt);
  static Insertable<IngredientPricesTableData> custom({
    Expression<String>? ingredientName,
    Expression<double>? pricePerUnit,
    Expression<String>? unit,
    Expression<double>? unitSize,
    Expression<bool>? isUserDefined,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (ingredientName != null) 'ingredient_name': ingredientName,
      if (pricePerUnit != null) 'price_per_unit': pricePerUnit,
      if (unit != null) 'unit': unit,
      if (unitSize != null) 'unit_size': unitSize,
      if (isUserDefined != null) 'is_user_defined': isUserDefined,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IngredientPricesTableCompanion copyWith({
    Value<String>? ingredientName,
    Value<double>? pricePerUnit,
    Value<String>? unit,
    Value<double>? unitSize,
    Value<bool>? isUserDefined,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return IngredientPricesTableCompanion(
      ingredientName: ingredientName ?? this.ingredientName,
      pricePerUnit: pricePerUnit ?? this.pricePerUnit,
      unit: unit ?? this.unit,
      unitSize: unitSize ?? this.unitSize,
      isUserDefined: isUserDefined ?? this.isUserDefined,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ingredientName.present) {
      map['ingredient_name'] = Variable<String>(ingredientName.value);
    }
    if (pricePerUnit.present) {
      map['price_per_unit'] = Variable<double>(pricePerUnit.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (unitSize.present) {
      map['unit_size'] = Variable<double>(unitSize.value);
    }
    if (isUserDefined.present) {
      map['is_user_defined'] = Variable<bool>(isUserDefined.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IngredientPricesTableCompanion(')
          ..write('ingredientName: $ingredientName, ')
          ..write('pricePerUnit: $pricePerUnit, ')
          ..write('unit: $unit, ')
          ..write('unitSize: $unitSize, ')
          ..write('isUserDefined: $isUserDefined, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConsumptionLogsTableTable extends ConsumptionLogsTable
    with TableInfo<$ConsumptionLogsTableTable, ConsumptionLogsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConsumptionLogsTableTable(this.attachedDatabase, [this._alias]);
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
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
  );
  static const VerificationMeta _recipeNameMeta = const VerificationMeta(
    'recipeName',
  );
  @override
  late final GeneratedColumn<String> recipeName = GeneratedColumn<String>(
    'recipe_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _servingsMeta = const VerificationMeta(
    'servings',
  );
  @override
  late final GeneratedColumn<double> servings = GeneratedColumn<double>(
    'servings',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _mealPlanEntryIdMeta = const VerificationMeta(
    'mealPlanEntryId',
  );
  @override
  late final GeneratedColumn<String> mealPlanEntryId = GeneratedColumn<String>(
    'meal_plan_entry_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caloriesMeta = const VerificationMeta(
    'calories',
  );
  @override
  late final GeneratedColumn<double> calories = GeneratedColumn<double>(
    'calories',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _carbohydratesMeta = const VerificationMeta(
    'carbohydrates',
  );
  @override
  late final GeneratedColumn<double> carbohydrates = GeneratedColumn<double>(
    'carbohydrates',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _proteinMeta = const VerificationMeta(
    'protein',
  );
  @override
  late final GeneratedColumn<double> protein = GeneratedColumn<double>(
    'protein',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _fatMeta = const VerificationMeta('fat');
  @override
  late final GeneratedColumn<double> fat = GeneratedColumn<double>(
    'fat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _fiberMeta = const VerificationMeta('fiber');
  @override
  late final GeneratedColumn<double> fiber = GeneratedColumn<double>(
    'fiber',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _sugarMeta = const VerificationMeta('sugar');
  @override
  late final GeneratedColumn<double> sugar = GeneratedColumn<double>(
    'sugar',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _saturatedFatMeta = const VerificationMeta(
    'saturatedFat',
  );
  @override
  late final GeneratedColumn<double> saturatedFat = GeneratedColumn<double>(
    'saturated_fat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _sodiumMeta = const VerificationMeta('sodium');
  @override
  late final GeneratedColumn<double> sodium = GeneratedColumn<double>(
    'sodium',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _potassiumMeta = const VerificationMeta(
    'potassium',
  );
  @override
  late final GeneratedColumn<double> potassium = GeneratedColumn<double>(
    'potassium',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _calciumMeta = const VerificationMeta(
    'calcium',
  );
  @override
  late final GeneratedColumn<double> calcium = GeneratedColumn<double>(
    'calcium',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _ironMeta = const VerificationMeta('iron');
  @override
  late final GeneratedColumn<double> iron = GeneratedColumn<double>(
    'iron',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _vitaminCMeta = const VerificationMeta(
    'vitaminC',
  );
  @override
  late final GeneratedColumn<double> vitaminC = GeneratedColumn<double>(
    'vitamin_c',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _cholesterolMeta = const VerificationMeta(
    'cholesterol',
  );
  @override
  late final GeneratedColumn<double> cholesterol = GeneratedColumn<double>(
    'cholesterol',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _transFatMeta = const VerificationMeta(
    'transFat',
  );
  @override
  late final GeneratedColumn<double> transFat = GeneratedColumn<double>(
    'trans_fat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _zincMeta = const VerificationMeta('zinc');
  @override
  late final GeneratedColumn<double> zinc = GeneratedColumn<double>(
    'zinc',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _phosphorusMeta = const VerificationMeta(
    'phosphorus',
  );
  @override
  late final GeneratedColumn<double> phosphorus = GeneratedColumn<double>(
    'phosphorus',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _vitaminAMeta = const VerificationMeta(
    'vitaminA',
  );
  @override
  late final GeneratedColumn<double> vitaminA = GeneratedColumn<double>(
    'vitamin_a',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _vitaminDMeta = const VerificationMeta(
    'vitaminD',
  );
  @override
  late final GeneratedColumn<double> vitaminD = GeneratedColumn<double>(
    'vitamin_d',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _folateMeta = const VerificationMeta('folate');
  @override
  late final GeneratedColumn<double> folate = GeneratedColumn<double>(
    'folate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _vitaminB12Meta = const VerificationMeta(
    'vitaminB12',
  );
  @override
  late final GeneratedColumn<double> vitaminB12 = GeneratedColumn<double>(
    'vitamin_b12',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    mealType,
    recipeId,
    recipeName,
    servings,
    mealPlanEntryId,
    calories,
    carbohydrates,
    protein,
    fat,
    fiber,
    sugar,
    saturatedFat,
    sodium,
    potassium,
    calcium,
    iron,
    vitaminC,
    cholesterol,
    transFat,
    zinc,
    phosphorus,
    vitaminA,
    vitaminD,
    folate,
    vitaminB12,
    loggedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'consumption_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConsumptionLogsTableData> instance, {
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
    if (data.containsKey('meal_type')) {
      context.handle(
        _mealTypeMeta,
        mealType.isAcceptableOrUnknown(data['meal_type']!, _mealTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mealTypeMeta);
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    }
    if (data.containsKey('recipe_name')) {
      context.handle(
        _recipeNameMeta,
        recipeName.isAcceptableOrUnknown(data['recipe_name']!, _recipeNameMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeNameMeta);
    }
    if (data.containsKey('servings')) {
      context.handle(
        _servingsMeta,
        servings.isAcceptableOrUnknown(data['servings']!, _servingsMeta),
      );
    }
    if (data.containsKey('meal_plan_entry_id')) {
      context.handle(
        _mealPlanEntryIdMeta,
        mealPlanEntryId.isAcceptableOrUnknown(
          data['meal_plan_entry_id']!,
          _mealPlanEntryIdMeta,
        ),
      );
    }
    if (data.containsKey('calories')) {
      context.handle(
        _caloriesMeta,
        calories.isAcceptableOrUnknown(data['calories']!, _caloriesMeta),
      );
    }
    if (data.containsKey('carbohydrates')) {
      context.handle(
        _carbohydratesMeta,
        carbohydrates.isAcceptableOrUnknown(
          data['carbohydrates']!,
          _carbohydratesMeta,
        ),
      );
    }
    if (data.containsKey('protein')) {
      context.handle(
        _proteinMeta,
        protein.isAcceptableOrUnknown(data['protein']!, _proteinMeta),
      );
    }
    if (data.containsKey('fat')) {
      context.handle(
        _fatMeta,
        fat.isAcceptableOrUnknown(data['fat']!, _fatMeta),
      );
    }
    if (data.containsKey('fiber')) {
      context.handle(
        _fiberMeta,
        fiber.isAcceptableOrUnknown(data['fiber']!, _fiberMeta),
      );
    }
    if (data.containsKey('sugar')) {
      context.handle(
        _sugarMeta,
        sugar.isAcceptableOrUnknown(data['sugar']!, _sugarMeta),
      );
    }
    if (data.containsKey('saturated_fat')) {
      context.handle(
        _saturatedFatMeta,
        saturatedFat.isAcceptableOrUnknown(
          data['saturated_fat']!,
          _saturatedFatMeta,
        ),
      );
    }
    if (data.containsKey('sodium')) {
      context.handle(
        _sodiumMeta,
        sodium.isAcceptableOrUnknown(data['sodium']!, _sodiumMeta),
      );
    }
    if (data.containsKey('potassium')) {
      context.handle(
        _potassiumMeta,
        potassium.isAcceptableOrUnknown(data['potassium']!, _potassiumMeta),
      );
    }
    if (data.containsKey('calcium')) {
      context.handle(
        _calciumMeta,
        calcium.isAcceptableOrUnknown(data['calcium']!, _calciumMeta),
      );
    }
    if (data.containsKey('iron')) {
      context.handle(
        _ironMeta,
        iron.isAcceptableOrUnknown(data['iron']!, _ironMeta),
      );
    }
    if (data.containsKey('vitamin_c')) {
      context.handle(
        _vitaminCMeta,
        vitaminC.isAcceptableOrUnknown(data['vitamin_c']!, _vitaminCMeta),
      );
    }
    if (data.containsKey('cholesterol')) {
      context.handle(
        _cholesterolMeta,
        cholesterol.isAcceptableOrUnknown(
          data['cholesterol']!,
          _cholesterolMeta,
        ),
      );
    }
    if (data.containsKey('trans_fat')) {
      context.handle(
        _transFatMeta,
        transFat.isAcceptableOrUnknown(data['trans_fat']!, _transFatMeta),
      );
    }
    if (data.containsKey('zinc')) {
      context.handle(
        _zincMeta,
        zinc.isAcceptableOrUnknown(data['zinc']!, _zincMeta),
      );
    }
    if (data.containsKey('phosphorus')) {
      context.handle(
        _phosphorusMeta,
        phosphorus.isAcceptableOrUnknown(data['phosphorus']!, _phosphorusMeta),
      );
    }
    if (data.containsKey('vitamin_a')) {
      context.handle(
        _vitaminAMeta,
        vitaminA.isAcceptableOrUnknown(data['vitamin_a']!, _vitaminAMeta),
      );
    }
    if (data.containsKey('vitamin_d')) {
      context.handle(
        _vitaminDMeta,
        vitaminD.isAcceptableOrUnknown(data['vitamin_d']!, _vitaminDMeta),
      );
    }
    if (data.containsKey('folate')) {
      context.handle(
        _folateMeta,
        folate.isAcceptableOrUnknown(data['folate']!, _folateMeta),
      );
    }
    if (data.containsKey('vitamin_b12')) {
      context.handle(
        _vitaminB12Meta,
        vitaminB12.isAcceptableOrUnknown(data['vitamin_b12']!, _vitaminB12Meta),
      );
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConsumptionLogsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConsumptionLogsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      mealType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_type'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      ),
      recipeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_name'],
      )!,
      servings: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}servings'],
      )!,
      mealPlanEntryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_plan_entry_id'],
      ),
      calories: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calories'],
      )!,
      carbohydrates: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbohydrates'],
      )!,
      protein: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein'],
      )!,
      fat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat'],
      )!,
      fiber: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fiber'],
      )!,
      sugar: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sugar'],
      )!,
      saturatedFat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saturated_fat'],
      )!,
      sodium: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sodium'],
      )!,
      potassium: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}potassium'],
      )!,
      calcium: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calcium'],
      )!,
      iron: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}iron'],
      )!,
      vitaminC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vitamin_c'],
      )!,
      cholesterol: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cholesterol'],
      )!,
      transFat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}trans_fat'],
      )!,
      zinc: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}zinc'],
      )!,
      phosphorus: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}phosphorus'],
      )!,
      vitaminA: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vitamin_a'],
      )!,
      vitaminD: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vitamin_d'],
      )!,
      folate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}folate'],
      )!,
      vitaminB12: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vitamin_b12'],
      )!,
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}logged_at'],
      )!,
    );
  }

  @override
  $ConsumptionLogsTableTable createAlias(String alias) {
    return $ConsumptionLogsTableTable(attachedDatabase, alias);
  }
}

class ConsumptionLogsTableData extends DataClass
    implements Insertable<ConsumptionLogsTableData> {
  /// UUID primary key.
  final String id;

  /// The date of consumption (stored as midnight DateTime for the day).
  final DateTime date;

  /// Meal type: breakfast / lunch / dinner / snack.
  final String mealType;

  /// Optional reference to the source recipe. Null when manually entered without recipe.
  final String? recipeId;

  /// Display name of the food (snapshot — not a live FK to recipe).
  final String recipeName;

  /// Number of servings consumed.
  final double servings;

  /// Optional reference to the meal plan entry that triggered this log.
  final String? mealPlanEntryId;
  final double calories;
  final double carbohydrates;
  final double protein;
  final double fat;
  final double fiber;
  final double sugar;
  final double saturatedFat;
  final double sodium;
  final double potassium;
  final double calcium;
  final double iron;
  final double vitaminC;
  final double cholesterol;
  final double transFat;
  final double zinc;
  final double phosphorus;
  final double vitaminA;
  final double vitaminD;
  final double folate;
  final double vitaminB12;

  /// Wall-clock time when this log was created.
  final DateTime loggedAt;
  const ConsumptionLogsTableData({
    required this.id,
    required this.date,
    required this.mealType,
    this.recipeId,
    required this.recipeName,
    required this.servings,
    this.mealPlanEntryId,
    required this.calories,
    required this.carbohydrates,
    required this.protein,
    required this.fat,
    required this.fiber,
    required this.sugar,
    required this.saturatedFat,
    required this.sodium,
    required this.potassium,
    required this.calcium,
    required this.iron,
    required this.vitaminC,
    required this.cholesterol,
    required this.transFat,
    required this.zinc,
    required this.phosphorus,
    required this.vitaminA,
    required this.vitaminD,
    required this.folate,
    required this.vitaminB12,
    required this.loggedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date'] = Variable<DateTime>(date);
    map['meal_type'] = Variable<String>(mealType);
    if (!nullToAbsent || recipeId != null) {
      map['recipe_id'] = Variable<String>(recipeId);
    }
    map['recipe_name'] = Variable<String>(recipeName);
    map['servings'] = Variable<double>(servings);
    if (!nullToAbsent || mealPlanEntryId != null) {
      map['meal_plan_entry_id'] = Variable<String>(mealPlanEntryId);
    }
    map['calories'] = Variable<double>(calories);
    map['carbohydrates'] = Variable<double>(carbohydrates);
    map['protein'] = Variable<double>(protein);
    map['fat'] = Variable<double>(fat);
    map['fiber'] = Variable<double>(fiber);
    map['sugar'] = Variable<double>(sugar);
    map['saturated_fat'] = Variable<double>(saturatedFat);
    map['sodium'] = Variable<double>(sodium);
    map['potassium'] = Variable<double>(potassium);
    map['calcium'] = Variable<double>(calcium);
    map['iron'] = Variable<double>(iron);
    map['vitamin_c'] = Variable<double>(vitaminC);
    map['cholesterol'] = Variable<double>(cholesterol);
    map['trans_fat'] = Variable<double>(transFat);
    map['zinc'] = Variable<double>(zinc);
    map['phosphorus'] = Variable<double>(phosphorus);
    map['vitamin_a'] = Variable<double>(vitaminA);
    map['vitamin_d'] = Variable<double>(vitaminD);
    map['folate'] = Variable<double>(folate);
    map['vitamin_b12'] = Variable<double>(vitaminB12);
    map['logged_at'] = Variable<DateTime>(loggedAt);
    return map;
  }

  ConsumptionLogsTableCompanion toCompanion(bool nullToAbsent) {
    return ConsumptionLogsTableCompanion(
      id: Value(id),
      date: Value(date),
      mealType: Value(mealType),
      recipeId: recipeId == null && nullToAbsent
          ? const Value.absent()
          : Value(recipeId),
      recipeName: Value(recipeName),
      servings: Value(servings),
      mealPlanEntryId: mealPlanEntryId == null && nullToAbsent
          ? const Value.absent()
          : Value(mealPlanEntryId),
      calories: Value(calories),
      carbohydrates: Value(carbohydrates),
      protein: Value(protein),
      fat: Value(fat),
      fiber: Value(fiber),
      sugar: Value(sugar),
      saturatedFat: Value(saturatedFat),
      sodium: Value(sodium),
      potassium: Value(potassium),
      calcium: Value(calcium),
      iron: Value(iron),
      vitaminC: Value(vitaminC),
      cholesterol: Value(cholesterol),
      transFat: Value(transFat),
      zinc: Value(zinc),
      phosphorus: Value(phosphorus),
      vitaminA: Value(vitaminA),
      vitaminD: Value(vitaminD),
      folate: Value(folate),
      vitaminB12: Value(vitaminB12),
      loggedAt: Value(loggedAt),
    );
  }

  factory ConsumptionLogsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConsumptionLogsTableData(
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      mealType: serializer.fromJson<String>(json['mealType']),
      recipeId: serializer.fromJson<String?>(json['recipeId']),
      recipeName: serializer.fromJson<String>(json['recipeName']),
      servings: serializer.fromJson<double>(json['servings']),
      mealPlanEntryId: serializer.fromJson<String?>(json['mealPlanEntryId']),
      calories: serializer.fromJson<double>(json['calories']),
      carbohydrates: serializer.fromJson<double>(json['carbohydrates']),
      protein: serializer.fromJson<double>(json['protein']),
      fat: serializer.fromJson<double>(json['fat']),
      fiber: serializer.fromJson<double>(json['fiber']),
      sugar: serializer.fromJson<double>(json['sugar']),
      saturatedFat: serializer.fromJson<double>(json['saturatedFat']),
      sodium: serializer.fromJson<double>(json['sodium']),
      potassium: serializer.fromJson<double>(json['potassium']),
      calcium: serializer.fromJson<double>(json['calcium']),
      iron: serializer.fromJson<double>(json['iron']),
      vitaminC: serializer.fromJson<double>(json['vitaminC']),
      cholesterol: serializer.fromJson<double>(json['cholesterol']),
      transFat: serializer.fromJson<double>(json['transFat']),
      zinc: serializer.fromJson<double>(json['zinc']),
      phosphorus: serializer.fromJson<double>(json['phosphorus']),
      vitaminA: serializer.fromJson<double>(json['vitaminA']),
      vitaminD: serializer.fromJson<double>(json['vitaminD']),
      folate: serializer.fromJson<double>(json['folate']),
      vitaminB12: serializer.fromJson<double>(json['vitaminB12']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<DateTime>(date),
      'mealType': serializer.toJson<String>(mealType),
      'recipeId': serializer.toJson<String?>(recipeId),
      'recipeName': serializer.toJson<String>(recipeName),
      'servings': serializer.toJson<double>(servings),
      'mealPlanEntryId': serializer.toJson<String?>(mealPlanEntryId),
      'calories': serializer.toJson<double>(calories),
      'carbohydrates': serializer.toJson<double>(carbohydrates),
      'protein': serializer.toJson<double>(protein),
      'fat': serializer.toJson<double>(fat),
      'fiber': serializer.toJson<double>(fiber),
      'sugar': serializer.toJson<double>(sugar),
      'saturatedFat': serializer.toJson<double>(saturatedFat),
      'sodium': serializer.toJson<double>(sodium),
      'potassium': serializer.toJson<double>(potassium),
      'calcium': serializer.toJson<double>(calcium),
      'iron': serializer.toJson<double>(iron),
      'vitaminC': serializer.toJson<double>(vitaminC),
      'cholesterol': serializer.toJson<double>(cholesterol),
      'transFat': serializer.toJson<double>(transFat),
      'zinc': serializer.toJson<double>(zinc),
      'phosphorus': serializer.toJson<double>(phosphorus),
      'vitaminA': serializer.toJson<double>(vitaminA),
      'vitaminD': serializer.toJson<double>(vitaminD),
      'folate': serializer.toJson<double>(folate),
      'vitaminB12': serializer.toJson<double>(vitaminB12),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
    };
  }

  ConsumptionLogsTableData copyWith({
    String? id,
    DateTime? date,
    String? mealType,
    Value<String?> recipeId = const Value.absent(),
    String? recipeName,
    double? servings,
    Value<String?> mealPlanEntryId = const Value.absent(),
    double? calories,
    double? carbohydrates,
    double? protein,
    double? fat,
    double? fiber,
    double? sugar,
    double? saturatedFat,
    double? sodium,
    double? potassium,
    double? calcium,
    double? iron,
    double? vitaminC,
    double? cholesterol,
    double? transFat,
    double? zinc,
    double? phosphorus,
    double? vitaminA,
    double? vitaminD,
    double? folate,
    double? vitaminB12,
    DateTime? loggedAt,
  }) => ConsumptionLogsTableData(
    id: id ?? this.id,
    date: date ?? this.date,
    mealType: mealType ?? this.mealType,
    recipeId: recipeId.present ? recipeId.value : this.recipeId,
    recipeName: recipeName ?? this.recipeName,
    servings: servings ?? this.servings,
    mealPlanEntryId: mealPlanEntryId.present
        ? mealPlanEntryId.value
        : this.mealPlanEntryId,
    calories: calories ?? this.calories,
    carbohydrates: carbohydrates ?? this.carbohydrates,
    protein: protein ?? this.protein,
    fat: fat ?? this.fat,
    fiber: fiber ?? this.fiber,
    sugar: sugar ?? this.sugar,
    saturatedFat: saturatedFat ?? this.saturatedFat,
    sodium: sodium ?? this.sodium,
    potassium: potassium ?? this.potassium,
    calcium: calcium ?? this.calcium,
    iron: iron ?? this.iron,
    vitaminC: vitaminC ?? this.vitaminC,
    cholesterol: cholesterol ?? this.cholesterol,
    transFat: transFat ?? this.transFat,
    zinc: zinc ?? this.zinc,
    phosphorus: phosphorus ?? this.phosphorus,
    vitaminA: vitaminA ?? this.vitaminA,
    vitaminD: vitaminD ?? this.vitaminD,
    folate: folate ?? this.folate,
    vitaminB12: vitaminB12 ?? this.vitaminB12,
    loggedAt: loggedAt ?? this.loggedAt,
  );
  ConsumptionLogsTableData copyWithCompanion(
    ConsumptionLogsTableCompanion data,
  ) {
    return ConsumptionLogsTableData(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      mealType: data.mealType.present ? data.mealType.value : this.mealType,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      recipeName: data.recipeName.present
          ? data.recipeName.value
          : this.recipeName,
      servings: data.servings.present ? data.servings.value : this.servings,
      mealPlanEntryId: data.mealPlanEntryId.present
          ? data.mealPlanEntryId.value
          : this.mealPlanEntryId,
      calories: data.calories.present ? data.calories.value : this.calories,
      carbohydrates: data.carbohydrates.present
          ? data.carbohydrates.value
          : this.carbohydrates,
      protein: data.protein.present ? data.protein.value : this.protein,
      fat: data.fat.present ? data.fat.value : this.fat,
      fiber: data.fiber.present ? data.fiber.value : this.fiber,
      sugar: data.sugar.present ? data.sugar.value : this.sugar,
      saturatedFat: data.saturatedFat.present
          ? data.saturatedFat.value
          : this.saturatedFat,
      sodium: data.sodium.present ? data.sodium.value : this.sodium,
      potassium: data.potassium.present ? data.potassium.value : this.potassium,
      calcium: data.calcium.present ? data.calcium.value : this.calcium,
      iron: data.iron.present ? data.iron.value : this.iron,
      vitaminC: data.vitaminC.present ? data.vitaminC.value : this.vitaminC,
      cholesterol: data.cholesterol.present
          ? data.cholesterol.value
          : this.cholesterol,
      transFat: data.transFat.present ? data.transFat.value : this.transFat,
      zinc: data.zinc.present ? data.zinc.value : this.zinc,
      phosphorus: data.phosphorus.present
          ? data.phosphorus.value
          : this.phosphorus,
      vitaminA: data.vitaminA.present ? data.vitaminA.value : this.vitaminA,
      vitaminD: data.vitaminD.present ? data.vitaminD.value : this.vitaminD,
      folate: data.folate.present ? data.folate.value : this.folate,
      vitaminB12: data.vitaminB12.present
          ? data.vitaminB12.value
          : this.vitaminB12,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConsumptionLogsTableData(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('mealType: $mealType, ')
          ..write('recipeId: $recipeId, ')
          ..write('recipeName: $recipeName, ')
          ..write('servings: $servings, ')
          ..write('mealPlanEntryId: $mealPlanEntryId, ')
          ..write('calories: $calories, ')
          ..write('carbohydrates: $carbohydrates, ')
          ..write('protein: $protein, ')
          ..write('fat: $fat, ')
          ..write('fiber: $fiber, ')
          ..write('sugar: $sugar, ')
          ..write('saturatedFat: $saturatedFat, ')
          ..write('sodium: $sodium, ')
          ..write('potassium: $potassium, ')
          ..write('calcium: $calcium, ')
          ..write('iron: $iron, ')
          ..write('vitaminC: $vitaminC, ')
          ..write('cholesterol: $cholesterol, ')
          ..write('transFat: $transFat, ')
          ..write('zinc: $zinc, ')
          ..write('phosphorus: $phosphorus, ')
          ..write('vitaminA: $vitaminA, ')
          ..write('vitaminD: $vitaminD, ')
          ..write('folate: $folate, ')
          ..write('vitaminB12: $vitaminB12, ')
          ..write('loggedAt: $loggedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    date,
    mealType,
    recipeId,
    recipeName,
    servings,
    mealPlanEntryId,
    calories,
    carbohydrates,
    protein,
    fat,
    fiber,
    sugar,
    saturatedFat,
    sodium,
    potassium,
    calcium,
    iron,
    vitaminC,
    cholesterol,
    transFat,
    zinc,
    phosphorus,
    vitaminA,
    vitaminD,
    folate,
    vitaminB12,
    loggedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConsumptionLogsTableData &&
          other.id == this.id &&
          other.date == this.date &&
          other.mealType == this.mealType &&
          other.recipeId == this.recipeId &&
          other.recipeName == this.recipeName &&
          other.servings == this.servings &&
          other.mealPlanEntryId == this.mealPlanEntryId &&
          other.calories == this.calories &&
          other.carbohydrates == this.carbohydrates &&
          other.protein == this.protein &&
          other.fat == this.fat &&
          other.fiber == this.fiber &&
          other.sugar == this.sugar &&
          other.saturatedFat == this.saturatedFat &&
          other.sodium == this.sodium &&
          other.potassium == this.potassium &&
          other.calcium == this.calcium &&
          other.iron == this.iron &&
          other.vitaminC == this.vitaminC &&
          other.cholesterol == this.cholesterol &&
          other.transFat == this.transFat &&
          other.zinc == this.zinc &&
          other.phosphorus == this.phosphorus &&
          other.vitaminA == this.vitaminA &&
          other.vitaminD == this.vitaminD &&
          other.folate == this.folate &&
          other.vitaminB12 == this.vitaminB12 &&
          other.loggedAt == this.loggedAt);
}

class ConsumptionLogsTableCompanion
    extends UpdateCompanion<ConsumptionLogsTableData> {
  final Value<String> id;
  final Value<DateTime> date;
  final Value<String> mealType;
  final Value<String?> recipeId;
  final Value<String> recipeName;
  final Value<double> servings;
  final Value<String?> mealPlanEntryId;
  final Value<double> calories;
  final Value<double> carbohydrates;
  final Value<double> protein;
  final Value<double> fat;
  final Value<double> fiber;
  final Value<double> sugar;
  final Value<double> saturatedFat;
  final Value<double> sodium;
  final Value<double> potassium;
  final Value<double> calcium;
  final Value<double> iron;
  final Value<double> vitaminC;
  final Value<double> cholesterol;
  final Value<double> transFat;
  final Value<double> zinc;
  final Value<double> phosphorus;
  final Value<double> vitaminA;
  final Value<double> vitaminD;
  final Value<double> folate;
  final Value<double> vitaminB12;
  final Value<DateTime> loggedAt;
  final Value<int> rowid;
  const ConsumptionLogsTableCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.mealType = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.recipeName = const Value.absent(),
    this.servings = const Value.absent(),
    this.mealPlanEntryId = const Value.absent(),
    this.calories = const Value.absent(),
    this.carbohydrates = const Value.absent(),
    this.protein = const Value.absent(),
    this.fat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.sugar = const Value.absent(),
    this.saturatedFat = const Value.absent(),
    this.sodium = const Value.absent(),
    this.potassium = const Value.absent(),
    this.calcium = const Value.absent(),
    this.iron = const Value.absent(),
    this.vitaminC = const Value.absent(),
    this.cholesterol = const Value.absent(),
    this.transFat = const Value.absent(),
    this.zinc = const Value.absent(),
    this.phosphorus = const Value.absent(),
    this.vitaminA = const Value.absent(),
    this.vitaminD = const Value.absent(),
    this.folate = const Value.absent(),
    this.vitaminB12 = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConsumptionLogsTableCompanion.insert({
    required String id,
    required DateTime date,
    required String mealType,
    this.recipeId = const Value.absent(),
    required String recipeName,
    this.servings = const Value.absent(),
    this.mealPlanEntryId = const Value.absent(),
    this.calories = const Value.absent(),
    this.carbohydrates = const Value.absent(),
    this.protein = const Value.absent(),
    this.fat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.sugar = const Value.absent(),
    this.saturatedFat = const Value.absent(),
    this.sodium = const Value.absent(),
    this.potassium = const Value.absent(),
    this.calcium = const Value.absent(),
    this.iron = const Value.absent(),
    this.vitaminC = const Value.absent(),
    this.cholesterol = const Value.absent(),
    this.transFat = const Value.absent(),
    this.zinc = const Value.absent(),
    this.phosphorus = const Value.absent(),
    this.vitaminA = const Value.absent(),
    this.vitaminD = const Value.absent(),
    this.folate = const Value.absent(),
    this.vitaminB12 = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       date = Value(date),
       mealType = Value(mealType),
       recipeName = Value(recipeName);
  static Insertable<ConsumptionLogsTableData> custom({
    Expression<String>? id,
    Expression<DateTime>? date,
    Expression<String>? mealType,
    Expression<String>? recipeId,
    Expression<String>? recipeName,
    Expression<double>? servings,
    Expression<String>? mealPlanEntryId,
    Expression<double>? calories,
    Expression<double>? carbohydrates,
    Expression<double>? protein,
    Expression<double>? fat,
    Expression<double>? fiber,
    Expression<double>? sugar,
    Expression<double>? saturatedFat,
    Expression<double>? sodium,
    Expression<double>? potassium,
    Expression<double>? calcium,
    Expression<double>? iron,
    Expression<double>? vitaminC,
    Expression<double>? cholesterol,
    Expression<double>? transFat,
    Expression<double>? zinc,
    Expression<double>? phosphorus,
    Expression<double>? vitaminA,
    Expression<double>? vitaminD,
    Expression<double>? folate,
    Expression<double>? vitaminB12,
    Expression<DateTime>? loggedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (mealType != null) 'meal_type': mealType,
      if (recipeId != null) 'recipe_id': recipeId,
      if (recipeName != null) 'recipe_name': recipeName,
      if (servings != null) 'servings': servings,
      if (mealPlanEntryId != null) 'meal_plan_entry_id': mealPlanEntryId,
      if (calories != null) 'calories': calories,
      if (carbohydrates != null) 'carbohydrates': carbohydrates,
      if (protein != null) 'protein': protein,
      if (fat != null) 'fat': fat,
      if (fiber != null) 'fiber': fiber,
      if (sugar != null) 'sugar': sugar,
      if (saturatedFat != null) 'saturated_fat': saturatedFat,
      if (sodium != null) 'sodium': sodium,
      if (potassium != null) 'potassium': potassium,
      if (calcium != null) 'calcium': calcium,
      if (iron != null) 'iron': iron,
      if (vitaminC != null) 'vitamin_c': vitaminC,
      if (cholesterol != null) 'cholesterol': cholesterol,
      if (transFat != null) 'trans_fat': transFat,
      if (zinc != null) 'zinc': zinc,
      if (phosphorus != null) 'phosphorus': phosphorus,
      if (vitaminA != null) 'vitamin_a': vitaminA,
      if (vitaminD != null) 'vitamin_d': vitaminD,
      if (folate != null) 'folate': folate,
      if (vitaminB12 != null) 'vitamin_b12': vitaminB12,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConsumptionLogsTableCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? date,
    Value<String>? mealType,
    Value<String?>? recipeId,
    Value<String>? recipeName,
    Value<double>? servings,
    Value<String?>? mealPlanEntryId,
    Value<double>? calories,
    Value<double>? carbohydrates,
    Value<double>? protein,
    Value<double>? fat,
    Value<double>? fiber,
    Value<double>? sugar,
    Value<double>? saturatedFat,
    Value<double>? sodium,
    Value<double>? potassium,
    Value<double>? calcium,
    Value<double>? iron,
    Value<double>? vitaminC,
    Value<double>? cholesterol,
    Value<double>? transFat,
    Value<double>? zinc,
    Value<double>? phosphorus,
    Value<double>? vitaminA,
    Value<double>? vitaminD,
    Value<double>? folate,
    Value<double>? vitaminB12,
    Value<DateTime>? loggedAt,
    Value<int>? rowid,
  }) {
    return ConsumptionLogsTableCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      mealType: mealType ?? this.mealType,
      recipeId: recipeId ?? this.recipeId,
      recipeName: recipeName ?? this.recipeName,
      servings: servings ?? this.servings,
      mealPlanEntryId: mealPlanEntryId ?? this.mealPlanEntryId,
      calories: calories ?? this.calories,
      carbohydrates: carbohydrates ?? this.carbohydrates,
      protein: protein ?? this.protein,
      fat: fat ?? this.fat,
      fiber: fiber ?? this.fiber,
      sugar: sugar ?? this.sugar,
      saturatedFat: saturatedFat ?? this.saturatedFat,
      sodium: sodium ?? this.sodium,
      potassium: potassium ?? this.potassium,
      calcium: calcium ?? this.calcium,
      iron: iron ?? this.iron,
      vitaminC: vitaminC ?? this.vitaminC,
      cholesterol: cholesterol ?? this.cholesterol,
      transFat: transFat ?? this.transFat,
      zinc: zinc ?? this.zinc,
      phosphorus: phosphorus ?? this.phosphorus,
      vitaminA: vitaminA ?? this.vitaminA,
      vitaminD: vitaminD ?? this.vitaminD,
      folate: folate ?? this.folate,
      vitaminB12: vitaminB12 ?? this.vitaminB12,
      loggedAt: loggedAt ?? this.loggedAt,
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
      map['date'] = Variable<DateTime>(date.value);
    }
    if (mealType.present) {
      map['meal_type'] = Variable<String>(mealType.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (recipeName.present) {
      map['recipe_name'] = Variable<String>(recipeName.value);
    }
    if (servings.present) {
      map['servings'] = Variable<double>(servings.value);
    }
    if (mealPlanEntryId.present) {
      map['meal_plan_entry_id'] = Variable<String>(mealPlanEntryId.value);
    }
    if (calories.present) {
      map['calories'] = Variable<double>(calories.value);
    }
    if (carbohydrates.present) {
      map['carbohydrates'] = Variable<double>(carbohydrates.value);
    }
    if (protein.present) {
      map['protein'] = Variable<double>(protein.value);
    }
    if (fat.present) {
      map['fat'] = Variable<double>(fat.value);
    }
    if (fiber.present) {
      map['fiber'] = Variable<double>(fiber.value);
    }
    if (sugar.present) {
      map['sugar'] = Variable<double>(sugar.value);
    }
    if (saturatedFat.present) {
      map['saturated_fat'] = Variable<double>(saturatedFat.value);
    }
    if (sodium.present) {
      map['sodium'] = Variable<double>(sodium.value);
    }
    if (potassium.present) {
      map['potassium'] = Variable<double>(potassium.value);
    }
    if (calcium.present) {
      map['calcium'] = Variable<double>(calcium.value);
    }
    if (iron.present) {
      map['iron'] = Variable<double>(iron.value);
    }
    if (vitaminC.present) {
      map['vitamin_c'] = Variable<double>(vitaminC.value);
    }
    if (cholesterol.present) {
      map['cholesterol'] = Variable<double>(cholesterol.value);
    }
    if (transFat.present) {
      map['trans_fat'] = Variable<double>(transFat.value);
    }
    if (zinc.present) {
      map['zinc'] = Variable<double>(zinc.value);
    }
    if (phosphorus.present) {
      map['phosphorus'] = Variable<double>(phosphorus.value);
    }
    if (vitaminA.present) {
      map['vitamin_a'] = Variable<double>(vitaminA.value);
    }
    if (vitaminD.present) {
      map['vitamin_d'] = Variable<double>(vitaminD.value);
    }
    if (folate.present) {
      map['folate'] = Variable<double>(folate.value);
    }
    if (vitaminB12.present) {
      map['vitamin_b12'] = Variable<double>(vitaminB12.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConsumptionLogsTableCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('mealType: $mealType, ')
          ..write('recipeId: $recipeId, ')
          ..write('recipeName: $recipeName, ')
          ..write('servings: $servings, ')
          ..write('mealPlanEntryId: $mealPlanEntryId, ')
          ..write('calories: $calories, ')
          ..write('carbohydrates: $carbohydrates, ')
          ..write('protein: $protein, ')
          ..write('fat: $fat, ')
          ..write('fiber: $fiber, ')
          ..write('sugar: $sugar, ')
          ..write('saturatedFat: $saturatedFat, ')
          ..write('sodium: $sodium, ')
          ..write('potassium: $potassium, ')
          ..write('calcium: $calcium, ')
          ..write('iron: $iron, ')
          ..write('vitaminC: $vitaminC, ')
          ..write('cholesterol: $cholesterol, ')
          ..write('transFat: $transFat, ')
          ..write('zinc: $zinc, ')
          ..write('phosphorus: $phosphorus, ')
          ..write('vitaminA: $vitaminA, ')
          ..write('vitaminD: $vitaminD, ')
          ..write('folate: $folate, ')
          ..write('vitaminB12: $vitaminB12, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DiseasesTableTable extends DiseasesTable
    with TableInfo<$DiseasesTableTable, DiseasesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiseasesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameKoMeta = const VerificationMeta('nameKo');
  @override
  late final GeneratedColumn<String> nameKo = GeneratedColumn<String>(
    'name_ko',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hasNutrientRestrictionsMeta =
      const VerificationMeta('hasNutrientRestrictions');
  @override
  late final GeneratedColumn<bool> hasNutrientRestrictions =
      GeneratedColumn<bool>(
        'has_nutrient_restrictions',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_nutrient_restrictions" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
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
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    key,
    nameKo,
    category,
    summary,
    hasNutrientRestrictions,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diseases_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiseasesTableData> instance, {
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
    if (data.containsKey('name_ko')) {
      context.handle(
        _nameKoMeta,
        nameKo.isAcceptableOrUnknown(data['name_ko']!, _nameKoMeta),
      );
    } else if (isInserting) {
      context.missing(_nameKoMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    }
    if (data.containsKey('has_nutrient_restrictions')) {
      context.handle(
        _hasNutrientRestrictionsMeta,
        hasNutrientRestrictions.isAcceptableOrUnknown(
          data['has_nutrient_restrictions']!,
          _hasNutrientRestrictionsMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  DiseasesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiseasesTableData(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      nameKo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ko'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      ),
      hasNutrientRestrictions: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_nutrient_restrictions'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $DiseasesTableTable createAlias(String alias) {
    return $DiseasesTableTable(attachedDatabase, alias);
  }
}

class DiseasesTableData extends DataClass
    implements Insertable<DiseasesTableData> {
  final String key;
  final String nameKo;
  final String category;
  final String? summary;
  final bool hasNutrientRestrictions;
  final int sortOrder;
  const DiseasesTableData({
    required this.key,
    required this.nameKo,
    required this.category,
    this.summary,
    required this.hasNutrientRestrictions,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['name_ko'] = Variable<String>(nameKo);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || summary != null) {
      map['summary'] = Variable<String>(summary);
    }
    map['has_nutrient_restrictions'] = Variable<bool>(hasNutrientRestrictions);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  DiseasesTableCompanion toCompanion(bool nullToAbsent) {
    return DiseasesTableCompanion(
      key: Value(key),
      nameKo: Value(nameKo),
      category: Value(category),
      summary: summary == null && nullToAbsent
          ? const Value.absent()
          : Value(summary),
      hasNutrientRestrictions: Value(hasNutrientRestrictions),
      sortOrder: Value(sortOrder),
    );
  }

  factory DiseasesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiseasesTableData(
      key: serializer.fromJson<String>(json['key']),
      nameKo: serializer.fromJson<String>(json['nameKo']),
      category: serializer.fromJson<String>(json['category']),
      summary: serializer.fromJson<String?>(json['summary']),
      hasNutrientRestrictions: serializer.fromJson<bool>(
        json['hasNutrientRestrictions'],
      ),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'nameKo': serializer.toJson<String>(nameKo),
      'category': serializer.toJson<String>(category),
      'summary': serializer.toJson<String?>(summary),
      'hasNutrientRestrictions': serializer.toJson<bool>(
        hasNutrientRestrictions,
      ),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  DiseasesTableData copyWith({
    String? key,
    String? nameKo,
    String? category,
    Value<String?> summary = const Value.absent(),
    bool? hasNutrientRestrictions,
    int? sortOrder,
  }) => DiseasesTableData(
    key: key ?? this.key,
    nameKo: nameKo ?? this.nameKo,
    category: category ?? this.category,
    summary: summary.present ? summary.value : this.summary,
    hasNutrientRestrictions:
        hasNutrientRestrictions ?? this.hasNutrientRestrictions,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  DiseasesTableData copyWithCompanion(DiseasesTableCompanion data) {
    return DiseasesTableData(
      key: data.key.present ? data.key.value : this.key,
      nameKo: data.nameKo.present ? data.nameKo.value : this.nameKo,
      category: data.category.present ? data.category.value : this.category,
      summary: data.summary.present ? data.summary.value : this.summary,
      hasNutrientRestrictions: data.hasNutrientRestrictions.present
          ? data.hasNutrientRestrictions.value
          : this.hasNutrientRestrictions,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiseasesTableData(')
          ..write('key: $key, ')
          ..write('nameKo: $nameKo, ')
          ..write('category: $category, ')
          ..write('summary: $summary, ')
          ..write('hasNutrientRestrictions: $hasNutrientRestrictions, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    key,
    nameKo,
    category,
    summary,
    hasNutrientRestrictions,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiseasesTableData &&
          other.key == this.key &&
          other.nameKo == this.nameKo &&
          other.category == this.category &&
          other.summary == this.summary &&
          other.hasNutrientRestrictions == this.hasNutrientRestrictions &&
          other.sortOrder == this.sortOrder);
}

class DiseasesTableCompanion extends UpdateCompanion<DiseasesTableData> {
  final Value<String> key;
  final Value<String> nameKo;
  final Value<String> category;
  final Value<String?> summary;
  final Value<bool> hasNutrientRestrictions;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const DiseasesTableCompanion({
    this.key = const Value.absent(),
    this.nameKo = const Value.absent(),
    this.category = const Value.absent(),
    this.summary = const Value.absent(),
    this.hasNutrientRestrictions = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiseasesTableCompanion.insert({
    required String key,
    required String nameKo,
    required String category,
    this.summary = const Value.absent(),
    this.hasNutrientRestrictions = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       nameKo = Value(nameKo),
       category = Value(category);
  static Insertable<DiseasesTableData> custom({
    Expression<String>? key,
    Expression<String>? nameKo,
    Expression<String>? category,
    Expression<String>? summary,
    Expression<bool>? hasNutrientRestrictions,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (nameKo != null) 'name_ko': nameKo,
      if (category != null) 'category': category,
      if (summary != null) 'summary': summary,
      if (hasNutrientRestrictions != null)
        'has_nutrient_restrictions': hasNutrientRestrictions,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiseasesTableCompanion copyWith({
    Value<String>? key,
    Value<String>? nameKo,
    Value<String>? category,
    Value<String?>? summary,
    Value<bool>? hasNutrientRestrictions,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return DiseasesTableCompanion(
      key: key ?? this.key,
      nameKo: nameKo ?? this.nameKo,
      category: category ?? this.category,
      summary: summary ?? this.summary,
      hasNutrientRestrictions:
          hasNutrientRestrictions ?? this.hasNutrientRestrictions,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (nameKo.present) {
      map['name_ko'] = Variable<String>(nameKo.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (hasNutrientRestrictions.present) {
      map['has_nutrient_restrictions'] = Variable<bool>(
        hasNutrientRestrictions.value,
      );
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiseasesTableCompanion(')
          ..write('key: $key, ')
          ..write('nameKo: $nameKo, ')
          ..write('category: $category, ')
          ..write('summary: $summary, ')
          ..write('hasNutrientRestrictions: $hasNutrientRestrictions, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AllergensTableTable extends AllergensTable
    with TableInfo<$AllergensTableTable, AllergensTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AllergensTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameKoMeta = const VerificationMeta('nameKo');
  @override
  late final GeneratedColumn<String> nameKo = GeneratedColumn<String>(
    'name_ko',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keywordsJsonMeta = const VerificationMeta(
    'keywordsJson',
  );
  @override
  late final GeneratedColumn<String> keywordsJson = GeneratedColumn<String>(
    'keywords_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [key, nameKo, keywordsJson, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'allergens_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AllergensTableData> instance, {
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
    if (data.containsKey('name_ko')) {
      context.handle(
        _nameKoMeta,
        nameKo.isAcceptableOrUnknown(data['name_ko']!, _nameKoMeta),
      );
    } else if (isInserting) {
      context.missing(_nameKoMeta);
    }
    if (data.containsKey('keywords_json')) {
      context.handle(
        _keywordsJsonMeta,
        keywordsJson.isAcceptableOrUnknown(
          data['keywords_json']!,
          _keywordsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_keywordsJsonMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AllergensTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AllergensTableData(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      nameKo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ko'],
      )!,
      keywordsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keywords_json'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $AllergensTableTable createAlias(String alias) {
    return $AllergensTableTable(attachedDatabase, alias);
  }
}

class AllergensTableData extends DataClass
    implements Insertable<AllergensTableData> {
  final String key;
  final String nameKo;
  final String keywordsJson;
  final int sortOrder;
  const AllergensTableData({
    required this.key,
    required this.nameKo,
    required this.keywordsJson,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['name_ko'] = Variable<String>(nameKo);
    map['keywords_json'] = Variable<String>(keywordsJson);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  AllergensTableCompanion toCompanion(bool nullToAbsent) {
    return AllergensTableCompanion(
      key: Value(key),
      nameKo: Value(nameKo),
      keywordsJson: Value(keywordsJson),
      sortOrder: Value(sortOrder),
    );
  }

  factory AllergensTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AllergensTableData(
      key: serializer.fromJson<String>(json['key']),
      nameKo: serializer.fromJson<String>(json['nameKo']),
      keywordsJson: serializer.fromJson<String>(json['keywordsJson']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'nameKo': serializer.toJson<String>(nameKo),
      'keywordsJson': serializer.toJson<String>(keywordsJson),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  AllergensTableData copyWith({
    String? key,
    String? nameKo,
    String? keywordsJson,
    int? sortOrder,
  }) => AllergensTableData(
    key: key ?? this.key,
    nameKo: nameKo ?? this.nameKo,
    keywordsJson: keywordsJson ?? this.keywordsJson,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  AllergensTableData copyWithCompanion(AllergensTableCompanion data) {
    return AllergensTableData(
      key: data.key.present ? data.key.value : this.key,
      nameKo: data.nameKo.present ? data.nameKo.value : this.nameKo,
      keywordsJson: data.keywordsJson.present
          ? data.keywordsJson.value
          : this.keywordsJson,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AllergensTableData(')
          ..write('key: $key, ')
          ..write('nameKo: $nameKo, ')
          ..write('keywordsJson: $keywordsJson, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, nameKo, keywordsJson, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AllergensTableData &&
          other.key == this.key &&
          other.nameKo == this.nameKo &&
          other.keywordsJson == this.keywordsJson &&
          other.sortOrder == this.sortOrder);
}

class AllergensTableCompanion extends UpdateCompanion<AllergensTableData> {
  final Value<String> key;
  final Value<String> nameKo;
  final Value<String> keywordsJson;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const AllergensTableCompanion({
    this.key = const Value.absent(),
    this.nameKo = const Value.absent(),
    this.keywordsJson = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AllergensTableCompanion.insert({
    required String key,
    required String nameKo,
    required String keywordsJson,
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       nameKo = Value(nameKo),
       keywordsJson = Value(keywordsJson);
  static Insertable<AllergensTableData> custom({
    Expression<String>? key,
    Expression<String>? nameKo,
    Expression<String>? keywordsJson,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (nameKo != null) 'name_ko': nameKo,
      if (keywordsJson != null) 'keywords_json': keywordsJson,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AllergensTableCompanion copyWith({
    Value<String>? key,
    Value<String>? nameKo,
    Value<String>? keywordsJson,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return AllergensTableCompanion(
      key: key ?? this.key,
      nameKo: nameKo ?? this.nameKo,
      keywordsJson: keywordsJson ?? this.keywordsJson,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (nameKo.present) {
      map['name_ko'] = Variable<String>(nameKo.value);
    }
    if (keywordsJson.present) {
      map['keywords_json'] = Variable<String>(keywordsJson.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AllergensTableCompanion(')
          ..write('key: $key, ')
          ..write('nameKo: $nameKo, ')
          ..write('keywordsJson: $keywordsJson, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DietaryPreferencesTableTable extends DietaryPreferencesTable
    with TableInfo<$DietaryPreferencesTableTable, DietaryPreferencesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DietaryPreferencesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameKoMeta = const VerificationMeta('nameKo');
  @override
  late final GeneratedColumn<String> nameKo = GeneratedColumn<String>(
    'name_ko',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [key, nameKo, description, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dietary_preferences_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<DietaryPreferencesTableData> instance, {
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
    if (data.containsKey('name_ko')) {
      context.handle(
        _nameKoMeta,
        nameKo.isAcceptableOrUnknown(data['name_ko']!, _nameKoMeta),
      );
    } else if (isInserting) {
      context.missing(_nameKoMeta);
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
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  DietaryPreferencesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DietaryPreferencesTableData(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      nameKo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ko'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $DietaryPreferencesTableTable createAlias(String alias) {
    return $DietaryPreferencesTableTable(attachedDatabase, alias);
  }
}

class DietaryPreferencesTableData extends DataClass
    implements Insertable<DietaryPreferencesTableData> {
  final String key;
  final String nameKo;
  final String? description;
  final int sortOrder;
  const DietaryPreferencesTableData({
    required this.key,
    required this.nameKo,
    this.description,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['name_ko'] = Variable<String>(nameKo);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  DietaryPreferencesTableCompanion toCompanion(bool nullToAbsent) {
    return DietaryPreferencesTableCompanion(
      key: Value(key),
      nameKo: Value(nameKo),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      sortOrder: Value(sortOrder),
    );
  }

  factory DietaryPreferencesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DietaryPreferencesTableData(
      key: serializer.fromJson<String>(json['key']),
      nameKo: serializer.fromJson<String>(json['nameKo']),
      description: serializer.fromJson<String?>(json['description']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'nameKo': serializer.toJson<String>(nameKo),
      'description': serializer.toJson<String?>(description),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  DietaryPreferencesTableData copyWith({
    String? key,
    String? nameKo,
    Value<String?> description = const Value.absent(),
    int? sortOrder,
  }) => DietaryPreferencesTableData(
    key: key ?? this.key,
    nameKo: nameKo ?? this.nameKo,
    description: description.present ? description.value : this.description,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  DietaryPreferencesTableData copyWithCompanion(
    DietaryPreferencesTableCompanion data,
  ) {
    return DietaryPreferencesTableData(
      key: data.key.present ? data.key.value : this.key,
      nameKo: data.nameKo.present ? data.nameKo.value : this.nameKo,
      description: data.description.present
          ? data.description.value
          : this.description,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DietaryPreferencesTableData(')
          ..write('key: $key, ')
          ..write('nameKo: $nameKo, ')
          ..write('description: $description, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, nameKo, description, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DietaryPreferencesTableData &&
          other.key == this.key &&
          other.nameKo == this.nameKo &&
          other.description == this.description &&
          other.sortOrder == this.sortOrder);
}

class DietaryPreferencesTableCompanion
    extends UpdateCompanion<DietaryPreferencesTableData> {
  final Value<String> key;
  final Value<String> nameKo;
  final Value<String?> description;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const DietaryPreferencesTableCompanion({
    this.key = const Value.absent(),
    this.nameKo = const Value.absent(),
    this.description = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DietaryPreferencesTableCompanion.insert({
    required String key,
    required String nameKo,
    this.description = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       nameKo = Value(nameKo);
  static Insertable<DietaryPreferencesTableData> custom({
    Expression<String>? key,
    Expression<String>? nameKo,
    Expression<String>? description,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (nameKo != null) 'name_ko': nameKo,
      if (description != null) 'description': description,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DietaryPreferencesTableCompanion copyWith({
    Value<String>? key,
    Value<String>? nameKo,
    Value<String?>? description,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return DietaryPreferencesTableCompanion(
      key: key ?? this.key,
      nameKo: nameKo ?? this.nameKo,
      description: description ?? this.description,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (nameKo.present) {
      map['name_ko'] = Variable<String>(nameKo.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DietaryPreferencesTableCompanion(')
          ..write('key: $key, ')
          ..write('nameKo: $nameKo, ')
          ..write('description: $description, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReferenceDataTableTable extends ReferenceDataTable
    with TableInfo<$ReferenceDataTableTable, ReferenceDataTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReferenceDataTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameKoMeta = const VerificationMeta('nameKo');
  @override
  late final GeneratedColumn<String> nameKo = GeneratedColumn<String>(
    'name_ko',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [type, key, nameKo, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reference_data_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReferenceDataTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('name_ko')) {
      context.handle(
        _nameKoMeta,
        nameKo.isAcceptableOrUnknown(data['name_ko']!, _nameKoMeta),
      );
    } else if (isInserting) {
      context.missing(_nameKoMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {type, key};
  @override
  ReferenceDataTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReferenceDataTableData(
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      nameKo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ko'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $ReferenceDataTableTable createAlias(String alias) {
    return $ReferenceDataTableTable(attachedDatabase, alias);
  }
}

class ReferenceDataTableData extends DataClass
    implements Insertable<ReferenceDataTableData> {
  final String type;
  final String key;
  final String nameKo;
  final int sortOrder;
  const ReferenceDataTableData({
    required this.type,
    required this.key,
    required this.nameKo,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['type'] = Variable<String>(type);
    map['key'] = Variable<String>(key);
    map['name_ko'] = Variable<String>(nameKo);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  ReferenceDataTableCompanion toCompanion(bool nullToAbsent) {
    return ReferenceDataTableCompanion(
      type: Value(type),
      key: Value(key),
      nameKo: Value(nameKo),
      sortOrder: Value(sortOrder),
    );
  }

  factory ReferenceDataTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReferenceDataTableData(
      type: serializer.fromJson<String>(json['type']),
      key: serializer.fromJson<String>(json['key']),
      nameKo: serializer.fromJson<String>(json['nameKo']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'type': serializer.toJson<String>(type),
      'key': serializer.toJson<String>(key),
      'nameKo': serializer.toJson<String>(nameKo),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  ReferenceDataTableData copyWith({
    String? type,
    String? key,
    String? nameKo,
    int? sortOrder,
  }) => ReferenceDataTableData(
    type: type ?? this.type,
    key: key ?? this.key,
    nameKo: nameKo ?? this.nameKo,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  ReferenceDataTableData copyWithCompanion(ReferenceDataTableCompanion data) {
    return ReferenceDataTableData(
      type: data.type.present ? data.type.value : this.type,
      key: data.key.present ? data.key.value : this.key,
      nameKo: data.nameKo.present ? data.nameKo.value : this.nameKo,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReferenceDataTableData(')
          ..write('type: $type, ')
          ..write('key: $key, ')
          ..write('nameKo: $nameKo, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(type, key, nameKo, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReferenceDataTableData &&
          other.type == this.type &&
          other.key == this.key &&
          other.nameKo == this.nameKo &&
          other.sortOrder == this.sortOrder);
}

class ReferenceDataTableCompanion
    extends UpdateCompanion<ReferenceDataTableData> {
  final Value<String> type;
  final Value<String> key;
  final Value<String> nameKo;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const ReferenceDataTableCompanion({
    this.type = const Value.absent(),
    this.key = const Value.absent(),
    this.nameKo = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReferenceDataTableCompanion.insert({
    required String type,
    required String key,
    required String nameKo,
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : type = Value(type),
       key = Value(key),
       nameKo = Value(nameKo);
  static Insertable<ReferenceDataTableData> custom({
    Expression<String>? type,
    Expression<String>? key,
    Expression<String>? nameKo,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (type != null) 'type': type,
      if (key != null) 'key': key,
      if (nameKo != null) 'name_ko': nameKo,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReferenceDataTableCompanion copyWith({
    Value<String>? type,
    Value<String>? key,
    Value<String>? nameKo,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return ReferenceDataTableCompanion(
      type: type ?? this.type,
      key: key ?? this.key,
      nameKo: nameKo ?? this.nameKo,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (nameKo.present) {
      map['name_ko'] = Variable<String>(nameKo.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReferenceDataTableCompanion(')
          ..write('type: $type, ')
          ..write('key: $key, ')
          ..write('nameKo: $nameKo, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DiseaseNutrientLimitsTableTable extends DiseaseNutrientLimitsTable
    with
        TableInfo<
          $DiseaseNutrientLimitsTableTable,
          DiseaseNutrientLimitsTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiseaseNutrientLimitsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _diseaseKeyMeta = const VerificationMeta(
    'diseaseKey',
  );
  @override
  late final GeneratedColumn<String> diseaseKey = GeneratedColumn<String>(
    'disease_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nutrientKeyMeta = const VerificationMeta(
    'nutrientKey',
  );
  @override
  late final GeneratedColumn<String> nutrientKey = GeneratedColumn<String>(
    'nutrient_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxValueMeta = const VerificationMeta(
    'maxValue',
  );
  @override
  late final GeneratedColumn<double> maxValue = GeneratedColumn<double>(
    'max_value',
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
  @override
  List<GeneratedColumn> get $columns => [
    diseaseKey,
    nutrientKey,
    maxValue,
    unit,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'disease_nutrient_limits';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiseaseNutrientLimitsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('disease_key')) {
      context.handle(
        _diseaseKeyMeta,
        diseaseKey.isAcceptableOrUnknown(data['disease_key']!, _diseaseKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_diseaseKeyMeta);
    }
    if (data.containsKey('nutrient_key')) {
      context.handle(
        _nutrientKeyMeta,
        nutrientKey.isAcceptableOrUnknown(
          data['nutrient_key']!,
          _nutrientKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nutrientKeyMeta);
    }
    if (data.containsKey('max_value')) {
      context.handle(
        _maxValueMeta,
        maxValue.isAcceptableOrUnknown(data['max_value']!, _maxValueMeta),
      );
    } else if (isInserting) {
      context.missing(_maxValueMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {diseaseKey, nutrientKey};
  @override
  DiseaseNutrientLimitsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiseaseNutrientLimitsTableData(
      diseaseKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}disease_key'],
      )!,
      nutrientKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nutrient_key'],
      )!,
      maxValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_value'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
    );
  }

  @override
  $DiseaseNutrientLimitsTableTable createAlias(String alias) {
    return $DiseaseNutrientLimitsTableTable(attachedDatabase, alias);
  }
}

class DiseaseNutrientLimitsTableData extends DataClass
    implements Insertable<DiseaseNutrientLimitsTableData> {
  /// 질병 키 (diseases.key 참조)
  final String diseaseKey;

  /// 영양소 키 (NutritionInfo 필드명과 일치)
  final String nutrientKey;

  /// 일일 상한값
  final double maxValue;

  /// 단위 ('mg', 'g' 등)
  final String unit;
  const DiseaseNutrientLimitsTableData({
    required this.diseaseKey,
    required this.nutrientKey,
    required this.maxValue,
    required this.unit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['disease_key'] = Variable<String>(diseaseKey);
    map['nutrient_key'] = Variable<String>(nutrientKey);
    map['max_value'] = Variable<double>(maxValue);
    map['unit'] = Variable<String>(unit);
    return map;
  }

  DiseaseNutrientLimitsTableCompanion toCompanion(bool nullToAbsent) {
    return DiseaseNutrientLimitsTableCompanion(
      diseaseKey: Value(diseaseKey),
      nutrientKey: Value(nutrientKey),
      maxValue: Value(maxValue),
      unit: Value(unit),
    );
  }

  factory DiseaseNutrientLimitsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiseaseNutrientLimitsTableData(
      diseaseKey: serializer.fromJson<String>(json['diseaseKey']),
      nutrientKey: serializer.fromJson<String>(json['nutrientKey']),
      maxValue: serializer.fromJson<double>(json['maxValue']),
      unit: serializer.fromJson<String>(json['unit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'diseaseKey': serializer.toJson<String>(diseaseKey),
      'nutrientKey': serializer.toJson<String>(nutrientKey),
      'maxValue': serializer.toJson<double>(maxValue),
      'unit': serializer.toJson<String>(unit),
    };
  }

  DiseaseNutrientLimitsTableData copyWith({
    String? diseaseKey,
    String? nutrientKey,
    double? maxValue,
    String? unit,
  }) => DiseaseNutrientLimitsTableData(
    diseaseKey: diseaseKey ?? this.diseaseKey,
    nutrientKey: nutrientKey ?? this.nutrientKey,
    maxValue: maxValue ?? this.maxValue,
    unit: unit ?? this.unit,
  );
  DiseaseNutrientLimitsTableData copyWithCompanion(
    DiseaseNutrientLimitsTableCompanion data,
  ) {
    return DiseaseNutrientLimitsTableData(
      diseaseKey: data.diseaseKey.present
          ? data.diseaseKey.value
          : this.diseaseKey,
      nutrientKey: data.nutrientKey.present
          ? data.nutrientKey.value
          : this.nutrientKey,
      maxValue: data.maxValue.present ? data.maxValue.value : this.maxValue,
      unit: data.unit.present ? data.unit.value : this.unit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiseaseNutrientLimitsTableData(')
          ..write('diseaseKey: $diseaseKey, ')
          ..write('nutrientKey: $nutrientKey, ')
          ..write('maxValue: $maxValue, ')
          ..write('unit: $unit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(diseaseKey, nutrientKey, maxValue, unit);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiseaseNutrientLimitsTableData &&
          other.diseaseKey == this.diseaseKey &&
          other.nutrientKey == this.nutrientKey &&
          other.maxValue == this.maxValue &&
          other.unit == this.unit);
}

class DiseaseNutrientLimitsTableCompanion
    extends UpdateCompanion<DiseaseNutrientLimitsTableData> {
  final Value<String> diseaseKey;
  final Value<String> nutrientKey;
  final Value<double> maxValue;
  final Value<String> unit;
  final Value<int> rowid;
  const DiseaseNutrientLimitsTableCompanion({
    this.diseaseKey = const Value.absent(),
    this.nutrientKey = const Value.absent(),
    this.maxValue = const Value.absent(),
    this.unit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiseaseNutrientLimitsTableCompanion.insert({
    required String diseaseKey,
    required String nutrientKey,
    required double maxValue,
    required String unit,
    this.rowid = const Value.absent(),
  }) : diseaseKey = Value(diseaseKey),
       nutrientKey = Value(nutrientKey),
       maxValue = Value(maxValue),
       unit = Value(unit);
  static Insertable<DiseaseNutrientLimitsTableData> custom({
    Expression<String>? diseaseKey,
    Expression<String>? nutrientKey,
    Expression<double>? maxValue,
    Expression<String>? unit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (diseaseKey != null) 'disease_key': diseaseKey,
      if (nutrientKey != null) 'nutrient_key': nutrientKey,
      if (maxValue != null) 'max_value': maxValue,
      if (unit != null) 'unit': unit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiseaseNutrientLimitsTableCompanion copyWith({
    Value<String>? diseaseKey,
    Value<String>? nutrientKey,
    Value<double>? maxValue,
    Value<String>? unit,
    Value<int>? rowid,
  }) {
    return DiseaseNutrientLimitsTableCompanion(
      diseaseKey: diseaseKey ?? this.diseaseKey,
      nutrientKey: nutrientKey ?? this.nutrientKey,
      maxValue: maxValue ?? this.maxValue,
      unit: unit ?? this.unit,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (diseaseKey.present) {
      map['disease_key'] = Variable<String>(diseaseKey.value);
    }
    if (nutrientKey.present) {
      map['nutrient_key'] = Variable<String>(nutrientKey.value);
    }
    if (maxValue.present) {
      map['max_value'] = Variable<double>(maxValue.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiseaseNutrientLimitsTableCompanion(')
          ..write('diseaseKey: $diseaseKey, ')
          ..write('nutrientKey: $nutrientKey, ')
          ..write('maxValue: $maxValue, ')
          ..write('unit: $unit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $IngredientsTableTable ingredientsTable = $IngredientsTableTable(
    this,
  );
  late final $FridgeItemsTableTable fridgeItemsTable = $FridgeItemsTableTable(
    this,
  );
  late final $FridgeLeftoversTableTable fridgeLeftoversTable =
      $FridgeLeftoversTableTable(this);
  late final $RecipesTableTable recipesTable = $RecipesTableTable(this);
  late final $RecipeIngredientsTableTable recipeIngredientsTable =
      $RecipeIngredientsTableTable(this);
  late final $NutritionInfoTableTable nutritionInfoTable =
      $NutritionInfoTableTable(this);
  late final $MealPlansTableTable mealPlansTable = $MealPlansTableTable(this);
  late final $MealPlanEntriesTableTable mealPlanEntriesTable =
      $MealPlanEntriesTableTable(this);
  late final $HealthProfilesTableTable healthProfilesTable =
      $HealthProfilesTableTable(this);
  late final $HealthRestrictionsTableTable healthRestrictionsTable =
      $HealthRestrictionsTableTable(this);
  late final $UserNutritionGoalsTableTable userNutritionGoalsTable =
      $UserNutritionGoalsTableTable(this);
  late final $UsersTableTable usersTable = $UsersTableTable(this);
  late final $IngredientPricesTableTable ingredientPricesTable =
      $IngredientPricesTableTable(this);
  late final $ConsumptionLogsTableTable consumptionLogsTable =
      $ConsumptionLogsTableTable(this);
  late final $DiseasesTableTable diseasesTable = $DiseasesTableTable(this);
  late final $AllergensTableTable allergensTable = $AllergensTableTable(this);
  late final $DietaryPreferencesTableTable dietaryPreferencesTable =
      $DietaryPreferencesTableTable(this);
  late final $ReferenceDataTableTable referenceDataTable =
      $ReferenceDataTableTable(this);
  late final $DiseaseNutrientLimitsTableTable diseaseNutrientLimitsTable =
      $DiseaseNutrientLimitsTableTable(this);
  late final IngredientDao ingredientDao = IngredientDao(this as AppDatabase);
  late final FridgeDao fridgeDao = FridgeDao(this as AppDatabase);
  late final FridgeLeftoverDao fridgeLeftoverDao = FridgeLeftoverDao(
    this as AppDatabase,
  );
  late final RecipeDao recipeDao = RecipeDao(this as AppDatabase);
  late final NutritionDao nutritionDao = NutritionDao(this as AppDatabase);
  late final MealPlanDao mealPlanDao = MealPlanDao(this as AppDatabase);
  late final HealthProfileDao healthProfileDao = HealthProfileDao(
    this as AppDatabase,
  );
  late final UserNutritionGoalsDao userNutritionGoalsDao =
      UserNutritionGoalsDao(this as AppDatabase);
  late final UserDao userDao = UserDao(this as AppDatabase);
  late final PriceDao priceDao = PriceDao(this as AppDatabase);
  late final ConsumptionLogDao consumptionLogDao = ConsumptionLogDao(
    this as AppDatabase,
  );
  late final DiseasesDao diseasesDao = DiseasesDao(this as AppDatabase);
  late final AllergensDao allergensDao = AllergensDao(this as AppDatabase);
  late final DietaryPreferencesDao dietaryPreferencesDao =
      DietaryPreferencesDao(this as AppDatabase);
  late final ReferenceDataDao referenceDataDao = ReferenceDataDao(
    this as AppDatabase,
  );
  late final DiseaseNutrientLimitsDao diseaseNutrientLimitsDao =
      DiseaseNutrientLimitsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    ingredientsTable,
    fridgeItemsTable,
    fridgeLeftoversTable,
    recipesTable,
    recipeIngredientsTable,
    nutritionInfoTable,
    mealPlansTable,
    mealPlanEntriesTable,
    healthProfilesTable,
    healthRestrictionsTable,
    userNutritionGoalsTable,
    usersTable,
    ingredientPricesTable,
    consumptionLogsTable,
    diseasesTable,
    allergensTable,
    dietaryPreferencesTable,
    referenceDataTable,
    diseaseNutrientLimitsTable,
  ];
}

typedef $$IngredientsTableTableCreateCompanionBuilder =
    IngredientsTableCompanion Function({
      required String id,
      required String name,
      required String category,
      required String unit,
      Value<double> caloriesPer100g,
      Value<double> carbohydratesPer100g,
      Value<double> proteinPer100g,
      Value<double> fatPer100g,
      Value<double> fiberPer100g,
      Value<double> sodiumPer100g,
      Value<double> sugarPer100g,
      Value<double> saturatedFatPer100g,
      Value<double> calciumPer100g,
      Value<double> ironPer100g,
      Value<double> potassiumPer100g,
      Value<double> vitaminCPer100g,
      Value<double> vitaminAPer100g,
      Value<double> vitaminDPer100g,
      Value<double> cholesterolPer100g,
      Value<double> transFatPer100g,
      Value<double> zincPer100g,
      Value<double> phosphorusPer100g,
      Value<double> folatePer100g,
      Value<double> vitaminB12Per100g,
      Value<double?> gramsPerUnit,
      Value<String?> imageUrl,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$IngredientsTableTableUpdateCompanionBuilder =
    IngredientsTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> category,
      Value<String> unit,
      Value<double> caloriesPer100g,
      Value<double> carbohydratesPer100g,
      Value<double> proteinPer100g,
      Value<double> fatPer100g,
      Value<double> fiberPer100g,
      Value<double> sodiumPer100g,
      Value<double> sugarPer100g,
      Value<double> saturatedFatPer100g,
      Value<double> calciumPer100g,
      Value<double> ironPer100g,
      Value<double> potassiumPer100g,
      Value<double> vitaminCPer100g,
      Value<double> vitaminAPer100g,
      Value<double> vitaminDPer100g,
      Value<double> cholesterolPer100g,
      Value<double> transFatPer100g,
      Value<double> zincPer100g,
      Value<double> phosphorusPer100g,
      Value<double> folatePer100g,
      Value<double> vitaminB12Per100g,
      Value<double?> gramsPerUnit,
      Value<String?> imageUrl,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$IngredientsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $IngredientsTableTable,
          IngredientsTableData
        > {
  $$IngredientsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$FridgeItemsTableTable, List<FridgeItemsTableData>>
  _fridgeItemsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fridgeItemsTable,
    aliasName: $_aliasNameGenerator(
      db.ingredientsTable.id,
      db.fridgeItemsTable.ingredientId,
    ),
  );

  $$FridgeItemsTableTableProcessedTableManager get fridgeItemsTableRefs {
    final manager = $$FridgeItemsTableTableTableManager(
      $_db,
      $_db.fridgeItemsTable,
    ).filter((f) => f.ingredientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _fridgeItemsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $RecipeIngredientsTableTable,
    List<RecipeIngredientsTableData>
  >
  _recipeIngredientsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recipeIngredientsTable,
        aliasName: $_aliasNameGenerator(
          db.ingredientsTable.id,
          db.recipeIngredientsTable.ingredientId,
        ),
      );

  $$RecipeIngredientsTableTableProcessedTableManager
  get recipeIngredientsTableRefs {
    final manager = $$RecipeIngredientsTableTableTableManager(
      $_db,
      $_db.recipeIngredientsTable,
    ).filter((f) => f.ingredientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recipeIngredientsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$IngredientsTableTableFilterComposer
    extends Composer<_$AppDatabase, $IngredientsTableTable> {
  $$IngredientsTableTableFilterComposer({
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

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get caloriesPer100g => $composableBuilder(
    column: $table.caloriesPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbohydratesPer100g => $composableBuilder(
    column: $table.carbohydratesPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinPer100g => $composableBuilder(
    column: $table.proteinPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatPer100g => $composableBuilder(
    column: $table.fatPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fiberPer100g => $composableBuilder(
    column: $table.fiberPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sodiumPer100g => $composableBuilder(
    column: $table.sodiumPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sugarPer100g => $composableBuilder(
    column: $table.sugarPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saturatedFatPer100g => $composableBuilder(
    column: $table.saturatedFatPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get calciumPer100g => $composableBuilder(
    column: $table.calciumPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ironPer100g => $composableBuilder(
    column: $table.ironPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get potassiumPer100g => $composableBuilder(
    column: $table.potassiumPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vitaminCPer100g => $composableBuilder(
    column: $table.vitaminCPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vitaminAPer100g => $composableBuilder(
    column: $table.vitaminAPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vitaminDPer100g => $composableBuilder(
    column: $table.vitaminDPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cholesterolPer100g => $composableBuilder(
    column: $table.cholesterolPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get transFatPer100g => $composableBuilder(
    column: $table.transFatPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get zincPer100g => $composableBuilder(
    column: $table.zincPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get phosphorusPer100g => $composableBuilder(
    column: $table.phosphorusPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get folatePer100g => $composableBuilder(
    column: $table.folatePer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vitaminB12Per100g => $composableBuilder(
    column: $table.vitaminB12Per100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gramsPerUnit => $composableBuilder(
    column: $table.gramsPerUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> fridgeItemsTableRefs(
    Expression<bool> Function($$FridgeItemsTableTableFilterComposer f) f,
  ) {
    final $$FridgeItemsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fridgeItemsTable,
      getReferencedColumn: (t) => t.ingredientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FridgeItemsTableTableFilterComposer(
            $db: $db,
            $table: $db.fridgeItemsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recipeIngredientsTableRefs(
    Expression<bool> Function($$RecipeIngredientsTableTableFilterComposer f) f,
  ) {
    final $$RecipeIngredientsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recipeIngredientsTable,
          getReferencedColumn: (t) => t.ingredientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecipeIngredientsTableTableFilterComposer(
                $db: $db,
                $table: $db.recipeIngredientsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$IngredientsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $IngredientsTableTable> {
  $$IngredientsTableTableOrderingComposer({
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

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get caloriesPer100g => $composableBuilder(
    column: $table.caloriesPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbohydratesPer100g => $composableBuilder(
    column: $table.carbohydratesPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinPer100g => $composableBuilder(
    column: $table.proteinPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatPer100g => $composableBuilder(
    column: $table.fatPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fiberPer100g => $composableBuilder(
    column: $table.fiberPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sodiumPer100g => $composableBuilder(
    column: $table.sodiumPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sugarPer100g => $composableBuilder(
    column: $table.sugarPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saturatedFatPer100g => $composableBuilder(
    column: $table.saturatedFatPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get calciumPer100g => $composableBuilder(
    column: $table.calciumPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ironPer100g => $composableBuilder(
    column: $table.ironPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get potassiumPer100g => $composableBuilder(
    column: $table.potassiumPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vitaminCPer100g => $composableBuilder(
    column: $table.vitaminCPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vitaminAPer100g => $composableBuilder(
    column: $table.vitaminAPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vitaminDPer100g => $composableBuilder(
    column: $table.vitaminDPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cholesterolPer100g => $composableBuilder(
    column: $table.cholesterolPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get transFatPer100g => $composableBuilder(
    column: $table.transFatPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get zincPer100g => $composableBuilder(
    column: $table.zincPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get phosphorusPer100g => $composableBuilder(
    column: $table.phosphorusPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get folatePer100g => $composableBuilder(
    column: $table.folatePer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vitaminB12Per100g => $composableBuilder(
    column: $table.vitaminB12Per100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gramsPerUnit => $composableBuilder(
    column: $table.gramsPerUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IngredientsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $IngredientsTableTable> {
  $$IngredientsTableTableAnnotationComposer({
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

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<double> get caloriesPer100g => $composableBuilder(
    column: $table.caloriesPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get carbohydratesPer100g => $composableBuilder(
    column: $table.carbohydratesPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get proteinPer100g => $composableBuilder(
    column: $table.proteinPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fatPer100g => $composableBuilder(
    column: $table.fatPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fiberPer100g => $composableBuilder(
    column: $table.fiberPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sodiumPer100g => $composableBuilder(
    column: $table.sodiumPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sugarPer100g => $composableBuilder(
    column: $table.sugarPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get saturatedFatPer100g => $composableBuilder(
    column: $table.saturatedFatPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get calciumPer100g => $composableBuilder(
    column: $table.calciumPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get ironPer100g => $composableBuilder(
    column: $table.ironPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get potassiumPer100g => $composableBuilder(
    column: $table.potassiumPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get vitaminCPer100g => $composableBuilder(
    column: $table.vitaminCPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get vitaminAPer100g => $composableBuilder(
    column: $table.vitaminAPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get vitaminDPer100g => $composableBuilder(
    column: $table.vitaminDPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cholesterolPer100g => $composableBuilder(
    column: $table.cholesterolPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get transFatPer100g => $composableBuilder(
    column: $table.transFatPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get zincPer100g => $composableBuilder(
    column: $table.zincPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get phosphorusPer100g => $composableBuilder(
    column: $table.phosphorusPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get folatePer100g => $composableBuilder(
    column: $table.folatePer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get vitaminB12Per100g => $composableBuilder(
    column: $table.vitaminB12Per100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gramsPerUnit => $composableBuilder(
    column: $table.gramsPerUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> fridgeItemsTableRefs<T extends Object>(
    Expression<T> Function($$FridgeItemsTableTableAnnotationComposer a) f,
  ) {
    final $$FridgeItemsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fridgeItemsTable,
      getReferencedColumn: (t) => t.ingredientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FridgeItemsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.fridgeItemsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> recipeIngredientsTableRefs<T extends Object>(
    Expression<T> Function($$RecipeIngredientsTableTableAnnotationComposer a) f,
  ) {
    final $$RecipeIngredientsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recipeIngredientsTable,
          getReferencedColumn: (t) => t.ingredientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecipeIngredientsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.recipeIngredientsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$IngredientsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IngredientsTableTable,
          IngredientsTableData,
          $$IngredientsTableTableFilterComposer,
          $$IngredientsTableTableOrderingComposer,
          $$IngredientsTableTableAnnotationComposer,
          $$IngredientsTableTableCreateCompanionBuilder,
          $$IngredientsTableTableUpdateCompanionBuilder,
          (IngredientsTableData, $$IngredientsTableTableReferences),
          IngredientsTableData,
          PrefetchHooks Function({
            bool fridgeItemsTableRefs,
            bool recipeIngredientsTableRefs,
          })
        > {
  $$IngredientsTableTableTableManager(
    _$AppDatabase db,
    $IngredientsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IngredientsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IngredientsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IngredientsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<double> caloriesPer100g = const Value.absent(),
                Value<double> carbohydratesPer100g = const Value.absent(),
                Value<double> proteinPer100g = const Value.absent(),
                Value<double> fatPer100g = const Value.absent(),
                Value<double> fiberPer100g = const Value.absent(),
                Value<double> sodiumPer100g = const Value.absent(),
                Value<double> sugarPer100g = const Value.absent(),
                Value<double> saturatedFatPer100g = const Value.absent(),
                Value<double> calciumPer100g = const Value.absent(),
                Value<double> ironPer100g = const Value.absent(),
                Value<double> potassiumPer100g = const Value.absent(),
                Value<double> vitaminCPer100g = const Value.absent(),
                Value<double> vitaminAPer100g = const Value.absent(),
                Value<double> vitaminDPer100g = const Value.absent(),
                Value<double> cholesterolPer100g = const Value.absent(),
                Value<double> transFatPer100g = const Value.absent(),
                Value<double> zincPer100g = const Value.absent(),
                Value<double> phosphorusPer100g = const Value.absent(),
                Value<double> folatePer100g = const Value.absent(),
                Value<double> vitaminB12Per100g = const Value.absent(),
                Value<double?> gramsPerUnit = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IngredientsTableCompanion(
                id: id,
                name: name,
                category: category,
                unit: unit,
                caloriesPer100g: caloriesPer100g,
                carbohydratesPer100g: carbohydratesPer100g,
                proteinPer100g: proteinPer100g,
                fatPer100g: fatPer100g,
                fiberPer100g: fiberPer100g,
                sodiumPer100g: sodiumPer100g,
                sugarPer100g: sugarPer100g,
                saturatedFatPer100g: saturatedFatPer100g,
                calciumPer100g: calciumPer100g,
                ironPer100g: ironPer100g,
                potassiumPer100g: potassiumPer100g,
                vitaminCPer100g: vitaminCPer100g,
                vitaminAPer100g: vitaminAPer100g,
                vitaminDPer100g: vitaminDPer100g,
                cholesterolPer100g: cholesterolPer100g,
                transFatPer100g: transFatPer100g,
                zincPer100g: zincPer100g,
                phosphorusPer100g: phosphorusPer100g,
                folatePer100g: folatePer100g,
                vitaminB12Per100g: vitaminB12Per100g,
                gramsPerUnit: gramsPerUnit,
                imageUrl: imageUrl,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String category,
                required String unit,
                Value<double> caloriesPer100g = const Value.absent(),
                Value<double> carbohydratesPer100g = const Value.absent(),
                Value<double> proteinPer100g = const Value.absent(),
                Value<double> fatPer100g = const Value.absent(),
                Value<double> fiberPer100g = const Value.absent(),
                Value<double> sodiumPer100g = const Value.absent(),
                Value<double> sugarPer100g = const Value.absent(),
                Value<double> saturatedFatPer100g = const Value.absent(),
                Value<double> calciumPer100g = const Value.absent(),
                Value<double> ironPer100g = const Value.absent(),
                Value<double> potassiumPer100g = const Value.absent(),
                Value<double> vitaminCPer100g = const Value.absent(),
                Value<double> vitaminAPer100g = const Value.absent(),
                Value<double> vitaminDPer100g = const Value.absent(),
                Value<double> cholesterolPer100g = const Value.absent(),
                Value<double> transFatPer100g = const Value.absent(),
                Value<double> zincPer100g = const Value.absent(),
                Value<double> phosphorusPer100g = const Value.absent(),
                Value<double> folatePer100g = const Value.absent(),
                Value<double> vitaminB12Per100g = const Value.absent(),
                Value<double?> gramsPerUnit = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IngredientsTableCompanion.insert(
                id: id,
                name: name,
                category: category,
                unit: unit,
                caloriesPer100g: caloriesPer100g,
                carbohydratesPer100g: carbohydratesPer100g,
                proteinPer100g: proteinPer100g,
                fatPer100g: fatPer100g,
                fiberPer100g: fiberPer100g,
                sodiumPer100g: sodiumPer100g,
                sugarPer100g: sugarPer100g,
                saturatedFatPer100g: saturatedFatPer100g,
                calciumPer100g: calciumPer100g,
                ironPer100g: ironPer100g,
                potassiumPer100g: potassiumPer100g,
                vitaminCPer100g: vitaminCPer100g,
                vitaminAPer100g: vitaminAPer100g,
                vitaminDPer100g: vitaminDPer100g,
                cholesterolPer100g: cholesterolPer100g,
                transFatPer100g: transFatPer100g,
                zincPer100g: zincPer100g,
                phosphorusPer100g: phosphorusPer100g,
                folatePer100g: folatePer100g,
                vitaminB12Per100g: vitaminB12Per100g,
                gramsPerUnit: gramsPerUnit,
                imageUrl: imageUrl,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$IngredientsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                fridgeItemsTableRefs = false,
                recipeIngredientsTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (fridgeItemsTableRefs) db.fridgeItemsTable,
                    if (recipeIngredientsTableRefs) db.recipeIngredientsTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (fridgeItemsTableRefs)
                        await $_getPrefetchedData<
                          IngredientsTableData,
                          $IngredientsTableTable,
                          FridgeItemsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$IngredientsTableTableReferences
                              ._fridgeItemsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$IngredientsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).fridgeItemsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.ingredientId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (recipeIngredientsTableRefs)
                        await $_getPrefetchedData<
                          IngredientsTableData,
                          $IngredientsTableTable,
                          RecipeIngredientsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$IngredientsTableTableReferences
                              ._recipeIngredientsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$IngredientsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).recipeIngredientsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.ingredientId == item.id,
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

typedef $$IngredientsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IngredientsTableTable,
      IngredientsTableData,
      $$IngredientsTableTableFilterComposer,
      $$IngredientsTableTableOrderingComposer,
      $$IngredientsTableTableAnnotationComposer,
      $$IngredientsTableTableCreateCompanionBuilder,
      $$IngredientsTableTableUpdateCompanionBuilder,
      (IngredientsTableData, $$IngredientsTableTableReferences),
      IngredientsTableData,
      PrefetchHooks Function({
        bool fridgeItemsTableRefs,
        bool recipeIngredientsTableRefs,
      })
    >;
typedef $$FridgeItemsTableTableCreateCompanionBuilder =
    FridgeItemsTableCompanion Function({
      required String id,
      required String ingredientId,
      required double quantity,
      required String unit,
      Value<DateTime?> expirationDate,
      Value<String> storageLocation,
      Value<String?> notes,
      Value<DateTime> addedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$FridgeItemsTableTableUpdateCompanionBuilder =
    FridgeItemsTableCompanion Function({
      Value<String> id,
      Value<String> ingredientId,
      Value<double> quantity,
      Value<String> unit,
      Value<DateTime?> expirationDate,
      Value<String> storageLocation,
      Value<String?> notes,
      Value<DateTime> addedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$FridgeItemsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $FridgeItemsTableTable,
          FridgeItemsTableData
        > {
  $$FridgeItemsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $IngredientsTableTable _ingredientIdTable(_$AppDatabase db) =>
      db.ingredientsTable.createAlias(
        $_aliasNameGenerator(
          db.fridgeItemsTable.ingredientId,
          db.ingredientsTable.id,
        ),
      );

  $$IngredientsTableTableProcessedTableManager get ingredientId {
    final $_column = $_itemColumn<String>('ingredient_id')!;

    final manager = $$IngredientsTableTableTableManager(
      $_db,
      $_db.ingredientsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ingredientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FridgeItemsTableTableFilterComposer
    extends Composer<_$AppDatabase, $FridgeItemsTableTable> {
  $$FridgeItemsTableTableFilterComposer({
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

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storageLocation => $composableBuilder(
    column: $table.storageLocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$IngredientsTableTableFilterComposer get ingredientId {
    final $$IngredientsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableTableFilterComposer(
            $db: $db,
            $table: $db.ingredientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FridgeItemsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FridgeItemsTableTable> {
  $$FridgeItemsTableTableOrderingComposer({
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

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storageLocation => $composableBuilder(
    column: $table.storageLocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$IngredientsTableTableOrderingComposer get ingredientId {
    final $$IngredientsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableTableOrderingComposer(
            $db: $db,
            $table: $db.ingredientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FridgeItemsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FridgeItemsTableTable> {
  $$FridgeItemsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<DateTime> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get storageLocation => $composableBuilder(
    column: $table.storageLocation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$IngredientsTableTableAnnotationComposer get ingredientId {
    final $$IngredientsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.ingredientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FridgeItemsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FridgeItemsTableTable,
          FridgeItemsTableData,
          $$FridgeItemsTableTableFilterComposer,
          $$FridgeItemsTableTableOrderingComposer,
          $$FridgeItemsTableTableAnnotationComposer,
          $$FridgeItemsTableTableCreateCompanionBuilder,
          $$FridgeItemsTableTableUpdateCompanionBuilder,
          (FridgeItemsTableData, $$FridgeItemsTableTableReferences),
          FridgeItemsTableData,
          PrefetchHooks Function({bool ingredientId})
        > {
  $$FridgeItemsTableTableTableManager(
    _$AppDatabase db,
    $FridgeItemsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FridgeItemsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FridgeItemsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FridgeItemsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> ingredientId = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<DateTime?> expirationDate = const Value.absent(),
                Value<String> storageLocation = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FridgeItemsTableCompanion(
                id: id,
                ingredientId: ingredientId,
                quantity: quantity,
                unit: unit,
                expirationDate: expirationDate,
                storageLocation: storageLocation,
                notes: notes,
                addedAt: addedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String ingredientId,
                required double quantity,
                required String unit,
                Value<DateTime?> expirationDate = const Value.absent(),
                Value<String> storageLocation = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FridgeItemsTableCompanion.insert(
                id: id,
                ingredientId: ingredientId,
                quantity: quantity,
                unit: unit,
                expirationDate: expirationDate,
                storageLocation: storageLocation,
                notes: notes,
                addedAt: addedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FridgeItemsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ingredientId = false}) {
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
                    if (ingredientId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.ingredientId,
                                referencedTable:
                                    $$FridgeItemsTableTableReferences
                                        ._ingredientIdTable(db),
                                referencedColumn:
                                    $$FridgeItemsTableTableReferences
                                        ._ingredientIdTable(db)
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

typedef $$FridgeItemsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FridgeItemsTableTable,
      FridgeItemsTableData,
      $$FridgeItemsTableTableFilterComposer,
      $$FridgeItemsTableTableOrderingComposer,
      $$FridgeItemsTableTableAnnotationComposer,
      $$FridgeItemsTableTableCreateCompanionBuilder,
      $$FridgeItemsTableTableUpdateCompanionBuilder,
      (FridgeItemsTableData, $$FridgeItemsTableTableReferences),
      FridgeItemsTableData,
      PrefetchHooks Function({bool ingredientId})
    >;
typedef $$FridgeLeftoversTableTableCreateCompanionBuilder =
    FridgeLeftoversTableCompanion Function({
      required String id,
      required String name,
      required double quantity,
      required String unit,
      Value<DateTime?> expirationDate,
      Value<String> storageLocation,
      Value<String?> notes,
      Value<String?> linkedRecipeId,
      Value<double?> manualCalories,
      Value<double?> manualProtein,
      Value<double?> manualCarbohydrates,
      Value<double?> manualFat,
      Value<DateTime> addedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$FridgeLeftoversTableTableUpdateCompanionBuilder =
    FridgeLeftoversTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<double> quantity,
      Value<String> unit,
      Value<DateTime?> expirationDate,
      Value<String> storageLocation,
      Value<String?> notes,
      Value<String?> linkedRecipeId,
      Value<double?> manualCalories,
      Value<double?> manualProtein,
      Value<double?> manualCarbohydrates,
      Value<double?> manualFat,
      Value<DateTime> addedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$FridgeLeftoversTableTableFilterComposer
    extends Composer<_$AppDatabase, $FridgeLeftoversTableTable> {
  $$FridgeLeftoversTableTableFilterComposer({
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

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storageLocation => $composableBuilder(
    column: $table.storageLocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedRecipeId => $composableBuilder(
    column: $table.linkedRecipeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get manualCalories => $composableBuilder(
    column: $table.manualCalories,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get manualProtein => $composableBuilder(
    column: $table.manualProtein,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get manualCarbohydrates => $composableBuilder(
    column: $table.manualCarbohydrates,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get manualFat => $composableBuilder(
    column: $table.manualFat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FridgeLeftoversTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FridgeLeftoversTableTable> {
  $$FridgeLeftoversTableTableOrderingComposer({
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

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storageLocation => $composableBuilder(
    column: $table.storageLocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedRecipeId => $composableBuilder(
    column: $table.linkedRecipeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get manualCalories => $composableBuilder(
    column: $table.manualCalories,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get manualProtein => $composableBuilder(
    column: $table.manualProtein,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get manualCarbohydrates => $composableBuilder(
    column: $table.manualCarbohydrates,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get manualFat => $composableBuilder(
    column: $table.manualFat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FridgeLeftoversTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FridgeLeftoversTableTable> {
  $$FridgeLeftoversTableTableAnnotationComposer({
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

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<DateTime> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get storageLocation => $composableBuilder(
    column: $table.storageLocation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get linkedRecipeId => $composableBuilder(
    column: $table.linkedRecipeId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get manualCalories => $composableBuilder(
    column: $table.manualCalories,
    builder: (column) => column,
  );

  GeneratedColumn<double> get manualProtein => $composableBuilder(
    column: $table.manualProtein,
    builder: (column) => column,
  );

  GeneratedColumn<double> get manualCarbohydrates => $composableBuilder(
    column: $table.manualCarbohydrates,
    builder: (column) => column,
  );

  GeneratedColumn<double> get manualFat =>
      $composableBuilder(column: $table.manualFat, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$FridgeLeftoversTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FridgeLeftoversTableTable,
          FridgeLeftoversTableData,
          $$FridgeLeftoversTableTableFilterComposer,
          $$FridgeLeftoversTableTableOrderingComposer,
          $$FridgeLeftoversTableTableAnnotationComposer,
          $$FridgeLeftoversTableTableCreateCompanionBuilder,
          $$FridgeLeftoversTableTableUpdateCompanionBuilder,
          (
            FridgeLeftoversTableData,
            BaseReferences<
              _$AppDatabase,
              $FridgeLeftoversTableTable,
              FridgeLeftoversTableData
            >,
          ),
          FridgeLeftoversTableData,
          PrefetchHooks Function()
        > {
  $$FridgeLeftoversTableTableTableManager(
    _$AppDatabase db,
    $FridgeLeftoversTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FridgeLeftoversTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FridgeLeftoversTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FridgeLeftoversTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<DateTime?> expirationDate = const Value.absent(),
                Value<String> storageLocation = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> linkedRecipeId = const Value.absent(),
                Value<double?> manualCalories = const Value.absent(),
                Value<double?> manualProtein = const Value.absent(),
                Value<double?> manualCarbohydrates = const Value.absent(),
                Value<double?> manualFat = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FridgeLeftoversTableCompanion(
                id: id,
                name: name,
                quantity: quantity,
                unit: unit,
                expirationDate: expirationDate,
                storageLocation: storageLocation,
                notes: notes,
                linkedRecipeId: linkedRecipeId,
                manualCalories: manualCalories,
                manualProtein: manualProtein,
                manualCarbohydrates: manualCarbohydrates,
                manualFat: manualFat,
                addedAt: addedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required double quantity,
                required String unit,
                Value<DateTime?> expirationDate = const Value.absent(),
                Value<String> storageLocation = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> linkedRecipeId = const Value.absent(),
                Value<double?> manualCalories = const Value.absent(),
                Value<double?> manualProtein = const Value.absent(),
                Value<double?> manualCarbohydrates = const Value.absent(),
                Value<double?> manualFat = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FridgeLeftoversTableCompanion.insert(
                id: id,
                name: name,
                quantity: quantity,
                unit: unit,
                expirationDate: expirationDate,
                storageLocation: storageLocation,
                notes: notes,
                linkedRecipeId: linkedRecipeId,
                manualCalories: manualCalories,
                manualProtein: manualProtein,
                manualCarbohydrates: manualCarbohydrates,
                manualFat: manualFat,
                addedAt: addedAt,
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

typedef $$FridgeLeftoversTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FridgeLeftoversTableTable,
      FridgeLeftoversTableData,
      $$FridgeLeftoversTableTableFilterComposer,
      $$FridgeLeftoversTableTableOrderingComposer,
      $$FridgeLeftoversTableTableAnnotationComposer,
      $$FridgeLeftoversTableTableCreateCompanionBuilder,
      $$FridgeLeftoversTableTableUpdateCompanionBuilder,
      (
        FridgeLeftoversTableData,
        BaseReferences<
          _$AppDatabase,
          $FridgeLeftoversTableTable,
          FridgeLeftoversTableData
        >,
      ),
      FridgeLeftoversTableData,
      PrefetchHooks Function()
    >;
typedef $$RecipesTableTableCreateCompanionBuilder =
    RecipesTableCompanion Function({
      required String id,
      required String name,
      Value<String> description,
      required String category,
      required String mealType,
      Value<int> servings,
      Value<int> cookingTimeMinutes,
      Value<String> instructions,
      Value<String> tags,
      Value<String?> imageUrl,
      Value<bool> isUserCreated,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$RecipesTableTableUpdateCompanionBuilder =
    RecipesTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> description,
      Value<String> category,
      Value<String> mealType,
      Value<int> servings,
      Value<int> cookingTimeMinutes,
      Value<String> instructions,
      Value<String> tags,
      Value<String?> imageUrl,
      Value<bool> isUserCreated,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$RecipesTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $RecipesTableTable, RecipesTableData> {
  $$RecipesTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $RecipeIngredientsTableTable,
    List<RecipeIngredientsTableData>
  >
  _recipeIngredientsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recipeIngredientsTable,
        aliasName: $_aliasNameGenerator(
          db.recipesTable.id,
          db.recipeIngredientsTable.recipeId,
        ),
      );

  $$RecipeIngredientsTableTableProcessedTableManager
  get recipeIngredientsTableRefs {
    final manager = $$RecipeIngredientsTableTableTableManager(
      $_db,
      $_db.recipeIngredientsTable,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recipeIngredientsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $NutritionInfoTableTable,
    List<NutritionInfoTableData>
  >
  _nutritionInfoTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.nutritionInfoTable,
        aliasName: $_aliasNameGenerator(
          db.recipesTable.id,
          db.nutritionInfoTable.recipeId,
        ),
      );

  $$NutritionInfoTableTableProcessedTableManager get nutritionInfoTableRefs {
    final manager = $$NutritionInfoTableTableTableManager(
      $_db,
      $_db.nutritionInfoTable,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _nutritionInfoTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MealPlanEntriesTableTable,
    List<MealPlanEntriesTableData>
  >
  _mealPlanEntriesTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.mealPlanEntriesTable,
        aliasName: $_aliasNameGenerator(
          db.recipesTable.id,
          db.mealPlanEntriesTable.recipeId,
        ),
      );

  $$MealPlanEntriesTableTableProcessedTableManager
  get mealPlanEntriesTableRefs {
    final manager = $$MealPlanEntriesTableTableTableManager(
      $_db,
      $_db.mealPlanEntriesTable,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mealPlanEntriesTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RecipesTableTableFilterComposer
    extends Composer<_$AppDatabase, $RecipesTableTable> {
  $$RecipesTableTableFilterComposer({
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

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cookingTimeMinutes => $composableBuilder(
    column: $table.cookingTimeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUserCreated => $composableBuilder(
    column: $table.isUserCreated,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> recipeIngredientsTableRefs(
    Expression<bool> Function($$RecipeIngredientsTableTableFilterComposer f) f,
  ) {
    final $$RecipeIngredientsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recipeIngredientsTable,
          getReferencedColumn: (t) => t.recipeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecipeIngredientsTableTableFilterComposer(
                $db: $db,
                $table: $db.recipeIngredientsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> nutritionInfoTableRefs(
    Expression<bool> Function($$NutritionInfoTableTableFilterComposer f) f,
  ) {
    final $$NutritionInfoTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nutritionInfoTable,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NutritionInfoTableTableFilterComposer(
            $db: $db,
            $table: $db.nutritionInfoTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mealPlanEntriesTableRefs(
    Expression<bool> Function($$MealPlanEntriesTableTableFilterComposer f) f,
  ) {
    final $$MealPlanEntriesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealPlanEntriesTable,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPlanEntriesTableTableFilterComposer(
            $db: $db,
            $table: $db.mealPlanEntriesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecipesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipesTableTable> {
  $$RecipesTableTableOrderingComposer({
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

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cookingTimeMinutes => $composableBuilder(
    column: $table.cookingTimeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUserCreated => $composableBuilder(
    column: $table.isUserCreated,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecipesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipesTableTable> {
  $$RecipesTableTableAnnotationComposer({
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

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get mealType =>
      $composableBuilder(column: $table.mealType, builder: (column) => column);

  GeneratedColumn<int> get servings =>
      $composableBuilder(column: $table.servings, builder: (column) => column);

  GeneratedColumn<int> get cookingTimeMinutes => $composableBuilder(
    column: $table.cookingTimeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<bool> get isUserCreated => $composableBuilder(
    column: $table.isUserCreated,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> recipeIngredientsTableRefs<T extends Object>(
    Expression<T> Function($$RecipeIngredientsTableTableAnnotationComposer a) f,
  ) {
    final $$RecipeIngredientsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recipeIngredientsTable,
          getReferencedColumn: (t) => t.recipeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecipeIngredientsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.recipeIngredientsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> nutritionInfoTableRefs<T extends Object>(
    Expression<T> Function($$NutritionInfoTableTableAnnotationComposer a) f,
  ) {
    final $$NutritionInfoTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.nutritionInfoTable,
          getReferencedColumn: (t) => t.recipeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NutritionInfoTableTableAnnotationComposer(
                $db: $db,
                $table: $db.nutritionInfoTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> mealPlanEntriesTableRefs<T extends Object>(
    Expression<T> Function($$MealPlanEntriesTableTableAnnotationComposer a) f,
  ) {
    final $$MealPlanEntriesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.mealPlanEntriesTable,
          getReferencedColumn: (t) => t.recipeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MealPlanEntriesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.mealPlanEntriesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$RecipesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipesTableTable,
          RecipesTableData,
          $$RecipesTableTableFilterComposer,
          $$RecipesTableTableOrderingComposer,
          $$RecipesTableTableAnnotationComposer,
          $$RecipesTableTableCreateCompanionBuilder,
          $$RecipesTableTableUpdateCompanionBuilder,
          (RecipesTableData, $$RecipesTableTableReferences),
          RecipesTableData,
          PrefetchHooks Function({
            bool recipeIngredientsTableRefs,
            bool nutritionInfoTableRefs,
            bool mealPlanEntriesTableRefs,
          })
        > {
  $$RecipesTableTableTableManager(_$AppDatabase db, $RecipesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> mealType = const Value.absent(),
                Value<int> servings = const Value.absent(),
                Value<int> cookingTimeMinutes = const Value.absent(),
                Value<String> instructions = const Value.absent(),
                Value<String> tags = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<bool> isUserCreated = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipesTableCompanion(
                id: id,
                name: name,
                description: description,
                category: category,
                mealType: mealType,
                servings: servings,
                cookingTimeMinutes: cookingTimeMinutes,
                instructions: instructions,
                tags: tags,
                imageUrl: imageUrl,
                isUserCreated: isUserCreated,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> description = const Value.absent(),
                required String category,
                required String mealType,
                Value<int> servings = const Value.absent(),
                Value<int> cookingTimeMinutes = const Value.absent(),
                Value<String> instructions = const Value.absent(),
                Value<String> tags = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<bool> isUserCreated = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipesTableCompanion.insert(
                id: id,
                name: name,
                description: description,
                category: category,
                mealType: mealType,
                servings: servings,
                cookingTimeMinutes: cookingTimeMinutes,
                instructions: instructions,
                tags: tags,
                imageUrl: imageUrl,
                isUserCreated: isUserCreated,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecipesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                recipeIngredientsTableRefs = false,
                nutritionInfoTableRefs = false,
                mealPlanEntriesTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (recipeIngredientsTableRefs) db.recipeIngredientsTable,
                    if (nutritionInfoTableRefs) db.nutritionInfoTable,
                    if (mealPlanEntriesTableRefs) db.mealPlanEntriesTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (recipeIngredientsTableRefs)
                        await $_getPrefetchedData<
                          RecipesTableData,
                          $RecipesTableTable,
                          RecipeIngredientsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$RecipesTableTableReferences
                              ._recipeIngredientsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecipesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).recipeIngredientsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.recipeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (nutritionInfoTableRefs)
                        await $_getPrefetchedData<
                          RecipesTableData,
                          $RecipesTableTable,
                          NutritionInfoTableData
                        >(
                          currentTable: table,
                          referencedTable: $$RecipesTableTableReferences
                              ._nutritionInfoTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecipesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).nutritionInfoTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.recipeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (mealPlanEntriesTableRefs)
                        await $_getPrefetchedData<
                          RecipesTableData,
                          $RecipesTableTable,
                          MealPlanEntriesTableData
                        >(
                          currentTable: table,
                          referencedTable: $$RecipesTableTableReferences
                              ._mealPlanEntriesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecipesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).mealPlanEntriesTableRefs,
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

typedef $$RecipesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipesTableTable,
      RecipesTableData,
      $$RecipesTableTableFilterComposer,
      $$RecipesTableTableOrderingComposer,
      $$RecipesTableTableAnnotationComposer,
      $$RecipesTableTableCreateCompanionBuilder,
      $$RecipesTableTableUpdateCompanionBuilder,
      (RecipesTableData, $$RecipesTableTableReferences),
      RecipesTableData,
      PrefetchHooks Function({
        bool recipeIngredientsTableRefs,
        bool nutritionInfoTableRefs,
        bool mealPlanEntriesTableRefs,
      })
    >;
typedef $$RecipeIngredientsTableTableCreateCompanionBuilder =
    RecipeIngredientsTableCompanion Function({
      required String id,
      required String recipeId,
      required String ingredientId,
      required double quantity,
      required String unit,
      Value<bool> isOptional,
      Value<int> rowid,
    });
typedef $$RecipeIngredientsTableTableUpdateCompanionBuilder =
    RecipeIngredientsTableCompanion Function({
      Value<String> id,
      Value<String> recipeId,
      Value<String> ingredientId,
      Value<double> quantity,
      Value<String> unit,
      Value<bool> isOptional,
      Value<int> rowid,
    });

final class $$RecipeIngredientsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $RecipeIngredientsTableTable,
          RecipeIngredientsTableData
        > {
  $$RecipeIngredientsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RecipesTableTable _recipeIdTable(_$AppDatabase db) =>
      db.recipesTable.createAlias(
        $_aliasNameGenerator(
          db.recipeIngredientsTable.recipeId,
          db.recipesTable.id,
        ),
      );

  $$RecipesTableTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<String>('recipe_id')!;

    final manager = $$RecipesTableTableTableManager(
      $_db,
      $_db.recipesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $IngredientsTableTable _ingredientIdTable(_$AppDatabase db) =>
      db.ingredientsTable.createAlias(
        $_aliasNameGenerator(
          db.recipeIngredientsTable.ingredientId,
          db.ingredientsTable.id,
        ),
      );

  $$IngredientsTableTableProcessedTableManager get ingredientId {
    final $_column = $_itemColumn<String>('ingredient_id')!;

    final manager = $$IngredientsTableTableTableManager(
      $_db,
      $_db.ingredientsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ingredientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecipeIngredientsTableTableFilterComposer
    extends Composer<_$AppDatabase, $RecipeIngredientsTableTable> {
  $$RecipeIngredientsTableTableFilterComposer({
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

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOptional => $composableBuilder(
    column: $table.isOptional,
    builder: (column) => ColumnFilters(column),
  );

  $$RecipesTableTableFilterComposer get recipeId {
    final $$RecipesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableTableFilterComposer(
            $db: $db,
            $table: $db.recipesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IngredientsTableTableFilterComposer get ingredientId {
    final $$IngredientsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableTableFilterComposer(
            $db: $db,
            $table: $db.ingredientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeIngredientsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipeIngredientsTableTable> {
  $$RecipeIngredientsTableTableOrderingComposer({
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

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOptional => $composableBuilder(
    column: $table.isOptional,
    builder: (column) => ColumnOrderings(column),
  );

  $$RecipesTableTableOrderingComposer get recipeId {
    final $$RecipesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableTableOrderingComposer(
            $db: $db,
            $table: $db.recipesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IngredientsTableTableOrderingComposer get ingredientId {
    final $$IngredientsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableTableOrderingComposer(
            $db: $db,
            $table: $db.ingredientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeIngredientsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipeIngredientsTableTable> {
  $$RecipeIngredientsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<bool> get isOptional => $composableBuilder(
    column: $table.isOptional,
    builder: (column) => column,
  );

  $$RecipesTableTableAnnotationComposer get recipeId {
    final $$RecipesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.recipesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IngredientsTableTableAnnotationComposer get ingredientId {
    final $$IngredientsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.ingredientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeIngredientsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipeIngredientsTableTable,
          RecipeIngredientsTableData,
          $$RecipeIngredientsTableTableFilterComposer,
          $$RecipeIngredientsTableTableOrderingComposer,
          $$RecipeIngredientsTableTableAnnotationComposer,
          $$RecipeIngredientsTableTableCreateCompanionBuilder,
          $$RecipeIngredientsTableTableUpdateCompanionBuilder,
          (RecipeIngredientsTableData, $$RecipeIngredientsTableTableReferences),
          RecipeIngredientsTableData,
          PrefetchHooks Function({bool recipeId, bool ingredientId})
        > {
  $$RecipeIngredientsTableTableTableManager(
    _$AppDatabase db,
    $RecipeIngredientsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipeIngredientsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$RecipeIngredientsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RecipeIngredientsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> recipeId = const Value.absent(),
                Value<String> ingredientId = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<bool> isOptional = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipeIngredientsTableCompanion(
                id: id,
                recipeId: recipeId,
                ingredientId: ingredientId,
                quantity: quantity,
                unit: unit,
                isOptional: isOptional,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String recipeId,
                required String ingredientId,
                required double quantity,
                required String unit,
                Value<bool> isOptional = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipeIngredientsTableCompanion.insert(
                id: id,
                recipeId: recipeId,
                ingredientId: ingredientId,
                quantity: quantity,
                unit: unit,
                isOptional: isOptional,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecipeIngredientsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeId = false, ingredientId = false}) {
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
                                referencedTable:
                                    $$RecipeIngredientsTableTableReferences
                                        ._recipeIdTable(db),
                                referencedColumn:
                                    $$RecipeIngredientsTableTableReferences
                                        ._recipeIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (ingredientId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.ingredientId,
                                referencedTable:
                                    $$RecipeIngredientsTableTableReferences
                                        ._ingredientIdTable(db),
                                referencedColumn:
                                    $$RecipeIngredientsTableTableReferences
                                        ._ingredientIdTable(db)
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

typedef $$RecipeIngredientsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipeIngredientsTableTable,
      RecipeIngredientsTableData,
      $$RecipeIngredientsTableTableFilterComposer,
      $$RecipeIngredientsTableTableOrderingComposer,
      $$RecipeIngredientsTableTableAnnotationComposer,
      $$RecipeIngredientsTableTableCreateCompanionBuilder,
      $$RecipeIngredientsTableTableUpdateCompanionBuilder,
      (RecipeIngredientsTableData, $$RecipeIngredientsTableTableReferences),
      RecipeIngredientsTableData,
      PrefetchHooks Function({bool recipeId, bool ingredientId})
    >;
typedef $$NutritionInfoTableTableCreateCompanionBuilder =
    NutritionInfoTableCompanion Function({
      required String id,
      required String recipeId,
      Value<double> calories,
      Value<double> carbohydrates,
      Value<double> protein,
      Value<double> fat,
      Value<double> fiber,
      Value<double> sugar,
      Value<double> saturatedFat,
      Value<double> transFat,
      Value<double> cholesterol,
      Value<double> sodium,
      Value<double> potassium,
      Value<double> calcium,
      Value<double> iron,
      Value<double> vitaminA,
      Value<double> vitaminC,
      Value<double> vitaminD,
      Value<double> zinc,
      Value<double> phosphorus,
      Value<double> folate,
      Value<double> vitaminB12,
      Value<int> rowid,
    });
typedef $$NutritionInfoTableTableUpdateCompanionBuilder =
    NutritionInfoTableCompanion Function({
      Value<String> id,
      Value<String> recipeId,
      Value<double> calories,
      Value<double> carbohydrates,
      Value<double> protein,
      Value<double> fat,
      Value<double> fiber,
      Value<double> sugar,
      Value<double> saturatedFat,
      Value<double> transFat,
      Value<double> cholesterol,
      Value<double> sodium,
      Value<double> potassium,
      Value<double> calcium,
      Value<double> iron,
      Value<double> vitaminA,
      Value<double> vitaminC,
      Value<double> vitaminD,
      Value<double> zinc,
      Value<double> phosphorus,
      Value<double> folate,
      Value<double> vitaminB12,
      Value<int> rowid,
    });

final class $$NutritionInfoTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $NutritionInfoTableTable,
          NutritionInfoTableData
        > {
  $$NutritionInfoTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RecipesTableTable _recipeIdTable(_$AppDatabase db) =>
      db.recipesTable.createAlias(
        $_aliasNameGenerator(
          db.nutritionInfoTable.recipeId,
          db.recipesTable.id,
        ),
      );

  $$RecipesTableTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<String>('recipe_id')!;

    final manager = $$RecipesTableTableTableManager(
      $_db,
      $_db.recipesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$NutritionInfoTableTableFilterComposer
    extends Composer<_$AppDatabase, $NutritionInfoTableTable> {
  $$NutritionInfoTableTableFilterComposer({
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

  ColumnFilters<double> get calories => $composableBuilder(
    column: $table.calories,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbohydrates => $composableBuilder(
    column: $table.carbohydrates,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sugar => $composableBuilder(
    column: $table.sugar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get transFat => $composableBuilder(
    column: $table.transFat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cholesterol => $composableBuilder(
    column: $table.cholesterol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sodium => $composableBuilder(
    column: $table.sodium,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get potassium => $composableBuilder(
    column: $table.potassium,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get calcium => $composableBuilder(
    column: $table.calcium,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get iron => $composableBuilder(
    column: $table.iron,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vitaminA => $composableBuilder(
    column: $table.vitaminA,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vitaminC => $composableBuilder(
    column: $table.vitaminC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vitaminD => $composableBuilder(
    column: $table.vitaminD,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get zinc => $composableBuilder(
    column: $table.zinc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get phosphorus => $composableBuilder(
    column: $table.phosphorus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get folate => $composableBuilder(
    column: $table.folate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vitaminB12 => $composableBuilder(
    column: $table.vitaminB12,
    builder: (column) => ColumnFilters(column),
  );

  $$RecipesTableTableFilterComposer get recipeId {
    final $$RecipesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableTableFilterComposer(
            $db: $db,
            $table: $db.recipesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NutritionInfoTableTableOrderingComposer
    extends Composer<_$AppDatabase, $NutritionInfoTableTable> {
  $$NutritionInfoTableTableOrderingComposer({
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

  ColumnOrderings<double> get calories => $composableBuilder(
    column: $table.calories,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbohydrates => $composableBuilder(
    column: $table.carbohydrates,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sugar => $composableBuilder(
    column: $table.sugar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get transFat => $composableBuilder(
    column: $table.transFat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cholesterol => $composableBuilder(
    column: $table.cholesterol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sodium => $composableBuilder(
    column: $table.sodium,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get potassium => $composableBuilder(
    column: $table.potassium,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get calcium => $composableBuilder(
    column: $table.calcium,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get iron => $composableBuilder(
    column: $table.iron,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vitaminA => $composableBuilder(
    column: $table.vitaminA,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vitaminC => $composableBuilder(
    column: $table.vitaminC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vitaminD => $composableBuilder(
    column: $table.vitaminD,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get zinc => $composableBuilder(
    column: $table.zinc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get phosphorus => $composableBuilder(
    column: $table.phosphorus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get folate => $composableBuilder(
    column: $table.folate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vitaminB12 => $composableBuilder(
    column: $table.vitaminB12,
    builder: (column) => ColumnOrderings(column),
  );

  $$RecipesTableTableOrderingComposer get recipeId {
    final $$RecipesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableTableOrderingComposer(
            $db: $db,
            $table: $db.recipesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NutritionInfoTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $NutritionInfoTableTable> {
  $$NutritionInfoTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get calories =>
      $composableBuilder(column: $table.calories, builder: (column) => column);

  GeneratedColumn<double> get carbohydrates => $composableBuilder(
    column: $table.carbohydrates,
    builder: (column) => column,
  );

  GeneratedColumn<double> get protein =>
      $composableBuilder(column: $table.protein, builder: (column) => column);

  GeneratedColumn<double> get fat =>
      $composableBuilder(column: $table.fat, builder: (column) => column);

  GeneratedColumn<double> get fiber =>
      $composableBuilder(column: $table.fiber, builder: (column) => column);

  GeneratedColumn<double> get sugar =>
      $composableBuilder(column: $table.sugar, builder: (column) => column);

  GeneratedColumn<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => column,
  );

  GeneratedColumn<double> get transFat =>
      $composableBuilder(column: $table.transFat, builder: (column) => column);

  GeneratedColumn<double> get cholesterol => $composableBuilder(
    column: $table.cholesterol,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sodium =>
      $composableBuilder(column: $table.sodium, builder: (column) => column);

  GeneratedColumn<double> get potassium =>
      $composableBuilder(column: $table.potassium, builder: (column) => column);

  GeneratedColumn<double> get calcium =>
      $composableBuilder(column: $table.calcium, builder: (column) => column);

  GeneratedColumn<double> get iron =>
      $composableBuilder(column: $table.iron, builder: (column) => column);

  GeneratedColumn<double> get vitaminA =>
      $composableBuilder(column: $table.vitaminA, builder: (column) => column);

  GeneratedColumn<double> get vitaminC =>
      $composableBuilder(column: $table.vitaminC, builder: (column) => column);

  GeneratedColumn<double> get vitaminD =>
      $composableBuilder(column: $table.vitaminD, builder: (column) => column);

  GeneratedColumn<double> get zinc =>
      $composableBuilder(column: $table.zinc, builder: (column) => column);

  GeneratedColumn<double> get phosphorus => $composableBuilder(
    column: $table.phosphorus,
    builder: (column) => column,
  );

  GeneratedColumn<double> get folate =>
      $composableBuilder(column: $table.folate, builder: (column) => column);

  GeneratedColumn<double> get vitaminB12 => $composableBuilder(
    column: $table.vitaminB12,
    builder: (column) => column,
  );

  $$RecipesTableTableAnnotationComposer get recipeId {
    final $$RecipesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.recipesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NutritionInfoTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NutritionInfoTableTable,
          NutritionInfoTableData,
          $$NutritionInfoTableTableFilterComposer,
          $$NutritionInfoTableTableOrderingComposer,
          $$NutritionInfoTableTableAnnotationComposer,
          $$NutritionInfoTableTableCreateCompanionBuilder,
          $$NutritionInfoTableTableUpdateCompanionBuilder,
          (NutritionInfoTableData, $$NutritionInfoTableTableReferences),
          NutritionInfoTableData,
          PrefetchHooks Function({bool recipeId})
        > {
  $$NutritionInfoTableTableTableManager(
    _$AppDatabase db,
    $NutritionInfoTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NutritionInfoTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NutritionInfoTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NutritionInfoTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> recipeId = const Value.absent(),
                Value<double> calories = const Value.absent(),
                Value<double> carbohydrates = const Value.absent(),
                Value<double> protein = const Value.absent(),
                Value<double> fat = const Value.absent(),
                Value<double> fiber = const Value.absent(),
                Value<double> sugar = const Value.absent(),
                Value<double> saturatedFat = const Value.absent(),
                Value<double> transFat = const Value.absent(),
                Value<double> cholesterol = const Value.absent(),
                Value<double> sodium = const Value.absent(),
                Value<double> potassium = const Value.absent(),
                Value<double> calcium = const Value.absent(),
                Value<double> iron = const Value.absent(),
                Value<double> vitaminA = const Value.absent(),
                Value<double> vitaminC = const Value.absent(),
                Value<double> vitaminD = const Value.absent(),
                Value<double> zinc = const Value.absent(),
                Value<double> phosphorus = const Value.absent(),
                Value<double> folate = const Value.absent(),
                Value<double> vitaminB12 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NutritionInfoTableCompanion(
                id: id,
                recipeId: recipeId,
                calories: calories,
                carbohydrates: carbohydrates,
                protein: protein,
                fat: fat,
                fiber: fiber,
                sugar: sugar,
                saturatedFat: saturatedFat,
                transFat: transFat,
                cholesterol: cholesterol,
                sodium: sodium,
                potassium: potassium,
                calcium: calcium,
                iron: iron,
                vitaminA: vitaminA,
                vitaminC: vitaminC,
                vitaminD: vitaminD,
                zinc: zinc,
                phosphorus: phosphorus,
                folate: folate,
                vitaminB12: vitaminB12,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String recipeId,
                Value<double> calories = const Value.absent(),
                Value<double> carbohydrates = const Value.absent(),
                Value<double> protein = const Value.absent(),
                Value<double> fat = const Value.absent(),
                Value<double> fiber = const Value.absent(),
                Value<double> sugar = const Value.absent(),
                Value<double> saturatedFat = const Value.absent(),
                Value<double> transFat = const Value.absent(),
                Value<double> cholesterol = const Value.absent(),
                Value<double> sodium = const Value.absent(),
                Value<double> potassium = const Value.absent(),
                Value<double> calcium = const Value.absent(),
                Value<double> iron = const Value.absent(),
                Value<double> vitaminA = const Value.absent(),
                Value<double> vitaminC = const Value.absent(),
                Value<double> vitaminD = const Value.absent(),
                Value<double> zinc = const Value.absent(),
                Value<double> phosphorus = const Value.absent(),
                Value<double> folate = const Value.absent(),
                Value<double> vitaminB12 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NutritionInfoTableCompanion.insert(
                id: id,
                recipeId: recipeId,
                calories: calories,
                carbohydrates: carbohydrates,
                protein: protein,
                fat: fat,
                fiber: fiber,
                sugar: sugar,
                saturatedFat: saturatedFat,
                transFat: transFat,
                cholesterol: cholesterol,
                sodium: sodium,
                potassium: potassium,
                calcium: calcium,
                iron: iron,
                vitaminA: vitaminA,
                vitaminC: vitaminC,
                vitaminD: vitaminD,
                zinc: zinc,
                phosphorus: phosphorus,
                folate: folate,
                vitaminB12: vitaminB12,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$NutritionInfoTableTableReferences(db, table, e),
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
                                referencedTable:
                                    $$NutritionInfoTableTableReferences
                                        ._recipeIdTable(db),
                                referencedColumn:
                                    $$NutritionInfoTableTableReferences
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

typedef $$NutritionInfoTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NutritionInfoTableTable,
      NutritionInfoTableData,
      $$NutritionInfoTableTableFilterComposer,
      $$NutritionInfoTableTableOrderingComposer,
      $$NutritionInfoTableTableAnnotationComposer,
      $$NutritionInfoTableTableCreateCompanionBuilder,
      $$NutritionInfoTableTableUpdateCompanionBuilder,
      (NutritionInfoTableData, $$NutritionInfoTableTableReferences),
      NutritionInfoTableData,
      PrefetchHooks Function({bool recipeId})
    >;
typedef $$MealPlansTableTableCreateCompanionBuilder =
    MealPlansTableCompanion Function({
      required String id,
      required String name,
      required DateTime startDate,
      required DateTime endDate,
      Value<String?> notes,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$MealPlansTableTableUpdateCompanionBuilder =
    MealPlansTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<String?> notes,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$MealPlansTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MealPlansTableTable,
          MealPlansTableData
        > {
  $$MealPlansTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $MealPlanEntriesTableTable,
    List<MealPlanEntriesTableData>
  >
  _mealPlanEntriesTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.mealPlanEntriesTable,
        aliasName: $_aliasNameGenerator(
          db.mealPlansTable.id,
          db.mealPlanEntriesTable.mealPlanId,
        ),
      );

  $$MealPlanEntriesTableTableProcessedTableManager
  get mealPlanEntriesTableRefs {
    final manager = $$MealPlanEntriesTableTableTableManager(
      $_db,
      $_db.mealPlanEntriesTable,
    ).filter((f) => f.mealPlanId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mealPlanEntriesTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MealPlansTableTableFilterComposer
    extends Composer<_$AppDatabase, $MealPlansTableTable> {
  $$MealPlansTableTableFilterComposer({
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

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> mealPlanEntriesTableRefs(
    Expression<bool> Function($$MealPlanEntriesTableTableFilterComposer f) f,
  ) {
    final $$MealPlanEntriesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealPlanEntriesTable,
      getReferencedColumn: (t) => t.mealPlanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPlanEntriesTableTableFilterComposer(
            $db: $db,
            $table: $db.mealPlanEntriesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealPlansTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MealPlansTableTable> {
  $$MealPlansTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MealPlansTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealPlansTableTable> {
  $$MealPlansTableTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> mealPlanEntriesTableRefs<T extends Object>(
    Expression<T> Function($$MealPlanEntriesTableTableAnnotationComposer a) f,
  ) {
    final $$MealPlanEntriesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.mealPlanEntriesTable,
          getReferencedColumn: (t) => t.mealPlanId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MealPlanEntriesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.mealPlanEntriesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MealPlansTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealPlansTableTable,
          MealPlansTableData,
          $$MealPlansTableTableFilterComposer,
          $$MealPlansTableTableOrderingComposer,
          $$MealPlansTableTableAnnotationComposer,
          $$MealPlansTableTableCreateCompanionBuilder,
          $$MealPlansTableTableUpdateCompanionBuilder,
          (MealPlansTableData, $$MealPlansTableTableReferences),
          MealPlansTableData,
          PrefetchHooks Function({bool mealPlanEntriesTableRefs})
        > {
  $$MealPlansTableTableTableManager(
    _$AppDatabase db,
    $MealPlansTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealPlansTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealPlansTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealPlansTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealPlansTableCompanion(
                id: id,
                name: name,
                startDate: startDate,
                endDate: endDate,
                notes: notes,
                isActive: isActive,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required DateTime startDate,
                required DateTime endDate,
                Value<String?> notes = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealPlansTableCompanion.insert(
                id: id,
                name: name,
                startDate: startDate,
                endDate: endDate,
                notes: notes,
                isActive: isActive,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MealPlansTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealPlanEntriesTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (mealPlanEntriesTableRefs) db.mealPlanEntriesTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (mealPlanEntriesTableRefs)
                    await $_getPrefetchedData<
                      MealPlansTableData,
                      $MealPlansTableTable,
                      MealPlanEntriesTableData
                    >(
                      currentTable: table,
                      referencedTable: $$MealPlansTableTableReferences
                          ._mealPlanEntriesTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MealPlansTableTableReferences(
                            db,
                            table,
                            p0,
                          ).mealPlanEntriesTableRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.mealPlanId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MealPlansTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealPlansTableTable,
      MealPlansTableData,
      $$MealPlansTableTableFilterComposer,
      $$MealPlansTableTableOrderingComposer,
      $$MealPlansTableTableAnnotationComposer,
      $$MealPlansTableTableCreateCompanionBuilder,
      $$MealPlansTableTableUpdateCompanionBuilder,
      (MealPlansTableData, $$MealPlansTableTableReferences),
      MealPlansTableData,
      PrefetchHooks Function({bool mealPlanEntriesTableRefs})
    >;
typedef $$MealPlanEntriesTableTableCreateCompanionBuilder =
    MealPlanEntriesTableCompanion Function({
      required String id,
      required String mealPlanId,
      required String recipeId,
      required DateTime date,
      required String mealType,
      Value<double> servings,
      Value<String?> notes,
      Value<bool> isConsumed,
      Value<String?> dishRole,
      Value<String?> leftoverItemId,
      Value<double?> gramQuantity,
      Value<double?> gramsPerServing,
      Value<int> rowid,
    });
typedef $$MealPlanEntriesTableTableUpdateCompanionBuilder =
    MealPlanEntriesTableCompanion Function({
      Value<String> id,
      Value<String> mealPlanId,
      Value<String> recipeId,
      Value<DateTime> date,
      Value<String> mealType,
      Value<double> servings,
      Value<String?> notes,
      Value<bool> isConsumed,
      Value<String?> dishRole,
      Value<String?> leftoverItemId,
      Value<double?> gramQuantity,
      Value<double?> gramsPerServing,
      Value<int> rowid,
    });

final class $$MealPlanEntriesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MealPlanEntriesTableTable,
          MealPlanEntriesTableData
        > {
  $$MealPlanEntriesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MealPlansTableTable _mealPlanIdTable(_$AppDatabase db) =>
      db.mealPlansTable.createAlias(
        $_aliasNameGenerator(
          db.mealPlanEntriesTable.mealPlanId,
          db.mealPlansTable.id,
        ),
      );

  $$MealPlansTableTableProcessedTableManager get mealPlanId {
    final $_column = $_itemColumn<String>('meal_plan_id')!;

    final manager = $$MealPlansTableTableTableManager(
      $_db,
      $_db.mealPlansTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealPlanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RecipesTableTable _recipeIdTable(_$AppDatabase db) =>
      db.recipesTable.createAlias(
        $_aliasNameGenerator(
          db.mealPlanEntriesTable.recipeId,
          db.recipesTable.id,
        ),
      );

  $$RecipesTableTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<String>('recipe_id')!;

    final manager = $$RecipesTableTableTableManager(
      $_db,
      $_db.recipesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MealPlanEntriesTableTableFilterComposer
    extends Composer<_$AppDatabase, $MealPlanEntriesTableTable> {
  $$MealPlanEntriesTableTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isConsumed => $composableBuilder(
    column: $table.isConsumed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dishRole => $composableBuilder(
    column: $table.dishRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get leftoverItemId => $composableBuilder(
    column: $table.leftoverItemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gramQuantity => $composableBuilder(
    column: $table.gramQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gramsPerServing => $composableBuilder(
    column: $table.gramsPerServing,
    builder: (column) => ColumnFilters(column),
  );

  $$MealPlansTableTableFilterComposer get mealPlanId {
    final $$MealPlansTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealPlanId,
      referencedTable: $db.mealPlansTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPlansTableTableFilterComposer(
            $db: $db,
            $table: $db.mealPlansTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipesTableTableFilterComposer get recipeId {
    final $$RecipesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableTableFilterComposer(
            $db: $db,
            $table: $db.recipesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealPlanEntriesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MealPlanEntriesTableTable> {
  $$MealPlanEntriesTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isConsumed => $composableBuilder(
    column: $table.isConsumed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dishRole => $composableBuilder(
    column: $table.dishRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get leftoverItemId => $composableBuilder(
    column: $table.leftoverItemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gramQuantity => $composableBuilder(
    column: $table.gramQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gramsPerServing => $composableBuilder(
    column: $table.gramsPerServing,
    builder: (column) => ColumnOrderings(column),
  );

  $$MealPlansTableTableOrderingComposer get mealPlanId {
    final $$MealPlansTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealPlanId,
      referencedTable: $db.mealPlansTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPlansTableTableOrderingComposer(
            $db: $db,
            $table: $db.mealPlansTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipesTableTableOrderingComposer get recipeId {
    final $$RecipesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableTableOrderingComposer(
            $db: $db,
            $table: $db.recipesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealPlanEntriesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealPlanEntriesTableTable> {
  $$MealPlanEntriesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get mealType =>
      $composableBuilder(column: $table.mealType, builder: (column) => column);

  GeneratedColumn<double> get servings =>
      $composableBuilder(column: $table.servings, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isConsumed => $composableBuilder(
    column: $table.isConsumed,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dishRole =>
      $composableBuilder(column: $table.dishRole, builder: (column) => column);

  GeneratedColumn<String> get leftoverItemId => $composableBuilder(
    column: $table.leftoverItemId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gramQuantity => $composableBuilder(
    column: $table.gramQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gramsPerServing => $composableBuilder(
    column: $table.gramsPerServing,
    builder: (column) => column,
  );

  $$MealPlansTableTableAnnotationComposer get mealPlanId {
    final $$MealPlansTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealPlanId,
      referencedTable: $db.mealPlansTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPlansTableTableAnnotationComposer(
            $db: $db,
            $table: $db.mealPlansTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipesTableTableAnnotationComposer get recipeId {
    final $$RecipesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.recipesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealPlanEntriesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealPlanEntriesTableTable,
          MealPlanEntriesTableData,
          $$MealPlanEntriesTableTableFilterComposer,
          $$MealPlanEntriesTableTableOrderingComposer,
          $$MealPlanEntriesTableTableAnnotationComposer,
          $$MealPlanEntriesTableTableCreateCompanionBuilder,
          $$MealPlanEntriesTableTableUpdateCompanionBuilder,
          (MealPlanEntriesTableData, $$MealPlanEntriesTableTableReferences),
          MealPlanEntriesTableData,
          PrefetchHooks Function({bool mealPlanId, bool recipeId})
        > {
  $$MealPlanEntriesTableTableTableManager(
    _$AppDatabase db,
    $MealPlanEntriesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealPlanEntriesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealPlanEntriesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MealPlanEntriesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> mealPlanId = const Value.absent(),
                Value<String> recipeId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> mealType = const Value.absent(),
                Value<double> servings = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isConsumed = const Value.absent(),
                Value<String?> dishRole = const Value.absent(),
                Value<String?> leftoverItemId = const Value.absent(),
                Value<double?> gramQuantity = const Value.absent(),
                Value<double?> gramsPerServing = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealPlanEntriesTableCompanion(
                id: id,
                mealPlanId: mealPlanId,
                recipeId: recipeId,
                date: date,
                mealType: mealType,
                servings: servings,
                notes: notes,
                isConsumed: isConsumed,
                dishRole: dishRole,
                leftoverItemId: leftoverItemId,
                gramQuantity: gramQuantity,
                gramsPerServing: gramsPerServing,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String mealPlanId,
                required String recipeId,
                required DateTime date,
                required String mealType,
                Value<double> servings = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isConsumed = const Value.absent(),
                Value<String?> dishRole = const Value.absent(),
                Value<String?> leftoverItemId = const Value.absent(),
                Value<double?> gramQuantity = const Value.absent(),
                Value<double?> gramsPerServing = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealPlanEntriesTableCompanion.insert(
                id: id,
                mealPlanId: mealPlanId,
                recipeId: recipeId,
                date: date,
                mealType: mealType,
                servings: servings,
                notes: notes,
                isConsumed: isConsumed,
                dishRole: dishRole,
                leftoverItemId: leftoverItemId,
                gramQuantity: gramQuantity,
                gramsPerServing: gramsPerServing,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MealPlanEntriesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealPlanId = false, recipeId = false}) {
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
                    if (mealPlanId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.mealPlanId,
                                referencedTable:
                                    $$MealPlanEntriesTableTableReferences
                                        ._mealPlanIdTable(db),
                                referencedColumn:
                                    $$MealPlanEntriesTableTableReferences
                                        ._mealPlanIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (recipeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.recipeId,
                                referencedTable:
                                    $$MealPlanEntriesTableTableReferences
                                        ._recipeIdTable(db),
                                referencedColumn:
                                    $$MealPlanEntriesTableTableReferences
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

typedef $$MealPlanEntriesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealPlanEntriesTableTable,
      MealPlanEntriesTableData,
      $$MealPlanEntriesTableTableFilterComposer,
      $$MealPlanEntriesTableTableOrderingComposer,
      $$MealPlanEntriesTableTableAnnotationComposer,
      $$MealPlanEntriesTableTableCreateCompanionBuilder,
      $$MealPlanEntriesTableTableUpdateCompanionBuilder,
      (MealPlanEntriesTableData, $$MealPlanEntriesTableTableReferences),
      MealPlanEntriesTableData,
      PrefetchHooks Function({bool mealPlanId, bool recipeId})
    >;
typedef $$HealthProfilesTableTableCreateCompanionBuilder =
    HealthProfilesTableCompanion Function({
      required String id,
      required String name,
      Value<int> age,
      Value<String> gender,
      Value<double?> weightKg,
      Value<double?> heightCm,
      Value<String> activityLevel,
      Value<String> healthConditions,
      Value<String> dietaryPreferences,
      Value<String> allergies,
      Value<bool> isActive,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$HealthProfilesTableTableUpdateCompanionBuilder =
    HealthProfilesTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> age,
      Value<String> gender,
      Value<double?> weightKg,
      Value<double?> heightCm,
      Value<String> activityLevel,
      Value<String> healthConditions,
      Value<String> dietaryPreferences,
      Value<String> allergies,
      Value<bool> isActive,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$HealthProfilesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $HealthProfilesTableTable,
          HealthProfilesTableData
        > {
  $$HealthProfilesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $HealthRestrictionsTableTable,
    List<HealthRestrictionsTableData>
  >
  _healthRestrictionsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.healthRestrictionsTable,
        aliasName: $_aliasNameGenerator(
          db.healthProfilesTable.id,
          db.healthRestrictionsTable.healthProfileId,
        ),
      );

  $$HealthRestrictionsTableTableProcessedTableManager
  get healthRestrictionsTableRefs {
    final manager =
        $$HealthRestrictionsTableTableTableManager(
          $_db,
          $_db.healthRestrictionsTable,
        ).filter(
          (f) => f.healthProfileId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _healthRestrictionsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HealthProfilesTableTableFilterComposer
    extends Composer<_$AppDatabase, $HealthProfilesTableTable> {
  $$HealthProfilesTableTableFilterComposer({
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

  ColumnFilters<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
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

  ColumnFilters<String> get healthConditions => $composableBuilder(
    column: $table.healthConditions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dietaryPreferences => $composableBuilder(
    column: $table.dietaryPreferences,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> healthRestrictionsTableRefs(
    Expression<bool> Function($$HealthRestrictionsTableTableFilterComposer f) f,
  ) {
    final $$HealthRestrictionsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.healthRestrictionsTable,
          getReferencedColumn: (t) => t.healthProfileId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HealthRestrictionsTableTableFilterComposer(
                $db: $db,
                $table: $db.healthRestrictionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$HealthProfilesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthProfilesTableTable> {
  $$HealthProfilesTableTableOrderingComposer({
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

  ColumnOrderings<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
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

  ColumnOrderings<String> get healthConditions => $composableBuilder(
    column: $table.healthConditions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dietaryPreferences => $composableBuilder(
    column: $table.dietaryPreferences,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HealthProfilesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthProfilesTableTable> {
  $$HealthProfilesTableTableAnnotationComposer({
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

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<double> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get healthConditions => $composableBuilder(
    column: $table.healthConditions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dietaryPreferences => $composableBuilder(
    column: $table.dietaryPreferences,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allergies =>
      $composableBuilder(column: $table.allergies, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> healthRestrictionsTableRefs<T extends Object>(
    Expression<T> Function($$HealthRestrictionsTableTableAnnotationComposer a)
    f,
  ) {
    final $$HealthRestrictionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.healthRestrictionsTable,
          getReferencedColumn: (t) => t.healthProfileId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HealthRestrictionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.healthRestrictionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$HealthProfilesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthProfilesTableTable,
          HealthProfilesTableData,
          $$HealthProfilesTableTableFilterComposer,
          $$HealthProfilesTableTableOrderingComposer,
          $$HealthProfilesTableTableAnnotationComposer,
          $$HealthProfilesTableTableCreateCompanionBuilder,
          $$HealthProfilesTableTableUpdateCompanionBuilder,
          (HealthProfilesTableData, $$HealthProfilesTableTableReferences),
          HealthProfilesTableData,
          PrefetchHooks Function({bool healthRestrictionsTableRefs})
        > {
  $$HealthProfilesTableTableTableManager(
    _$AppDatabase db,
    $HealthProfilesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthProfilesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthProfilesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$HealthProfilesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> age = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<String> activityLevel = const Value.absent(),
                Value<String> healthConditions = const Value.absent(),
                Value<String> dietaryPreferences = const Value.absent(),
                Value<String> allergies = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HealthProfilesTableCompanion(
                id: id,
                name: name,
                age: age,
                gender: gender,
                weightKg: weightKg,
                heightCm: heightCm,
                activityLevel: activityLevel,
                healthConditions: healthConditions,
                dietaryPreferences: dietaryPreferences,
                allergies: allergies,
                isActive: isActive,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<int> age = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<String> activityLevel = const Value.absent(),
                Value<String> healthConditions = const Value.absent(),
                Value<String> dietaryPreferences = const Value.absent(),
                Value<String> allergies = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HealthProfilesTableCompanion.insert(
                id: id,
                name: name,
                age: age,
                gender: gender,
                weightKg: weightKg,
                heightCm: heightCm,
                activityLevel: activityLevel,
                healthConditions: healthConditions,
                dietaryPreferences: dietaryPreferences,
                allergies: allergies,
                isActive: isActive,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HealthProfilesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({healthRestrictionsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (healthRestrictionsTableRefs) db.healthRestrictionsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (healthRestrictionsTableRefs)
                    await $_getPrefetchedData<
                      HealthProfilesTableData,
                      $HealthProfilesTableTable,
                      HealthRestrictionsTableData
                    >(
                      currentTable: table,
                      referencedTable: $$HealthProfilesTableTableReferences
                          ._healthRestrictionsTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$HealthProfilesTableTableReferences(
                            db,
                            table,
                            p0,
                          ).healthRestrictionsTableRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.healthProfileId == item.id,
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

typedef $$HealthProfilesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthProfilesTableTable,
      HealthProfilesTableData,
      $$HealthProfilesTableTableFilterComposer,
      $$HealthProfilesTableTableOrderingComposer,
      $$HealthProfilesTableTableAnnotationComposer,
      $$HealthProfilesTableTableCreateCompanionBuilder,
      $$HealthProfilesTableTableUpdateCompanionBuilder,
      (HealthProfilesTableData, $$HealthProfilesTableTableReferences),
      HealthProfilesTableData,
      PrefetchHooks Function({bool healthRestrictionsTableRefs})
    >;
typedef $$HealthRestrictionsTableTableCreateCompanionBuilder =
    HealthRestrictionsTableCompanion Function({
      required String id,
      required String healthProfileId,
      required String nutrientKey,
      required double maxValue,
      required String unit,
      Value<String?> reason,
      Value<bool> isEnabled,
      Value<int> rowid,
    });
typedef $$HealthRestrictionsTableTableUpdateCompanionBuilder =
    HealthRestrictionsTableCompanion Function({
      Value<String> id,
      Value<String> healthProfileId,
      Value<String> nutrientKey,
      Value<double> maxValue,
      Value<String> unit,
      Value<String?> reason,
      Value<bool> isEnabled,
      Value<int> rowid,
    });

final class $$HealthRestrictionsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $HealthRestrictionsTableTable,
          HealthRestrictionsTableData
        > {
  $$HealthRestrictionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HealthProfilesTableTable _healthProfileIdTable(_$AppDatabase db) =>
      db.healthProfilesTable.createAlias(
        $_aliasNameGenerator(
          db.healthRestrictionsTable.healthProfileId,
          db.healthProfilesTable.id,
        ),
      );

  $$HealthProfilesTableTableProcessedTableManager get healthProfileId {
    final $_column = $_itemColumn<String>('health_profile_id')!;

    final manager = $$HealthProfilesTableTableTableManager(
      $_db,
      $_db.healthProfilesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_healthProfileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HealthRestrictionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $HealthRestrictionsTableTable> {
  $$HealthRestrictionsTableTableFilterComposer({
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

  ColumnFilters<String> get nutrientKey => $composableBuilder(
    column: $table.nutrientKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxValue => $composableBuilder(
    column: $table.maxValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  $$HealthProfilesTableTableFilterComposer get healthProfileId {
    final $$HealthProfilesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.healthProfileId,
      referencedTable: $db.healthProfilesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HealthProfilesTableTableFilterComposer(
            $db: $db,
            $table: $db.healthProfilesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HealthRestrictionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthRestrictionsTableTable> {
  $$HealthRestrictionsTableTableOrderingComposer({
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

  ColumnOrderings<String> get nutrientKey => $composableBuilder(
    column: $table.nutrientKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxValue => $composableBuilder(
    column: $table.maxValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  $$HealthProfilesTableTableOrderingComposer get healthProfileId {
    final $$HealthProfilesTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.healthProfileId,
          referencedTable: $db.healthProfilesTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HealthProfilesTableTableOrderingComposer(
                $db: $db,
                $table: $db.healthProfilesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$HealthRestrictionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthRestrictionsTableTable> {
  $$HealthRestrictionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nutrientKey => $composableBuilder(
    column: $table.nutrientKey,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxValue =>
      $composableBuilder(column: $table.maxValue, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  $$HealthProfilesTableTableAnnotationComposer get healthProfileId {
    final $$HealthProfilesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.healthProfileId,
          referencedTable: $db.healthProfilesTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HealthProfilesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.healthProfilesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$HealthRestrictionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthRestrictionsTableTable,
          HealthRestrictionsTableData,
          $$HealthRestrictionsTableTableFilterComposer,
          $$HealthRestrictionsTableTableOrderingComposer,
          $$HealthRestrictionsTableTableAnnotationComposer,
          $$HealthRestrictionsTableTableCreateCompanionBuilder,
          $$HealthRestrictionsTableTableUpdateCompanionBuilder,
          (
            HealthRestrictionsTableData,
            $$HealthRestrictionsTableTableReferences,
          ),
          HealthRestrictionsTableData,
          PrefetchHooks Function({bool healthProfileId})
        > {
  $$HealthRestrictionsTableTableTableManager(
    _$AppDatabase db,
    $HealthRestrictionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthRestrictionsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$HealthRestrictionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$HealthRestrictionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> healthProfileId = const Value.absent(),
                Value<String> nutrientKey = const Value.absent(),
                Value<double> maxValue = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HealthRestrictionsTableCompanion(
                id: id,
                healthProfileId: healthProfileId,
                nutrientKey: nutrientKey,
                maxValue: maxValue,
                unit: unit,
                reason: reason,
                isEnabled: isEnabled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String healthProfileId,
                required String nutrientKey,
                required double maxValue,
                required String unit,
                Value<String?> reason = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HealthRestrictionsTableCompanion.insert(
                id: id,
                healthProfileId: healthProfileId,
                nutrientKey: nutrientKey,
                maxValue: maxValue,
                unit: unit,
                reason: reason,
                isEnabled: isEnabled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HealthRestrictionsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({healthProfileId = false}) {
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
                    if (healthProfileId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.healthProfileId,
                                referencedTable:
                                    $$HealthRestrictionsTableTableReferences
                                        ._healthProfileIdTable(db),
                                referencedColumn:
                                    $$HealthRestrictionsTableTableReferences
                                        ._healthProfileIdTable(db)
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

typedef $$HealthRestrictionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthRestrictionsTableTable,
      HealthRestrictionsTableData,
      $$HealthRestrictionsTableTableFilterComposer,
      $$HealthRestrictionsTableTableOrderingComposer,
      $$HealthRestrictionsTableTableAnnotationComposer,
      $$HealthRestrictionsTableTableCreateCompanionBuilder,
      $$HealthRestrictionsTableTableUpdateCompanionBuilder,
      (HealthRestrictionsTableData, $$HealthRestrictionsTableTableReferences),
      HealthRestrictionsTableData,
      PrefetchHooks Function({bool healthProfileId})
    >;
typedef $$UserNutritionGoalsTableTableCreateCompanionBuilder =
    UserNutritionGoalsTableCompanion Function({
      required String nutrientKey,
      required double customGoalValue,
      Value<bool> isEnabled,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UserNutritionGoalsTableTableUpdateCompanionBuilder =
    UserNutritionGoalsTableCompanion Function({
      Value<String> nutrientKey,
      Value<double> customGoalValue,
      Value<bool> isEnabled,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UserNutritionGoalsTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserNutritionGoalsTableTable> {
  $$UserNutritionGoalsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get nutrientKey => $composableBuilder(
    column: $table.nutrientKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get customGoalValue => $composableBuilder(
    column: $table.customGoalValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserNutritionGoalsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserNutritionGoalsTableTable> {
  $$UserNutritionGoalsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get nutrientKey => $composableBuilder(
    column: $table.nutrientKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get customGoalValue => $composableBuilder(
    column: $table.customGoalValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserNutritionGoalsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserNutritionGoalsTableTable> {
  $$UserNutritionGoalsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get nutrientKey => $composableBuilder(
    column: $table.nutrientKey,
    builder: (column) => column,
  );

  GeneratedColumn<double> get customGoalValue => $composableBuilder(
    column: $table.customGoalValue,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserNutritionGoalsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserNutritionGoalsTableTable,
          UserNutritionGoalsTableData,
          $$UserNutritionGoalsTableTableFilterComposer,
          $$UserNutritionGoalsTableTableOrderingComposer,
          $$UserNutritionGoalsTableTableAnnotationComposer,
          $$UserNutritionGoalsTableTableCreateCompanionBuilder,
          $$UserNutritionGoalsTableTableUpdateCompanionBuilder,
          (
            UserNutritionGoalsTableData,
            BaseReferences<
              _$AppDatabase,
              $UserNutritionGoalsTableTable,
              UserNutritionGoalsTableData
            >,
          ),
          UserNutritionGoalsTableData,
          PrefetchHooks Function()
        > {
  $$UserNutritionGoalsTableTableTableManager(
    _$AppDatabase db,
    $UserNutritionGoalsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserNutritionGoalsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$UserNutritionGoalsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$UserNutritionGoalsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> nutrientKey = const Value.absent(),
                Value<double> customGoalValue = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserNutritionGoalsTableCompanion(
                nutrientKey: nutrientKey,
                customGoalValue: customGoalValue,
                isEnabled: isEnabled,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String nutrientKey,
                required double customGoalValue,
                Value<bool> isEnabled = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserNutritionGoalsTableCompanion.insert(
                nutrientKey: nutrientKey,
                customGoalValue: customGoalValue,
                isEnabled: isEnabled,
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

typedef $$UserNutritionGoalsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserNutritionGoalsTableTable,
      UserNutritionGoalsTableData,
      $$UserNutritionGoalsTableTableFilterComposer,
      $$UserNutritionGoalsTableTableOrderingComposer,
      $$UserNutritionGoalsTableTableAnnotationComposer,
      $$UserNutritionGoalsTableTableCreateCompanionBuilder,
      $$UserNutritionGoalsTableTableUpdateCompanionBuilder,
      (
        UserNutritionGoalsTableData,
        BaseReferences<
          _$AppDatabase,
          $UserNutritionGoalsTableTable,
          UserNutritionGoalsTableData
        >,
      ),
      UserNutritionGoalsTableData,
      PrefetchHooks Function()
    >;
typedef $$UsersTableTableCreateCompanionBuilder =
    UsersTableCompanion Function({
      required String id,
      required String email,
      required String passwordHash,
      required String name,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$UsersTableTableUpdateCompanionBuilder =
    UsersTableCompanion Function({
      Value<String> id,
      Value<String> email,
      Value<String> passwordHash,
      Value<String> name,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$UsersTableTableFilterComposer
    extends Composer<_$AppDatabase, $UsersTableTable> {
  $$UsersTableTableFilterComposer({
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

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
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
}

class $$UsersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTableTable> {
  $$UsersTableTableOrderingComposer({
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

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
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

class $$UsersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTableTable> {
  $$UsersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$UsersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTableTable,
          UsersTableData,
          $$UsersTableTableFilterComposer,
          $$UsersTableTableOrderingComposer,
          $$UsersTableTableAnnotationComposer,
          $$UsersTableTableCreateCompanionBuilder,
          $$UsersTableTableUpdateCompanionBuilder,
          (
            UsersTableData,
            BaseReferences<_$AppDatabase, $UsersTableTable, UsersTableData>,
          ),
          UsersTableData,
          PrefetchHooks Function()
        > {
  $$UsersTableTableTableManager(_$AppDatabase db, $UsersTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> passwordHash = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersTableCompanion(
                id: id,
                email: email,
                passwordHash: passwordHash,
                name: name,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String email,
                required String passwordHash,
                required String name,
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersTableCompanion.insert(
                id: id,
                email: email,
                passwordHash: passwordHash,
                name: name,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTableTable,
      UsersTableData,
      $$UsersTableTableFilterComposer,
      $$UsersTableTableOrderingComposer,
      $$UsersTableTableAnnotationComposer,
      $$UsersTableTableCreateCompanionBuilder,
      $$UsersTableTableUpdateCompanionBuilder,
      (
        UsersTableData,
        BaseReferences<_$AppDatabase, $UsersTableTable, UsersTableData>,
      ),
      UsersTableData,
      PrefetchHooks Function()
    >;
typedef $$IngredientPricesTableTableCreateCompanionBuilder =
    IngredientPricesTableCompanion Function({
      required String ingredientName,
      required double pricePerUnit,
      required String unit,
      required double unitSize,
      Value<bool> isUserDefined,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$IngredientPricesTableTableUpdateCompanionBuilder =
    IngredientPricesTableCompanion Function({
      Value<String> ingredientName,
      Value<double> pricePerUnit,
      Value<String> unit,
      Value<double> unitSize,
      Value<bool> isUserDefined,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$IngredientPricesTableTableFilterComposer
    extends Composer<_$AppDatabase, $IngredientPricesTableTable> {
  $$IngredientPricesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get ingredientName => $composableBuilder(
    column: $table.ingredientName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pricePerUnit => $composableBuilder(
    column: $table.pricePerUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get unitSize => $composableBuilder(
    column: $table.unitSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUserDefined => $composableBuilder(
    column: $table.isUserDefined,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$IngredientPricesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $IngredientPricesTableTable> {
  $$IngredientPricesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get ingredientName => $composableBuilder(
    column: $table.ingredientName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pricePerUnit => $composableBuilder(
    column: $table.pricePerUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get unitSize => $composableBuilder(
    column: $table.unitSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUserDefined => $composableBuilder(
    column: $table.isUserDefined,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IngredientPricesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $IngredientPricesTableTable> {
  $$IngredientPricesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get ingredientName => $composableBuilder(
    column: $table.ingredientName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pricePerUnit => $composableBuilder(
    column: $table.pricePerUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<double> get unitSize =>
      $composableBuilder(column: $table.unitSize, builder: (column) => column);

  GeneratedColumn<bool> get isUserDefined => $composableBuilder(
    column: $table.isUserDefined,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$IngredientPricesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IngredientPricesTableTable,
          IngredientPricesTableData,
          $$IngredientPricesTableTableFilterComposer,
          $$IngredientPricesTableTableOrderingComposer,
          $$IngredientPricesTableTableAnnotationComposer,
          $$IngredientPricesTableTableCreateCompanionBuilder,
          $$IngredientPricesTableTableUpdateCompanionBuilder,
          (
            IngredientPricesTableData,
            BaseReferences<
              _$AppDatabase,
              $IngredientPricesTableTable,
              IngredientPricesTableData
            >,
          ),
          IngredientPricesTableData,
          PrefetchHooks Function()
        > {
  $$IngredientPricesTableTableTableManager(
    _$AppDatabase db,
    $IngredientPricesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IngredientPricesTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$IngredientPricesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$IngredientPricesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> ingredientName = const Value.absent(),
                Value<double> pricePerUnit = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<double> unitSize = const Value.absent(),
                Value<bool> isUserDefined = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IngredientPricesTableCompanion(
                ingredientName: ingredientName,
                pricePerUnit: pricePerUnit,
                unit: unit,
                unitSize: unitSize,
                isUserDefined: isUserDefined,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String ingredientName,
                required double pricePerUnit,
                required String unit,
                required double unitSize,
                Value<bool> isUserDefined = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => IngredientPricesTableCompanion.insert(
                ingredientName: ingredientName,
                pricePerUnit: pricePerUnit,
                unit: unit,
                unitSize: unitSize,
                isUserDefined: isUserDefined,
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

typedef $$IngredientPricesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IngredientPricesTableTable,
      IngredientPricesTableData,
      $$IngredientPricesTableTableFilterComposer,
      $$IngredientPricesTableTableOrderingComposer,
      $$IngredientPricesTableTableAnnotationComposer,
      $$IngredientPricesTableTableCreateCompanionBuilder,
      $$IngredientPricesTableTableUpdateCompanionBuilder,
      (
        IngredientPricesTableData,
        BaseReferences<
          _$AppDatabase,
          $IngredientPricesTableTable,
          IngredientPricesTableData
        >,
      ),
      IngredientPricesTableData,
      PrefetchHooks Function()
    >;
typedef $$ConsumptionLogsTableTableCreateCompanionBuilder =
    ConsumptionLogsTableCompanion Function({
      required String id,
      required DateTime date,
      required String mealType,
      Value<String?> recipeId,
      required String recipeName,
      Value<double> servings,
      Value<String?> mealPlanEntryId,
      Value<double> calories,
      Value<double> carbohydrates,
      Value<double> protein,
      Value<double> fat,
      Value<double> fiber,
      Value<double> sugar,
      Value<double> saturatedFat,
      Value<double> sodium,
      Value<double> potassium,
      Value<double> calcium,
      Value<double> iron,
      Value<double> vitaminC,
      Value<double> cholesterol,
      Value<double> transFat,
      Value<double> zinc,
      Value<double> phosphorus,
      Value<double> vitaminA,
      Value<double> vitaminD,
      Value<double> folate,
      Value<double> vitaminB12,
      Value<DateTime> loggedAt,
      Value<int> rowid,
    });
typedef $$ConsumptionLogsTableTableUpdateCompanionBuilder =
    ConsumptionLogsTableCompanion Function({
      Value<String> id,
      Value<DateTime> date,
      Value<String> mealType,
      Value<String?> recipeId,
      Value<String> recipeName,
      Value<double> servings,
      Value<String?> mealPlanEntryId,
      Value<double> calories,
      Value<double> carbohydrates,
      Value<double> protein,
      Value<double> fat,
      Value<double> fiber,
      Value<double> sugar,
      Value<double> saturatedFat,
      Value<double> sodium,
      Value<double> potassium,
      Value<double> calcium,
      Value<double> iron,
      Value<double> vitaminC,
      Value<double> cholesterol,
      Value<double> transFat,
      Value<double> zinc,
      Value<double> phosphorus,
      Value<double> vitaminA,
      Value<double> vitaminD,
      Value<double> folate,
      Value<double> vitaminB12,
      Value<DateTime> loggedAt,
      Value<int> rowid,
    });

class $$ConsumptionLogsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ConsumptionLogsTableTable> {
  $$ConsumptionLogsTableTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipeName => $composableBuilder(
    column: $table.recipeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealPlanEntryId => $composableBuilder(
    column: $table.mealPlanEntryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get calories => $composableBuilder(
    column: $table.calories,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbohydrates => $composableBuilder(
    column: $table.carbohydrates,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sugar => $composableBuilder(
    column: $table.sugar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sodium => $composableBuilder(
    column: $table.sodium,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get potassium => $composableBuilder(
    column: $table.potassium,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get calcium => $composableBuilder(
    column: $table.calcium,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get iron => $composableBuilder(
    column: $table.iron,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vitaminC => $composableBuilder(
    column: $table.vitaminC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cholesterol => $composableBuilder(
    column: $table.cholesterol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get transFat => $composableBuilder(
    column: $table.transFat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get zinc => $composableBuilder(
    column: $table.zinc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get phosphorus => $composableBuilder(
    column: $table.phosphorus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vitaminA => $composableBuilder(
    column: $table.vitaminA,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vitaminD => $composableBuilder(
    column: $table.vitaminD,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get folate => $composableBuilder(
    column: $table.folate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vitaminB12 => $composableBuilder(
    column: $table.vitaminB12,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConsumptionLogsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ConsumptionLogsTableTable> {
  $$ConsumptionLogsTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipeName => $composableBuilder(
    column: $table.recipeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealPlanEntryId => $composableBuilder(
    column: $table.mealPlanEntryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get calories => $composableBuilder(
    column: $table.calories,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbohydrates => $composableBuilder(
    column: $table.carbohydrates,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sugar => $composableBuilder(
    column: $table.sugar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sodium => $composableBuilder(
    column: $table.sodium,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get potassium => $composableBuilder(
    column: $table.potassium,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get calcium => $composableBuilder(
    column: $table.calcium,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get iron => $composableBuilder(
    column: $table.iron,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vitaminC => $composableBuilder(
    column: $table.vitaminC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cholesterol => $composableBuilder(
    column: $table.cholesterol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get transFat => $composableBuilder(
    column: $table.transFat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get zinc => $composableBuilder(
    column: $table.zinc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get phosphorus => $composableBuilder(
    column: $table.phosphorus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vitaminA => $composableBuilder(
    column: $table.vitaminA,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vitaminD => $composableBuilder(
    column: $table.vitaminD,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get folate => $composableBuilder(
    column: $table.folate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vitaminB12 => $composableBuilder(
    column: $table.vitaminB12,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConsumptionLogsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConsumptionLogsTableTable> {
  $$ConsumptionLogsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get mealType =>
      $composableBuilder(column: $table.mealType, builder: (column) => column);

  GeneratedColumn<String> get recipeId =>
      $composableBuilder(column: $table.recipeId, builder: (column) => column);

  GeneratedColumn<String> get recipeName => $composableBuilder(
    column: $table.recipeName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get servings =>
      $composableBuilder(column: $table.servings, builder: (column) => column);

  GeneratedColumn<String> get mealPlanEntryId => $composableBuilder(
    column: $table.mealPlanEntryId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get calories =>
      $composableBuilder(column: $table.calories, builder: (column) => column);

  GeneratedColumn<double> get carbohydrates => $composableBuilder(
    column: $table.carbohydrates,
    builder: (column) => column,
  );

  GeneratedColumn<double> get protein =>
      $composableBuilder(column: $table.protein, builder: (column) => column);

  GeneratedColumn<double> get fat =>
      $composableBuilder(column: $table.fat, builder: (column) => column);

  GeneratedColumn<double> get fiber =>
      $composableBuilder(column: $table.fiber, builder: (column) => column);

  GeneratedColumn<double> get sugar =>
      $composableBuilder(column: $table.sugar, builder: (column) => column);

  GeneratedColumn<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sodium =>
      $composableBuilder(column: $table.sodium, builder: (column) => column);

  GeneratedColumn<double> get potassium =>
      $composableBuilder(column: $table.potassium, builder: (column) => column);

  GeneratedColumn<double> get calcium =>
      $composableBuilder(column: $table.calcium, builder: (column) => column);

  GeneratedColumn<double> get iron =>
      $composableBuilder(column: $table.iron, builder: (column) => column);

  GeneratedColumn<double> get vitaminC =>
      $composableBuilder(column: $table.vitaminC, builder: (column) => column);

  GeneratedColumn<double> get cholesterol => $composableBuilder(
    column: $table.cholesterol,
    builder: (column) => column,
  );

  GeneratedColumn<double> get transFat =>
      $composableBuilder(column: $table.transFat, builder: (column) => column);

  GeneratedColumn<double> get zinc =>
      $composableBuilder(column: $table.zinc, builder: (column) => column);

  GeneratedColumn<double> get phosphorus => $composableBuilder(
    column: $table.phosphorus,
    builder: (column) => column,
  );

  GeneratedColumn<double> get vitaminA =>
      $composableBuilder(column: $table.vitaminA, builder: (column) => column);

  GeneratedColumn<double> get vitaminD =>
      $composableBuilder(column: $table.vitaminD, builder: (column) => column);

  GeneratedColumn<double> get folate =>
      $composableBuilder(column: $table.folate, builder: (column) => column);

  GeneratedColumn<double> get vitaminB12 => $composableBuilder(
    column: $table.vitaminB12,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);
}

class $$ConsumptionLogsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConsumptionLogsTableTable,
          ConsumptionLogsTableData,
          $$ConsumptionLogsTableTableFilterComposer,
          $$ConsumptionLogsTableTableOrderingComposer,
          $$ConsumptionLogsTableTableAnnotationComposer,
          $$ConsumptionLogsTableTableCreateCompanionBuilder,
          $$ConsumptionLogsTableTableUpdateCompanionBuilder,
          (
            ConsumptionLogsTableData,
            BaseReferences<
              _$AppDatabase,
              $ConsumptionLogsTableTable,
              ConsumptionLogsTableData
            >,
          ),
          ConsumptionLogsTableData,
          PrefetchHooks Function()
        > {
  $$ConsumptionLogsTableTableTableManager(
    _$AppDatabase db,
    $ConsumptionLogsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConsumptionLogsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConsumptionLogsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ConsumptionLogsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> mealType = const Value.absent(),
                Value<String?> recipeId = const Value.absent(),
                Value<String> recipeName = const Value.absent(),
                Value<double> servings = const Value.absent(),
                Value<String?> mealPlanEntryId = const Value.absent(),
                Value<double> calories = const Value.absent(),
                Value<double> carbohydrates = const Value.absent(),
                Value<double> protein = const Value.absent(),
                Value<double> fat = const Value.absent(),
                Value<double> fiber = const Value.absent(),
                Value<double> sugar = const Value.absent(),
                Value<double> saturatedFat = const Value.absent(),
                Value<double> sodium = const Value.absent(),
                Value<double> potassium = const Value.absent(),
                Value<double> calcium = const Value.absent(),
                Value<double> iron = const Value.absent(),
                Value<double> vitaminC = const Value.absent(),
                Value<double> cholesterol = const Value.absent(),
                Value<double> transFat = const Value.absent(),
                Value<double> zinc = const Value.absent(),
                Value<double> phosphorus = const Value.absent(),
                Value<double> vitaminA = const Value.absent(),
                Value<double> vitaminD = const Value.absent(),
                Value<double> folate = const Value.absent(),
                Value<double> vitaminB12 = const Value.absent(),
                Value<DateTime> loggedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConsumptionLogsTableCompanion(
                id: id,
                date: date,
                mealType: mealType,
                recipeId: recipeId,
                recipeName: recipeName,
                servings: servings,
                mealPlanEntryId: mealPlanEntryId,
                calories: calories,
                carbohydrates: carbohydrates,
                protein: protein,
                fat: fat,
                fiber: fiber,
                sugar: sugar,
                saturatedFat: saturatedFat,
                sodium: sodium,
                potassium: potassium,
                calcium: calcium,
                iron: iron,
                vitaminC: vitaminC,
                cholesterol: cholesterol,
                transFat: transFat,
                zinc: zinc,
                phosphorus: phosphorus,
                vitaminA: vitaminA,
                vitaminD: vitaminD,
                folate: folate,
                vitaminB12: vitaminB12,
                loggedAt: loggedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime date,
                required String mealType,
                Value<String?> recipeId = const Value.absent(),
                required String recipeName,
                Value<double> servings = const Value.absent(),
                Value<String?> mealPlanEntryId = const Value.absent(),
                Value<double> calories = const Value.absent(),
                Value<double> carbohydrates = const Value.absent(),
                Value<double> protein = const Value.absent(),
                Value<double> fat = const Value.absent(),
                Value<double> fiber = const Value.absent(),
                Value<double> sugar = const Value.absent(),
                Value<double> saturatedFat = const Value.absent(),
                Value<double> sodium = const Value.absent(),
                Value<double> potassium = const Value.absent(),
                Value<double> calcium = const Value.absent(),
                Value<double> iron = const Value.absent(),
                Value<double> vitaminC = const Value.absent(),
                Value<double> cholesterol = const Value.absent(),
                Value<double> transFat = const Value.absent(),
                Value<double> zinc = const Value.absent(),
                Value<double> phosphorus = const Value.absent(),
                Value<double> vitaminA = const Value.absent(),
                Value<double> vitaminD = const Value.absent(),
                Value<double> folate = const Value.absent(),
                Value<double> vitaminB12 = const Value.absent(),
                Value<DateTime> loggedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConsumptionLogsTableCompanion.insert(
                id: id,
                date: date,
                mealType: mealType,
                recipeId: recipeId,
                recipeName: recipeName,
                servings: servings,
                mealPlanEntryId: mealPlanEntryId,
                calories: calories,
                carbohydrates: carbohydrates,
                protein: protein,
                fat: fat,
                fiber: fiber,
                sugar: sugar,
                saturatedFat: saturatedFat,
                sodium: sodium,
                potassium: potassium,
                calcium: calcium,
                iron: iron,
                vitaminC: vitaminC,
                cholesterol: cholesterol,
                transFat: transFat,
                zinc: zinc,
                phosphorus: phosphorus,
                vitaminA: vitaminA,
                vitaminD: vitaminD,
                folate: folate,
                vitaminB12: vitaminB12,
                loggedAt: loggedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConsumptionLogsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConsumptionLogsTableTable,
      ConsumptionLogsTableData,
      $$ConsumptionLogsTableTableFilterComposer,
      $$ConsumptionLogsTableTableOrderingComposer,
      $$ConsumptionLogsTableTableAnnotationComposer,
      $$ConsumptionLogsTableTableCreateCompanionBuilder,
      $$ConsumptionLogsTableTableUpdateCompanionBuilder,
      (
        ConsumptionLogsTableData,
        BaseReferences<
          _$AppDatabase,
          $ConsumptionLogsTableTable,
          ConsumptionLogsTableData
        >,
      ),
      ConsumptionLogsTableData,
      PrefetchHooks Function()
    >;
typedef $$DiseasesTableTableCreateCompanionBuilder =
    DiseasesTableCompanion Function({
      required String key,
      required String nameKo,
      required String category,
      Value<String?> summary,
      Value<bool> hasNutrientRestrictions,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$DiseasesTableTableUpdateCompanionBuilder =
    DiseasesTableCompanion Function({
      Value<String> key,
      Value<String> nameKo,
      Value<String> category,
      Value<String?> summary,
      Value<bool> hasNutrientRestrictions,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$DiseasesTableTableFilterComposer
    extends Composer<_$AppDatabase, $DiseasesTableTable> {
  $$DiseasesTableTableFilterComposer({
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

  ColumnFilters<String> get nameKo => $composableBuilder(
    column: $table.nameKo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasNutrientRestrictions => $composableBuilder(
    column: $table.hasNutrientRestrictions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DiseasesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DiseasesTableTable> {
  $$DiseasesTableTableOrderingComposer({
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

  ColumnOrderings<String> get nameKo => $composableBuilder(
    column: $table.nameKo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasNutrientRestrictions => $composableBuilder(
    column: $table.hasNutrientRestrictions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DiseasesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiseasesTableTable> {
  $$DiseasesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get nameKo =>
      $composableBuilder(column: $table.nameKo, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<bool> get hasNutrientRestrictions => $composableBuilder(
    column: $table.hasNutrientRestrictions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$DiseasesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DiseasesTableTable,
          DiseasesTableData,
          $$DiseasesTableTableFilterComposer,
          $$DiseasesTableTableOrderingComposer,
          $$DiseasesTableTableAnnotationComposer,
          $$DiseasesTableTableCreateCompanionBuilder,
          $$DiseasesTableTableUpdateCompanionBuilder,
          (
            DiseasesTableData,
            BaseReferences<
              _$AppDatabase,
              $DiseasesTableTable,
              DiseasesTableData
            >,
          ),
          DiseasesTableData,
          PrefetchHooks Function()
        > {
  $$DiseasesTableTableTableManager(_$AppDatabase db, $DiseasesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiseasesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiseasesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiseasesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> nameKo = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> summary = const Value.absent(),
                Value<bool> hasNutrientRestrictions = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiseasesTableCompanion(
                key: key,
                nameKo: nameKo,
                category: category,
                summary: summary,
                hasNutrientRestrictions: hasNutrientRestrictions,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String nameKo,
                required String category,
                Value<String?> summary = const Value.absent(),
                Value<bool> hasNutrientRestrictions = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiseasesTableCompanion.insert(
                key: key,
                nameKo: nameKo,
                category: category,
                summary: summary,
                hasNutrientRestrictions: hasNutrientRestrictions,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DiseasesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DiseasesTableTable,
      DiseasesTableData,
      $$DiseasesTableTableFilterComposer,
      $$DiseasesTableTableOrderingComposer,
      $$DiseasesTableTableAnnotationComposer,
      $$DiseasesTableTableCreateCompanionBuilder,
      $$DiseasesTableTableUpdateCompanionBuilder,
      (
        DiseasesTableData,
        BaseReferences<_$AppDatabase, $DiseasesTableTable, DiseasesTableData>,
      ),
      DiseasesTableData,
      PrefetchHooks Function()
    >;
typedef $$AllergensTableTableCreateCompanionBuilder =
    AllergensTableCompanion Function({
      required String key,
      required String nameKo,
      required String keywordsJson,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$AllergensTableTableUpdateCompanionBuilder =
    AllergensTableCompanion Function({
      Value<String> key,
      Value<String> nameKo,
      Value<String> keywordsJson,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$AllergensTableTableFilterComposer
    extends Composer<_$AppDatabase, $AllergensTableTable> {
  $$AllergensTableTableFilterComposer({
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

  ColumnFilters<String> get nameKo => $composableBuilder(
    column: $table.nameKo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keywordsJson => $composableBuilder(
    column: $table.keywordsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AllergensTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AllergensTableTable> {
  $$AllergensTableTableOrderingComposer({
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

  ColumnOrderings<String> get nameKo => $composableBuilder(
    column: $table.nameKo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keywordsJson => $composableBuilder(
    column: $table.keywordsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AllergensTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AllergensTableTable> {
  $$AllergensTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get nameKo =>
      $composableBuilder(column: $table.nameKo, builder: (column) => column);

  GeneratedColumn<String> get keywordsJson => $composableBuilder(
    column: $table.keywordsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$AllergensTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AllergensTableTable,
          AllergensTableData,
          $$AllergensTableTableFilterComposer,
          $$AllergensTableTableOrderingComposer,
          $$AllergensTableTableAnnotationComposer,
          $$AllergensTableTableCreateCompanionBuilder,
          $$AllergensTableTableUpdateCompanionBuilder,
          (
            AllergensTableData,
            BaseReferences<
              _$AppDatabase,
              $AllergensTableTable,
              AllergensTableData
            >,
          ),
          AllergensTableData,
          PrefetchHooks Function()
        > {
  $$AllergensTableTableTableManager(
    _$AppDatabase db,
    $AllergensTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AllergensTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AllergensTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AllergensTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> nameKo = const Value.absent(),
                Value<String> keywordsJson = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AllergensTableCompanion(
                key: key,
                nameKo: nameKo,
                keywordsJson: keywordsJson,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String nameKo,
                required String keywordsJson,
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AllergensTableCompanion.insert(
                key: key,
                nameKo: nameKo,
                keywordsJson: keywordsJson,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AllergensTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AllergensTableTable,
      AllergensTableData,
      $$AllergensTableTableFilterComposer,
      $$AllergensTableTableOrderingComposer,
      $$AllergensTableTableAnnotationComposer,
      $$AllergensTableTableCreateCompanionBuilder,
      $$AllergensTableTableUpdateCompanionBuilder,
      (
        AllergensTableData,
        BaseReferences<_$AppDatabase, $AllergensTableTable, AllergensTableData>,
      ),
      AllergensTableData,
      PrefetchHooks Function()
    >;
typedef $$DietaryPreferencesTableTableCreateCompanionBuilder =
    DietaryPreferencesTableCompanion Function({
      required String key,
      required String nameKo,
      Value<String?> description,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$DietaryPreferencesTableTableUpdateCompanionBuilder =
    DietaryPreferencesTableCompanion Function({
      Value<String> key,
      Value<String> nameKo,
      Value<String?> description,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$DietaryPreferencesTableTableFilterComposer
    extends Composer<_$AppDatabase, $DietaryPreferencesTableTable> {
  $$DietaryPreferencesTableTableFilterComposer({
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

  ColumnFilters<String> get nameKo => $composableBuilder(
    column: $table.nameKo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DietaryPreferencesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DietaryPreferencesTableTable> {
  $$DietaryPreferencesTableTableOrderingComposer({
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

  ColumnOrderings<String> get nameKo => $composableBuilder(
    column: $table.nameKo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DietaryPreferencesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DietaryPreferencesTableTable> {
  $$DietaryPreferencesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get nameKo =>
      $composableBuilder(column: $table.nameKo, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$DietaryPreferencesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DietaryPreferencesTableTable,
          DietaryPreferencesTableData,
          $$DietaryPreferencesTableTableFilterComposer,
          $$DietaryPreferencesTableTableOrderingComposer,
          $$DietaryPreferencesTableTableAnnotationComposer,
          $$DietaryPreferencesTableTableCreateCompanionBuilder,
          $$DietaryPreferencesTableTableUpdateCompanionBuilder,
          (
            DietaryPreferencesTableData,
            BaseReferences<
              _$AppDatabase,
              $DietaryPreferencesTableTable,
              DietaryPreferencesTableData
            >,
          ),
          DietaryPreferencesTableData,
          PrefetchHooks Function()
        > {
  $$DietaryPreferencesTableTableTableManager(
    _$AppDatabase db,
    $DietaryPreferencesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DietaryPreferencesTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$DietaryPreferencesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DietaryPreferencesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> nameKo = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DietaryPreferencesTableCompanion(
                key: key,
                nameKo: nameKo,
                description: description,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String nameKo,
                Value<String?> description = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DietaryPreferencesTableCompanion.insert(
                key: key,
                nameKo: nameKo,
                description: description,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DietaryPreferencesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DietaryPreferencesTableTable,
      DietaryPreferencesTableData,
      $$DietaryPreferencesTableTableFilterComposer,
      $$DietaryPreferencesTableTableOrderingComposer,
      $$DietaryPreferencesTableTableAnnotationComposer,
      $$DietaryPreferencesTableTableCreateCompanionBuilder,
      $$DietaryPreferencesTableTableUpdateCompanionBuilder,
      (
        DietaryPreferencesTableData,
        BaseReferences<
          _$AppDatabase,
          $DietaryPreferencesTableTable,
          DietaryPreferencesTableData
        >,
      ),
      DietaryPreferencesTableData,
      PrefetchHooks Function()
    >;
typedef $$ReferenceDataTableTableCreateCompanionBuilder =
    ReferenceDataTableCompanion Function({
      required String type,
      required String key,
      required String nameKo,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$ReferenceDataTableTableUpdateCompanionBuilder =
    ReferenceDataTableCompanion Function({
      Value<String> type,
      Value<String> key,
      Value<String> nameKo,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$ReferenceDataTableTableFilterComposer
    extends Composer<_$AppDatabase, $ReferenceDataTableTable> {
  $$ReferenceDataTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameKo => $composableBuilder(
    column: $table.nameKo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReferenceDataTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ReferenceDataTableTable> {
  $$ReferenceDataTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameKo => $composableBuilder(
    column: $table.nameKo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReferenceDataTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReferenceDataTableTable> {
  $$ReferenceDataTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get nameKo =>
      $composableBuilder(column: $table.nameKo, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$ReferenceDataTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReferenceDataTableTable,
          ReferenceDataTableData,
          $$ReferenceDataTableTableFilterComposer,
          $$ReferenceDataTableTableOrderingComposer,
          $$ReferenceDataTableTableAnnotationComposer,
          $$ReferenceDataTableTableCreateCompanionBuilder,
          $$ReferenceDataTableTableUpdateCompanionBuilder,
          (
            ReferenceDataTableData,
            BaseReferences<
              _$AppDatabase,
              $ReferenceDataTableTable,
              ReferenceDataTableData
            >,
          ),
          ReferenceDataTableData,
          PrefetchHooks Function()
        > {
  $$ReferenceDataTableTableTableManager(
    _$AppDatabase db,
    $ReferenceDataTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReferenceDataTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReferenceDataTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReferenceDataTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> type = const Value.absent(),
                Value<String> key = const Value.absent(),
                Value<String> nameKo = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReferenceDataTableCompanion(
                type: type,
                key: key,
                nameKo: nameKo,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String type,
                required String key,
                required String nameKo,
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReferenceDataTableCompanion.insert(
                type: type,
                key: key,
                nameKo: nameKo,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReferenceDataTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReferenceDataTableTable,
      ReferenceDataTableData,
      $$ReferenceDataTableTableFilterComposer,
      $$ReferenceDataTableTableOrderingComposer,
      $$ReferenceDataTableTableAnnotationComposer,
      $$ReferenceDataTableTableCreateCompanionBuilder,
      $$ReferenceDataTableTableUpdateCompanionBuilder,
      (
        ReferenceDataTableData,
        BaseReferences<
          _$AppDatabase,
          $ReferenceDataTableTable,
          ReferenceDataTableData
        >,
      ),
      ReferenceDataTableData,
      PrefetchHooks Function()
    >;
typedef $$DiseaseNutrientLimitsTableTableCreateCompanionBuilder =
    DiseaseNutrientLimitsTableCompanion Function({
      required String diseaseKey,
      required String nutrientKey,
      required double maxValue,
      required String unit,
      Value<int> rowid,
    });
typedef $$DiseaseNutrientLimitsTableTableUpdateCompanionBuilder =
    DiseaseNutrientLimitsTableCompanion Function({
      Value<String> diseaseKey,
      Value<String> nutrientKey,
      Value<double> maxValue,
      Value<String> unit,
      Value<int> rowid,
    });

class $$DiseaseNutrientLimitsTableTableFilterComposer
    extends Composer<_$AppDatabase, $DiseaseNutrientLimitsTableTable> {
  $$DiseaseNutrientLimitsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get diseaseKey => $composableBuilder(
    column: $table.diseaseKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nutrientKey => $composableBuilder(
    column: $table.nutrientKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxValue => $composableBuilder(
    column: $table.maxValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DiseaseNutrientLimitsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DiseaseNutrientLimitsTableTable> {
  $$DiseaseNutrientLimitsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get diseaseKey => $composableBuilder(
    column: $table.diseaseKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nutrientKey => $composableBuilder(
    column: $table.nutrientKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxValue => $composableBuilder(
    column: $table.maxValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DiseaseNutrientLimitsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiseaseNutrientLimitsTableTable> {
  $$DiseaseNutrientLimitsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get diseaseKey => $composableBuilder(
    column: $table.diseaseKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nutrientKey => $composableBuilder(
    column: $table.nutrientKey,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxValue =>
      $composableBuilder(column: $table.maxValue, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);
}

class $$DiseaseNutrientLimitsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DiseaseNutrientLimitsTableTable,
          DiseaseNutrientLimitsTableData,
          $$DiseaseNutrientLimitsTableTableFilterComposer,
          $$DiseaseNutrientLimitsTableTableOrderingComposer,
          $$DiseaseNutrientLimitsTableTableAnnotationComposer,
          $$DiseaseNutrientLimitsTableTableCreateCompanionBuilder,
          $$DiseaseNutrientLimitsTableTableUpdateCompanionBuilder,
          (
            DiseaseNutrientLimitsTableData,
            BaseReferences<
              _$AppDatabase,
              $DiseaseNutrientLimitsTableTable,
              DiseaseNutrientLimitsTableData
            >,
          ),
          DiseaseNutrientLimitsTableData,
          PrefetchHooks Function()
        > {
  $$DiseaseNutrientLimitsTableTableTableManager(
    _$AppDatabase db,
    $DiseaseNutrientLimitsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiseaseNutrientLimitsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$DiseaseNutrientLimitsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DiseaseNutrientLimitsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> diseaseKey = const Value.absent(),
                Value<String> nutrientKey = const Value.absent(),
                Value<double> maxValue = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiseaseNutrientLimitsTableCompanion(
                diseaseKey: diseaseKey,
                nutrientKey: nutrientKey,
                maxValue: maxValue,
                unit: unit,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String diseaseKey,
                required String nutrientKey,
                required double maxValue,
                required String unit,
                Value<int> rowid = const Value.absent(),
              }) => DiseaseNutrientLimitsTableCompanion.insert(
                diseaseKey: diseaseKey,
                nutrientKey: nutrientKey,
                maxValue: maxValue,
                unit: unit,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DiseaseNutrientLimitsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DiseaseNutrientLimitsTableTable,
      DiseaseNutrientLimitsTableData,
      $$DiseaseNutrientLimitsTableTableFilterComposer,
      $$DiseaseNutrientLimitsTableTableOrderingComposer,
      $$DiseaseNutrientLimitsTableTableAnnotationComposer,
      $$DiseaseNutrientLimitsTableTableCreateCompanionBuilder,
      $$DiseaseNutrientLimitsTableTableUpdateCompanionBuilder,
      (
        DiseaseNutrientLimitsTableData,
        BaseReferences<
          _$AppDatabase,
          $DiseaseNutrientLimitsTableTable,
          DiseaseNutrientLimitsTableData
        >,
      ),
      DiseaseNutrientLimitsTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$IngredientsTableTableTableManager get ingredientsTable =>
      $$IngredientsTableTableTableManager(_db, _db.ingredientsTable);
  $$FridgeItemsTableTableTableManager get fridgeItemsTable =>
      $$FridgeItemsTableTableTableManager(_db, _db.fridgeItemsTable);
  $$FridgeLeftoversTableTableTableManager get fridgeLeftoversTable =>
      $$FridgeLeftoversTableTableTableManager(_db, _db.fridgeLeftoversTable);
  $$RecipesTableTableTableManager get recipesTable =>
      $$RecipesTableTableTableManager(_db, _db.recipesTable);
  $$RecipeIngredientsTableTableTableManager get recipeIngredientsTable =>
      $$RecipeIngredientsTableTableTableManager(
        _db,
        _db.recipeIngredientsTable,
      );
  $$NutritionInfoTableTableTableManager get nutritionInfoTable =>
      $$NutritionInfoTableTableTableManager(_db, _db.nutritionInfoTable);
  $$MealPlansTableTableTableManager get mealPlansTable =>
      $$MealPlansTableTableTableManager(_db, _db.mealPlansTable);
  $$MealPlanEntriesTableTableTableManager get mealPlanEntriesTable =>
      $$MealPlanEntriesTableTableTableManager(_db, _db.mealPlanEntriesTable);
  $$HealthProfilesTableTableTableManager get healthProfilesTable =>
      $$HealthProfilesTableTableTableManager(_db, _db.healthProfilesTable);
  $$HealthRestrictionsTableTableTableManager get healthRestrictionsTable =>
      $$HealthRestrictionsTableTableTableManager(
        _db,
        _db.healthRestrictionsTable,
      );
  $$UserNutritionGoalsTableTableTableManager get userNutritionGoalsTable =>
      $$UserNutritionGoalsTableTableTableManager(
        _db,
        _db.userNutritionGoalsTable,
      );
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db, _db.usersTable);
  $$IngredientPricesTableTableTableManager get ingredientPricesTable =>
      $$IngredientPricesTableTableTableManager(_db, _db.ingredientPricesTable);
  $$ConsumptionLogsTableTableTableManager get consumptionLogsTable =>
      $$ConsumptionLogsTableTableTableManager(_db, _db.consumptionLogsTable);
  $$DiseasesTableTableTableManager get diseasesTable =>
      $$DiseasesTableTableTableManager(_db, _db.diseasesTable);
  $$AllergensTableTableTableManager get allergensTable =>
      $$AllergensTableTableTableManager(_db, _db.allergensTable);
  $$DietaryPreferencesTableTableTableManager get dietaryPreferencesTable =>
      $$DietaryPreferencesTableTableTableManager(
        _db,
        _db.dietaryPreferencesTable,
      );
  $$ReferenceDataTableTableTableManager get referenceDataTable =>
      $$ReferenceDataTableTableTableManager(_db, _db.referenceDataTable);
  $$DiseaseNutrientLimitsTableTableTableManager
  get diseaseNutrientLimitsTable =>
      $$DiseaseNutrientLimitsTableTableTableManager(
        _db,
        _db.diseaseNutrientLimitsTable,
      );
}
