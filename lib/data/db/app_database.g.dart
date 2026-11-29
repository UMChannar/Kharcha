// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ExpenseCategoriesTable extends ExpenseCategories
    with TableInfo<$ExpenseCategoriesTable, ExpenseCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpenseCategoriesTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 40,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _iconKeyMeta = const VerificationMeta(
    'iconKey',
  );
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
    'icon_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paletteIndexMeta = const VerificationMeta(
    'paletteIndex',
  );
  @override
  late final GeneratedColumn<int> paletteIndex = GeneratedColumn<int>(
    'palette_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    iconKey,
    paletteIndex,
    sortOrder,
    archived,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expense_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExpenseCategory> instance, {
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
    if (data.containsKey('icon_key')) {
      context.handle(
        _iconKeyMeta,
        iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_iconKeyMeta);
    }
    if (data.containsKey('palette_index')) {
      context.handle(
        _paletteIndexMeta,
        paletteIndex.isAcceptableOrUnknown(
          data['palette_index']!,
          _paletteIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paletteIndexMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExpenseCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpenseCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      iconKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_key'],
      )!,
      paletteIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}palette_index'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
    );
  }

  @override
  $ExpenseCategoriesTable createAlias(String alias) {
    return $ExpenseCategoriesTable(attachedDatabase, alias);
  }
}

class ExpenseCategory extends DataClass implements Insertable<ExpenseCategory> {
  final int id;
  final String name;
  final String iconKey;
  final int paletteIndex;
  final int sortOrder;
  final bool archived;
  const ExpenseCategory({
    required this.id,
    required this.name,
    required this.iconKey,
    required this.paletteIndex,
    required this.sortOrder,
    required this.archived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['icon_key'] = Variable<String>(iconKey);
    map['palette_index'] = Variable<int>(paletteIndex);
    map['sort_order'] = Variable<int>(sortOrder);
    map['archived'] = Variable<bool>(archived);
    return map;
  }

  ExpenseCategoriesCompanion toCompanion(bool nullToAbsent) {
    return ExpenseCategoriesCompanion(
      id: Value(id),
      name: Value(name),
      iconKey: Value(iconKey),
      paletteIndex: Value(paletteIndex),
      sortOrder: Value(sortOrder),
      archived: Value(archived),
    );
  }

  factory ExpenseCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpenseCategory(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      paletteIndex: serializer.fromJson<int>(json['paletteIndex']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      archived: serializer.fromJson<bool>(json['archived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'iconKey': serializer.toJson<String>(iconKey),
      'paletteIndex': serializer.toJson<int>(paletteIndex),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'archived': serializer.toJson<bool>(archived),
    };
  }

  ExpenseCategory copyWith({
    int? id,
    String? name,
    String? iconKey,
    int? paletteIndex,
    int? sortOrder,
    bool? archived,
  }) => ExpenseCategory(
    id: id ?? this.id,
    name: name ?? this.name,
    iconKey: iconKey ?? this.iconKey,
    paletteIndex: paletteIndex ?? this.paletteIndex,
    sortOrder: sortOrder ?? this.sortOrder,
    archived: archived ?? this.archived,
  );
  ExpenseCategory copyWithCompanion(ExpenseCategoriesCompanion data) {
    return ExpenseCategory(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      paletteIndex: data.paletteIndex.present
          ? data.paletteIndex.value
          : this.paletteIndex,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      archived: data.archived.present ? data.archived.value : this.archived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseCategory(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('iconKey: $iconKey, ')
          ..write('paletteIndex: $paletteIndex, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, iconKey, paletteIndex, sortOrder, archived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpenseCategory &&
          other.id == this.id &&
          other.name == this.name &&
          other.iconKey == this.iconKey &&
          other.paletteIndex == this.paletteIndex &&
          other.sortOrder == this.sortOrder &&
          other.archived == this.archived);
}

class ExpenseCategoriesCompanion extends UpdateCompanion<ExpenseCategory> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> iconKey;
  final Value<int> paletteIndex;
  final Value<int> sortOrder;
  final Value<bool> archived;
  const ExpenseCategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.paletteIndex = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.archived = const Value.absent(),
  });
  ExpenseCategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String iconKey,
    required int paletteIndex,
    required int sortOrder,
    this.archived = const Value.absent(),
  }) : name = Value(name),
       iconKey = Value(iconKey),
       paletteIndex = Value(paletteIndex),
       sortOrder = Value(sortOrder);
  static Insertable<ExpenseCategory> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? iconKey,
    Expression<int>? paletteIndex,
    Expression<int>? sortOrder,
    Expression<bool>? archived,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (iconKey != null) 'icon_key': iconKey,
      if (paletteIndex != null) 'palette_index': paletteIndex,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (archived != null) 'archived': archived,
    });
  }

  ExpenseCategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? iconKey,
    Value<int>? paletteIndex,
    Value<int>? sortOrder,
    Value<bool>? archived,
  }) {
    return ExpenseCategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      iconKey: iconKey ?? this.iconKey,
      paletteIndex: paletteIndex ?? this.paletteIndex,
      sortOrder: sortOrder ?? this.sortOrder,
      archived: archived ?? this.archived,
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
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (paletteIndex.present) {
      map['palette_index'] = Variable<int>(paletteIndex.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('iconKey: $iconKey, ')
          ..write('paletteIndex: $paletteIndex, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }
}

class $SalaryRunsTable extends SalaryRuns
    with TableInfo<$SalaryRunsTable, SalaryRun> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalaryRunsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    check: () => ComparableExpr(year).isBetweenValues(2000, 2100),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
    'month',
    aliasedName,
    false,
    check: () => ComparableExpr(month).isBetweenValues(1, 12),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SalaryRunStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SalaryRunStatus>($SalaryRunsTable.$converterstatus);
  static const VerificationMeta _salaryPaisaMeta = const VerificationMeta(
    'salaryPaisa',
  );
  @override
  late final GeneratedColumn<int> salaryPaisa = GeneratedColumn<int>(
    'salary_paisa',
    aliasedName,
    true,
    check: () => ComparableExpr(salaryPaisa).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _processedAtMeta = const VerificationMeta(
    'processedAt',
  );
  @override
  late final GeneratedColumn<DateTime> processedAt = GeneratedColumn<DateTime>(
    'processed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    year,
    month,
    status,
    salaryPaisa,
    processedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'salary_runs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SalaryRun> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('salary_paisa')) {
      context.handle(
        _salaryPaisaMeta,
        salaryPaisa.isAcceptableOrUnknown(
          data['salary_paisa']!,
          _salaryPaisaMeta,
        ),
      );
    }
    if (data.containsKey('processed_at')) {
      context.handle(
        _processedAtMeta,
        processedAt.isAcceptableOrUnknown(
          data['processed_at']!,
          _processedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {year, month},
  ];
  @override
  SalaryRun map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalaryRun(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month'],
      )!,
      status: $SalaryRunsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      salaryPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}salary_paisa'],
      ),
      processedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}processed_at'],
      )!,
    );
  }

  @override
  $SalaryRunsTable createAlias(String alias) {
    return $SalaryRunsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SalaryRunStatus, String, String> $converterstatus =
      const EnumNameConverter<SalaryRunStatus>(SalaryRunStatus.values);
}

class SalaryRun extends DataClass implements Insertable<SalaryRun> {
  final int id;
  final int year;
  final int month;
  final SalaryRunStatus status;
  final int? salaryPaisa;
  final DateTime processedAt;
  const SalaryRun({
    required this.id,
    required this.year,
    required this.month,
    required this.status,
    this.salaryPaisa,
    required this.processedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['year'] = Variable<int>(year);
    map['month'] = Variable<int>(month);
    {
      map['status'] = Variable<String>(
        $SalaryRunsTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || salaryPaisa != null) {
      map['salary_paisa'] = Variable<int>(salaryPaisa);
    }
    map['processed_at'] = Variable<DateTime>(processedAt);
    return map;
  }

  SalaryRunsCompanion toCompanion(bool nullToAbsent) {
    return SalaryRunsCompanion(
      id: Value(id),
      year: Value(year),
      month: Value(month),
      status: Value(status),
      salaryPaisa: salaryPaisa == null && nullToAbsent
          ? const Value.absent()
          : Value(salaryPaisa),
      processedAt: Value(processedAt),
    );
  }

  factory SalaryRun.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SalaryRun(
      id: serializer.fromJson<int>(json['id']),
      year: serializer.fromJson<int>(json['year']),
      month: serializer.fromJson<int>(json['month']),
      status: $SalaryRunsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      salaryPaisa: serializer.fromJson<int?>(json['salaryPaisa']),
      processedAt: serializer.fromJson<DateTime>(json['processedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'year': serializer.toJson<int>(year),
      'month': serializer.toJson<int>(month),
      'status': serializer.toJson<String>(
        $SalaryRunsTable.$converterstatus.toJson(status),
      ),
      'salaryPaisa': serializer.toJson<int?>(salaryPaisa),
      'processedAt': serializer.toJson<DateTime>(processedAt),
    };
  }

  SalaryRun copyWith({
    int? id,
    int? year,
    int? month,
    SalaryRunStatus? status,
    Value<int?> salaryPaisa = const Value.absent(),
    DateTime? processedAt,
  }) => SalaryRun(
    id: id ?? this.id,
    year: year ?? this.year,
    month: month ?? this.month,
    status: status ?? this.status,
    salaryPaisa: salaryPaisa.present ? salaryPaisa.value : this.salaryPaisa,
    processedAt: processedAt ?? this.processedAt,
  );
  SalaryRun copyWithCompanion(SalaryRunsCompanion data) {
    return SalaryRun(
      id: data.id.present ? data.id.value : this.id,
      year: data.year.present ? data.year.value : this.year,
      month: data.month.present ? data.month.value : this.month,
      status: data.status.present ? data.status.value : this.status,
      salaryPaisa: data.salaryPaisa.present
          ? data.salaryPaisa.value
          : this.salaryPaisa,
      processedAt: data.processedAt.present
          ? data.processedAt.value
          : this.processedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SalaryRun(')
          ..write('id: $id, ')
          ..write('year: $year, ')
          ..write('month: $month, ')
          ..write('status: $status, ')
          ..write('salaryPaisa: $salaryPaisa, ')
          ..write('processedAt: $processedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, year, month, status, salaryPaisa, processedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SalaryRun &&
          other.id == this.id &&
          other.year == this.year &&
          other.month == this.month &&
          other.status == this.status &&
          other.salaryPaisa == this.salaryPaisa &&
          other.processedAt == this.processedAt);
}

class SalaryRunsCompanion extends UpdateCompanion<SalaryRun> {
  final Value<int> id;
  final Value<int> year;
  final Value<int> month;
  final Value<SalaryRunStatus> status;
  final Value<int?> salaryPaisa;
  final Value<DateTime> processedAt;
  const SalaryRunsCompanion({
    this.id = const Value.absent(),
    this.year = const Value.absent(),
    this.month = const Value.absent(),
    this.status = const Value.absent(),
    this.salaryPaisa = const Value.absent(),
    this.processedAt = const Value.absent(),
  });
  SalaryRunsCompanion.insert({
    this.id = const Value.absent(),
    required int year,
    required int month,
    required SalaryRunStatus status,
    this.salaryPaisa = const Value.absent(),
    this.processedAt = const Value.absent(),
  }) : year = Value(year),
       month = Value(month),
       status = Value(status);
  static Insertable<SalaryRun> custom({
    Expression<int>? id,
    Expression<int>? year,
    Expression<int>? month,
    Expression<String>? status,
    Expression<int>? salaryPaisa,
    Expression<DateTime>? processedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (year != null) 'year': year,
      if (month != null) 'month': month,
      if (status != null) 'status': status,
      if (salaryPaisa != null) 'salary_paisa': salaryPaisa,
      if (processedAt != null) 'processed_at': processedAt,
    });
  }

  SalaryRunsCompanion copyWith({
    Value<int>? id,
    Value<int>? year,
    Value<int>? month,
    Value<SalaryRunStatus>? status,
    Value<int?>? salaryPaisa,
    Value<DateTime>? processedAt,
  }) {
    return SalaryRunsCompanion(
      id: id ?? this.id,
      year: year ?? this.year,
      month: month ?? this.month,
      status: status ?? this.status,
      salaryPaisa: salaryPaisa ?? this.salaryPaisa,
      processedAt: processedAt ?? this.processedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $SalaryRunsTable.$converterstatus.toSql(status.value),
      );
    }
    if (salaryPaisa.present) {
      map['salary_paisa'] = Variable<int>(salaryPaisa.value);
    }
    if (processedAt.present) {
      map['processed_at'] = Variable<DateTime>(processedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalaryRunsCompanion(')
          ..write('id: $id, ')
          ..write('year: $year, ')
          ..write('month: $month, ')
          ..write('status: $status, ')
          ..write('salaryPaisa: $salaryPaisa, ')
          ..write('processedAt: $processedAt')
          ..write(')'))
        .toString();
  }
}

class $ExpensesTable extends Expenses with TableInfo<$ExpensesTable, Expense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpensesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _amountPaisaMeta = const VerificationMeta(
    'amountPaisa',
  );
  @override
  late final GeneratedColumn<int> amountPaisa = GeneratedColumn<int>(
    'amount_paisa',
    aliasedName,
    false,
    check: () => ComparableExpr(amountPaisa).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES expense_categories (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> spentOn =
      GeneratedColumn<int>(
        'spent_on',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ExpensesTable.$converterspentOn);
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
  static const VerificationMeta _salaryRunIdMeta = const VerificationMeta(
    'salaryRunId',
  );
  @override
  late final GeneratedColumn<int> salaryRunId = GeneratedColumn<int>(
    'salary_run_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES salary_runs (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    amountPaisa,
    categoryId,
    note,
    spentOn,
    createdAt,
    salaryRunId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<Expense> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('amount_paisa')) {
      context.handle(
        _amountPaisaMeta,
        amountPaisa.isAcceptableOrUnknown(
          data['amount_paisa']!,
          _amountPaisaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaisaMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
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
    }
    if (data.containsKey('salary_run_id')) {
      context.handle(
        _salaryRunIdMeta,
        salaryRunId.isAcceptableOrUnknown(
          data['salary_run_id']!,
          _salaryRunIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Expense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Expense(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      amountPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paisa'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      spentOn: $ExpensesTable.$converterspentOn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}spent_on'],
        )!,
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      salaryRunId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}salary_run_id'],
      ),
    );
  }

  @override
  $ExpensesTable createAlias(String alias) {
    return $ExpensesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterspentOn =
      const DateOnlyConverter();
}

class Expense extends DataClass implements Insertable<Expense> {
  final int id;
  final int amountPaisa;
  final int categoryId;
  final String? note;
  final DateTime spentOn;
  final DateTime createdAt;
  final int? salaryRunId;
  const Expense({
    required this.id,
    required this.amountPaisa,
    required this.categoryId,
    this.note,
    required this.spentOn,
    required this.createdAt,
    this.salaryRunId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['amount_paisa'] = Variable<int>(amountPaisa);
    map['category_id'] = Variable<int>(categoryId);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    {
      map['spent_on'] = Variable<int>(
        $ExpensesTable.$converterspentOn.toSql(spentOn),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || salaryRunId != null) {
      map['salary_run_id'] = Variable<int>(salaryRunId);
    }
    return map;
  }

  ExpensesCompanion toCompanion(bool nullToAbsent) {
    return ExpensesCompanion(
      id: Value(id),
      amountPaisa: Value(amountPaisa),
      categoryId: Value(categoryId),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      spentOn: Value(spentOn),
      createdAt: Value(createdAt),
      salaryRunId: salaryRunId == null && nullToAbsent
          ? const Value.absent()
          : Value(salaryRunId),
    );
  }

  factory Expense.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Expense(
      id: serializer.fromJson<int>(json['id']),
      amountPaisa: serializer.fromJson<int>(json['amountPaisa']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      note: serializer.fromJson<String?>(json['note']),
      spentOn: serializer.fromJson<DateTime>(json['spentOn']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      salaryRunId: serializer.fromJson<int?>(json['salaryRunId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'amountPaisa': serializer.toJson<int>(amountPaisa),
      'categoryId': serializer.toJson<int>(categoryId),
      'note': serializer.toJson<String?>(note),
      'spentOn': serializer.toJson<DateTime>(spentOn),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'salaryRunId': serializer.toJson<int?>(salaryRunId),
    };
  }

  Expense copyWith({
    int? id,
    int? amountPaisa,
    int? categoryId,
    Value<String?> note = const Value.absent(),
    DateTime? spentOn,
    DateTime? createdAt,
    Value<int?> salaryRunId = const Value.absent(),
  }) => Expense(
    id: id ?? this.id,
    amountPaisa: amountPaisa ?? this.amountPaisa,
    categoryId: categoryId ?? this.categoryId,
    note: note.present ? note.value : this.note,
    spentOn: spentOn ?? this.spentOn,
    createdAt: createdAt ?? this.createdAt,
    salaryRunId: salaryRunId.present ? salaryRunId.value : this.salaryRunId,
  );
  Expense copyWithCompanion(ExpensesCompanion data) {
    return Expense(
      id: data.id.present ? data.id.value : this.id,
      amountPaisa: data.amountPaisa.present
          ? data.amountPaisa.value
          : this.amountPaisa,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      note: data.note.present ? data.note.value : this.note,
      spentOn: data.spentOn.present ? data.spentOn.value : this.spentOn,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      salaryRunId: data.salaryRunId.present
          ? data.salaryRunId.value
          : this.salaryRunId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Expense(')
          ..write('id: $id, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('categoryId: $categoryId, ')
          ..write('note: $note, ')
          ..write('spentOn: $spentOn, ')
          ..write('createdAt: $createdAt, ')
          ..write('salaryRunId: $salaryRunId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    amountPaisa,
    categoryId,
    note,
    spentOn,
    createdAt,
    salaryRunId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Expense &&
          other.id == this.id &&
          other.amountPaisa == this.amountPaisa &&
          other.categoryId == this.categoryId &&
          other.note == this.note &&
          other.spentOn == this.spentOn &&
          other.createdAt == this.createdAt &&
          other.salaryRunId == this.salaryRunId);
}

class ExpensesCompanion extends UpdateCompanion<Expense> {
  final Value<int> id;
  final Value<int> amountPaisa;
  final Value<int> categoryId;
  final Value<String?> note;
  final Value<DateTime> spentOn;
  final Value<DateTime> createdAt;
  final Value<int?> salaryRunId;
  const ExpensesCompanion({
    this.id = const Value.absent(),
    this.amountPaisa = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.note = const Value.absent(),
    this.spentOn = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.salaryRunId = const Value.absent(),
  });
  ExpensesCompanion.insert({
    this.id = const Value.absent(),
    required int amountPaisa,
    required int categoryId,
    this.note = const Value.absent(),
    required DateTime spentOn,
    this.createdAt = const Value.absent(),
    this.salaryRunId = const Value.absent(),
  }) : amountPaisa = Value(amountPaisa),
       categoryId = Value(categoryId),
       spentOn = Value(spentOn);
  static Insertable<Expense> custom({
    Expression<int>? id,
    Expression<int>? amountPaisa,
    Expression<int>? categoryId,
    Expression<String>? note,
    Expression<int>? spentOn,
    Expression<DateTime>? createdAt,
    Expression<int>? salaryRunId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (amountPaisa != null) 'amount_paisa': amountPaisa,
      if (categoryId != null) 'category_id': categoryId,
      if (note != null) 'note': note,
      if (spentOn != null) 'spent_on': spentOn,
      if (createdAt != null) 'created_at': createdAt,
      if (salaryRunId != null) 'salary_run_id': salaryRunId,
    });
  }

  ExpensesCompanion copyWith({
    Value<int>? id,
    Value<int>? amountPaisa,
    Value<int>? categoryId,
    Value<String?>? note,
    Value<DateTime>? spentOn,
    Value<DateTime>? createdAt,
    Value<int?>? salaryRunId,
  }) {
    return ExpensesCompanion(
      id: id ?? this.id,
      amountPaisa: amountPaisa ?? this.amountPaisa,
      categoryId: categoryId ?? this.categoryId,
      note: note ?? this.note,
      spentOn: spentOn ?? this.spentOn,
      createdAt: createdAt ?? this.createdAt,
      salaryRunId: salaryRunId ?? this.salaryRunId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (amountPaisa.present) {
      map['amount_paisa'] = Variable<int>(amountPaisa.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (spentOn.present) {
      map['spent_on'] = Variable<int>(
        $ExpensesTable.$converterspentOn.toSql(spentOn.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (salaryRunId.present) {
      map['salary_run_id'] = Variable<int>(salaryRunId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpensesCompanion(')
          ..write('id: $id, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('categoryId: $categoryId, ')
          ..write('note: $note, ')
          ..write('spentOn: $spentOn, ')
          ..write('createdAt: $createdAt, ')
          ..write('salaryRunId: $salaryRunId')
          ..write(')'))
        .toString();
  }
}

class $SavingsAccountsTable extends SavingsAccounts
    with TableInfo<$SavingsAccountsTable, SavingsAccount> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavingsAccountsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 40,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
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
    isDefault,
    archived,
    sortOrder,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'savings_accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavingsAccount> instance, {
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
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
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
  SavingsAccount map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavingsAccount(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SavingsAccountsTable createAlias(String alias) {
    return $SavingsAccountsTable(attachedDatabase, alias);
  }
}

class SavingsAccount extends DataClass implements Insertable<SavingsAccount> {
  final int id;
  final String name;
  final bool isDefault;
  final bool archived;
  final int sortOrder;
  final DateTime createdAt;
  const SavingsAccount({
    required this.id,
    required this.name,
    required this.isDefault,
    required this.archived,
    required this.sortOrder,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['is_default'] = Variable<bool>(isDefault);
    map['archived'] = Variable<bool>(archived);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SavingsAccountsCompanion toCompanion(bool nullToAbsent) {
    return SavingsAccountsCompanion(
      id: Value(id),
      name: Value(name),
      isDefault: Value(isDefault),
      archived: Value(archived),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
    );
  }

  factory SavingsAccount.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavingsAccount(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      archived: serializer.fromJson<bool>(json['archived']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'isDefault': serializer.toJson<bool>(isDefault),
      'archived': serializer.toJson<bool>(archived),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SavingsAccount copyWith({
    int? id,
    String? name,
    bool? isDefault,
    bool? archived,
    int? sortOrder,
    DateTime? createdAt,
  }) => SavingsAccount(
    id: id ?? this.id,
    name: name ?? this.name,
    isDefault: isDefault ?? this.isDefault,
    archived: archived ?? this.archived,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
  );
  SavingsAccount copyWithCompanion(SavingsAccountsCompanion data) {
    return SavingsAccount(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      archived: data.archived.present ? data.archived.value : this.archived,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavingsAccount(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isDefault: $isDefault, ')
          ..write('archived: $archived, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, isDefault, archived, sortOrder, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavingsAccount &&
          other.id == this.id &&
          other.name == this.name &&
          other.isDefault == this.isDefault &&
          other.archived == this.archived &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt);
}

class SavingsAccountsCompanion extends UpdateCompanion<SavingsAccount> {
  final Value<int> id;
  final Value<String> name;
  final Value<bool> isDefault;
  final Value<bool> archived;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  const SavingsAccountsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.archived = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SavingsAccountsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.isDefault = const Value.absent(),
    this.archived = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<SavingsAccount> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<bool>? isDefault,
    Expression<bool>? archived,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isDefault != null) 'is_default': isDefault,
      if (archived != null) 'archived': archived,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SavingsAccountsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<bool>? isDefault,
    Value<bool>? archived,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
  }) {
    return SavingsAccountsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isDefault: isDefault ?? this.isDefault,
      archived: archived ?? this.archived,
      sortOrder: sortOrder ?? this.sortOrder,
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
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavingsAccountsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isDefault: $isDefault, ')
          ..write('archived: $archived, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SavingsEntriesTable extends SavingsEntries
    with TableInfo<$SavingsEntriesTable, SavingsEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavingsEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES savings_accounts (id) ON DELETE RESTRICT',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<SavingsEntryKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SavingsEntryKind>($SavingsEntriesTable.$converterkind);
  static const VerificationMeta _amountPaisaMeta = const VerificationMeta(
    'amountPaisa',
  );
  @override
  late final GeneratedColumn<int> amountPaisa = GeneratedColumn<int>(
    'amount_paisa',
    aliasedName,
    false,
    check: () => ComparableExpr(amountPaisa).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> entryDate =
      GeneratedColumn<int>(
        'entry_date',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($SavingsEntriesTable.$converterentryDate);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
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
  static const VerificationMeta _salaryRunIdMeta = const VerificationMeta(
    'salaryRunId',
  );
  @override
  late final GeneratedColumn<int> salaryRunId = GeneratedColumn<int>(
    'salary_run_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES salary_runs (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    accountId,
    kind,
    amountPaisa,
    entryDate,
    note,
    createdAt,
    salaryRunId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'savings_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavingsEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('amount_paisa')) {
      context.handle(
        _amountPaisaMeta,
        amountPaisa.isAcceptableOrUnknown(
          data['amount_paisa']!,
          _amountPaisaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaisaMeta);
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
    }
    if (data.containsKey('salary_run_id')) {
      context.handle(
        _salaryRunIdMeta,
        salaryRunId.isAcceptableOrUnknown(
          data['salary_run_id']!,
          _salaryRunIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavingsEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavingsEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      kind: $SavingsEntriesTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      amountPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paisa'],
      )!,
      entryDate: $SavingsEntriesTable.$converterentryDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}entry_date'],
        )!,
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      salaryRunId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}salary_run_id'],
      ),
    );
  }

  @override
  $SavingsEntriesTable createAlias(String alias) {
    return $SavingsEntriesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SavingsEntryKind, String, String> $converterkind =
      const EnumNameConverter<SavingsEntryKind>(SavingsEntryKind.values);
  static TypeConverter<DateTime, int> $converterentryDate =
      const DateOnlyConverter();
}

class SavingsEntry extends DataClass implements Insertable<SavingsEntry> {
  final int id;
  final int accountId;
  final SavingsEntryKind kind;
  final int amountPaisa;
  final DateTime entryDate;
  final String? note;
  final DateTime createdAt;
  final int? salaryRunId;
  const SavingsEntry({
    required this.id,
    required this.accountId,
    required this.kind,
    required this.amountPaisa,
    required this.entryDate,
    this.note,
    required this.createdAt,
    this.salaryRunId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['account_id'] = Variable<int>(accountId);
    {
      map['kind'] = Variable<String>(
        $SavingsEntriesTable.$converterkind.toSql(kind),
      );
    }
    map['amount_paisa'] = Variable<int>(amountPaisa);
    {
      map['entry_date'] = Variable<int>(
        $SavingsEntriesTable.$converterentryDate.toSql(entryDate),
      );
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || salaryRunId != null) {
      map['salary_run_id'] = Variable<int>(salaryRunId);
    }
    return map;
  }

  SavingsEntriesCompanion toCompanion(bool nullToAbsent) {
    return SavingsEntriesCompanion(
      id: Value(id),
      accountId: Value(accountId),
      kind: Value(kind),
      amountPaisa: Value(amountPaisa),
      entryDate: Value(entryDate),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      salaryRunId: salaryRunId == null && nullToAbsent
          ? const Value.absent()
          : Value(salaryRunId),
    );
  }

  factory SavingsEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavingsEntry(
      id: serializer.fromJson<int>(json['id']),
      accountId: serializer.fromJson<int>(json['accountId']),
      kind: $SavingsEntriesTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      amountPaisa: serializer.fromJson<int>(json['amountPaisa']),
      entryDate: serializer.fromJson<DateTime>(json['entryDate']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      salaryRunId: serializer.fromJson<int?>(json['salaryRunId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'accountId': serializer.toJson<int>(accountId),
      'kind': serializer.toJson<String>(
        $SavingsEntriesTable.$converterkind.toJson(kind),
      ),
      'amountPaisa': serializer.toJson<int>(amountPaisa),
      'entryDate': serializer.toJson<DateTime>(entryDate),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'salaryRunId': serializer.toJson<int?>(salaryRunId),
    };
  }

  SavingsEntry copyWith({
    int? id,
    int? accountId,
    SavingsEntryKind? kind,
    int? amountPaisa,
    DateTime? entryDate,
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
    Value<int?> salaryRunId = const Value.absent(),
  }) => SavingsEntry(
    id: id ?? this.id,
    accountId: accountId ?? this.accountId,
    kind: kind ?? this.kind,
    amountPaisa: amountPaisa ?? this.amountPaisa,
    entryDate: entryDate ?? this.entryDate,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    salaryRunId: salaryRunId.present ? salaryRunId.value : this.salaryRunId,
  );
  SavingsEntry copyWithCompanion(SavingsEntriesCompanion data) {
    return SavingsEntry(
      id: data.id.present ? data.id.value : this.id,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      kind: data.kind.present ? data.kind.value : this.kind,
      amountPaisa: data.amountPaisa.present
          ? data.amountPaisa.value
          : this.amountPaisa,
      entryDate: data.entryDate.present ? data.entryDate.value : this.entryDate,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      salaryRunId: data.salaryRunId.present
          ? data.salaryRunId.value
          : this.salaryRunId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavingsEntry(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('kind: $kind, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('entryDate: $entryDate, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('salaryRunId: $salaryRunId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    accountId,
    kind,
    amountPaisa,
    entryDate,
    note,
    createdAt,
    salaryRunId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavingsEntry &&
          other.id == this.id &&
          other.accountId == this.accountId &&
          other.kind == this.kind &&
          other.amountPaisa == this.amountPaisa &&
          other.entryDate == this.entryDate &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.salaryRunId == this.salaryRunId);
}

class SavingsEntriesCompanion extends UpdateCompanion<SavingsEntry> {
  final Value<int> id;
  final Value<int> accountId;
  final Value<SavingsEntryKind> kind;
  final Value<int> amountPaisa;
  final Value<DateTime> entryDate;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<int?> salaryRunId;
  const SavingsEntriesCompanion({
    this.id = const Value.absent(),
    this.accountId = const Value.absent(),
    this.kind = const Value.absent(),
    this.amountPaisa = const Value.absent(),
    this.entryDate = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.salaryRunId = const Value.absent(),
  });
  SavingsEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int accountId,
    required SavingsEntryKind kind,
    required int amountPaisa,
    required DateTime entryDate,
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.salaryRunId = const Value.absent(),
  }) : accountId = Value(accountId),
       kind = Value(kind),
       amountPaisa = Value(amountPaisa),
       entryDate = Value(entryDate);
  static Insertable<SavingsEntry> custom({
    Expression<int>? id,
    Expression<int>? accountId,
    Expression<String>? kind,
    Expression<int>? amountPaisa,
    Expression<int>? entryDate,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<int>? salaryRunId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountId != null) 'account_id': accountId,
      if (kind != null) 'kind': kind,
      if (amountPaisa != null) 'amount_paisa': amountPaisa,
      if (entryDate != null) 'entry_date': entryDate,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (salaryRunId != null) 'salary_run_id': salaryRunId,
    });
  }

  SavingsEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? accountId,
    Value<SavingsEntryKind>? kind,
    Value<int>? amountPaisa,
    Value<DateTime>? entryDate,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<int?>? salaryRunId,
  }) {
    return SavingsEntriesCompanion(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      kind: kind ?? this.kind,
      amountPaisa: amountPaisa ?? this.amountPaisa,
      entryDate: entryDate ?? this.entryDate,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      salaryRunId: salaryRunId ?? this.salaryRunId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $SavingsEntriesTable.$converterkind.toSql(kind.value),
      );
    }
    if (amountPaisa.present) {
      map['amount_paisa'] = Variable<int>(amountPaisa.value);
    }
    if (entryDate.present) {
      map['entry_date'] = Variable<int>(
        $SavingsEntriesTable.$converterentryDate.toSql(entryDate.value),
      );
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (salaryRunId.present) {
      map['salary_run_id'] = Variable<int>(salaryRunId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavingsEntriesCompanion(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('kind: $kind, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('entryDate: $entryDate, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('salaryRunId: $salaryRunId')
          ..write(')'))
        .toString();
  }
}

class $HoldingsTable extends Holdings with TableInfo<$HoldingsTable, Holding> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HoldingsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<HoldingCategory, String>
  category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<HoldingCategory>($HoldingsTable.$convertercategory);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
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
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    category,
    notes,
    sortOrder,
    archived,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'holdings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Holding> instance, {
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
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Holding map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Holding(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: $HoldingsTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
    );
  }

  @override
  $HoldingsTable createAlias(String alias) {
    return $HoldingsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<HoldingCategory, String, String>
  $convertercategory = const EnumNameConverter<HoldingCategory>(
    HoldingCategory.values,
  );
}

class Holding extends DataClass implements Insertable<Holding> {
  final int id;
  final String name;
  final HoldingCategory category;
  final String? notes;
  final int sortOrder;
  final bool archived;
  const Holding({
    required this.id,
    required this.name,
    required this.category,
    this.notes,
    required this.sortOrder,
    required this.archived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    {
      map['category'] = Variable<String>(
        $HoldingsTable.$convertercategory.toSql(category),
      );
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['archived'] = Variable<bool>(archived);
    return map;
  }

  HoldingsCompanion toCompanion(bool nullToAbsent) {
    return HoldingsCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      sortOrder: Value(sortOrder),
      archived: Value(archived),
    );
  }

  factory Holding.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Holding(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: $HoldingsTable.$convertercategory.fromJson(
        serializer.fromJson<String>(json['category']),
      ),
      notes: serializer.fromJson<String?>(json['notes']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      archived: serializer.fromJson<bool>(json['archived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(
        $HoldingsTable.$convertercategory.toJson(category),
      ),
      'notes': serializer.toJson<String?>(notes),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'archived': serializer.toJson<bool>(archived),
    };
  }

  Holding copyWith({
    int? id,
    String? name,
    HoldingCategory? category,
    Value<String?> notes = const Value.absent(),
    int? sortOrder,
    bool? archived,
  }) => Holding(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    notes: notes.present ? notes.value : this.notes,
    sortOrder: sortOrder ?? this.sortOrder,
    archived: archived ?? this.archived,
  );
  Holding copyWithCompanion(HoldingsCompanion data) {
    return Holding(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      notes: data.notes.present ? data.notes.value : this.notes,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      archived: data.archived.present ? data.archived.value : this.archived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Holding(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('notes: $notes, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, category, notes, sortOrder, archived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Holding &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.notes == this.notes &&
          other.sortOrder == this.sortOrder &&
          other.archived == this.archived);
}

class HoldingsCompanion extends UpdateCompanion<Holding> {
  final Value<int> id;
  final Value<String> name;
  final Value<HoldingCategory> category;
  final Value<String?> notes;
  final Value<int> sortOrder;
  final Value<bool> archived;
  const HoldingsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.notes = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.archived = const Value.absent(),
  });
  HoldingsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required HoldingCategory category,
    this.notes = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.archived = const Value.absent(),
  }) : name = Value(name),
       category = Value(category);
  static Insertable<Holding> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? notes,
    Expression<int>? sortOrder,
    Expression<bool>? archived,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (notes != null) 'notes': notes,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (archived != null) 'archived': archived,
    });
  }

  HoldingsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<HoldingCategory>? category,
    Value<String?>? notes,
    Value<int>? sortOrder,
    Value<bool>? archived,
  }) {
    return HoldingsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      notes: notes ?? this.notes,
      sortOrder: sortOrder ?? this.sortOrder,
      archived: archived ?? this.archived,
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
    if (category.present) {
      map['category'] = Variable<String>(
        $HoldingsTable.$convertercategory.toSql(category.value),
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HoldingsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('notes: $notes, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }
}

class $InvestmentContributionsTable extends InvestmentContributions
    with TableInfo<$InvestmentContributionsTable, InvestmentContribution> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InvestmentContributionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _holdingIdMeta = const VerificationMeta(
    'holdingId',
  );
  @override
  late final GeneratedColumn<int> holdingId = GeneratedColumn<int>(
    'holding_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES holdings (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _amountPaisaMeta = const VerificationMeta(
    'amountPaisa',
  );
  @override
  late final GeneratedColumn<int> amountPaisa = GeneratedColumn<int>(
    'amount_paisa',
    aliasedName,
    false,
    check: () => ComparableExpr(amountPaisa).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> contributedOn =
      GeneratedColumn<int>(
        'contributed_on',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $InvestmentContributionsTable.$convertercontributedOn,
      );
  @override
  late final GeneratedColumnWithTypeConverter<RecordSource, String> source =
      GeneratedColumn<String>(
        'source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<RecordSource>(
        $InvestmentContributionsTable.$convertersource,
      );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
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
  static const VerificationMeta _salaryRunIdMeta = const VerificationMeta(
    'salaryRunId',
  );
  @override
  late final GeneratedColumn<int> salaryRunId = GeneratedColumn<int>(
    'salary_run_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES salary_runs (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    holdingId,
    amountPaisa,
    contributedOn,
    source,
    note,
    createdAt,
    salaryRunId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'investment_contributions';
  @override
  VerificationContext validateIntegrity(
    Insertable<InvestmentContribution> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('holding_id')) {
      context.handle(
        _holdingIdMeta,
        holdingId.isAcceptableOrUnknown(data['holding_id']!, _holdingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_holdingIdMeta);
    }
    if (data.containsKey('amount_paisa')) {
      context.handle(
        _amountPaisaMeta,
        amountPaisa.isAcceptableOrUnknown(
          data['amount_paisa']!,
          _amountPaisaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaisaMeta);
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
    }
    if (data.containsKey('salary_run_id')) {
      context.handle(
        _salaryRunIdMeta,
        salaryRunId.isAcceptableOrUnknown(
          data['salary_run_id']!,
          _salaryRunIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InvestmentContribution map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InvestmentContribution(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      holdingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}holding_id'],
      )!,
      amountPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paisa'],
      )!,
      contributedOn: $InvestmentContributionsTable.$convertercontributedOn
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.int,
              data['${effectivePrefix}contributed_on'],
            )!,
          ),
      source: $InvestmentContributionsTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source'],
        )!,
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      salaryRunId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}salary_run_id'],
      ),
    );
  }

  @override
  $InvestmentContributionsTable createAlias(String alias) {
    return $InvestmentContributionsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $convertercontributedOn =
      const DateOnlyConverter();
  static JsonTypeConverter2<RecordSource, String, String> $convertersource =
      const EnumNameConverter<RecordSource>(RecordSource.values);
}

class InvestmentContribution extends DataClass
    implements Insertable<InvestmentContribution> {
  final int id;
  final int holdingId;
  final int amountPaisa;
  final DateTime contributedOn;
  final RecordSource source;
  final String? note;
  final DateTime createdAt;
  final int? salaryRunId;
  const InvestmentContribution({
    required this.id,
    required this.holdingId,
    required this.amountPaisa,
    required this.contributedOn,
    required this.source,
    this.note,
    required this.createdAt,
    this.salaryRunId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['holding_id'] = Variable<int>(holdingId);
    map['amount_paisa'] = Variable<int>(amountPaisa);
    {
      map['contributed_on'] = Variable<int>(
        $InvestmentContributionsTable.$convertercontributedOn.toSql(
          contributedOn,
        ),
      );
    }
    {
      map['source'] = Variable<String>(
        $InvestmentContributionsTable.$convertersource.toSql(source),
      );
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || salaryRunId != null) {
      map['salary_run_id'] = Variable<int>(salaryRunId);
    }
    return map;
  }

  InvestmentContributionsCompanion toCompanion(bool nullToAbsent) {
    return InvestmentContributionsCompanion(
      id: Value(id),
      holdingId: Value(holdingId),
      amountPaisa: Value(amountPaisa),
      contributedOn: Value(contributedOn),
      source: Value(source),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      salaryRunId: salaryRunId == null && nullToAbsent
          ? const Value.absent()
          : Value(salaryRunId),
    );
  }

  factory InvestmentContribution.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InvestmentContribution(
      id: serializer.fromJson<int>(json['id']),
      holdingId: serializer.fromJson<int>(json['holdingId']),
      amountPaisa: serializer.fromJson<int>(json['amountPaisa']),
      contributedOn: serializer.fromJson<DateTime>(json['contributedOn']),
      source: $InvestmentContributionsTable.$convertersource.fromJson(
        serializer.fromJson<String>(json['source']),
      ),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      salaryRunId: serializer.fromJson<int?>(json['salaryRunId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'holdingId': serializer.toJson<int>(holdingId),
      'amountPaisa': serializer.toJson<int>(amountPaisa),
      'contributedOn': serializer.toJson<DateTime>(contributedOn),
      'source': serializer.toJson<String>(
        $InvestmentContributionsTable.$convertersource.toJson(source),
      ),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'salaryRunId': serializer.toJson<int?>(salaryRunId),
    };
  }

  InvestmentContribution copyWith({
    int? id,
    int? holdingId,
    int? amountPaisa,
    DateTime? contributedOn,
    RecordSource? source,
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
    Value<int?> salaryRunId = const Value.absent(),
  }) => InvestmentContribution(
    id: id ?? this.id,
    holdingId: holdingId ?? this.holdingId,
    amountPaisa: amountPaisa ?? this.amountPaisa,
    contributedOn: contributedOn ?? this.contributedOn,
    source: source ?? this.source,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    salaryRunId: salaryRunId.present ? salaryRunId.value : this.salaryRunId,
  );
  InvestmentContribution copyWithCompanion(
    InvestmentContributionsCompanion data,
  ) {
    return InvestmentContribution(
      id: data.id.present ? data.id.value : this.id,
      holdingId: data.holdingId.present ? data.holdingId.value : this.holdingId,
      amountPaisa: data.amountPaisa.present
          ? data.amountPaisa.value
          : this.amountPaisa,
      contributedOn: data.contributedOn.present
          ? data.contributedOn.value
          : this.contributedOn,
      source: data.source.present ? data.source.value : this.source,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      salaryRunId: data.salaryRunId.present
          ? data.salaryRunId.value
          : this.salaryRunId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InvestmentContribution(')
          ..write('id: $id, ')
          ..write('holdingId: $holdingId, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('contributedOn: $contributedOn, ')
          ..write('source: $source, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('salaryRunId: $salaryRunId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    holdingId,
    amountPaisa,
    contributedOn,
    source,
    note,
    createdAt,
    salaryRunId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InvestmentContribution &&
          other.id == this.id &&
          other.holdingId == this.holdingId &&
          other.amountPaisa == this.amountPaisa &&
          other.contributedOn == this.contributedOn &&
          other.source == this.source &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.salaryRunId == this.salaryRunId);
}

class InvestmentContributionsCompanion
    extends UpdateCompanion<InvestmentContribution> {
  final Value<int> id;
  final Value<int> holdingId;
  final Value<int> amountPaisa;
  final Value<DateTime> contributedOn;
  final Value<RecordSource> source;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<int?> salaryRunId;
  const InvestmentContributionsCompanion({
    this.id = const Value.absent(),
    this.holdingId = const Value.absent(),
    this.amountPaisa = const Value.absent(),
    this.contributedOn = const Value.absent(),
    this.source = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.salaryRunId = const Value.absent(),
  });
  InvestmentContributionsCompanion.insert({
    this.id = const Value.absent(),
    required int holdingId,
    required int amountPaisa,
    required DateTime contributedOn,
    required RecordSource source,
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.salaryRunId = const Value.absent(),
  }) : holdingId = Value(holdingId),
       amountPaisa = Value(amountPaisa),
       contributedOn = Value(contributedOn),
       source = Value(source);
  static Insertable<InvestmentContribution> custom({
    Expression<int>? id,
    Expression<int>? holdingId,
    Expression<int>? amountPaisa,
    Expression<int>? contributedOn,
    Expression<String>? source,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<int>? salaryRunId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (holdingId != null) 'holding_id': holdingId,
      if (amountPaisa != null) 'amount_paisa': amountPaisa,
      if (contributedOn != null) 'contributed_on': contributedOn,
      if (source != null) 'source': source,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (salaryRunId != null) 'salary_run_id': salaryRunId,
    });
  }

  InvestmentContributionsCompanion copyWith({
    Value<int>? id,
    Value<int>? holdingId,
    Value<int>? amountPaisa,
    Value<DateTime>? contributedOn,
    Value<RecordSource>? source,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<int?>? salaryRunId,
  }) {
    return InvestmentContributionsCompanion(
      id: id ?? this.id,
      holdingId: holdingId ?? this.holdingId,
      amountPaisa: amountPaisa ?? this.amountPaisa,
      contributedOn: contributedOn ?? this.contributedOn,
      source: source ?? this.source,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      salaryRunId: salaryRunId ?? this.salaryRunId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (holdingId.present) {
      map['holding_id'] = Variable<int>(holdingId.value);
    }
    if (amountPaisa.present) {
      map['amount_paisa'] = Variable<int>(amountPaisa.value);
    }
    if (contributedOn.present) {
      map['contributed_on'] = Variable<int>(
        $InvestmentContributionsTable.$convertercontributedOn.toSql(
          contributedOn.value,
        ),
      );
    }
    if (source.present) {
      map['source'] = Variable<String>(
        $InvestmentContributionsTable.$convertersource.toSql(source.value),
      );
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (salaryRunId.present) {
      map['salary_run_id'] = Variable<int>(salaryRunId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InvestmentContributionsCompanion(')
          ..write('id: $id, ')
          ..write('holdingId: $holdingId, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('contributedOn: $contributedOn, ')
          ..write('source: $source, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('salaryRunId: $salaryRunId')
          ..write(')'))
        .toString();
  }
}

class $DividendsTable extends Dividends
    with TableInfo<$DividendsTable, Dividend> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DividendsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _holdingIdMeta = const VerificationMeta(
    'holdingId',
  );
  @override
  late final GeneratedColumn<int> holdingId = GeneratedColumn<int>(
    'holding_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES holdings (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _amountPaisaMeta = const VerificationMeta(
    'amountPaisa',
  );
  @override
  late final GeneratedColumn<int> amountPaisa = GeneratedColumn<int>(
    'amount_paisa',
    aliasedName,
    false,
    check: () => ComparableExpr(amountPaisa).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> receivedOn =
      GeneratedColumn<int>(
        'received_on',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DividendsTable.$converterreceivedOn);
  @override
  late final GeneratedColumnWithTypeConverter<RecordSource, String> source =
      GeneratedColumn<String>(
        'source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<RecordSource>($DividendsTable.$convertersource);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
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
    holdingId,
    amountPaisa,
    receivedOn,
    source,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dividends';
  @override
  VerificationContext validateIntegrity(
    Insertable<Dividend> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('holding_id')) {
      context.handle(
        _holdingIdMeta,
        holdingId.isAcceptableOrUnknown(data['holding_id']!, _holdingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_holdingIdMeta);
    }
    if (data.containsKey('amount_paisa')) {
      context.handle(
        _amountPaisaMeta,
        amountPaisa.isAcceptableOrUnknown(
          data['amount_paisa']!,
          _amountPaisaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaisaMeta);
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
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Dividend map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Dividend(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      holdingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}holding_id'],
      )!,
      amountPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paisa'],
      )!,
      receivedOn: $DividendsTable.$converterreceivedOn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}received_on'],
        )!,
      ),
      source: $DividendsTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source'],
        )!,
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DividendsTable createAlias(String alias) {
    return $DividendsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterreceivedOn =
      const DateOnlyConverter();
  static JsonTypeConverter2<RecordSource, String, String> $convertersource =
      const EnumNameConverter<RecordSource>(RecordSource.values);
}

class Dividend extends DataClass implements Insertable<Dividend> {
  final int id;
  final int holdingId;
  final int amountPaisa;
  final DateTime receivedOn;
  final RecordSource source;
  final String? note;
  final DateTime createdAt;
  const Dividend({
    required this.id,
    required this.holdingId,
    required this.amountPaisa,
    required this.receivedOn,
    required this.source,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['holding_id'] = Variable<int>(holdingId);
    map['amount_paisa'] = Variable<int>(amountPaisa);
    {
      map['received_on'] = Variable<int>(
        $DividendsTable.$converterreceivedOn.toSql(receivedOn),
      );
    }
    {
      map['source'] = Variable<String>(
        $DividendsTable.$convertersource.toSql(source),
      );
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DividendsCompanion toCompanion(bool nullToAbsent) {
    return DividendsCompanion(
      id: Value(id),
      holdingId: Value(holdingId),
      amountPaisa: Value(amountPaisa),
      receivedOn: Value(receivedOn),
      source: Value(source),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory Dividend.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Dividend(
      id: serializer.fromJson<int>(json['id']),
      holdingId: serializer.fromJson<int>(json['holdingId']),
      amountPaisa: serializer.fromJson<int>(json['amountPaisa']),
      receivedOn: serializer.fromJson<DateTime>(json['receivedOn']),
      source: $DividendsTable.$convertersource.fromJson(
        serializer.fromJson<String>(json['source']),
      ),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'holdingId': serializer.toJson<int>(holdingId),
      'amountPaisa': serializer.toJson<int>(amountPaisa),
      'receivedOn': serializer.toJson<DateTime>(receivedOn),
      'source': serializer.toJson<String>(
        $DividendsTable.$convertersource.toJson(source),
      ),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Dividend copyWith({
    int? id,
    int? holdingId,
    int? amountPaisa,
    DateTime? receivedOn,
    RecordSource? source,
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
  }) => Dividend(
    id: id ?? this.id,
    holdingId: holdingId ?? this.holdingId,
    amountPaisa: amountPaisa ?? this.amountPaisa,
    receivedOn: receivedOn ?? this.receivedOn,
    source: source ?? this.source,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  Dividend copyWithCompanion(DividendsCompanion data) {
    return Dividend(
      id: data.id.present ? data.id.value : this.id,
      holdingId: data.holdingId.present ? data.holdingId.value : this.holdingId,
      amountPaisa: data.amountPaisa.present
          ? data.amountPaisa.value
          : this.amountPaisa,
      receivedOn: data.receivedOn.present
          ? data.receivedOn.value
          : this.receivedOn,
      source: data.source.present ? data.source.value : this.source,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Dividend(')
          ..write('id: $id, ')
          ..write('holdingId: $holdingId, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('receivedOn: $receivedOn, ')
          ..write('source: $source, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    holdingId,
    amountPaisa,
    receivedOn,
    source,
    note,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Dividend &&
          other.id == this.id &&
          other.holdingId == this.holdingId &&
          other.amountPaisa == this.amountPaisa &&
          other.receivedOn == this.receivedOn &&
          other.source == this.source &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class DividendsCompanion extends UpdateCompanion<Dividend> {
  final Value<int> id;
  final Value<int> holdingId;
  final Value<int> amountPaisa;
  final Value<DateTime> receivedOn;
  final Value<RecordSource> source;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  const DividendsCompanion({
    this.id = const Value.absent(),
    this.holdingId = const Value.absent(),
    this.amountPaisa = const Value.absent(),
    this.receivedOn = const Value.absent(),
    this.source = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DividendsCompanion.insert({
    this.id = const Value.absent(),
    required int holdingId,
    required int amountPaisa,
    required DateTime receivedOn,
    required RecordSource source,
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : holdingId = Value(holdingId),
       amountPaisa = Value(amountPaisa),
       receivedOn = Value(receivedOn),
       source = Value(source);
  static Insertable<Dividend> custom({
    Expression<int>? id,
    Expression<int>? holdingId,
    Expression<int>? amountPaisa,
    Expression<int>? receivedOn,
    Expression<String>? source,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (holdingId != null) 'holding_id': holdingId,
      if (amountPaisa != null) 'amount_paisa': amountPaisa,
      if (receivedOn != null) 'received_on': receivedOn,
      if (source != null) 'source': source,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DividendsCompanion copyWith({
    Value<int>? id,
    Value<int>? holdingId,
    Value<int>? amountPaisa,
    Value<DateTime>? receivedOn,
    Value<RecordSource>? source,
    Value<String?>? note,
    Value<DateTime>? createdAt,
  }) {
    return DividendsCompanion(
      id: id ?? this.id,
      holdingId: holdingId ?? this.holdingId,
      amountPaisa: amountPaisa ?? this.amountPaisa,
      receivedOn: receivedOn ?? this.receivedOn,
      source: source ?? this.source,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (holdingId.present) {
      map['holding_id'] = Variable<int>(holdingId.value);
    }
    if (amountPaisa.present) {
      map['amount_paisa'] = Variable<int>(amountPaisa.value);
    }
    if (receivedOn.present) {
      map['received_on'] = Variable<int>(
        $DividendsTable.$converterreceivedOn.toSql(receivedOn.value),
      );
    }
    if (source.present) {
      map['source'] = Variable<String>(
        $DividendsTable.$convertersource.toSql(source.value),
      );
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DividendsCompanion(')
          ..write('id: $id, ')
          ..write('holdingId: $holdingId, ')
          ..write('amountPaisa: $amountPaisa, ')
          ..write('receivedOn: $receivedOn, ')
          ..write('source: $source, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PortfolioValuationsTable extends PortfolioValuations
    with TableInfo<$PortfolioValuationsTable, PortfolioValuation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PortfolioValuationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    check: () => ComparableExpr(year).isBetweenValues(2000, 2100),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
    'month',
    aliasedName,
    false,
    check: () => ComparableExpr(month).isBetweenValues(1, 12),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valuePaisaMeta = const VerificationMeta(
    'valuePaisa',
  );
  @override
  late final GeneratedColumn<int> valuePaisa = GeneratedColumn<int>(
    'value_paisa',
    aliasedName,
    false,
    check: () => ComparableExpr(valuePaisa).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, year, month, valuePaisa];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'portfolio_valuations';
  @override
  VerificationContext validateIntegrity(
    Insertable<PortfolioValuation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('value_paisa')) {
      context.handle(
        _valuePaisaMeta,
        valuePaisa.isAcceptableOrUnknown(data['value_paisa']!, _valuePaisaMeta),
      );
    } else if (isInserting) {
      context.missing(_valuePaisaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {year, month},
  ];
  @override
  PortfolioValuation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PortfolioValuation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month'],
      )!,
      valuePaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value_paisa'],
      )!,
    );
  }

  @override
  $PortfolioValuationsTable createAlias(String alias) {
    return $PortfolioValuationsTable(attachedDatabase, alias);
  }
}

class PortfolioValuation extends DataClass
    implements Insertable<PortfolioValuation> {
  final int id;
  final int year;
  final int month;
  final int valuePaisa;
  const PortfolioValuation({
    required this.id,
    required this.year,
    required this.month,
    required this.valuePaisa,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['year'] = Variable<int>(year);
    map['month'] = Variable<int>(month);
    map['value_paisa'] = Variable<int>(valuePaisa);
    return map;
  }

  PortfolioValuationsCompanion toCompanion(bool nullToAbsent) {
    return PortfolioValuationsCompanion(
      id: Value(id),
      year: Value(year),
      month: Value(month),
      valuePaisa: Value(valuePaisa),
    );
  }

  factory PortfolioValuation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PortfolioValuation(
      id: serializer.fromJson<int>(json['id']),
      year: serializer.fromJson<int>(json['year']),
      month: serializer.fromJson<int>(json['month']),
      valuePaisa: serializer.fromJson<int>(json['valuePaisa']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'year': serializer.toJson<int>(year),
      'month': serializer.toJson<int>(month),
      'valuePaisa': serializer.toJson<int>(valuePaisa),
    };
  }

  PortfolioValuation copyWith({
    int? id,
    int? year,
    int? month,
    int? valuePaisa,
  }) => PortfolioValuation(
    id: id ?? this.id,
    year: year ?? this.year,
    month: month ?? this.month,
    valuePaisa: valuePaisa ?? this.valuePaisa,
  );
  PortfolioValuation copyWithCompanion(PortfolioValuationsCompanion data) {
    return PortfolioValuation(
      id: data.id.present ? data.id.value : this.id,
      year: data.year.present ? data.year.value : this.year,
      month: data.month.present ? data.month.value : this.month,
      valuePaisa: data.valuePaisa.present
          ? data.valuePaisa.value
          : this.valuePaisa,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PortfolioValuation(')
          ..write('id: $id, ')
          ..write('year: $year, ')
          ..write('month: $month, ')
          ..write('valuePaisa: $valuePaisa')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, year, month, valuePaisa);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PortfolioValuation &&
          other.id == this.id &&
          other.year == this.year &&
          other.month == this.month &&
          other.valuePaisa == this.valuePaisa);
}

class PortfolioValuationsCompanion extends UpdateCompanion<PortfolioValuation> {
  final Value<int> id;
  final Value<int> year;
  final Value<int> month;
  final Value<int> valuePaisa;
  const PortfolioValuationsCompanion({
    this.id = const Value.absent(),
    this.year = const Value.absent(),
    this.month = const Value.absent(),
    this.valuePaisa = const Value.absent(),
  });
  PortfolioValuationsCompanion.insert({
    this.id = const Value.absent(),
    required int year,
    required int month,
    required int valuePaisa,
  }) : year = Value(year),
       month = Value(month),
       valuePaisa = Value(valuePaisa);
  static Insertable<PortfolioValuation> custom({
    Expression<int>? id,
    Expression<int>? year,
    Expression<int>? month,
    Expression<int>? valuePaisa,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (year != null) 'year': year,
      if (month != null) 'month': month,
      if (valuePaisa != null) 'value_paisa': valuePaisa,
    });
  }

  PortfolioValuationsCompanion copyWith({
    Value<int>? id,
    Value<int>? year,
    Value<int>? month,
    Value<int>? valuePaisa,
  }) {
    return PortfolioValuationsCompanion(
      id: id ?? this.id,
      year: year ?? this.year,
      month: month ?? this.month,
      valuePaisa: valuePaisa ?? this.valuePaisa,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    if (valuePaisa.present) {
      map['value_paisa'] = Variable<int>(valuePaisa.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PortfolioValuationsCompanion(')
          ..write('id: $id, ')
          ..write('year: $year, ')
          ..write('month: $month, ')
          ..write('valuePaisa: $valuePaisa')
          ..write(')'))
        .toString();
  }
}

class $AllocationRulesTable extends AllocationRules
    with TableInfo<$AllocationRulesTable, AllocationRule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AllocationRulesTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 40,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<AllocationKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<AllocationKind>($AllocationRulesTable.$converterkind);
  @override
  late final GeneratedColumnWithTypeConverter<AllocationAmountType, String>
  amountType =
      GeneratedColumn<String>(
        'amount_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<AllocationAmountType>(
        $AllocationRulesTable.$converteramountType,
      );
  static const VerificationMeta _fixedAmountPaisaMeta = const VerificationMeta(
    'fixedAmountPaisa',
  );
  @override
  late final GeneratedColumn<int> fixedAmountPaisa = GeneratedColumn<int>(
    'fixed_amount_paisa',
    aliasedName,
    true,
    check: () => ComparableExpr(fixedAmountPaisa).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _percentBasisPointsMeta =
      const VerificationMeta('percentBasisPoints');
  @override
  late final GeneratedColumn<int> percentBasisPoints = GeneratedColumn<int>(
    'percent_basis_points',
    aliasedName,
    true,
    check: () => ComparableExpr(percentBasisPoints).isBetweenValues(1, 10000),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetCategoryIdMeta = const VerificationMeta(
    'targetCategoryId',
  );
  @override
  late final GeneratedColumn<int> targetCategoryId = GeneratedColumn<int>(
    'target_category_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES expense_categories (id)',
    ),
  );
  static const VerificationMeta _targetSavingsAccountIdMeta =
      const VerificationMeta('targetSavingsAccountId');
  @override
  late final GeneratedColumn<int> targetSavingsAccountId = GeneratedColumn<int>(
    'target_savings_account_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES savings_accounts (id)',
    ),
  );
  static const VerificationMeta _targetHoldingIdMeta = const VerificationMeta(
    'targetHoldingId',
  );
  @override
  late final GeneratedColumn<int> targetHoldingId = GeneratedColumn<int>(
    'target_holding_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES holdings (id)',
    ),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    id,
    name,
    kind,
    amountType,
    fixedAmountPaisa,
    percentBasisPoints,
    targetCategoryId,
    targetSavingsAccountId,
    targetHoldingId,
    active,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'allocation_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<AllocationRule> instance, {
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
    if (data.containsKey('fixed_amount_paisa')) {
      context.handle(
        _fixedAmountPaisaMeta,
        fixedAmountPaisa.isAcceptableOrUnknown(
          data['fixed_amount_paisa']!,
          _fixedAmountPaisaMeta,
        ),
      );
    }
    if (data.containsKey('percent_basis_points')) {
      context.handle(
        _percentBasisPointsMeta,
        percentBasisPoints.isAcceptableOrUnknown(
          data['percent_basis_points']!,
          _percentBasisPointsMeta,
        ),
      );
    }
    if (data.containsKey('target_category_id')) {
      context.handle(
        _targetCategoryIdMeta,
        targetCategoryId.isAcceptableOrUnknown(
          data['target_category_id']!,
          _targetCategoryIdMeta,
        ),
      );
    }
    if (data.containsKey('target_savings_account_id')) {
      context.handle(
        _targetSavingsAccountIdMeta,
        targetSavingsAccountId.isAcceptableOrUnknown(
          data['target_savings_account_id']!,
          _targetSavingsAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('target_holding_id')) {
      context.handle(
        _targetHoldingIdMeta,
        targetHoldingId.isAcceptableOrUnknown(
          data['target_holding_id']!,
          _targetHoldingIdMeta,
        ),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AllocationRule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AllocationRule(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      kind: $AllocationRulesTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      amountType: $AllocationRulesTable.$converteramountType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}amount_type'],
        )!,
      ),
      fixedAmountPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fixed_amount_paisa'],
      ),
      percentBasisPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}percent_basis_points'],
      ),
      targetCategoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_category_id'],
      ),
      targetSavingsAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_savings_account_id'],
      ),
      targetHoldingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_holding_id'],
      ),
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $AllocationRulesTable createAlias(String alias) {
    return $AllocationRulesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AllocationKind, String, String> $converterkind =
      const EnumNameConverter<AllocationKind>(AllocationKind.values);
  static JsonTypeConverter2<AllocationAmountType, String, String>
  $converteramountType = const EnumNameConverter<AllocationAmountType>(
    AllocationAmountType.values,
  );
}

class AllocationRule extends DataClass implements Insertable<AllocationRule> {
  final int id;
  final String name;
  final AllocationKind kind;
  final AllocationAmountType amountType;
  final int? fixedAmountPaisa;
  final int? percentBasisPoints;
  final int? targetCategoryId;
  final int? targetSavingsAccountId;
  final int? targetHoldingId;
  final bool active;
  final int sortOrder;
  const AllocationRule({
    required this.id,
    required this.name,
    required this.kind,
    required this.amountType,
    this.fixedAmountPaisa,
    this.percentBasisPoints,
    this.targetCategoryId,
    this.targetSavingsAccountId,
    this.targetHoldingId,
    required this.active,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    {
      map['kind'] = Variable<String>(
        $AllocationRulesTable.$converterkind.toSql(kind),
      );
    }
    {
      map['amount_type'] = Variable<String>(
        $AllocationRulesTable.$converteramountType.toSql(amountType),
      );
    }
    if (!nullToAbsent || fixedAmountPaisa != null) {
      map['fixed_amount_paisa'] = Variable<int>(fixedAmountPaisa);
    }
    if (!nullToAbsent || percentBasisPoints != null) {
      map['percent_basis_points'] = Variable<int>(percentBasisPoints);
    }
    if (!nullToAbsent || targetCategoryId != null) {
      map['target_category_id'] = Variable<int>(targetCategoryId);
    }
    if (!nullToAbsent || targetSavingsAccountId != null) {
      map['target_savings_account_id'] = Variable<int>(targetSavingsAccountId);
    }
    if (!nullToAbsent || targetHoldingId != null) {
      map['target_holding_id'] = Variable<int>(targetHoldingId);
    }
    map['active'] = Variable<bool>(active);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  AllocationRulesCompanion toCompanion(bool nullToAbsent) {
    return AllocationRulesCompanion(
      id: Value(id),
      name: Value(name),
      kind: Value(kind),
      amountType: Value(amountType),
      fixedAmountPaisa: fixedAmountPaisa == null && nullToAbsent
          ? const Value.absent()
          : Value(fixedAmountPaisa),
      percentBasisPoints: percentBasisPoints == null && nullToAbsent
          ? const Value.absent()
          : Value(percentBasisPoints),
      targetCategoryId: targetCategoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(targetCategoryId),
      targetSavingsAccountId: targetSavingsAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(targetSavingsAccountId),
      targetHoldingId: targetHoldingId == null && nullToAbsent
          ? const Value.absent()
          : Value(targetHoldingId),
      active: Value(active),
      sortOrder: Value(sortOrder),
    );
  }

  factory AllocationRule.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AllocationRule(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      kind: $AllocationRulesTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      amountType: $AllocationRulesTable.$converteramountType.fromJson(
        serializer.fromJson<String>(json['amountType']),
      ),
      fixedAmountPaisa: serializer.fromJson<int?>(json['fixedAmountPaisa']),
      percentBasisPoints: serializer.fromJson<int?>(json['percentBasisPoints']),
      targetCategoryId: serializer.fromJson<int?>(json['targetCategoryId']),
      targetSavingsAccountId: serializer.fromJson<int?>(
        json['targetSavingsAccountId'],
      ),
      targetHoldingId: serializer.fromJson<int?>(json['targetHoldingId']),
      active: serializer.fromJson<bool>(json['active']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'kind': serializer.toJson<String>(
        $AllocationRulesTable.$converterkind.toJson(kind),
      ),
      'amountType': serializer.toJson<String>(
        $AllocationRulesTable.$converteramountType.toJson(amountType),
      ),
      'fixedAmountPaisa': serializer.toJson<int?>(fixedAmountPaisa),
      'percentBasisPoints': serializer.toJson<int?>(percentBasisPoints),
      'targetCategoryId': serializer.toJson<int?>(targetCategoryId),
      'targetSavingsAccountId': serializer.toJson<int?>(targetSavingsAccountId),
      'targetHoldingId': serializer.toJson<int?>(targetHoldingId),
      'active': serializer.toJson<bool>(active),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  AllocationRule copyWith({
    int? id,
    String? name,
    AllocationKind? kind,
    AllocationAmountType? amountType,
    Value<int?> fixedAmountPaisa = const Value.absent(),
    Value<int?> percentBasisPoints = const Value.absent(),
    Value<int?> targetCategoryId = const Value.absent(),
    Value<int?> targetSavingsAccountId = const Value.absent(),
    Value<int?> targetHoldingId = const Value.absent(),
    bool? active,
    int? sortOrder,
  }) => AllocationRule(
    id: id ?? this.id,
    name: name ?? this.name,
    kind: kind ?? this.kind,
    amountType: amountType ?? this.amountType,
    fixedAmountPaisa: fixedAmountPaisa.present
        ? fixedAmountPaisa.value
        : this.fixedAmountPaisa,
    percentBasisPoints: percentBasisPoints.present
        ? percentBasisPoints.value
        : this.percentBasisPoints,
    targetCategoryId: targetCategoryId.present
        ? targetCategoryId.value
        : this.targetCategoryId,
    targetSavingsAccountId: targetSavingsAccountId.present
        ? targetSavingsAccountId.value
        : this.targetSavingsAccountId,
    targetHoldingId: targetHoldingId.present
        ? targetHoldingId.value
        : this.targetHoldingId,
    active: active ?? this.active,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  AllocationRule copyWithCompanion(AllocationRulesCompanion data) {
    return AllocationRule(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      kind: data.kind.present ? data.kind.value : this.kind,
      amountType: data.amountType.present
          ? data.amountType.value
          : this.amountType,
      fixedAmountPaisa: data.fixedAmountPaisa.present
          ? data.fixedAmountPaisa.value
          : this.fixedAmountPaisa,
      percentBasisPoints: data.percentBasisPoints.present
          ? data.percentBasisPoints.value
          : this.percentBasisPoints,
      targetCategoryId: data.targetCategoryId.present
          ? data.targetCategoryId.value
          : this.targetCategoryId,
      targetSavingsAccountId: data.targetSavingsAccountId.present
          ? data.targetSavingsAccountId.value
          : this.targetSavingsAccountId,
      targetHoldingId: data.targetHoldingId.present
          ? data.targetHoldingId.value
          : this.targetHoldingId,
      active: data.active.present ? data.active.value : this.active,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AllocationRule(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('amountType: $amountType, ')
          ..write('fixedAmountPaisa: $fixedAmountPaisa, ')
          ..write('percentBasisPoints: $percentBasisPoints, ')
          ..write('targetCategoryId: $targetCategoryId, ')
          ..write('targetSavingsAccountId: $targetSavingsAccountId, ')
          ..write('targetHoldingId: $targetHoldingId, ')
          ..write('active: $active, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    kind,
    amountType,
    fixedAmountPaisa,
    percentBasisPoints,
    targetCategoryId,
    targetSavingsAccountId,
    targetHoldingId,
    active,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AllocationRule &&
          other.id == this.id &&
          other.name == this.name &&
          other.kind == this.kind &&
          other.amountType == this.amountType &&
          other.fixedAmountPaisa == this.fixedAmountPaisa &&
          other.percentBasisPoints == this.percentBasisPoints &&
          other.targetCategoryId == this.targetCategoryId &&
          other.targetSavingsAccountId == this.targetSavingsAccountId &&
          other.targetHoldingId == this.targetHoldingId &&
          other.active == this.active &&
          other.sortOrder == this.sortOrder);
}

class AllocationRulesCompanion extends UpdateCompanion<AllocationRule> {
  final Value<int> id;
  final Value<String> name;
  final Value<AllocationKind> kind;
  final Value<AllocationAmountType> amountType;
  final Value<int?> fixedAmountPaisa;
  final Value<int?> percentBasisPoints;
  final Value<int?> targetCategoryId;
  final Value<int?> targetSavingsAccountId;
  final Value<int?> targetHoldingId;
  final Value<bool> active;
  final Value<int> sortOrder;
  const AllocationRulesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.amountType = const Value.absent(),
    this.fixedAmountPaisa = const Value.absent(),
    this.percentBasisPoints = const Value.absent(),
    this.targetCategoryId = const Value.absent(),
    this.targetSavingsAccountId = const Value.absent(),
    this.targetHoldingId = const Value.absent(),
    this.active = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  AllocationRulesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required AllocationKind kind,
    required AllocationAmountType amountType,
    this.fixedAmountPaisa = const Value.absent(),
    this.percentBasisPoints = const Value.absent(),
    this.targetCategoryId = const Value.absent(),
    this.targetSavingsAccountId = const Value.absent(),
    this.targetHoldingId = const Value.absent(),
    this.active = const Value.absent(),
    this.sortOrder = const Value.absent(),
  }) : name = Value(name),
       kind = Value(kind),
       amountType = Value(amountType);
  static Insertable<AllocationRule> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? kind,
    Expression<String>? amountType,
    Expression<int>? fixedAmountPaisa,
    Expression<int>? percentBasisPoints,
    Expression<int>? targetCategoryId,
    Expression<int>? targetSavingsAccountId,
    Expression<int>? targetHoldingId,
    Expression<bool>? active,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (kind != null) 'kind': kind,
      if (amountType != null) 'amount_type': amountType,
      if (fixedAmountPaisa != null) 'fixed_amount_paisa': fixedAmountPaisa,
      if (percentBasisPoints != null)
        'percent_basis_points': percentBasisPoints,
      if (targetCategoryId != null) 'target_category_id': targetCategoryId,
      if (targetSavingsAccountId != null)
        'target_savings_account_id': targetSavingsAccountId,
      if (targetHoldingId != null) 'target_holding_id': targetHoldingId,
      if (active != null) 'active': active,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  AllocationRulesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<AllocationKind>? kind,
    Value<AllocationAmountType>? amountType,
    Value<int?>? fixedAmountPaisa,
    Value<int?>? percentBasisPoints,
    Value<int?>? targetCategoryId,
    Value<int?>? targetSavingsAccountId,
    Value<int?>? targetHoldingId,
    Value<bool>? active,
    Value<int>? sortOrder,
  }) {
    return AllocationRulesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      amountType: amountType ?? this.amountType,
      fixedAmountPaisa: fixedAmountPaisa ?? this.fixedAmountPaisa,
      percentBasisPoints: percentBasisPoints ?? this.percentBasisPoints,
      targetCategoryId: targetCategoryId ?? this.targetCategoryId,
      targetSavingsAccountId:
          targetSavingsAccountId ?? this.targetSavingsAccountId,
      targetHoldingId: targetHoldingId ?? this.targetHoldingId,
      active: active ?? this.active,
      sortOrder: sortOrder ?? this.sortOrder,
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
    if (kind.present) {
      map['kind'] = Variable<String>(
        $AllocationRulesTable.$converterkind.toSql(kind.value),
      );
    }
    if (amountType.present) {
      map['amount_type'] = Variable<String>(
        $AllocationRulesTable.$converteramountType.toSql(amountType.value),
      );
    }
    if (fixedAmountPaisa.present) {
      map['fixed_amount_paisa'] = Variable<int>(fixedAmountPaisa.value);
    }
    if (percentBasisPoints.present) {
      map['percent_basis_points'] = Variable<int>(percentBasisPoints.value);
    }
    if (targetCategoryId.present) {
      map['target_category_id'] = Variable<int>(targetCategoryId.value);
    }
    if (targetSavingsAccountId.present) {
      map['target_savings_account_id'] = Variable<int>(
        targetSavingsAccountId.value,
      );
    }
    if (targetHoldingId.present) {
      map['target_holding_id'] = Variable<int>(targetHoldingId.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AllocationRulesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('amountType: $amountType, ')
          ..write('fixedAmountPaisa: $fixedAmountPaisa, ')
          ..write('percentBasisPoints: $percentBasisPoints, ')
          ..write('targetCategoryId: $targetCategoryId, ')
          ..write('targetSavingsAccountId: $targetSavingsAccountId, ')
          ..write('targetHoldingId: $targetHoldingId, ')
          ..write('active: $active, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    check: () => id.equals(1),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _salaryDayMeta = const VerificationMeta(
    'salaryDay',
  );
  @override
  late final GeneratedColumn<int> salaryDay = GeneratedColumn<int>(
    'salary_day',
    aliasedName,
    false,
    check: () => ComparableExpr(salaryDay).isBetweenValues(1, 28),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _defaultSalaryPaisaMeta =
      const VerificationMeta('defaultSalaryPaisa');
  @override
  late final GeneratedColumn<int> defaultSalaryPaisa = GeneratedColumn<int>(
    'default_salary_paisa',
    aliasedName,
    true,
    check: () => ComparableExpr(defaultSalaryPaisa).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _trackingStartYearMeta = const VerificationMeta(
    'trackingStartYear',
  );
  @override
  late final GeneratedColumn<int> trackingStartYear = GeneratedColumn<int>(
    'tracking_start_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _trackingStartMonthMeta =
      const VerificationMeta('trackingStartMonth');
  @override
  late final GeneratedColumn<int> trackingStartMonth = GeneratedColumn<int>(
    'tracking_start_month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    salaryDay,
    defaultSalaryPaisa,
    trackingStartYear,
    trackingStartMonth,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('salary_day')) {
      context.handle(
        _salaryDayMeta,
        salaryDay.isAcceptableOrUnknown(data['salary_day']!, _salaryDayMeta),
      );
    }
    if (data.containsKey('default_salary_paisa')) {
      context.handle(
        _defaultSalaryPaisaMeta,
        defaultSalaryPaisa.isAcceptableOrUnknown(
          data['default_salary_paisa']!,
          _defaultSalaryPaisaMeta,
        ),
      );
    }
    if (data.containsKey('tracking_start_year')) {
      context.handle(
        _trackingStartYearMeta,
        trackingStartYear.isAcceptableOrUnknown(
          data['tracking_start_year']!,
          _trackingStartYearMeta,
        ),
      );
    }
    if (data.containsKey('tracking_start_month')) {
      context.handle(
        _trackingStartMonthMeta,
        trackingStartMonth.isAcceptableOrUnknown(
          data['tracking_start_month']!,
          _trackingStartMonthMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingsRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      salaryDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}salary_day'],
      )!,
      defaultSalaryPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_salary_paisa'],
      ),
      trackingStartYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tracking_start_year'],
      ),
      trackingStartMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tracking_start_month'],
      ),
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSettingsRow extends DataClass implements Insertable<AppSettingsRow> {
  final int id;
  final int salaryDay;
  final int? defaultSalaryPaisa;
  final int? trackingStartYear;
  final int? trackingStartMonth;
  const AppSettingsRow({
    required this.id,
    required this.salaryDay,
    this.defaultSalaryPaisa,
    this.trackingStartYear,
    this.trackingStartMonth,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['salary_day'] = Variable<int>(salaryDay);
    if (!nullToAbsent || defaultSalaryPaisa != null) {
      map['default_salary_paisa'] = Variable<int>(defaultSalaryPaisa);
    }
    if (!nullToAbsent || trackingStartYear != null) {
      map['tracking_start_year'] = Variable<int>(trackingStartYear);
    }
    if (!nullToAbsent || trackingStartMonth != null) {
      map['tracking_start_month'] = Variable<int>(trackingStartMonth);
    }
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      salaryDay: Value(salaryDay),
      defaultSalaryPaisa: defaultSalaryPaisa == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultSalaryPaisa),
      trackingStartYear: trackingStartYear == null && nullToAbsent
          ? const Value.absent()
          : Value(trackingStartYear),
      trackingStartMonth: trackingStartMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(trackingStartMonth),
    );
  }

  factory AppSettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingsRow(
      id: serializer.fromJson<int>(json['id']),
      salaryDay: serializer.fromJson<int>(json['salaryDay']),
      defaultSalaryPaisa: serializer.fromJson<int?>(json['defaultSalaryPaisa']),
      trackingStartYear: serializer.fromJson<int?>(json['trackingStartYear']),
      trackingStartMonth: serializer.fromJson<int?>(json['trackingStartMonth']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'salaryDay': serializer.toJson<int>(salaryDay),
      'defaultSalaryPaisa': serializer.toJson<int?>(defaultSalaryPaisa),
      'trackingStartYear': serializer.toJson<int?>(trackingStartYear),
      'trackingStartMonth': serializer.toJson<int?>(trackingStartMonth),
    };
  }

  AppSettingsRow copyWith({
    int? id,
    int? salaryDay,
    Value<int?> defaultSalaryPaisa = const Value.absent(),
    Value<int?> trackingStartYear = const Value.absent(),
    Value<int?> trackingStartMonth = const Value.absent(),
  }) => AppSettingsRow(
    id: id ?? this.id,
    salaryDay: salaryDay ?? this.salaryDay,
    defaultSalaryPaisa: defaultSalaryPaisa.present
        ? defaultSalaryPaisa.value
        : this.defaultSalaryPaisa,
    trackingStartYear: trackingStartYear.present
        ? trackingStartYear.value
        : this.trackingStartYear,
    trackingStartMonth: trackingStartMonth.present
        ? trackingStartMonth.value
        : this.trackingStartMonth,
  );
  AppSettingsRow copyWithCompanion(AppSettingsCompanion data) {
    return AppSettingsRow(
      id: data.id.present ? data.id.value : this.id,
      salaryDay: data.salaryDay.present ? data.salaryDay.value : this.salaryDay,
      defaultSalaryPaisa: data.defaultSalaryPaisa.present
          ? data.defaultSalaryPaisa.value
          : this.defaultSalaryPaisa,
      trackingStartYear: data.trackingStartYear.present
          ? data.trackingStartYear.value
          : this.trackingStartYear,
      trackingStartMonth: data.trackingStartMonth.present
          ? data.trackingStartMonth.value
          : this.trackingStartMonth,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsRow(')
          ..write('id: $id, ')
          ..write('salaryDay: $salaryDay, ')
          ..write('defaultSalaryPaisa: $defaultSalaryPaisa, ')
          ..write('trackingStartYear: $trackingStartYear, ')
          ..write('trackingStartMonth: $trackingStartMonth')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    salaryDay,
    defaultSalaryPaisa,
    trackingStartYear,
    trackingStartMonth,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingsRow &&
          other.id == this.id &&
          other.salaryDay == this.salaryDay &&
          other.defaultSalaryPaisa == this.defaultSalaryPaisa &&
          other.trackingStartYear == this.trackingStartYear &&
          other.trackingStartMonth == this.trackingStartMonth);
}

class AppSettingsCompanion extends UpdateCompanion<AppSettingsRow> {
  final Value<int> id;
  final Value<int> salaryDay;
  final Value<int?> defaultSalaryPaisa;
  final Value<int?> trackingStartYear;
  final Value<int?> trackingStartMonth;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.salaryDay = const Value.absent(),
    this.defaultSalaryPaisa = const Value.absent(),
    this.trackingStartYear = const Value.absent(),
    this.trackingStartMonth = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.salaryDay = const Value.absent(),
    this.defaultSalaryPaisa = const Value.absent(),
    this.trackingStartYear = const Value.absent(),
    this.trackingStartMonth = const Value.absent(),
  });
  static Insertable<AppSettingsRow> custom({
    Expression<int>? id,
    Expression<int>? salaryDay,
    Expression<int>? defaultSalaryPaisa,
    Expression<int>? trackingStartYear,
    Expression<int>? trackingStartMonth,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (salaryDay != null) 'salary_day': salaryDay,
      if (defaultSalaryPaisa != null)
        'default_salary_paisa': defaultSalaryPaisa,
      if (trackingStartYear != null) 'tracking_start_year': trackingStartYear,
      if (trackingStartMonth != null)
        'tracking_start_month': trackingStartMonth,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<int>? salaryDay,
    Value<int?>? defaultSalaryPaisa,
    Value<int?>? trackingStartYear,
    Value<int?>? trackingStartMonth,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      salaryDay: salaryDay ?? this.salaryDay,
      defaultSalaryPaisa: defaultSalaryPaisa ?? this.defaultSalaryPaisa,
      trackingStartYear: trackingStartYear ?? this.trackingStartYear,
      trackingStartMonth: trackingStartMonth ?? this.trackingStartMonth,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (salaryDay.present) {
      map['salary_day'] = Variable<int>(salaryDay.value);
    }
    if (defaultSalaryPaisa.present) {
      map['default_salary_paisa'] = Variable<int>(defaultSalaryPaisa.value);
    }
    if (trackingStartYear.present) {
      map['tracking_start_year'] = Variable<int>(trackingStartYear.value);
    }
    if (trackingStartMonth.present) {
      map['tracking_start_month'] = Variable<int>(trackingStartMonth.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('salaryDay: $salaryDay, ')
          ..write('defaultSalaryPaisa: $defaultSalaryPaisa, ')
          ..write('trackingStartYear: $trackingStartYear, ')
          ..write('trackingStartMonth: $trackingStartMonth')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ExpenseCategoriesTable expenseCategories =
      $ExpenseCategoriesTable(this);
  late final $SalaryRunsTable salaryRuns = $SalaryRunsTable(this);
  late final $ExpensesTable expenses = $ExpensesTable(this);
  late final $SavingsAccountsTable savingsAccounts = $SavingsAccountsTable(
    this,
  );
  late final $SavingsEntriesTable savingsEntries = $SavingsEntriesTable(this);
  late final $HoldingsTable holdings = $HoldingsTable(this);
  late final $InvestmentContributionsTable investmentContributions =
      $InvestmentContributionsTable(this);
  late final $DividendsTable dividends = $DividendsTable(this);
  late final $PortfolioValuationsTable portfolioValuations =
      $PortfolioValuationsTable(this);
  late final $AllocationRulesTable allocationRules = $AllocationRulesTable(
    this,
  );
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final Index expensesSpentOn = Index(
    'expenses_spent_on',
    'CREATE INDEX expenses_spent_on ON expenses (spent_on)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    expenseCategories,
    salaryRuns,
    expenses,
    savingsAccounts,
    savingsEntries,
    holdings,
    investmentContributions,
    dividends,
    portfolioValuations,
    allocationRules,
    appSettings,
    expensesSpentOn,
  ];
}

typedef $$ExpenseCategoriesTableCreateCompanionBuilder =
    ExpenseCategoriesCompanion Function({
      Value<int> id,
      required String name,
      required String iconKey,
      required int paletteIndex,
      required int sortOrder,
      Value<bool> archived,
    });
typedef $$ExpenseCategoriesTableUpdateCompanionBuilder =
    ExpenseCategoriesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> iconKey,
      Value<int> paletteIndex,
      Value<int> sortOrder,
      Value<bool> archived,
    });

final class $$ExpenseCategoriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ExpenseCategoriesTable,
          ExpenseCategory
        > {
  $$ExpenseCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ExpensesTable, List<Expense>> _expensesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.expenses,
    aliasName: 'expense_categories__id__expenses__category_id',
  );

  $$ExpensesTableProcessedTableManager get expensesRefs {
    final manager = $$ExpensesTableTableManager(
      $_db,
      $_db.expenses,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_expensesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AllocationRulesTable, List<AllocationRule>>
  _allocationRulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.allocationRules,
    aliasName: 'expense_categories__id__allocation_rules__target_category_id',
  );

  $$AllocationRulesTableProcessedTableManager get allocationRulesRefs {
    final manager = $$AllocationRulesTableTableManager(
      $_db,
      $_db.allocationRules,
    ).filter((f) => f.targetCategoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _allocationRulesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExpenseCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $ExpenseCategoriesTable> {
  $$ExpenseCategoriesTableFilterComposer({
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

  ColumnFilters<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paletteIndex => $composableBuilder(
    column: $table.paletteIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> expensesRefs(
    Expression<bool> Function($$ExpensesTableFilterComposer f) f,
  ) {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableFilterComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> allocationRulesRefs(
    Expression<bool> Function($$AllocationRulesTableFilterComposer f) f,
  ) {
    final $$AllocationRulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.allocationRules,
      getReferencedColumn: (t) => t.targetCategoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AllocationRulesTableFilterComposer(
            $db: $db,
            $table: $db.allocationRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExpenseCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpenseCategoriesTable> {
  $$ExpenseCategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paletteIndex => $composableBuilder(
    column: $table.paletteIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExpenseCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpenseCategoriesTable> {
  $$ExpenseCategoriesTableAnnotationComposer({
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

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<int> get paletteIndex => $composableBuilder(
    column: $table.paletteIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  Expression<T> expensesRefs<T extends Object>(
    Expression<T> Function($$ExpensesTableAnnotationComposer a) f,
  ) {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableAnnotationComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> allocationRulesRefs<T extends Object>(
    Expression<T> Function($$AllocationRulesTableAnnotationComposer a) f,
  ) {
    final $$AllocationRulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.allocationRules,
      getReferencedColumn: (t) => t.targetCategoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AllocationRulesTableAnnotationComposer(
            $db: $db,
            $table: $db.allocationRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExpenseCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExpenseCategoriesTable,
          ExpenseCategory,
          $$ExpenseCategoriesTableFilterComposer,
          $$ExpenseCategoriesTableOrderingComposer,
          $$ExpenseCategoriesTableAnnotationComposer,
          $$ExpenseCategoriesTableCreateCompanionBuilder,
          $$ExpenseCategoriesTableUpdateCompanionBuilder,
          (ExpenseCategory, $$ExpenseCategoriesTableReferences),
          ExpenseCategory,
          PrefetchHooks Function({bool expensesRefs, bool allocationRulesRefs})
        > {
  $$ExpenseCategoriesTableTableManager(
    _$AppDatabase db,
    $ExpenseCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpenseCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpenseCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpenseCategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<int> paletteIndex = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> archived = const Value.absent(),
              }) => ExpenseCategoriesCompanion(
                id: id,
                name: name,
                iconKey: iconKey,
                paletteIndex: paletteIndex,
                sortOrder: sortOrder,
                archived: archived,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String iconKey,
                required int paletteIndex,
                required int sortOrder,
                Value<bool> archived = const Value.absent(),
              }) => ExpenseCategoriesCompanion.insert(
                id: id,
                name: name,
                iconKey: iconKey,
                paletteIndex: paletteIndex,
                sortOrder: sortOrder,
                archived: archived,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExpenseCategoriesTable, ExpenseCategory>(table),
                  $$ExpenseCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({expensesRefs = false, allocationRulesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (expensesRefs) db.expenses,
                    if (allocationRulesRefs) db.allocationRules,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (expensesRefs)
                        await $_getPrefetchedDataByColumns<
                          ExpenseCategory,
                          $ExpenseCategoriesTable,
                          Expense,
                          $ExpensesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExpenseCategoriesTableReferences
                              ._expensesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExpenseCategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).expensesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                      if (allocationRulesRefs)
                        await $_getPrefetchedDataByColumns<
                          ExpenseCategory,
                          $ExpenseCategoriesTable,
                          AllocationRule,
                          $AllocationRulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExpenseCategoriesTableReferences
                              ._allocationRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExpenseCategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).allocationRulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'target_category_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExpenseCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExpenseCategoriesTable,
      ExpenseCategory,
      $$ExpenseCategoriesTableFilterComposer,
      $$ExpenseCategoriesTableOrderingComposer,
      $$ExpenseCategoriesTableAnnotationComposer,
      $$ExpenseCategoriesTableCreateCompanionBuilder,
      $$ExpenseCategoriesTableUpdateCompanionBuilder,
      (ExpenseCategory, $$ExpenseCategoriesTableReferences),
      ExpenseCategory,
      PrefetchHooks Function({bool expensesRefs, bool allocationRulesRefs})
    >;
typedef $$SalaryRunsTableCreateCompanionBuilder = SalaryRunsCompanion Function({
  Value<int> id,
  required int year,
  required int month,
  required SalaryRunStatus status,
  Value<int?> salaryPaisa,
  Value<DateTime> processedAt,
});
typedef $$SalaryRunsTableUpdateCompanionBuilder = SalaryRunsCompanion Function({
  Value<int> id,
  Value<int> year,
  Value<int> month,
  Value<SalaryRunStatus> status,
  Value<int?> salaryPaisa,
  Value<DateTime> processedAt,
});

final class $$SalaryRunsTableReferences
    extends BaseReferences<_$AppDatabase, $SalaryRunsTable, SalaryRun> {
  $$SalaryRunsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ExpensesTable, List<Expense>> _expensesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.expenses,
    aliasName: 'salary_runs__id__expenses__salary_run_id',
  );

  $$ExpensesTableProcessedTableManager get expensesRefs {
    final manager = $$ExpensesTableTableManager(
      $_db,
      $_db.expenses,
    ).filter((f) => f.salaryRunId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_expensesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SavingsEntriesTable, List<SavingsEntry>>
  _savingsEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.savingsEntries,
    aliasName: 'salary_runs__id__savings_entries__salary_run_id',
  );

  $$SavingsEntriesTableProcessedTableManager get savingsEntriesRefs {
    final manager = $$SavingsEntriesTableTableManager(
      $_db,
      $_db.savingsEntries,
    ).filter((f) => f.salaryRunId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_savingsEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $InvestmentContributionsTable,
    List<InvestmentContribution>
  >
  _investmentContributionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.investmentContributions,
        aliasName: 'salary_runs__id__investment_contributions__salary_run_id',
      );

  $$InvestmentContributionsTableProcessedTableManager
  get investmentContributionsRefs {
    final manager = $$InvestmentContributionsTableTableManager(
      $_db,
      $_db.investmentContributions,
    ).filter((f) => f.salaryRunId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _investmentContributionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SalaryRunsTableFilterComposer
    extends Composer<_$AppDatabase, $SalaryRunsTable> {
  $$SalaryRunsTableFilterComposer({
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

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SalaryRunStatus, SalaryRunStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get salaryPaisa => $composableBuilder(
    column: $table.salaryPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> expensesRefs(
    Expression<bool> Function($$ExpensesTableFilterComposer f) f,
  ) {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.salaryRunId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableFilterComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> savingsEntriesRefs(
    Expression<bool> Function($$SavingsEntriesTableFilterComposer f) f,
  ) {
    final $$SavingsEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.savingsEntries,
      getReferencedColumn: (t) => t.salaryRunId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavingsEntriesTableFilterComposer(
            $db: $db,
            $table: $db.savingsEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> investmentContributionsRefs(
    Expression<bool> Function($$InvestmentContributionsTableFilterComposer f) f,
  ) {
    final $$InvestmentContributionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.investmentContributions,
          getReferencedColumn: (t) => t.salaryRunId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InvestmentContributionsTableFilterComposer(
                $db: $db,
                $table: $db.investmentContributions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SalaryRunsTableOrderingComposer
    extends Composer<_$AppDatabase, $SalaryRunsTable> {
  $$SalaryRunsTableOrderingComposer({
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

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get salaryPaisa => $composableBuilder(
    column: $table.salaryPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SalaryRunsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalaryRunsTable> {
  $$SalaryRunsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SalaryRunStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get salaryPaisa => $composableBuilder(
    column: $table.salaryPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => column,
  );

  Expression<T> expensesRefs<T extends Object>(
    Expression<T> Function($$ExpensesTableAnnotationComposer a) f,
  ) {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.salaryRunId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableAnnotationComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> savingsEntriesRefs<T extends Object>(
    Expression<T> Function($$SavingsEntriesTableAnnotationComposer a) f,
  ) {
    final $$SavingsEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.savingsEntries,
      getReferencedColumn: (t) => t.salaryRunId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavingsEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.savingsEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> investmentContributionsRefs<T extends Object>(
    Expression<T> Function($$InvestmentContributionsTableAnnotationComposer a)
    f,
  ) {
    final $$InvestmentContributionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.investmentContributions,
          getReferencedColumn: (t) => t.salaryRunId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InvestmentContributionsTableAnnotationComposer(
                $db: $db,
                $table: $db.investmentContributions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SalaryRunsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalaryRunsTable,
          SalaryRun,
          $$SalaryRunsTableFilterComposer,
          $$SalaryRunsTableOrderingComposer,
          $$SalaryRunsTableAnnotationComposer,
          $$SalaryRunsTableCreateCompanionBuilder,
          $$SalaryRunsTableUpdateCompanionBuilder,
          (SalaryRun, $$SalaryRunsTableReferences),
          SalaryRun,
          PrefetchHooks Function({
            bool expensesRefs,
            bool savingsEntriesRefs,
            bool investmentContributionsRefs,
          })
        > {
  $$SalaryRunsTableTableManager(_$AppDatabase db, $SalaryRunsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalaryRunsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalaryRunsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalaryRunsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<int> month = const Value.absent(),
                Value<SalaryRunStatus> status = const Value.absent(),
                Value<int?> salaryPaisa = const Value.absent(),
                Value<DateTime> processedAt = const Value.absent(),
              }) => SalaryRunsCompanion(
                id: id,
                year: year,
                month: month,
                status: status,
                salaryPaisa: salaryPaisa,
                processedAt: processedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int year,
                required int month,
                required SalaryRunStatus status,
                Value<int?> salaryPaisa = const Value.absent(),
                Value<DateTime> processedAt = const Value.absent(),
              }) => SalaryRunsCompanion.insert(
                id: id,
                year: year,
                month: month,
                status: status,
                salaryPaisa: salaryPaisa,
                processedAt: processedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SalaryRunsTable, SalaryRun>(table),
                  $$SalaryRunsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                expensesRefs = false,
                savingsEntriesRefs = false,
                investmentContributionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (expensesRefs) db.expenses,
                    if (savingsEntriesRefs) db.savingsEntries,
                    if (investmentContributionsRefs) db.investmentContributions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (expensesRefs)
                        await $_getPrefetchedDataByColumns<
                          SalaryRun,
                          $SalaryRunsTable,
                          Expense,
                          $ExpensesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SalaryRunsTableReferences
                              ._expensesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SalaryRunsTableReferences(
                                db,
                                table,
                                p0,
                              ).expensesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'salary_run_id',
                          typedResults: items,
                        ),
                      if (savingsEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          SalaryRun,
                          $SalaryRunsTable,
                          SavingsEntry,
                          $SavingsEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SalaryRunsTableReferences
                              ._savingsEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SalaryRunsTableReferences(
                                db,
                                table,
                                p0,
                              ).savingsEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'salary_run_id',
                          typedResults: items,
                        ),
                      if (investmentContributionsRefs)
                        await $_getPrefetchedDataByColumns<
                          SalaryRun,
                          $SalaryRunsTable,
                          InvestmentContribution,
                          $InvestmentContributionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SalaryRunsTableReferences
                              ._investmentContributionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SalaryRunsTableReferences(
                                db,
                                table,
                                p0,
                              ).investmentContributionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'salary_run_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SalaryRunsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalaryRunsTable,
      SalaryRun,
      $$SalaryRunsTableFilterComposer,
      $$SalaryRunsTableOrderingComposer,
      $$SalaryRunsTableAnnotationComposer,
      $$SalaryRunsTableCreateCompanionBuilder,
      $$SalaryRunsTableUpdateCompanionBuilder,
      (SalaryRun, $$SalaryRunsTableReferences),
      SalaryRun,
      PrefetchHooks Function({
        bool expensesRefs,
        bool savingsEntriesRefs,
        bool investmentContributionsRefs,
      })
    >;
typedef $$ExpensesTableCreateCompanionBuilder = ExpensesCompanion Function({
  Value<int> id,
  required int amountPaisa,
  required int categoryId,
  Value<String?> note,
  required DateTime spentOn,
  Value<DateTime> createdAt,
  Value<int?> salaryRunId,
});
typedef $$ExpensesTableUpdateCompanionBuilder = ExpensesCompanion Function({
  Value<int> id,
  Value<int> amountPaisa,
  Value<int> categoryId,
  Value<String?> note,
  Value<DateTime> spentOn,
  Value<DateTime> createdAt,
  Value<int?> salaryRunId,
});

final class $$ExpensesTableReferences
    extends BaseReferences<_$AppDatabase, $ExpensesTable, Expense> {
  $$ExpensesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ExpenseCategoriesTable _categoryIdTable(_$AppDatabase db) => db
      .expenseCategories
      .createAlias('expenses__category_id__expense_categories__id');

  $$ExpenseCategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$ExpenseCategoriesTableTableManager(
      $_db,
      $_db.expenseCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SalaryRunsTable _salaryRunIdTable(_$AppDatabase db) =>
      db.salaryRuns.createAlias('expenses__salary_run_id__salary_runs__id');

  $$SalaryRunsTableProcessedTableManager? get salaryRunId {
    final $_column = $_itemColumn<int>('salary_run_id');
    if ($_column == null) return null;
    final manager = $$SalaryRunsTableTableManager(
      $_db,
      $_db.salaryRuns,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_salaryRunIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExpensesTableFilterComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableFilterComposer({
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

  ColumnFilters<int> get amountPaisa => $composableBuilder(
    column: $table.amountPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get spentOn =>
      $composableBuilder(
        column: $table.spentOn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ExpenseCategoriesTableFilterComposer get categoryId {
    final $$ExpenseCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.expenseCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpenseCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.expenseCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryRunsTableFilterComposer get salaryRunId {
    final $$SalaryRunsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.salaryRunId,
      referencedTable: $db.salaryRuns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRunsTableFilterComposer(
            $db: $db,
            $table: $db.salaryRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpensesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableOrderingComposer({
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

  ColumnOrderings<int> get amountPaisa => $composableBuilder(
    column: $table.amountPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spentOn => $composableBuilder(
    column: $table.spentOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExpenseCategoriesTableOrderingComposer get categoryId {
    final $$ExpenseCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.expenseCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpenseCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.expenseCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryRunsTableOrderingComposer get salaryRunId {
    final $$SalaryRunsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.salaryRunId,
      referencedTable: $db.salaryRuns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRunsTableOrderingComposer(
            $db: $db,
            $table: $db.salaryRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountPaisa => $composableBuilder(
    column: $table.amountPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get spentOn =>
      $composableBuilder(column: $table.spentOn, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ExpenseCategoriesTableAnnotationComposer get categoryId {
    final $$ExpenseCategoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.expenseCategories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExpenseCategoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.expenseCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SalaryRunsTableAnnotationComposer get salaryRunId {
    final $$SalaryRunsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.salaryRunId,
      referencedTable: $db.salaryRuns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRunsTableAnnotationComposer(
            $db: $db,
            $table: $db.salaryRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpensesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExpensesTable,
          Expense,
          $$ExpensesTableFilterComposer,
          $$ExpensesTableOrderingComposer,
          $$ExpensesTableAnnotationComposer,
          $$ExpensesTableCreateCompanionBuilder,
          $$ExpensesTableUpdateCompanionBuilder,
          (Expense, $$ExpensesTableReferences),
          Expense,
          PrefetchHooks Function({bool categoryId, bool salaryRunId})
        > {
  $$ExpensesTableTableManager(_$AppDatabase db, $ExpensesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> amountPaisa = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> spentOn = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int?> salaryRunId = const Value.absent(),
              }) => ExpensesCompanion(
                id: id,
                amountPaisa: amountPaisa,
                categoryId: categoryId,
                note: note,
                spentOn: spentOn,
                createdAt: createdAt,
                salaryRunId: salaryRunId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int amountPaisa,
                required int categoryId,
                Value<String?> note = const Value.absent(),
                required DateTime spentOn,
                Value<DateTime> createdAt = const Value.absent(),
                Value<int?> salaryRunId = const Value.absent(),
              }) => ExpensesCompanion.insert(
                id: id,
                amountPaisa: amountPaisa,
                categoryId: categoryId,
                note: note,
                spentOn: spentOn,
                createdAt: createdAt,
                salaryRunId: salaryRunId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExpensesTable, Expense>(table),
                  $$ExpensesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryId = false, salaryRunId = false}) {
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
                    if (categoryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.categoryId,
                        referencedTable: $$ExpensesTableReferences
                            ._categoryIdTable(db),
                        referencedColumn: $$ExpensesTableReferences
                            ._categoryIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (salaryRunId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.salaryRunId,
                        referencedTable: $$ExpensesTableReferences
                            ._salaryRunIdTable(db),
                        referencedColumn: $$ExpensesTableReferences
                            ._salaryRunIdTable(db)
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

typedef $$ExpensesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExpensesTable,
      Expense,
      $$ExpensesTableFilterComposer,
      $$ExpensesTableOrderingComposer,
      $$ExpensesTableAnnotationComposer,
      $$ExpensesTableCreateCompanionBuilder,
      $$ExpensesTableUpdateCompanionBuilder,
      (Expense, $$ExpensesTableReferences),
      Expense,
      PrefetchHooks Function({bool categoryId, bool salaryRunId})
    >;
typedef $$SavingsAccountsTableCreateCompanionBuilder =
    SavingsAccountsCompanion Function({
      Value<int> id,
      required String name,
      Value<bool> isDefault,
      Value<bool> archived,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
    });
typedef $$SavingsAccountsTableUpdateCompanionBuilder =
    SavingsAccountsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<bool> isDefault,
      Value<bool> archived,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
    });

final class $$SavingsAccountsTableReferences
    extends
        BaseReferences<_$AppDatabase, $SavingsAccountsTable, SavingsAccount> {
  $$SavingsAccountsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$SavingsEntriesTable, List<SavingsEntry>>
  _savingsEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.savingsEntries,
    aliasName: 'savings_accounts__id__savings_entries__account_id',
  );

  $$SavingsEntriesTableProcessedTableManager get savingsEntriesRefs {
    final manager = $$SavingsEntriesTableTableManager(
      $_db,
      $_db.savingsEntries,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_savingsEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AllocationRulesTable, List<AllocationRule>>
  _allocationRulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.allocationRules,
    aliasName:
        'savings_accounts__id__allocation_rules__target_savings_account_id',
  );

  $$AllocationRulesTableProcessedTableManager get allocationRulesRefs {
    final manager =
        $$AllocationRulesTableTableManager($_db, $_db.allocationRules).filter(
          (f) =>
              f.targetSavingsAccountId.id.sqlEquals($_itemColumn<int>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _allocationRulesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SavingsAccountsTableFilterComposer
    extends Composer<_$AppDatabase, $SavingsAccountsTable> {
  $$SavingsAccountsTableFilterComposer({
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

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> savingsEntriesRefs(
    Expression<bool> Function($$SavingsEntriesTableFilterComposer f) f,
  ) {
    final $$SavingsEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.savingsEntries,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavingsEntriesTableFilterComposer(
            $db: $db,
            $table: $db.savingsEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> allocationRulesRefs(
    Expression<bool> Function($$AllocationRulesTableFilterComposer f) f,
  ) {
    final $$AllocationRulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.allocationRules,
      getReferencedColumn: (t) => t.targetSavingsAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AllocationRulesTableFilterComposer(
            $db: $db,
            $table: $db.allocationRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SavingsAccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $SavingsAccountsTable> {
  $$SavingsAccountsTableOrderingComposer({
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

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavingsAccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavingsAccountsTable> {
  $$SavingsAccountsTableAnnotationComposer({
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

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> savingsEntriesRefs<T extends Object>(
    Expression<T> Function($$SavingsEntriesTableAnnotationComposer a) f,
  ) {
    final $$SavingsEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.savingsEntries,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavingsEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.savingsEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> allocationRulesRefs<T extends Object>(
    Expression<T> Function($$AllocationRulesTableAnnotationComposer a) f,
  ) {
    final $$AllocationRulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.allocationRules,
      getReferencedColumn: (t) => t.targetSavingsAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AllocationRulesTableAnnotationComposer(
            $db: $db,
            $table: $db.allocationRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SavingsAccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavingsAccountsTable,
          SavingsAccount,
          $$SavingsAccountsTableFilterComposer,
          $$SavingsAccountsTableOrderingComposer,
          $$SavingsAccountsTableAnnotationComposer,
          $$SavingsAccountsTableCreateCompanionBuilder,
          $$SavingsAccountsTableUpdateCompanionBuilder,
          (SavingsAccount, $$SavingsAccountsTableReferences),
          SavingsAccount,
          PrefetchHooks Function({
            bool savingsEntriesRefs,
            bool allocationRulesRefs,
          })
        > {
  $$SavingsAccountsTableTableManager(
    _$AppDatabase db,
    $SavingsAccountsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavingsAccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavingsAccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavingsAccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SavingsAccountsCompanion(
                id: id,
                name: name,
                isDefault: isDefault,
                archived: archived,
                sortOrder: sortOrder,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<bool> isDefault = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SavingsAccountsCompanion.insert(
                id: id,
                name: name,
                isDefault: isDefault,
                archived: archived,
                sortOrder: sortOrder,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavingsAccountsTable, SavingsAccount>(table),
                  $$SavingsAccountsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({savingsEntriesRefs = false, allocationRulesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (savingsEntriesRefs) db.savingsEntries,
                    if (allocationRulesRefs) db.allocationRules,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (savingsEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          SavingsAccount,
                          $SavingsAccountsTable,
                          SavingsEntry,
                          $SavingsEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SavingsAccountsTableReferences
                              ._savingsEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SavingsAccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).savingsEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'account_id',
                          typedResults: items,
                        ),
                      if (allocationRulesRefs)
                        await $_getPrefetchedDataByColumns<
                          SavingsAccount,
                          $SavingsAccountsTable,
                          AllocationRule,
                          $AllocationRulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SavingsAccountsTableReferences
                              ._allocationRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SavingsAccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).allocationRulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'target_savings_account_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SavingsAccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavingsAccountsTable,
      SavingsAccount,
      $$SavingsAccountsTableFilterComposer,
      $$SavingsAccountsTableOrderingComposer,
      $$SavingsAccountsTableAnnotationComposer,
      $$SavingsAccountsTableCreateCompanionBuilder,
      $$SavingsAccountsTableUpdateCompanionBuilder,
      (SavingsAccount, $$SavingsAccountsTableReferences),
      SavingsAccount,
      PrefetchHooks Function({
        bool savingsEntriesRefs,
        bool allocationRulesRefs,
      })
    >;
typedef $$SavingsEntriesTableCreateCompanionBuilder =
    SavingsEntriesCompanion Function({
      Value<int> id,
      required int accountId,
      required SavingsEntryKind kind,
      required int amountPaisa,
      required DateTime entryDate,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<int?> salaryRunId,
    });
typedef $$SavingsEntriesTableUpdateCompanionBuilder =
    SavingsEntriesCompanion Function({
      Value<int> id,
      Value<int> accountId,
      Value<SavingsEntryKind> kind,
      Value<int> amountPaisa,
      Value<DateTime> entryDate,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<int?> salaryRunId,
    });

final class $$SavingsEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $SavingsEntriesTable, SavingsEntry> {
  $$SavingsEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SavingsAccountsTable _accountIdTable(_$AppDatabase db) => db
      .savingsAccounts
      .createAlias('savings_entries__account_id__savings_accounts__id');

  $$SavingsAccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<int>('account_id')!;

    final manager = $$SavingsAccountsTableTableManager(
      $_db,
      $_db.savingsAccounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SalaryRunsTable _salaryRunIdTable(_$AppDatabase db) => db.salaryRuns
      .createAlias('savings_entries__salary_run_id__salary_runs__id');

  $$SalaryRunsTableProcessedTableManager? get salaryRunId {
    final $_column = $_itemColumn<int>('salary_run_id');
    if ($_column == null) return null;
    final manager = $$SalaryRunsTableTableManager(
      $_db,
      $_db.salaryRuns,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_salaryRunIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SavingsEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SavingsEntriesTable> {
  $$SavingsEntriesTableFilterComposer({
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

  ColumnWithTypeConverterFilters<SavingsEntryKind, SavingsEntryKind, String>
  get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get amountPaisa => $composableBuilder(
    column: $table.amountPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get entryDate =>
      $composableBuilder(
        column: $table.entryDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SavingsAccountsTableFilterComposer get accountId {
    final $$SavingsAccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.savingsAccounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavingsAccountsTableFilterComposer(
            $db: $db,
            $table: $db.savingsAccounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryRunsTableFilterComposer get salaryRunId {
    final $$SalaryRunsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.salaryRunId,
      referencedTable: $db.salaryRuns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRunsTableFilterComposer(
            $db: $db,
            $table: $db.salaryRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SavingsEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SavingsEntriesTable> {
  $$SavingsEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaisa => $composableBuilder(
    column: $table.amountPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get entryDate => $composableBuilder(
    column: $table.entryDate,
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

  $$SavingsAccountsTableOrderingComposer get accountId {
    final $$SavingsAccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.savingsAccounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavingsAccountsTableOrderingComposer(
            $db: $db,
            $table: $db.savingsAccounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryRunsTableOrderingComposer get salaryRunId {
    final $$SalaryRunsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.salaryRunId,
      referencedTable: $db.salaryRuns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRunsTableOrderingComposer(
            $db: $db,
            $table: $db.salaryRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SavingsEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavingsEntriesTable> {
  $$SavingsEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SavingsEntryKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get amountPaisa => $composableBuilder(
    column: $table.amountPaisa,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get entryDate =>
      $composableBuilder(column: $table.entryDate, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$SavingsAccountsTableAnnotationComposer get accountId {
    final $$SavingsAccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.savingsAccounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavingsAccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.savingsAccounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryRunsTableAnnotationComposer get salaryRunId {
    final $$SalaryRunsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.salaryRunId,
      referencedTable: $db.salaryRuns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRunsTableAnnotationComposer(
            $db: $db,
            $table: $db.salaryRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SavingsEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavingsEntriesTable,
          SavingsEntry,
          $$SavingsEntriesTableFilterComposer,
          $$SavingsEntriesTableOrderingComposer,
          $$SavingsEntriesTableAnnotationComposer,
          $$SavingsEntriesTableCreateCompanionBuilder,
          $$SavingsEntriesTableUpdateCompanionBuilder,
          (SavingsEntry, $$SavingsEntriesTableReferences),
          SavingsEntry,
          PrefetchHooks Function({bool accountId, bool salaryRunId})
        > {
  $$SavingsEntriesTableTableManager(
    _$AppDatabase db,
    $SavingsEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavingsEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavingsEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavingsEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> accountId = const Value.absent(),
                Value<SavingsEntryKind> kind = const Value.absent(),
                Value<int> amountPaisa = const Value.absent(),
                Value<DateTime> entryDate = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int?> salaryRunId = const Value.absent(),
              }) => SavingsEntriesCompanion(
                id: id,
                accountId: accountId,
                kind: kind,
                amountPaisa: amountPaisa,
                entryDate: entryDate,
                note: note,
                createdAt: createdAt,
                salaryRunId: salaryRunId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int accountId,
                required SavingsEntryKind kind,
                required int amountPaisa,
                required DateTime entryDate,
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int?> salaryRunId = const Value.absent(),
              }) => SavingsEntriesCompanion.insert(
                id: id,
                accountId: accountId,
                kind: kind,
                amountPaisa: amountPaisa,
                entryDate: entryDate,
                note: note,
                createdAt: createdAt,
                salaryRunId: salaryRunId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavingsEntriesTable, SavingsEntry>(table),
                  $$SavingsEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false, salaryRunId = false}) {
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
                    if (accountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.accountId,
                        referencedTable: $$SavingsEntriesTableReferences
                            ._accountIdTable(db),
                        referencedColumn: $$SavingsEntriesTableReferences
                            ._accountIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (salaryRunId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.salaryRunId,
                        referencedTable: $$SavingsEntriesTableReferences
                            ._salaryRunIdTable(db),
                        referencedColumn: $$SavingsEntriesTableReferences
                            ._salaryRunIdTable(db)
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

typedef $$SavingsEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavingsEntriesTable,
      SavingsEntry,
      $$SavingsEntriesTableFilterComposer,
      $$SavingsEntriesTableOrderingComposer,
      $$SavingsEntriesTableAnnotationComposer,
      $$SavingsEntriesTableCreateCompanionBuilder,
      $$SavingsEntriesTableUpdateCompanionBuilder,
      (SavingsEntry, $$SavingsEntriesTableReferences),
      SavingsEntry,
      PrefetchHooks Function({bool accountId, bool salaryRunId})
    >;
typedef $$HoldingsTableCreateCompanionBuilder = HoldingsCompanion Function({
  Value<int> id,
  required String name,
  required HoldingCategory category,
  Value<String?> notes,
  Value<int> sortOrder,
  Value<bool> archived,
});
typedef $$HoldingsTableUpdateCompanionBuilder = HoldingsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<HoldingCategory> category,
  Value<String?> notes,
  Value<int> sortOrder,
  Value<bool> archived,
});

final class $$HoldingsTableReferences
    extends BaseReferences<_$AppDatabase, $HoldingsTable, Holding> {
  $$HoldingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $InvestmentContributionsTable,
    List<InvestmentContribution>
  >
  _investmentContributionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.investmentContributions,
        aliasName: 'holdings__id__investment_contributions__holding_id',
      );

  $$InvestmentContributionsTableProcessedTableManager
  get investmentContributionsRefs {
    final manager = $$InvestmentContributionsTableTableManager(
      $_db,
      $_db.investmentContributions,
    ).filter((f) => f.holdingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _investmentContributionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DividendsTable, List<Dividend>>
  _dividendsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dividends,
    aliasName: 'holdings__id__dividends__holding_id',
  );

  $$DividendsTableProcessedTableManager get dividendsRefs {
    final manager = $$DividendsTableTableManager(
      $_db,
      $_db.dividends,
    ).filter((f) => f.holdingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dividendsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AllocationRulesTable, List<AllocationRule>>
  _allocationRulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.allocationRules,
    aliasName: 'holdings__id__allocation_rules__target_holding_id',
  );

  $$AllocationRulesTableProcessedTableManager get allocationRulesRefs {
    final manager = $$AllocationRulesTableTableManager(
      $_db,
      $_db.allocationRules,
    ).filter((f) => f.targetHoldingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _allocationRulesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HoldingsTableFilterComposer
    extends Composer<_$AppDatabase, $HoldingsTable> {
  $$HoldingsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<HoldingCategory, HoldingCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> investmentContributionsRefs(
    Expression<bool> Function($$InvestmentContributionsTableFilterComposer f) f,
  ) {
    final $$InvestmentContributionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.investmentContributions,
          getReferencedColumn: (t) => t.holdingId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InvestmentContributionsTableFilterComposer(
                $db: $db,
                $table: $db.investmentContributions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> dividendsRefs(
    Expression<bool> Function($$DividendsTableFilterComposer f) f,
  ) {
    final $$DividendsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dividends,
      getReferencedColumn: (t) => t.holdingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DividendsTableFilterComposer(
            $db: $db,
            $table: $db.dividends,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> allocationRulesRefs(
    Expression<bool> Function($$AllocationRulesTableFilterComposer f) f,
  ) {
    final $$AllocationRulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.allocationRules,
      getReferencedColumn: (t) => t.targetHoldingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AllocationRulesTableFilterComposer(
            $db: $db,
            $table: $db.allocationRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HoldingsTableOrderingComposer
    extends Composer<_$AppDatabase, $HoldingsTable> {
  $$HoldingsTableOrderingComposer({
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

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HoldingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HoldingsTable> {
  $$HoldingsTableAnnotationComposer({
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

  GeneratedColumnWithTypeConverter<HoldingCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  Expression<T> investmentContributionsRefs<T extends Object>(
    Expression<T> Function($$InvestmentContributionsTableAnnotationComposer a)
    f,
  ) {
    final $$InvestmentContributionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.investmentContributions,
          getReferencedColumn: (t) => t.holdingId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InvestmentContributionsTableAnnotationComposer(
                $db: $db,
                $table: $db.investmentContributions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> dividendsRefs<T extends Object>(
    Expression<T> Function($$DividendsTableAnnotationComposer a) f,
  ) {
    final $$DividendsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dividends,
      getReferencedColumn: (t) => t.holdingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DividendsTableAnnotationComposer(
            $db: $db,
            $table: $db.dividends,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> allocationRulesRefs<T extends Object>(
    Expression<T> Function($$AllocationRulesTableAnnotationComposer a) f,
  ) {
    final $$AllocationRulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.allocationRules,
      getReferencedColumn: (t) => t.targetHoldingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AllocationRulesTableAnnotationComposer(
            $db: $db,
            $table: $db.allocationRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HoldingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HoldingsTable,
          Holding,
          $$HoldingsTableFilterComposer,
          $$HoldingsTableOrderingComposer,
          $$HoldingsTableAnnotationComposer,
          $$HoldingsTableCreateCompanionBuilder,
          $$HoldingsTableUpdateCompanionBuilder,
          (Holding, $$HoldingsTableReferences),
          Holding,
          PrefetchHooks Function({
            bool investmentContributionsRefs,
            bool dividendsRefs,
            bool allocationRulesRefs,
          })
        > {
  $$HoldingsTableTableManager(_$AppDatabase db, $HoldingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HoldingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HoldingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HoldingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<HoldingCategory> category = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> archived = const Value.absent(),
              }) => HoldingsCompanion(
                id: id,
                name: name,
                category: category,
                notes: notes,
                sortOrder: sortOrder,
                archived: archived,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required HoldingCategory category,
                Value<String?> notes = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> archived = const Value.absent(),
              }) => HoldingsCompanion.insert(
                id: id,
                name: name,
                category: category,
                notes: notes,
                sortOrder: sortOrder,
                archived: archived,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HoldingsTable, Holding>(table),
                  $$HoldingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                investmentContributionsRefs = false,
                dividendsRefs = false,
                allocationRulesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (investmentContributionsRefs) db.investmentContributions,
                    if (dividendsRefs) db.dividends,
                    if (allocationRulesRefs) db.allocationRules,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (investmentContributionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Holding,
                          $HoldingsTable,
                          InvestmentContribution,
                          $InvestmentContributionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$HoldingsTableReferences
                              ._investmentContributionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HoldingsTableReferences(
                                db,
                                table,
                                p0,
                              ).investmentContributionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'holding_id',
                          typedResults: items,
                        ),
                      if (dividendsRefs)
                        await $_getPrefetchedDataByColumns<
                          Holding,
                          $HoldingsTable,
                          Dividend,
                          $DividendsTable
                        >(
                          currentTable: table,
                          referencedTable: $$HoldingsTableReferences
                              ._dividendsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HoldingsTableReferences(
                                db,
                                table,
                                p0,
                              ).dividendsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'holding_id',
                          typedResults: items,
                        ),
                      if (allocationRulesRefs)
                        await $_getPrefetchedDataByColumns<
                          Holding,
                          $HoldingsTable,
                          AllocationRule,
                          $AllocationRulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$HoldingsTableReferences
                              ._allocationRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HoldingsTableReferences(
                                db,
                                table,
                                p0,
                              ).allocationRulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'target_holding_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$HoldingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HoldingsTable,
      Holding,
      $$HoldingsTableFilterComposer,
      $$HoldingsTableOrderingComposer,
      $$HoldingsTableAnnotationComposer,
      $$HoldingsTableCreateCompanionBuilder,
      $$HoldingsTableUpdateCompanionBuilder,
      (Holding, $$HoldingsTableReferences),
      Holding,
      PrefetchHooks Function({
        bool investmentContributionsRefs,
        bool dividendsRefs,
        bool allocationRulesRefs,
      })
    >;
typedef $$InvestmentContributionsTableCreateCompanionBuilder =
    InvestmentContributionsCompanion Function({
      Value<int> id,
      required int holdingId,
      required int amountPaisa,
      required DateTime contributedOn,
      required RecordSource source,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<int?> salaryRunId,
    });
typedef $$InvestmentContributionsTableUpdateCompanionBuilder =
    InvestmentContributionsCompanion Function({
      Value<int> id,
      Value<int> holdingId,
      Value<int> amountPaisa,
      Value<DateTime> contributedOn,
      Value<RecordSource> source,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<int?> salaryRunId,
    });

final class $$InvestmentContributionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InvestmentContributionsTable,
          InvestmentContribution
        > {
  $$InvestmentContributionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HoldingsTable _holdingIdTable(_$AppDatabase db) => db.holdings
      .createAlias('investment_contributions__holding_id__holdings__id');

  $$HoldingsTableProcessedTableManager get holdingId {
    final $_column = $_itemColumn<int>('holding_id')!;

    final manager = $$HoldingsTableTableManager(
      $_db,
      $_db.holdings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_holdingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SalaryRunsTable _salaryRunIdTable(_$AppDatabase db) => db.salaryRuns
      .createAlias('investment_contributions__salary_run_id__salary_runs__id');

  $$SalaryRunsTableProcessedTableManager? get salaryRunId {
    final $_column = $_itemColumn<int>('salary_run_id');
    if ($_column == null) return null;
    final manager = $$SalaryRunsTableTableManager(
      $_db,
      $_db.salaryRuns,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_salaryRunIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InvestmentContributionsTableFilterComposer
    extends Composer<_$AppDatabase, $InvestmentContributionsTable> {
  $$InvestmentContributionsTableFilterComposer({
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

  ColumnFilters<int> get amountPaisa => $composableBuilder(
    column: $table.amountPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get contributedOn =>
      $composableBuilder(
        column: $table.contributedOn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<RecordSource, RecordSource, String>
  get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$HoldingsTableFilterComposer get holdingId {
    final $$HoldingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.holdingId,
      referencedTable: $db.holdings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HoldingsTableFilterComposer(
            $db: $db,
            $table: $db.holdings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryRunsTableFilterComposer get salaryRunId {
    final $$SalaryRunsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.salaryRunId,
      referencedTable: $db.salaryRuns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRunsTableFilterComposer(
            $db: $db,
            $table: $db.salaryRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvestmentContributionsTableOrderingComposer
    extends Composer<_$AppDatabase, $InvestmentContributionsTable> {
  $$InvestmentContributionsTableOrderingComposer({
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

  ColumnOrderings<int> get amountPaisa => $composableBuilder(
    column: $table.amountPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contributedOn => $composableBuilder(
    column: $table.contributedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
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

  $$HoldingsTableOrderingComposer get holdingId {
    final $$HoldingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.holdingId,
      referencedTable: $db.holdings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HoldingsTableOrderingComposer(
            $db: $db,
            $table: $db.holdings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryRunsTableOrderingComposer get salaryRunId {
    final $$SalaryRunsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.salaryRunId,
      referencedTable: $db.salaryRuns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRunsTableOrderingComposer(
            $db: $db,
            $table: $db.salaryRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvestmentContributionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InvestmentContributionsTable> {
  $$InvestmentContributionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountPaisa => $composableBuilder(
    column: $table.amountPaisa,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get contributedOn =>
      $composableBuilder(
        column: $table.contributedOn,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<RecordSource, String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$HoldingsTableAnnotationComposer get holdingId {
    final $$HoldingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.holdingId,
      referencedTable: $db.holdings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HoldingsTableAnnotationComposer(
            $db: $db,
            $table: $db.holdings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryRunsTableAnnotationComposer get salaryRunId {
    final $$SalaryRunsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.salaryRunId,
      referencedTable: $db.salaryRuns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRunsTableAnnotationComposer(
            $db: $db,
            $table: $db.salaryRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvestmentContributionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InvestmentContributionsTable,
          InvestmentContribution,
          $$InvestmentContributionsTableFilterComposer,
          $$InvestmentContributionsTableOrderingComposer,
          $$InvestmentContributionsTableAnnotationComposer,
          $$InvestmentContributionsTableCreateCompanionBuilder,
          $$InvestmentContributionsTableUpdateCompanionBuilder,
          (InvestmentContribution, $$InvestmentContributionsTableReferences),
          InvestmentContribution,
          PrefetchHooks Function({bool holdingId, bool salaryRunId})
        > {
  $$InvestmentContributionsTableTableManager(
    _$AppDatabase db,
    $InvestmentContributionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InvestmentContributionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$InvestmentContributionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InvestmentContributionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> holdingId = const Value.absent(),
                Value<int> amountPaisa = const Value.absent(),
                Value<DateTime> contributedOn = const Value.absent(),
                Value<RecordSource> source = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int?> salaryRunId = const Value.absent(),
              }) => InvestmentContributionsCompanion(
                id: id,
                holdingId: holdingId,
                amountPaisa: amountPaisa,
                contributedOn: contributedOn,
                source: source,
                note: note,
                createdAt: createdAt,
                salaryRunId: salaryRunId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int holdingId,
                required int amountPaisa,
                required DateTime contributedOn,
                required RecordSource source,
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int?> salaryRunId = const Value.absent(),
              }) => InvestmentContributionsCompanion.insert(
                id: id,
                holdingId: holdingId,
                amountPaisa: amountPaisa,
                contributedOn: contributedOn,
                source: source,
                note: note,
                createdAt: createdAt,
                salaryRunId: salaryRunId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $InvestmentContributionsTable,
                    InvestmentContribution
                  >(table),
                  $$InvestmentContributionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({holdingId = false, salaryRunId = false}) {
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
                    if (holdingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.holdingId,
                        referencedTable:
                            $$InvestmentContributionsTableReferences
                                ._holdingIdTable(db),
                        referencedColumn:
                            $$InvestmentContributionsTableReferences
                                ._holdingIdTable(db)
                                .id,
                      ) as T;
                    }
                    if (salaryRunId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.salaryRunId,
                        referencedTable:
                            $$InvestmentContributionsTableReferences
                                ._salaryRunIdTable(db),
                        referencedColumn:
                            $$InvestmentContributionsTableReferences
                                ._salaryRunIdTable(db)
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

typedef $$InvestmentContributionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InvestmentContributionsTable,
      InvestmentContribution,
      $$InvestmentContributionsTableFilterComposer,
      $$InvestmentContributionsTableOrderingComposer,
      $$InvestmentContributionsTableAnnotationComposer,
      $$InvestmentContributionsTableCreateCompanionBuilder,
      $$InvestmentContributionsTableUpdateCompanionBuilder,
      (InvestmentContribution, $$InvestmentContributionsTableReferences),
      InvestmentContribution,
      PrefetchHooks Function({bool holdingId, bool salaryRunId})
    >;
typedef $$DividendsTableCreateCompanionBuilder = DividendsCompanion Function({
  Value<int> id,
  required int holdingId,
  required int amountPaisa,
  required DateTime receivedOn,
  required RecordSource source,
  Value<String?> note,
  Value<DateTime> createdAt,
});
typedef $$DividendsTableUpdateCompanionBuilder = DividendsCompanion Function({
  Value<int> id,
  Value<int> holdingId,
  Value<int> amountPaisa,
  Value<DateTime> receivedOn,
  Value<RecordSource> source,
  Value<String?> note,
  Value<DateTime> createdAt,
});

final class $$DividendsTableReferences
    extends BaseReferences<_$AppDatabase, $DividendsTable, Dividend> {
  $$DividendsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $HoldingsTable _holdingIdTable(_$AppDatabase db) =>
      db.holdings.createAlias('dividends__holding_id__holdings__id');

  $$HoldingsTableProcessedTableManager get holdingId {
    final $_column = $_itemColumn<int>('holding_id')!;

    final manager = $$HoldingsTableTableManager(
      $_db,
      $_db.holdings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_holdingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DividendsTableFilterComposer
    extends Composer<_$AppDatabase, $DividendsTable> {
  $$DividendsTableFilterComposer({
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

  ColumnFilters<int> get amountPaisa => $composableBuilder(
    column: $table.amountPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get receivedOn =>
      $composableBuilder(
        column: $table.receivedOn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<RecordSource, RecordSource, String>
  get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$HoldingsTableFilterComposer get holdingId {
    final $$HoldingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.holdingId,
      referencedTable: $db.holdings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HoldingsTableFilterComposer(
            $db: $db,
            $table: $db.holdings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DividendsTableOrderingComposer
    extends Composer<_$AppDatabase, $DividendsTable> {
  $$DividendsTableOrderingComposer({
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

  ColumnOrderings<int> get amountPaisa => $composableBuilder(
    column: $table.amountPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get receivedOn => $composableBuilder(
    column: $table.receivedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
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

  $$HoldingsTableOrderingComposer get holdingId {
    final $$HoldingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.holdingId,
      referencedTable: $db.holdings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HoldingsTableOrderingComposer(
            $db: $db,
            $table: $db.holdings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DividendsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DividendsTable> {
  $$DividendsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountPaisa => $composableBuilder(
    column: $table.amountPaisa,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get receivedOn =>
      $composableBuilder(
        column: $table.receivedOn,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<RecordSource, String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$HoldingsTableAnnotationComposer get holdingId {
    final $$HoldingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.holdingId,
      referencedTable: $db.holdings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HoldingsTableAnnotationComposer(
            $db: $db,
            $table: $db.holdings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DividendsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DividendsTable,
          Dividend,
          $$DividendsTableFilterComposer,
          $$DividendsTableOrderingComposer,
          $$DividendsTableAnnotationComposer,
          $$DividendsTableCreateCompanionBuilder,
          $$DividendsTableUpdateCompanionBuilder,
          (Dividend, $$DividendsTableReferences),
          Dividend,
          PrefetchHooks Function({bool holdingId})
        > {
  $$DividendsTableTableManager(_$AppDatabase db, $DividendsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DividendsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DividendsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DividendsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> holdingId = const Value.absent(),
                Value<int> amountPaisa = const Value.absent(),
                Value<DateTime> receivedOn = const Value.absent(),
                Value<RecordSource> source = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => DividendsCompanion(
                id: id,
                holdingId: holdingId,
                amountPaisa: amountPaisa,
                receivedOn: receivedOn,
                source: source,
                note: note,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int holdingId,
                required int amountPaisa,
                required DateTime receivedOn,
                required RecordSource source,
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => DividendsCompanion.insert(
                id: id,
                holdingId: holdingId,
                amountPaisa: amountPaisa,
                receivedOn: receivedOn,
                source: source,
                note: note,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DividendsTable, Dividend>(table),
                  $$DividendsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({holdingId = false}) {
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
                    if (holdingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.holdingId,
                        referencedTable: $$DividendsTableReferences
                            ._holdingIdTable(db),
                        referencedColumn: $$DividendsTableReferences
                            ._holdingIdTable(db)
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

typedef $$DividendsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DividendsTable,
      Dividend,
      $$DividendsTableFilterComposer,
      $$DividendsTableOrderingComposer,
      $$DividendsTableAnnotationComposer,
      $$DividendsTableCreateCompanionBuilder,
      $$DividendsTableUpdateCompanionBuilder,
      (Dividend, $$DividendsTableReferences),
      Dividend,
      PrefetchHooks Function({bool holdingId})
    >;
typedef $$PortfolioValuationsTableCreateCompanionBuilder =
    PortfolioValuationsCompanion Function({
      Value<int> id,
      required int year,
      required int month,
      required int valuePaisa,
    });
typedef $$PortfolioValuationsTableUpdateCompanionBuilder =
    PortfolioValuationsCompanion Function({
      Value<int> id,
      Value<int> year,
      Value<int> month,
      Value<int> valuePaisa,
    });

class $$PortfolioValuationsTableFilterComposer
    extends Composer<_$AppDatabase, $PortfolioValuationsTable> {
  $$PortfolioValuationsTableFilterComposer({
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

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get valuePaisa => $composableBuilder(
    column: $table.valuePaisa,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PortfolioValuationsTableOrderingComposer
    extends Composer<_$AppDatabase, $PortfolioValuationsTable> {
  $$PortfolioValuationsTableOrderingComposer({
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

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get valuePaisa => $composableBuilder(
    column: $table.valuePaisa,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PortfolioValuationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PortfolioValuationsTable> {
  $$PortfolioValuationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<int> get valuePaisa => $composableBuilder(
    column: $table.valuePaisa,
    builder: (column) => column,
  );
}

class $$PortfolioValuationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PortfolioValuationsTable,
          PortfolioValuation,
          $$PortfolioValuationsTableFilterComposer,
          $$PortfolioValuationsTableOrderingComposer,
          $$PortfolioValuationsTableAnnotationComposer,
          $$PortfolioValuationsTableCreateCompanionBuilder,
          $$PortfolioValuationsTableUpdateCompanionBuilder,
          (
            PortfolioValuation,
            BaseReferences<
              _$AppDatabase,
              $PortfolioValuationsTable,
              PortfolioValuation
            >,
          ),
          PortfolioValuation,
          PrefetchHooks Function()
        > {
  $$PortfolioValuationsTableTableManager(
    _$AppDatabase db,
    $PortfolioValuationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PortfolioValuationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PortfolioValuationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PortfolioValuationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<int> month = const Value.absent(),
                Value<int> valuePaisa = const Value.absent(),
              }) => PortfolioValuationsCompanion(
                id: id,
                year: year,
                month: month,
                valuePaisa: valuePaisa,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int year,
                required int month,
                required int valuePaisa,
              }) => PortfolioValuationsCompanion.insert(
                id: id,
                year: year,
                month: month,
                valuePaisa: valuePaisa,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PortfolioValuationsTable, PortfolioValuation>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $PortfolioValuationsTable,
                    PortfolioValuation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PortfolioValuationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PortfolioValuationsTable,
      PortfolioValuation,
      $$PortfolioValuationsTableFilterComposer,
      $$PortfolioValuationsTableOrderingComposer,
      $$PortfolioValuationsTableAnnotationComposer,
      $$PortfolioValuationsTableCreateCompanionBuilder,
      $$PortfolioValuationsTableUpdateCompanionBuilder,
      (
        PortfolioValuation,
        BaseReferences<
          _$AppDatabase,
          $PortfolioValuationsTable,
          PortfolioValuation
        >,
      ),
      PortfolioValuation,
      PrefetchHooks Function()
    >;
typedef $$AllocationRulesTableCreateCompanionBuilder =
    AllocationRulesCompanion Function({
      Value<int> id,
      required String name,
      required AllocationKind kind,
      required AllocationAmountType amountType,
      Value<int?> fixedAmountPaisa,
      Value<int?> percentBasisPoints,
      Value<int?> targetCategoryId,
      Value<int?> targetSavingsAccountId,
      Value<int?> targetHoldingId,
      Value<bool> active,
      Value<int> sortOrder,
    });
typedef $$AllocationRulesTableUpdateCompanionBuilder =
    AllocationRulesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<AllocationKind> kind,
      Value<AllocationAmountType> amountType,
      Value<int?> fixedAmountPaisa,
      Value<int?> percentBasisPoints,
      Value<int?> targetCategoryId,
      Value<int?> targetSavingsAccountId,
      Value<int?> targetHoldingId,
      Value<bool> active,
      Value<int> sortOrder,
    });

final class $$AllocationRulesTableReferences
    extends
        BaseReferences<_$AppDatabase, $AllocationRulesTable, AllocationRule> {
  $$AllocationRulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExpenseCategoriesTable _targetCategoryIdTable(_$AppDatabase db) =>
      db.expenseCategories.createAlias(
        'allocation_rules__target_category_id__expense_categories__id',
      );

  $$ExpenseCategoriesTableProcessedTableManager? get targetCategoryId {
    final $_column = $_itemColumn<int>('target_category_id');
    if ($_column == null) return null;
    final manager = $$ExpenseCategoriesTableTableManager(
      $_db,
      $_db.expenseCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_targetCategoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SavingsAccountsTable _targetSavingsAccountIdTable(_$AppDatabase db) =>
      db.savingsAccounts.createAlias(
        'allocation_rules__target_savings_account_id__savings_accounts__id',
      );

  $$SavingsAccountsTableProcessedTableManager? get targetSavingsAccountId {
    final $_column = $_itemColumn<int>('target_savings_account_id');
    if ($_column == null) return null;
    final manager = $$SavingsAccountsTableTableManager(
      $_db,
      $_db.savingsAccounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _targetSavingsAccountIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $HoldingsTable _targetHoldingIdTable(_$AppDatabase db) => db.holdings
      .createAlias('allocation_rules__target_holding_id__holdings__id');

  $$HoldingsTableProcessedTableManager? get targetHoldingId {
    final $_column = $_itemColumn<int>('target_holding_id');
    if ($_column == null) return null;
    final manager = $$HoldingsTableTableManager(
      $_db,
      $_db.holdings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_targetHoldingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AllocationRulesTableFilterComposer
    extends Composer<_$AppDatabase, $AllocationRulesTable> {
  $$AllocationRulesTableFilterComposer({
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

  ColumnWithTypeConverterFilters<AllocationKind, AllocationKind, String>
  get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    AllocationAmountType,
    AllocationAmountType,
    String
  >
  get amountType => $composableBuilder(
    column: $table.amountType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get fixedAmountPaisa => $composableBuilder(
    column: $table.fixedAmountPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get percentBasisPoints => $composableBuilder(
    column: $table.percentBasisPoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$ExpenseCategoriesTableFilterComposer get targetCategoryId {
    final $$ExpenseCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetCategoryId,
      referencedTable: $db.expenseCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpenseCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.expenseCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SavingsAccountsTableFilterComposer get targetSavingsAccountId {
    final $$SavingsAccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetSavingsAccountId,
      referencedTable: $db.savingsAccounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavingsAccountsTableFilterComposer(
            $db: $db,
            $table: $db.savingsAccounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HoldingsTableFilterComposer get targetHoldingId {
    final $$HoldingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetHoldingId,
      referencedTable: $db.holdings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HoldingsTableFilterComposer(
            $db: $db,
            $table: $db.holdings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AllocationRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $AllocationRulesTable> {
  $$AllocationRulesTableOrderingComposer({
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

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get amountType => $composableBuilder(
    column: $table.amountType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fixedAmountPaisa => $composableBuilder(
    column: $table.fixedAmountPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get percentBasisPoints => $composableBuilder(
    column: $table.percentBasisPoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExpenseCategoriesTableOrderingComposer get targetCategoryId {
    final $$ExpenseCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetCategoryId,
      referencedTable: $db.expenseCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpenseCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.expenseCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SavingsAccountsTableOrderingComposer get targetSavingsAccountId {
    final $$SavingsAccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetSavingsAccountId,
      referencedTable: $db.savingsAccounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavingsAccountsTableOrderingComposer(
            $db: $db,
            $table: $db.savingsAccounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HoldingsTableOrderingComposer get targetHoldingId {
    final $$HoldingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetHoldingId,
      referencedTable: $db.holdings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HoldingsTableOrderingComposer(
            $db: $db,
            $table: $db.holdings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AllocationRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AllocationRulesTable> {
  $$AllocationRulesTableAnnotationComposer({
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

  GeneratedColumnWithTypeConverter<AllocationKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AllocationAmountType, String>
  get amountType => $composableBuilder(
    column: $table.amountType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fixedAmountPaisa => $composableBuilder(
    column: $table.fixedAmountPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get percentBasisPoints => $composableBuilder(
    column: $table.percentBasisPoints,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$ExpenseCategoriesTableAnnotationComposer get targetCategoryId {
    final $$ExpenseCategoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.targetCategoryId,
          referencedTable: $db.expenseCategories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExpenseCategoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.expenseCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SavingsAccountsTableAnnotationComposer get targetSavingsAccountId {
    final $$SavingsAccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetSavingsAccountId,
      referencedTable: $db.savingsAccounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavingsAccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.savingsAccounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HoldingsTableAnnotationComposer get targetHoldingId {
    final $$HoldingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetHoldingId,
      referencedTable: $db.holdings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HoldingsTableAnnotationComposer(
            $db: $db,
            $table: $db.holdings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AllocationRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AllocationRulesTable,
          AllocationRule,
          $$AllocationRulesTableFilterComposer,
          $$AllocationRulesTableOrderingComposer,
          $$AllocationRulesTableAnnotationComposer,
          $$AllocationRulesTableCreateCompanionBuilder,
          $$AllocationRulesTableUpdateCompanionBuilder,
          (AllocationRule, $$AllocationRulesTableReferences),
          AllocationRule,
          PrefetchHooks Function({
            bool targetCategoryId,
            bool targetSavingsAccountId,
            bool targetHoldingId,
          })
        > {
  $$AllocationRulesTableTableManager(
    _$AppDatabase db,
    $AllocationRulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AllocationRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AllocationRulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AllocationRulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<AllocationKind> kind = const Value.absent(),
                Value<AllocationAmountType> amountType = const Value.absent(),
                Value<int?> fixedAmountPaisa = const Value.absent(),
                Value<int?> percentBasisPoints = const Value.absent(),
                Value<int?> targetCategoryId = const Value.absent(),
                Value<int?> targetSavingsAccountId = const Value.absent(),
                Value<int?> targetHoldingId = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => AllocationRulesCompanion(
                id: id,
                name: name,
                kind: kind,
                amountType: amountType,
                fixedAmountPaisa: fixedAmountPaisa,
                percentBasisPoints: percentBasisPoints,
                targetCategoryId: targetCategoryId,
                targetSavingsAccountId: targetSavingsAccountId,
                targetHoldingId: targetHoldingId,
                active: active,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required AllocationKind kind,
                required AllocationAmountType amountType,
                Value<int?> fixedAmountPaisa = const Value.absent(),
                Value<int?> percentBasisPoints = const Value.absent(),
                Value<int?> targetCategoryId = const Value.absent(),
                Value<int?> targetSavingsAccountId = const Value.absent(),
                Value<int?> targetHoldingId = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => AllocationRulesCompanion.insert(
                id: id,
                name: name,
                kind: kind,
                amountType: amountType,
                fixedAmountPaisa: fixedAmountPaisa,
                percentBasisPoints: percentBasisPoints,
                targetCategoryId: targetCategoryId,
                targetSavingsAccountId: targetSavingsAccountId,
                targetHoldingId: targetHoldingId,
                active: active,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AllocationRulesTable, AllocationRule>(table),
                  $$AllocationRulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                targetCategoryId = false,
                targetSavingsAccountId = false,
                targetHoldingId = false,
              }) {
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
                        if (targetCategoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.targetCategoryId,
                            referencedTable: $$AllocationRulesTableReferences
                                ._targetCategoryIdTable(db),
                            referencedColumn: $$AllocationRulesTableReferences
                                ._targetCategoryIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (targetSavingsAccountId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.targetSavingsAccountId,
                            referencedTable: $$AllocationRulesTableReferences
                                ._targetSavingsAccountIdTable(db),
                            referencedColumn: $$AllocationRulesTableReferences
                                ._targetSavingsAccountIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (targetHoldingId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.targetHoldingId,
                            referencedTable: $$AllocationRulesTableReferences
                                ._targetHoldingIdTable(db),
                            referencedColumn: $$AllocationRulesTableReferences
                                ._targetHoldingIdTable(db)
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

typedef $$AllocationRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AllocationRulesTable,
      AllocationRule,
      $$AllocationRulesTableFilterComposer,
      $$AllocationRulesTableOrderingComposer,
      $$AllocationRulesTableAnnotationComposer,
      $$AllocationRulesTableCreateCompanionBuilder,
      $$AllocationRulesTableUpdateCompanionBuilder,
      (AllocationRule, $$AllocationRulesTableReferences),
      AllocationRule,
      PrefetchHooks Function({
        bool targetCategoryId,
        bool targetSavingsAccountId,
        bool targetHoldingId,
      })
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<int> salaryDay,
      Value<int?> defaultSalaryPaisa,
      Value<int?> trackingStartYear,
      Value<int?> trackingStartMonth,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<int> salaryDay,
      Value<int?> defaultSalaryPaisa,
      Value<int?> trackingStartYear,
      Value<int?> trackingStartMonth,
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
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get salaryDay => $composableBuilder(
    column: $table.salaryDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultSalaryPaisa => $composableBuilder(
    column: $table.defaultSalaryPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get trackingStartYear => $composableBuilder(
    column: $table.trackingStartYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get trackingStartMonth => $composableBuilder(
    column: $table.trackingStartMonth,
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
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get salaryDay => $composableBuilder(
    column: $table.salaryDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultSalaryPaisa => $composableBuilder(
    column: $table.defaultSalaryPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get trackingStartYear => $composableBuilder(
    column: $table.trackingStartYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get trackingStartMonth => $composableBuilder(
    column: $table.trackingStartMonth,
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
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get salaryDay =>
      $composableBuilder(column: $table.salaryDay, builder: (column) => column);

  GeneratedColumn<int> get defaultSalaryPaisa => $composableBuilder(
    column: $table.defaultSalaryPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get trackingStartYear => $composableBuilder(
    column: $table.trackingStartYear,
    builder: (column) => column,
  );

  GeneratedColumn<int> get trackingStartMonth => $composableBuilder(
    column: $table.trackingStartMonth,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSettingsRow,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSettingsRow,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingsRow>,
          ),
          AppSettingsRow,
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
                Value<int> id = const Value.absent(),
                Value<int> salaryDay = const Value.absent(),
                Value<int?> defaultSalaryPaisa = const Value.absent(),
                Value<int?> trackingStartYear = const Value.absent(),
                Value<int?> trackingStartMonth = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                salaryDay: salaryDay,
                defaultSalaryPaisa: defaultSalaryPaisa,
                trackingStartYear: trackingStartYear,
                trackingStartMonth: trackingStartMonth,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> salaryDay = const Value.absent(),
                Value<int?> defaultSalaryPaisa = const Value.absent(),
                Value<int?> trackingStartYear = const Value.absent(),
                Value<int?> trackingStartMonth = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                salaryDay: salaryDay,
                defaultSalaryPaisa: defaultSalaryPaisa,
                trackingStartYear: trackingStartYear,
                trackingStartMonth: trackingStartMonth,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSettingsRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppSettingsTable,
                    AppSettingsRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSettingsRow,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSettingsRow,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingsRow>,
      ),
      AppSettingsRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ExpenseCategoriesTableTableManager get expenseCategories =>
      $$ExpenseCategoriesTableTableManager(_db, _db.expenseCategories);
  $$SalaryRunsTableTableManager get salaryRuns =>
      $$SalaryRunsTableTableManager(_db, _db.salaryRuns);
  $$ExpensesTableTableManager get expenses =>
      $$ExpensesTableTableManager(_db, _db.expenses);
  $$SavingsAccountsTableTableManager get savingsAccounts =>
      $$SavingsAccountsTableTableManager(_db, _db.savingsAccounts);
  $$SavingsEntriesTableTableManager get savingsEntries =>
      $$SavingsEntriesTableTableManager(_db, _db.savingsEntries);
  $$HoldingsTableTableManager get holdings =>
      $$HoldingsTableTableManager(_db, _db.holdings);
  $$InvestmentContributionsTableTableManager get investmentContributions =>
      $$InvestmentContributionsTableTableManager(
        _db,
        _db.investmentContributions,
      );
  $$DividendsTableTableManager get dividends =>
      $$DividendsTableTableManager(_db, _db.dividends);
  $$PortfolioValuationsTableTableManager get portfolioValuations =>
      $$PortfolioValuationsTableTableManager(_db, _db.portfolioValuations);
  $$AllocationRulesTableTableManager get allocationRules =>
      $$AllocationRulesTableTableManager(_db, _db.allocationRules);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
