// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SemestersTable extends Semesters
    with TableInfo<$SemestersTable, Semester> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SemestersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _defaultMinBpsMeta = const VerificationMeta(
    'defaultMinBps',
  );
  @override
  late final GeneratedColumn<int> defaultMinBps = GeneratedColumn<int>(
    'default_min_bps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7500),
  );
  static const VerificationMeta _workingDaysMaskMeta = const VerificationMeta(
    'workingDaysMask',
  );
  @override
  late final GeneratedColumn<int> workingDaysMask = GeneratedColumn<int>(
    'working_days_mask',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(31),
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
    defaultMinBps,
    workingDaysMask,
    isActive,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'semesters';
  @override
  VerificationContext validateIntegrity(
    Insertable<Semester> instance, {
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
    if (data.containsKey('default_min_bps')) {
      context.handle(
        _defaultMinBpsMeta,
        defaultMinBps.isAcceptableOrUnknown(
          data['default_min_bps']!,
          _defaultMinBpsMeta,
        ),
      );
    }
    if (data.containsKey('working_days_mask')) {
      context.handle(
        _workingDaysMaskMeta,
        workingDaysMask.isAcceptableOrUnknown(
          data['working_days_mask']!,
          _workingDaysMaskMeta,
        ),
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
  Semester map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Semester(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date'],
      )!,
      defaultMinBps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_min_bps'],
      )!,
      workingDaysMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}working_days_mask'],
      )!,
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
  $SemestersTable createAlias(String alias) {
    return $SemestersTable(attachedDatabase, alias);
  }
}

class Semester extends DataClass implements Insertable<Semester> {
  final int id;
  final String name;
  final String startDate;
  final String endDate;
  final int defaultMinBps;
  final int workingDaysMask;
  final bool isActive;
  final DateTime createdAt;
  const Semester({
    required this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.defaultMinBps,
    required this.workingDaysMask,
    required this.isActive,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['start_date'] = Variable<String>(startDate);
    map['end_date'] = Variable<String>(endDate);
    map['default_min_bps'] = Variable<int>(defaultMinBps);
    map['working_days_mask'] = Variable<int>(workingDaysMask);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SemestersCompanion toCompanion(bool nullToAbsent) {
    return SemestersCompanion(
      id: Value(id),
      name: Value(name),
      startDate: Value(startDate),
      endDate: Value(endDate),
      defaultMinBps: Value(defaultMinBps),
      workingDaysMask: Value(workingDaysMask),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
    );
  }

  factory Semester.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Semester(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String>(json['endDate']),
      defaultMinBps: serializer.fromJson<int>(json['defaultMinBps']),
      workingDaysMask: serializer.fromJson<int>(json['workingDaysMask']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String>(endDate),
      'defaultMinBps': serializer.toJson<int>(defaultMinBps),
      'workingDaysMask': serializer.toJson<int>(workingDaysMask),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Semester copyWith({
    int? id,
    String? name,
    String? startDate,
    String? endDate,
    int? defaultMinBps,
    int? workingDaysMask,
    bool? isActive,
    DateTime? createdAt,
  }) => Semester(
    id: id ?? this.id,
    name: name ?? this.name,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    defaultMinBps: defaultMinBps ?? this.defaultMinBps,
    workingDaysMask: workingDaysMask ?? this.workingDaysMask,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
  );
  Semester copyWithCompanion(SemestersCompanion data) {
    return Semester(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      defaultMinBps: data.defaultMinBps.present
          ? data.defaultMinBps.value
          : this.defaultMinBps,
      workingDaysMask: data.workingDaysMask.present
          ? data.workingDaysMask.value
          : this.workingDaysMask,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Semester(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('defaultMinBps: $defaultMinBps, ')
          ..write('workingDaysMask: $workingDaysMask, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    startDate,
    endDate,
    defaultMinBps,
    workingDaysMask,
    isActive,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Semester &&
          other.id == this.id &&
          other.name == this.name &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.defaultMinBps == this.defaultMinBps &&
          other.workingDaysMask == this.workingDaysMask &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt);
}

class SemestersCompanion extends UpdateCompanion<Semester> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> startDate;
  final Value<String> endDate;
  final Value<int> defaultMinBps;
  final Value<int> workingDaysMask;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  const SemestersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.defaultMinBps = const Value.absent(),
    this.workingDaysMask = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SemestersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String startDate,
    required String endDate,
    this.defaultMinBps = const Value.absent(),
    this.workingDaysMask = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       startDate = Value(startDate),
       endDate = Value(endDate);
  static Insertable<Semester> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<int>? defaultMinBps,
    Expression<int>? workingDaysMask,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (defaultMinBps != null) 'default_min_bps': defaultMinBps,
      if (workingDaysMask != null) 'working_days_mask': workingDaysMask,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SemestersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? startDate,
    Value<String>? endDate,
    Value<int>? defaultMinBps,
    Value<int>? workingDaysMask,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
  }) {
    return SemestersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      defaultMinBps: defaultMinBps ?? this.defaultMinBps,
      workingDaysMask: workingDaysMask ?? this.workingDaysMask,
      isActive: isActive ?? this.isActive,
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
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (defaultMinBps.present) {
      map['default_min_bps'] = Variable<int>(defaultMinBps.value);
    }
    if (workingDaysMask.present) {
      map['working_days_mask'] = Variable<int>(workingDaysMask.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SemestersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('defaultMinBps: $defaultMinBps, ')
          ..write('workingDaysMask: $workingDaysMask, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SubjectsTable extends Subjects with TableInfo<$SubjectsTable, Subject> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubjectsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _semesterIdMeta = const VerificationMeta(
    'semesterId',
  );
  @override
  late final GeneratedColumn<int> semesterId = GeneratedColumn<int>(
    'semester_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('theory'),
  );
  static const VerificationMeta _facultyMeta = const VerificationMeta(
    'faculty',
  );
  @override
  late final GeneratedColumn<String> faculty = GeneratedColumn<String>(
    'faculty',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0xFF1E88E5),
  );
  static const VerificationMeta _minBpsOverrideMeta = const VerificationMeta(
    'minBpsOverride',
  );
  @override
  late final GeneratedColumn<int> minBpsOverride = GeneratedColumn<int>(
    'min_bps_override',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sessionUnitsMeta = const VerificationMeta(
    'sessionUnits',
  );
  @override
  late final GeneratedColumn<int> sessionUnits = GeneratedColumn<int>(
    'session_units',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _priorAttendedHalfUnitsMeta =
      const VerificationMeta('priorAttendedHalfUnits');
  @override
  late final GeneratedColumn<int> priorAttendedHalfUnits = GeneratedColumn<int>(
    'prior_attended_half_units',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _priorHeldHalfUnitsMeta =
      const VerificationMeta('priorHeldHalfUnits');
  @override
  late final GeneratedColumn<int> priorHeldHalfUnits = GeneratedColumn<int>(
    'prior_held_half_units',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creditsMeta = const VerificationMeta(
    'credits',
  );
  @override
  late final GeneratedColumn<double> credits = GeneratedColumn<double>(
    'credits',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(3.0),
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
    semesterId,
    code,
    name,
    type,
    faculty,
    colorValue,
    minBpsOverride,
    sessionUnits,
    priorAttendedHalfUnits,
    priorHeldHalfUnits,
    credits,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subjects';
  @override
  VerificationContext validateIntegrity(
    Insertable<Subject> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('semester_id')) {
      context.handle(
        _semesterIdMeta,
        semesterId.isAcceptableOrUnknown(data['semester_id']!, _semesterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_semesterIdMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    if (data.containsKey('faculty')) {
      context.handle(
        _facultyMeta,
        faculty.isAcceptableOrUnknown(data['faculty']!, _facultyMeta),
      );
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    }
    if (data.containsKey('min_bps_override')) {
      context.handle(
        _minBpsOverrideMeta,
        minBpsOverride.isAcceptableOrUnknown(
          data['min_bps_override']!,
          _minBpsOverrideMeta,
        ),
      );
    }
    if (data.containsKey('session_units')) {
      context.handle(
        _sessionUnitsMeta,
        sessionUnits.isAcceptableOrUnknown(
          data['session_units']!,
          _sessionUnitsMeta,
        ),
      );
    }
    if (data.containsKey('prior_attended_half_units')) {
      context.handle(
        _priorAttendedHalfUnitsMeta,
        priorAttendedHalfUnits.isAcceptableOrUnknown(
          data['prior_attended_half_units']!,
          _priorAttendedHalfUnitsMeta,
        ),
      );
    }
    if (data.containsKey('prior_held_half_units')) {
      context.handle(
        _priorHeldHalfUnitsMeta,
        priorHeldHalfUnits.isAcceptableOrUnknown(
          data['prior_held_half_units']!,
          _priorHeldHalfUnitsMeta,
        ),
      );
    }
    if (data.containsKey('credits')) {
      context.handle(
        _creditsMeta,
        credits.isAcceptableOrUnknown(data['credits']!, _creditsMeta),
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
  Subject map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Subject(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      semesterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}semester_id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      faculty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}faculty'],
      )!,
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      minBpsOverride: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_bps_override'],
      ),
      sessionUnits: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_units'],
      )!,
      priorAttendedHalfUnits: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prior_attended_half_units'],
      )!,
      priorHeldHalfUnits: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prior_held_half_units'],
      )!,
      credits: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credits'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $SubjectsTable createAlias(String alias) {
    return $SubjectsTable(attachedDatabase, alias);
  }
}

class Subject extends DataClass implements Insertable<Subject> {
  final int id;
  final int semesterId;
  final String code;
  final String name;
  final String type;
  final String faculty;
  final int colorValue;
  final int? minBpsOverride;
  final int sessionUnits;
  final int priorAttendedHalfUnits;
  final int priorHeldHalfUnits;
  final double credits;
  final int sortOrder;
  const Subject({
    required this.id,
    required this.semesterId,
    required this.code,
    required this.name,
    required this.type,
    required this.faculty,
    required this.colorValue,
    this.minBpsOverride,
    required this.sessionUnits,
    required this.priorAttendedHalfUnits,
    required this.priorHeldHalfUnits,
    required this.credits,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['semester_id'] = Variable<int>(semesterId);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['faculty'] = Variable<String>(faculty);
    map['color_value'] = Variable<int>(colorValue);
    if (!nullToAbsent || minBpsOverride != null) {
      map['min_bps_override'] = Variable<int>(minBpsOverride);
    }
    map['session_units'] = Variable<int>(sessionUnits);
    map['prior_attended_half_units'] = Variable<int>(priorAttendedHalfUnits);
    map['prior_held_half_units'] = Variable<int>(priorHeldHalfUnits);
    map['credits'] = Variable<double>(credits);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  SubjectsCompanion toCompanion(bool nullToAbsent) {
    return SubjectsCompanion(
      id: Value(id),
      semesterId: Value(semesterId),
      code: Value(code),
      name: Value(name),
      type: Value(type),
      faculty: Value(faculty),
      colorValue: Value(colorValue),
      minBpsOverride: minBpsOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(minBpsOverride),
      sessionUnits: Value(sessionUnits),
      priorAttendedHalfUnits: Value(priorAttendedHalfUnits),
      priorHeldHalfUnits: Value(priorHeldHalfUnits),
      credits: Value(credits),
      sortOrder: Value(sortOrder),
    );
  }

  factory Subject.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Subject(
      id: serializer.fromJson<int>(json['id']),
      semesterId: serializer.fromJson<int>(json['semesterId']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      faculty: serializer.fromJson<String>(json['faculty']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      minBpsOverride: serializer.fromJson<int?>(json['minBpsOverride']),
      sessionUnits: serializer.fromJson<int>(json['sessionUnits']),
      priorAttendedHalfUnits: serializer.fromJson<int>(
        json['priorAttendedHalfUnits'],
      ),
      priorHeldHalfUnits: serializer.fromJson<int>(json['priorHeldHalfUnits']),
      credits: serializer.fromJson<double>(json['credits']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'semesterId': serializer.toJson<int>(semesterId),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'faculty': serializer.toJson<String>(faculty),
      'colorValue': serializer.toJson<int>(colorValue),
      'minBpsOverride': serializer.toJson<int?>(minBpsOverride),
      'sessionUnits': serializer.toJson<int>(sessionUnits),
      'priorAttendedHalfUnits': serializer.toJson<int>(priorAttendedHalfUnits),
      'priorHeldHalfUnits': serializer.toJson<int>(priorHeldHalfUnits),
      'credits': serializer.toJson<double>(credits),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  Subject copyWith({
    int? id,
    int? semesterId,
    String? code,
    String? name,
    String? type,
    String? faculty,
    int? colorValue,
    Value<int?> minBpsOverride = const Value.absent(),
    int? sessionUnits,
    int? priorAttendedHalfUnits,
    int? priorHeldHalfUnits,
    double? credits,
    int? sortOrder,
  }) => Subject(
    id: id ?? this.id,
    semesterId: semesterId ?? this.semesterId,
    code: code ?? this.code,
    name: name ?? this.name,
    type: type ?? this.type,
    faculty: faculty ?? this.faculty,
    colorValue: colorValue ?? this.colorValue,
    minBpsOverride: minBpsOverride.present
        ? minBpsOverride.value
        : this.minBpsOverride,
    sessionUnits: sessionUnits ?? this.sessionUnits,
    priorAttendedHalfUnits:
        priorAttendedHalfUnits ?? this.priorAttendedHalfUnits,
    priorHeldHalfUnits: priorHeldHalfUnits ?? this.priorHeldHalfUnits,
    credits: credits ?? this.credits,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  Subject copyWithCompanion(SubjectsCompanion data) {
    return Subject(
      id: data.id.present ? data.id.value : this.id,
      semesterId: data.semesterId.present
          ? data.semesterId.value
          : this.semesterId,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      faculty: data.faculty.present ? data.faculty.value : this.faculty,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      minBpsOverride: data.minBpsOverride.present
          ? data.minBpsOverride.value
          : this.minBpsOverride,
      sessionUnits: data.sessionUnits.present
          ? data.sessionUnits.value
          : this.sessionUnits,
      priorAttendedHalfUnits: data.priorAttendedHalfUnits.present
          ? data.priorAttendedHalfUnits.value
          : this.priorAttendedHalfUnits,
      priorHeldHalfUnits: data.priorHeldHalfUnits.present
          ? data.priorHeldHalfUnits.value
          : this.priorHeldHalfUnits,
      credits: data.credits.present ? data.credits.value : this.credits,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Subject(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('faculty: $faculty, ')
          ..write('colorValue: $colorValue, ')
          ..write('minBpsOverride: $minBpsOverride, ')
          ..write('sessionUnits: $sessionUnits, ')
          ..write('priorAttendedHalfUnits: $priorAttendedHalfUnits, ')
          ..write('priorHeldHalfUnits: $priorHeldHalfUnits, ')
          ..write('credits: $credits, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    semesterId,
    code,
    name,
    type,
    faculty,
    colorValue,
    minBpsOverride,
    sessionUnits,
    priorAttendedHalfUnits,
    priorHeldHalfUnits,
    credits,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Subject &&
          other.id == this.id &&
          other.semesterId == this.semesterId &&
          other.code == this.code &&
          other.name == this.name &&
          other.type == this.type &&
          other.faculty == this.faculty &&
          other.colorValue == this.colorValue &&
          other.minBpsOverride == this.minBpsOverride &&
          other.sessionUnits == this.sessionUnits &&
          other.priorAttendedHalfUnits == this.priorAttendedHalfUnits &&
          other.priorHeldHalfUnits == this.priorHeldHalfUnits &&
          other.credits == this.credits &&
          other.sortOrder == this.sortOrder);
}

class SubjectsCompanion extends UpdateCompanion<Subject> {
  final Value<int> id;
  final Value<int> semesterId;
  final Value<String> code;
  final Value<String> name;
  final Value<String> type;
  final Value<String> faculty;
  final Value<int> colorValue;
  final Value<int?> minBpsOverride;
  final Value<int> sessionUnits;
  final Value<int> priorAttendedHalfUnits;
  final Value<int> priorHeldHalfUnits;
  final Value<double> credits;
  final Value<int> sortOrder;
  const SubjectsCompanion({
    this.id = const Value.absent(),
    this.semesterId = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.faculty = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.minBpsOverride = const Value.absent(),
    this.sessionUnits = const Value.absent(),
    this.priorAttendedHalfUnits = const Value.absent(),
    this.priorHeldHalfUnits = const Value.absent(),
    this.credits = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  SubjectsCompanion.insert({
    this.id = const Value.absent(),
    required int semesterId,
    required String code,
    required String name,
    this.type = const Value.absent(),
    this.faculty = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.minBpsOverride = const Value.absent(),
    this.sessionUnits = const Value.absent(),
    this.priorAttendedHalfUnits = const Value.absent(),
    this.priorHeldHalfUnits = const Value.absent(),
    this.credits = const Value.absent(),
    this.sortOrder = const Value.absent(),
  }) : semesterId = Value(semesterId),
       code = Value(code),
       name = Value(name);
  static Insertable<Subject> custom({
    Expression<int>? id,
    Expression<int>? semesterId,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? faculty,
    Expression<int>? colorValue,
    Expression<int>? minBpsOverride,
    Expression<int>? sessionUnits,
    Expression<int>? priorAttendedHalfUnits,
    Expression<int>? priorHeldHalfUnits,
    Expression<double>? credits,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (semesterId != null) 'semester_id': semesterId,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (faculty != null) 'faculty': faculty,
      if (colorValue != null) 'color_value': colorValue,
      if (minBpsOverride != null) 'min_bps_override': minBpsOverride,
      if (sessionUnits != null) 'session_units': sessionUnits,
      if (priorAttendedHalfUnits != null)
        'prior_attended_half_units': priorAttendedHalfUnits,
      if (priorHeldHalfUnits != null)
        'prior_held_half_units': priorHeldHalfUnits,
      if (credits != null) 'credits': credits,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  SubjectsCompanion copyWith({
    Value<int>? id,
    Value<int>? semesterId,
    Value<String>? code,
    Value<String>? name,
    Value<String>? type,
    Value<String>? faculty,
    Value<int>? colorValue,
    Value<int?>? minBpsOverride,
    Value<int>? sessionUnits,
    Value<int>? priorAttendedHalfUnits,
    Value<int>? priorHeldHalfUnits,
    Value<double>? credits,
    Value<int>? sortOrder,
  }) {
    return SubjectsCompanion(
      id: id ?? this.id,
      semesterId: semesterId ?? this.semesterId,
      code: code ?? this.code,
      name: name ?? this.name,
      type: type ?? this.type,
      faculty: faculty ?? this.faculty,
      colorValue: colorValue ?? this.colorValue,
      minBpsOverride: minBpsOverride ?? this.minBpsOverride,
      sessionUnits: sessionUnits ?? this.sessionUnits,
      priorAttendedHalfUnits:
          priorAttendedHalfUnits ?? this.priorAttendedHalfUnits,
      priorHeldHalfUnits: priorHeldHalfUnits ?? this.priorHeldHalfUnits,
      credits: credits ?? this.credits,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (semesterId.present) {
      map['semester_id'] = Variable<int>(semesterId.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (faculty.present) {
      map['faculty'] = Variable<String>(faculty.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (minBpsOverride.present) {
      map['min_bps_override'] = Variable<int>(minBpsOverride.value);
    }
    if (sessionUnits.present) {
      map['session_units'] = Variable<int>(sessionUnits.value);
    }
    if (priorAttendedHalfUnits.present) {
      map['prior_attended_half_units'] = Variable<int>(
        priorAttendedHalfUnits.value,
      );
    }
    if (priorHeldHalfUnits.present) {
      map['prior_held_half_units'] = Variable<int>(priorHeldHalfUnits.value);
    }
    if (credits.present) {
      map['credits'] = Variable<double>(credits.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubjectsCompanion(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('faculty: $faculty, ')
          ..write('colorValue: $colorValue, ')
          ..write('minBpsOverride: $minBpsOverride, ')
          ..write('sessionUnits: $sessionUnits, ')
          ..write('priorAttendedHalfUnits: $priorAttendedHalfUnits, ')
          ..write('priorHeldHalfUnits: $priorHeldHalfUnits, ')
          ..write('credits: $credits, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $TimetableSlotsTable extends TimetableSlots
    with TableInfo<$TimetableSlotsTable, TimetableSlot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TimetableSlotsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _semesterIdMeta = const VerificationMeta(
    'semesterId',
  );
  @override
  late final GeneratedColumn<int> semesterId = GeneratedColumn<int>(
    'semester_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<int> subjectId = GeneratedColumn<int>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayOfWeekMeta = const VerificationMeta(
    'dayOfWeek',
  );
  @override
  late final GeneratedColumn<int> dayOfWeek = GeneratedColumn<int>(
    'day_of_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMinutesMeta = const VerificationMeta(
    'startMinutes',
  );
  @override
  late final GeneratedColumn<int> startMinutes = GeneratedColumn<int>(
    'start_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMinutesMeta = const VerificationMeta(
    'endMinutes',
  );
  @override
  late final GeneratedColumn<int> endMinutes = GeneratedColumn<int>(
    'end_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomMeta = const VerificationMeta('room');
  @override
  late final GeneratedColumn<String> room = GeneratedColumn<String>(
    'room',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    semesterId,
    subjectId,
    dayOfWeek,
    startMinutes,
    endMinutes,
    room,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'timetable_slots';
  @override
  VerificationContext validateIntegrity(
    Insertable<TimetableSlot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('semester_id')) {
      context.handle(
        _semesterIdMeta,
        semesterId.isAcceptableOrUnknown(data['semester_id']!, _semesterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_semesterIdMeta);
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('day_of_week')) {
      context.handle(
        _dayOfWeekMeta,
        dayOfWeek.isAcceptableOrUnknown(data['day_of_week']!, _dayOfWeekMeta),
      );
    } else if (isInserting) {
      context.missing(_dayOfWeekMeta);
    }
    if (data.containsKey('start_minutes')) {
      context.handle(
        _startMinutesMeta,
        startMinutes.isAcceptableOrUnknown(
          data['start_minutes']!,
          _startMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startMinutesMeta);
    }
    if (data.containsKey('end_minutes')) {
      context.handle(
        _endMinutesMeta,
        endMinutes.isAcceptableOrUnknown(data['end_minutes']!, _endMinutesMeta),
      );
    } else if (isInserting) {
      context.missing(_endMinutesMeta);
    }
    if (data.containsKey('room')) {
      context.handle(
        _roomMeta,
        room.isAcceptableOrUnknown(data['room']!, _roomMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TimetableSlot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TimetableSlot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      semesterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}semester_id'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subject_id'],
      )!,
      dayOfWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_of_week'],
      )!,
      startMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_minutes'],
      )!,
      endMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_minutes'],
      )!,
      room: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $TimetableSlotsTable createAlias(String alias) {
    return $TimetableSlotsTable(attachedDatabase, alias);
  }
}

class TimetableSlot extends DataClass implements Insertable<TimetableSlot> {
  final int id;
  final int semesterId;
  final int subjectId;
  final int dayOfWeek;
  final int startMinutes;
  final int endMinutes;
  final String room;
  final bool isActive;
  const TimetableSlot({
    required this.id,
    required this.semesterId,
    required this.subjectId,
    required this.dayOfWeek,
    required this.startMinutes,
    required this.endMinutes,
    required this.room,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['semester_id'] = Variable<int>(semesterId);
    map['subject_id'] = Variable<int>(subjectId);
    map['day_of_week'] = Variable<int>(dayOfWeek);
    map['start_minutes'] = Variable<int>(startMinutes);
    map['end_minutes'] = Variable<int>(endMinutes);
    map['room'] = Variable<String>(room);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  TimetableSlotsCompanion toCompanion(bool nullToAbsent) {
    return TimetableSlotsCompanion(
      id: Value(id),
      semesterId: Value(semesterId),
      subjectId: Value(subjectId),
      dayOfWeek: Value(dayOfWeek),
      startMinutes: Value(startMinutes),
      endMinutes: Value(endMinutes),
      room: Value(room),
      isActive: Value(isActive),
    );
  }

  factory TimetableSlot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TimetableSlot(
      id: serializer.fromJson<int>(json['id']),
      semesterId: serializer.fromJson<int>(json['semesterId']),
      subjectId: serializer.fromJson<int>(json['subjectId']),
      dayOfWeek: serializer.fromJson<int>(json['dayOfWeek']),
      startMinutes: serializer.fromJson<int>(json['startMinutes']),
      endMinutes: serializer.fromJson<int>(json['endMinutes']),
      room: serializer.fromJson<String>(json['room']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'semesterId': serializer.toJson<int>(semesterId),
      'subjectId': serializer.toJson<int>(subjectId),
      'dayOfWeek': serializer.toJson<int>(dayOfWeek),
      'startMinutes': serializer.toJson<int>(startMinutes),
      'endMinutes': serializer.toJson<int>(endMinutes),
      'room': serializer.toJson<String>(room),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  TimetableSlot copyWith({
    int? id,
    int? semesterId,
    int? subjectId,
    int? dayOfWeek,
    int? startMinutes,
    int? endMinutes,
    String? room,
    bool? isActive,
  }) => TimetableSlot(
    id: id ?? this.id,
    semesterId: semesterId ?? this.semesterId,
    subjectId: subjectId ?? this.subjectId,
    dayOfWeek: dayOfWeek ?? this.dayOfWeek,
    startMinutes: startMinutes ?? this.startMinutes,
    endMinutes: endMinutes ?? this.endMinutes,
    room: room ?? this.room,
    isActive: isActive ?? this.isActive,
  );
  TimetableSlot copyWithCompanion(TimetableSlotsCompanion data) {
    return TimetableSlot(
      id: data.id.present ? data.id.value : this.id,
      semesterId: data.semesterId.present
          ? data.semesterId.value
          : this.semesterId,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      dayOfWeek: data.dayOfWeek.present ? data.dayOfWeek.value : this.dayOfWeek,
      startMinutes: data.startMinutes.present
          ? data.startMinutes.value
          : this.startMinutes,
      endMinutes: data.endMinutes.present
          ? data.endMinutes.value
          : this.endMinutes,
      room: data.room.present ? data.room.value : this.room,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TimetableSlot(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('subjectId: $subjectId, ')
          ..write('dayOfWeek: $dayOfWeek, ')
          ..write('startMinutes: $startMinutes, ')
          ..write('endMinutes: $endMinutes, ')
          ..write('room: $room, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    semesterId,
    subjectId,
    dayOfWeek,
    startMinutes,
    endMinutes,
    room,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TimetableSlot &&
          other.id == this.id &&
          other.semesterId == this.semesterId &&
          other.subjectId == this.subjectId &&
          other.dayOfWeek == this.dayOfWeek &&
          other.startMinutes == this.startMinutes &&
          other.endMinutes == this.endMinutes &&
          other.room == this.room &&
          other.isActive == this.isActive);
}

class TimetableSlotsCompanion extends UpdateCompanion<TimetableSlot> {
  final Value<int> id;
  final Value<int> semesterId;
  final Value<int> subjectId;
  final Value<int> dayOfWeek;
  final Value<int> startMinutes;
  final Value<int> endMinutes;
  final Value<String> room;
  final Value<bool> isActive;
  const TimetableSlotsCompanion({
    this.id = const Value.absent(),
    this.semesterId = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.dayOfWeek = const Value.absent(),
    this.startMinutes = const Value.absent(),
    this.endMinutes = const Value.absent(),
    this.room = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  TimetableSlotsCompanion.insert({
    this.id = const Value.absent(),
    required int semesterId,
    required int subjectId,
    required int dayOfWeek,
    required int startMinutes,
    required int endMinutes,
    this.room = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : semesterId = Value(semesterId),
       subjectId = Value(subjectId),
       dayOfWeek = Value(dayOfWeek),
       startMinutes = Value(startMinutes),
       endMinutes = Value(endMinutes);
  static Insertable<TimetableSlot> custom({
    Expression<int>? id,
    Expression<int>? semesterId,
    Expression<int>? subjectId,
    Expression<int>? dayOfWeek,
    Expression<int>? startMinutes,
    Expression<int>? endMinutes,
    Expression<String>? room,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (semesterId != null) 'semester_id': semesterId,
      if (subjectId != null) 'subject_id': subjectId,
      if (dayOfWeek != null) 'day_of_week': dayOfWeek,
      if (startMinutes != null) 'start_minutes': startMinutes,
      if (endMinutes != null) 'end_minutes': endMinutes,
      if (room != null) 'room': room,
      if (isActive != null) 'is_active': isActive,
    });
  }

  TimetableSlotsCompanion copyWith({
    Value<int>? id,
    Value<int>? semesterId,
    Value<int>? subjectId,
    Value<int>? dayOfWeek,
    Value<int>? startMinutes,
    Value<int>? endMinutes,
    Value<String>? room,
    Value<bool>? isActive,
  }) {
    return TimetableSlotsCompanion(
      id: id ?? this.id,
      semesterId: semesterId ?? this.semesterId,
      subjectId: subjectId ?? this.subjectId,
      dayOfWeek: dayOfWeek ?? this.dayOfWeek,
      startMinutes: startMinutes ?? this.startMinutes,
      endMinutes: endMinutes ?? this.endMinutes,
      room: room ?? this.room,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (semesterId.present) {
      map['semester_id'] = Variable<int>(semesterId.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<int>(subjectId.value);
    }
    if (dayOfWeek.present) {
      map['day_of_week'] = Variable<int>(dayOfWeek.value);
    }
    if (startMinutes.present) {
      map['start_minutes'] = Variable<int>(startMinutes.value);
    }
    if (endMinutes.present) {
      map['end_minutes'] = Variable<int>(endMinutes.value);
    }
    if (room.present) {
      map['room'] = Variable<String>(room.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TimetableSlotsCompanion(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('subjectId: $subjectId, ')
          ..write('dayOfWeek: $dayOfWeek, ')
          ..write('startMinutes: $startMinutes, ')
          ..write('endMinutes: $endMinutes, ')
          ..write('room: $room, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $HolidaysTable extends Holidays with TableInfo<$HolidaysTable, Holiday> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HolidaysTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _semesterIdMeta = const VerificationMeta(
    'semesterId',
  );
  @override
  late final GeneratedColumn<int> semesterId = GeneratedColumn<int>(
    'semester_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, semesterId, date, label];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'holidays';
  @override
  VerificationContext validateIntegrity(
    Insertable<Holiday> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('semester_id')) {
      context.handle(
        _semesterIdMeta,
        semesterId.isAcceptableOrUnknown(data['semester_id']!, _semesterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_semesterIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Holiday map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Holiday(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      semesterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}semester_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
    );
  }

  @override
  $HolidaysTable createAlias(String alias) {
    return $HolidaysTable(attachedDatabase, alias);
  }
}

class Holiday extends DataClass implements Insertable<Holiday> {
  final int id;
  final int semesterId;
  final String date;
  final String label;
  const Holiday({
    required this.id,
    required this.semesterId,
    required this.date,
    required this.label,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['semester_id'] = Variable<int>(semesterId);
    map['date'] = Variable<String>(date);
    map['label'] = Variable<String>(label);
    return map;
  }

  HolidaysCompanion toCompanion(bool nullToAbsent) {
    return HolidaysCompanion(
      id: Value(id),
      semesterId: Value(semesterId),
      date: Value(date),
      label: Value(label),
    );
  }

  factory Holiday.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Holiday(
      id: serializer.fromJson<int>(json['id']),
      semesterId: serializer.fromJson<int>(json['semesterId']),
      date: serializer.fromJson<String>(json['date']),
      label: serializer.fromJson<String>(json['label']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'semesterId': serializer.toJson<int>(semesterId),
      'date': serializer.toJson<String>(date),
      'label': serializer.toJson<String>(label),
    };
  }

  Holiday copyWith({int? id, int? semesterId, String? date, String? label}) =>
      Holiday(
        id: id ?? this.id,
        semesterId: semesterId ?? this.semesterId,
        date: date ?? this.date,
        label: label ?? this.label,
      );
  Holiday copyWithCompanion(HolidaysCompanion data) {
    return Holiday(
      id: data.id.present ? data.id.value : this.id,
      semesterId: data.semesterId.present
          ? data.semesterId.value
          : this.semesterId,
      date: data.date.present ? data.date.value : this.date,
      label: data.label.present ? data.label.value : this.label,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Holiday(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('date: $date, ')
          ..write('label: $label')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, semesterId, date, label);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Holiday &&
          other.id == this.id &&
          other.semesterId == this.semesterId &&
          other.date == this.date &&
          other.label == this.label);
}

class HolidaysCompanion extends UpdateCompanion<Holiday> {
  final Value<int> id;
  final Value<int> semesterId;
  final Value<String> date;
  final Value<String> label;
  const HolidaysCompanion({
    this.id = const Value.absent(),
    this.semesterId = const Value.absent(),
    this.date = const Value.absent(),
    this.label = const Value.absent(),
  });
  HolidaysCompanion.insert({
    this.id = const Value.absent(),
    required int semesterId,
    required String date,
    required String label,
  }) : semesterId = Value(semesterId),
       date = Value(date),
       label = Value(label);
  static Insertable<Holiday> custom({
    Expression<int>? id,
    Expression<int>? semesterId,
    Expression<String>? date,
    Expression<String>? label,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (semesterId != null) 'semester_id': semesterId,
      if (date != null) 'date': date,
      if (label != null) 'label': label,
    });
  }

  HolidaysCompanion copyWith({
    Value<int>? id,
    Value<int>? semesterId,
    Value<String>? date,
    Value<String>? label,
  }) {
    return HolidaysCompanion(
      id: id ?? this.id,
      semesterId: semesterId ?? this.semesterId,
      date: date ?? this.date,
      label: label ?? this.label,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (semesterId.present) {
      map['semester_id'] = Variable<int>(semesterId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HolidaysCompanion(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('date: $date, ')
          ..write('label: $label')
          ..write(')'))
        .toString();
  }
}

class $LeaveLogsTable extends LeaveLogs
    with TableInfo<$LeaveLogsTable, LeaveLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LeaveLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _semesterIdMeta = const VerificationMeta(
    'semesterId',
  );
  @override
  late final GeneratedColumn<int> semesterId = GeneratedColumn<int>(
    'semester_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _leaveTypeMeta = const VerificationMeta(
    'leaveType',
  );
  @override
  late final GeneratedColumn<String> leaveType = GeneratedColumn<String>(
    'leave_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('medical'),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
    'end_date',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _attachmentPathMeta = const VerificationMeta(
    'attachmentPath',
  );
  @override
  late final GeneratedColumn<String> attachmentPath = GeneratedColumn<String>(
    'attachment_path',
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
    semesterId,
    title,
    leaveType,
    startDate,
    endDate,
    reason,
    attachmentPath,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'leave_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<LeaveLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('semester_id')) {
      context.handle(
        _semesterIdMeta,
        semesterId.isAcceptableOrUnknown(data['semester_id']!, _semesterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_semesterIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('leave_type')) {
      context.handle(
        _leaveTypeMeta,
        leaveType.isAcceptableOrUnknown(data['leave_type']!, _leaveTypeMeta),
      );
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
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('attachment_path')) {
      context.handle(
        _attachmentPathMeta,
        attachmentPath.isAcceptableOrUnknown(
          data['attachment_path']!,
          _attachmentPathMeta,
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
  LeaveLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LeaveLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      semesterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}semester_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      leaveType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}leave_type'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      attachmentPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attachment_path'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LeaveLogsTable createAlias(String alias) {
    return $LeaveLogsTable(attachedDatabase, alias);
  }
}

class LeaveLog extends DataClass implements Insertable<LeaveLog> {
  final int id;
  final int semesterId;
  final String title;
  final String leaveType;
  final String startDate;
  final String endDate;
  final String reason;
  final String? attachmentPath;
  final DateTime createdAt;
  const LeaveLog({
    required this.id,
    required this.semesterId,
    required this.title,
    required this.leaveType,
    required this.startDate,
    required this.endDate,
    required this.reason,
    this.attachmentPath,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['semester_id'] = Variable<int>(semesterId);
    map['title'] = Variable<String>(title);
    map['leave_type'] = Variable<String>(leaveType);
    map['start_date'] = Variable<String>(startDate);
    map['end_date'] = Variable<String>(endDate);
    map['reason'] = Variable<String>(reason);
    if (!nullToAbsent || attachmentPath != null) {
      map['attachment_path'] = Variable<String>(attachmentPath);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LeaveLogsCompanion toCompanion(bool nullToAbsent) {
    return LeaveLogsCompanion(
      id: Value(id),
      semesterId: Value(semesterId),
      title: Value(title),
      leaveType: Value(leaveType),
      startDate: Value(startDate),
      endDate: Value(endDate),
      reason: Value(reason),
      attachmentPath: attachmentPath == null && nullToAbsent
          ? const Value.absent()
          : Value(attachmentPath),
      createdAt: Value(createdAt),
    );
  }

  factory LeaveLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LeaveLog(
      id: serializer.fromJson<int>(json['id']),
      semesterId: serializer.fromJson<int>(json['semesterId']),
      title: serializer.fromJson<String>(json['title']),
      leaveType: serializer.fromJson<String>(json['leaveType']),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String>(json['endDate']),
      reason: serializer.fromJson<String>(json['reason']),
      attachmentPath: serializer.fromJson<String?>(json['attachmentPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'semesterId': serializer.toJson<int>(semesterId),
      'title': serializer.toJson<String>(title),
      'leaveType': serializer.toJson<String>(leaveType),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String>(endDate),
      'reason': serializer.toJson<String>(reason),
      'attachmentPath': serializer.toJson<String?>(attachmentPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LeaveLog copyWith({
    int? id,
    int? semesterId,
    String? title,
    String? leaveType,
    String? startDate,
    String? endDate,
    String? reason,
    Value<String?> attachmentPath = const Value.absent(),
    DateTime? createdAt,
  }) => LeaveLog(
    id: id ?? this.id,
    semesterId: semesterId ?? this.semesterId,
    title: title ?? this.title,
    leaveType: leaveType ?? this.leaveType,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    reason: reason ?? this.reason,
    attachmentPath: attachmentPath.present
        ? attachmentPath.value
        : this.attachmentPath,
    createdAt: createdAt ?? this.createdAt,
  );
  LeaveLog copyWithCompanion(LeaveLogsCompanion data) {
    return LeaveLog(
      id: data.id.present ? data.id.value : this.id,
      semesterId: data.semesterId.present
          ? data.semesterId.value
          : this.semesterId,
      title: data.title.present ? data.title.value : this.title,
      leaveType: data.leaveType.present ? data.leaveType.value : this.leaveType,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      reason: data.reason.present ? data.reason.value : this.reason,
      attachmentPath: data.attachmentPath.present
          ? data.attachmentPath.value
          : this.attachmentPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LeaveLog(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('title: $title, ')
          ..write('leaveType: $leaveType, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('reason: $reason, ')
          ..write('attachmentPath: $attachmentPath, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    semesterId,
    title,
    leaveType,
    startDate,
    endDate,
    reason,
    attachmentPath,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LeaveLog &&
          other.id == this.id &&
          other.semesterId == this.semesterId &&
          other.title == this.title &&
          other.leaveType == this.leaveType &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.reason == this.reason &&
          other.attachmentPath == this.attachmentPath &&
          other.createdAt == this.createdAt);
}

class LeaveLogsCompanion extends UpdateCompanion<LeaveLog> {
  final Value<int> id;
  final Value<int> semesterId;
  final Value<String> title;
  final Value<String> leaveType;
  final Value<String> startDate;
  final Value<String> endDate;
  final Value<String> reason;
  final Value<String?> attachmentPath;
  final Value<DateTime> createdAt;
  const LeaveLogsCompanion({
    this.id = const Value.absent(),
    this.semesterId = const Value.absent(),
    this.title = const Value.absent(),
    this.leaveType = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.reason = const Value.absent(),
    this.attachmentPath = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  LeaveLogsCompanion.insert({
    this.id = const Value.absent(),
    required int semesterId,
    required String title,
    this.leaveType = const Value.absent(),
    required String startDate,
    required String endDate,
    this.reason = const Value.absent(),
    this.attachmentPath = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : semesterId = Value(semesterId),
       title = Value(title),
       startDate = Value(startDate),
       endDate = Value(endDate);
  static Insertable<LeaveLog> custom({
    Expression<int>? id,
    Expression<int>? semesterId,
    Expression<String>? title,
    Expression<String>? leaveType,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<String>? reason,
    Expression<String>? attachmentPath,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (semesterId != null) 'semester_id': semesterId,
      if (title != null) 'title': title,
      if (leaveType != null) 'leave_type': leaveType,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (reason != null) 'reason': reason,
      if (attachmentPath != null) 'attachment_path': attachmentPath,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  LeaveLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? semesterId,
    Value<String>? title,
    Value<String>? leaveType,
    Value<String>? startDate,
    Value<String>? endDate,
    Value<String>? reason,
    Value<String?>? attachmentPath,
    Value<DateTime>? createdAt,
  }) {
    return LeaveLogsCompanion(
      id: id ?? this.id,
      semesterId: semesterId ?? this.semesterId,
      title: title ?? this.title,
      leaveType: leaveType ?? this.leaveType,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      reason: reason ?? this.reason,
      attachmentPath: attachmentPath ?? this.attachmentPath,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (semesterId.present) {
      map['semester_id'] = Variable<int>(semesterId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (leaveType.present) {
      map['leave_type'] = Variable<String>(leaveType.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (attachmentPath.present) {
      map['attachment_path'] = Variable<String>(attachmentPath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LeaveLogsCompanion(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('title: $title, ')
          ..write('leaveType: $leaveType, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('reason: $reason, ')
          ..write('attachmentPath: $attachmentPath, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ClassSessionsTable extends ClassSessions
    with TableInfo<$ClassSessionsTable, ClassSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClassSessionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _semesterIdMeta = const VerificationMeta(
    'semesterId',
  );
  @override
  late final GeneratedColumn<int> semesterId = GeneratedColumn<int>(
    'semester_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _timetableSlotIdMeta = const VerificationMeta(
    'timetableSlotId',
  );
  @override
  late final GeneratedColumn<int> timetableSlotId = GeneratedColumn<int>(
    'timetable_slot_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<int> subjectId = GeneratedColumn<int>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originalSubjectIdMeta = const VerificationMeta(
    'originalSubjectId',
  );
  @override
  late final GeneratedColumn<int> originalSubjectId = GeneratedColumn<int>(
    'original_subject_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startMinutesMeta = const VerificationMeta(
    'startMinutes',
  );
  @override
  late final GeneratedColumn<int> startMinutes = GeneratedColumn<int>(
    'start_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMinutesMeta = const VerificationMeta(
    'endMinutes',
  );
  @override
  late final GeneratedColumn<int> endMinutes = GeneratedColumn<int>(
    'end_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomMeta = const VerificationMeta('room');
  @override
  late final GeneratedColumn<String> room = GeneratedColumn<String>(
    'room',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _unitsOverrideMeta = const VerificationMeta(
    'unitsOverride',
  );
  @override
  late final GeneratedColumn<int> unitsOverride = GeneratedColumn<int>(
    'units_override',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sessionKindMeta = const VerificationMeta(
    'sessionKind',
  );
  @override
  late final GeneratedColumn<String> sessionKind = GeneratedColumn<String>(
    'session_kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('regular'),
  );
  static const VerificationMeta _rescheduledFromDateMeta =
      const VerificationMeta('rescheduledFromDate');
  @override
  late final GeneratedColumn<String> rescheduledFromDate =
      GeneratedColumn<String>(
        'rescheduled_from_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _rescheduledFromSlotIdMeta =
      const VerificationMeta('rescheduledFromSlotId');
  @override
  late final GeneratedColumn<int> rescheduledFromSlotId = GeneratedColumn<int>(
    'rescheduled_from_slot_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _leaveLogIdMeta = const VerificationMeta(
    'leaveLogId',
  );
  @override
  late final GeneratedColumn<int> leaveLogId = GeneratedColumn<int>(
    'leave_log_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _markedAtMeta = const VerificationMeta(
    'markedAt',
  );
  @override
  late final GeneratedColumn<DateTime> markedAt = GeneratedColumn<DateTime>(
    'marked_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    semesterId,
    date,
    timetableSlotId,
    subjectId,
    originalSubjectId,
    startMinutes,
    endMinutes,
    room,
    unitsOverride,
    sessionKind,
    rescheduledFromDate,
    rescheduledFromSlotId,
    status,
    note,
    leaveLogId,
    markedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'class_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClassSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('semester_id')) {
      context.handle(
        _semesterIdMeta,
        semesterId.isAcceptableOrUnknown(data['semester_id']!, _semesterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_semesterIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('timetable_slot_id')) {
      context.handle(
        _timetableSlotIdMeta,
        timetableSlotId.isAcceptableOrUnknown(
          data['timetable_slot_id']!,
          _timetableSlotIdMeta,
        ),
      );
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('original_subject_id')) {
      context.handle(
        _originalSubjectIdMeta,
        originalSubjectId.isAcceptableOrUnknown(
          data['original_subject_id']!,
          _originalSubjectIdMeta,
        ),
      );
    }
    if (data.containsKey('start_minutes')) {
      context.handle(
        _startMinutesMeta,
        startMinutes.isAcceptableOrUnknown(
          data['start_minutes']!,
          _startMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startMinutesMeta);
    }
    if (data.containsKey('end_minutes')) {
      context.handle(
        _endMinutesMeta,
        endMinutes.isAcceptableOrUnknown(data['end_minutes']!, _endMinutesMeta),
      );
    } else if (isInserting) {
      context.missing(_endMinutesMeta);
    }
    if (data.containsKey('room')) {
      context.handle(
        _roomMeta,
        room.isAcceptableOrUnknown(data['room']!, _roomMeta),
      );
    }
    if (data.containsKey('units_override')) {
      context.handle(
        _unitsOverrideMeta,
        unitsOverride.isAcceptableOrUnknown(
          data['units_override']!,
          _unitsOverrideMeta,
        ),
      );
    }
    if (data.containsKey('session_kind')) {
      context.handle(
        _sessionKindMeta,
        sessionKind.isAcceptableOrUnknown(
          data['session_kind']!,
          _sessionKindMeta,
        ),
      );
    }
    if (data.containsKey('rescheduled_from_date')) {
      context.handle(
        _rescheduledFromDateMeta,
        rescheduledFromDate.isAcceptableOrUnknown(
          data['rescheduled_from_date']!,
          _rescheduledFromDateMeta,
        ),
      );
    }
    if (data.containsKey('rescheduled_from_slot_id')) {
      context.handle(
        _rescheduledFromSlotIdMeta,
        rescheduledFromSlotId.isAcceptableOrUnknown(
          data['rescheduled_from_slot_id']!,
          _rescheduledFromSlotIdMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('leave_log_id')) {
      context.handle(
        _leaveLogIdMeta,
        leaveLogId.isAcceptableOrUnknown(
          data['leave_log_id']!,
          _leaveLogIdMeta,
        ),
      );
    }
    if (data.containsKey('marked_at')) {
      context.handle(
        _markedAtMeta,
        markedAt.isAcceptableOrUnknown(data['marked_at']!, _markedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClassSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClassSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      semesterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}semester_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      timetableSlotId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timetable_slot_id'],
      ),
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subject_id'],
      )!,
      originalSubjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}original_subject_id'],
      ),
      startMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_minutes'],
      )!,
      endMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_minutes'],
      )!,
      room: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room'],
      )!,
      unitsOverride: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}units_override'],
      ),
      sessionKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_kind'],
      )!,
      rescheduledFromDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rescheduled_from_date'],
      ),
      rescheduledFromSlotId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rescheduled_from_slot_id'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      leaveLogId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}leave_log_id'],
      ),
      markedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}marked_at'],
      ),
    );
  }

  @override
  $ClassSessionsTable createAlias(String alias) {
    return $ClassSessionsTable(attachedDatabase, alias);
  }
}

class ClassSession extends DataClass implements Insertable<ClassSession> {
  final int id;
  final int semesterId;
  final String date;
  final int? timetableSlotId;
  final int subjectId;
  final int? originalSubjectId;
  final int startMinutes;
  final int endMinutes;
  final String room;
  final int? unitsOverride;
  final String sessionKind;
  final String? rescheduledFromDate;
  final int? rescheduledFromSlotId;
  final String status;
  final String? note;
  final int? leaveLogId;
  final DateTime? markedAt;
  const ClassSession({
    required this.id,
    required this.semesterId,
    required this.date,
    this.timetableSlotId,
    required this.subjectId,
    this.originalSubjectId,
    required this.startMinutes,
    required this.endMinutes,
    required this.room,
    this.unitsOverride,
    required this.sessionKind,
    this.rescheduledFromDate,
    this.rescheduledFromSlotId,
    required this.status,
    this.note,
    this.leaveLogId,
    this.markedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['semester_id'] = Variable<int>(semesterId);
    map['date'] = Variable<String>(date);
    if (!nullToAbsent || timetableSlotId != null) {
      map['timetable_slot_id'] = Variable<int>(timetableSlotId);
    }
    map['subject_id'] = Variable<int>(subjectId);
    if (!nullToAbsent || originalSubjectId != null) {
      map['original_subject_id'] = Variable<int>(originalSubjectId);
    }
    map['start_minutes'] = Variable<int>(startMinutes);
    map['end_minutes'] = Variable<int>(endMinutes);
    map['room'] = Variable<String>(room);
    if (!nullToAbsent || unitsOverride != null) {
      map['units_override'] = Variable<int>(unitsOverride);
    }
    map['session_kind'] = Variable<String>(sessionKind);
    if (!nullToAbsent || rescheduledFromDate != null) {
      map['rescheduled_from_date'] = Variable<String>(rescheduledFromDate);
    }
    if (!nullToAbsent || rescheduledFromSlotId != null) {
      map['rescheduled_from_slot_id'] = Variable<int>(rescheduledFromSlotId);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || leaveLogId != null) {
      map['leave_log_id'] = Variable<int>(leaveLogId);
    }
    if (!nullToAbsent || markedAt != null) {
      map['marked_at'] = Variable<DateTime>(markedAt);
    }
    return map;
  }

  ClassSessionsCompanion toCompanion(bool nullToAbsent) {
    return ClassSessionsCompanion(
      id: Value(id),
      semesterId: Value(semesterId),
      date: Value(date),
      timetableSlotId: timetableSlotId == null && nullToAbsent
          ? const Value.absent()
          : Value(timetableSlotId),
      subjectId: Value(subjectId),
      originalSubjectId: originalSubjectId == null && nullToAbsent
          ? const Value.absent()
          : Value(originalSubjectId),
      startMinutes: Value(startMinutes),
      endMinutes: Value(endMinutes),
      room: Value(room),
      unitsOverride: unitsOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(unitsOverride),
      sessionKind: Value(sessionKind),
      rescheduledFromDate: rescheduledFromDate == null && nullToAbsent
          ? const Value.absent()
          : Value(rescheduledFromDate),
      rescheduledFromSlotId: rescheduledFromSlotId == null && nullToAbsent
          ? const Value.absent()
          : Value(rescheduledFromSlotId),
      status: Value(status),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      leaveLogId: leaveLogId == null && nullToAbsent
          ? const Value.absent()
          : Value(leaveLogId),
      markedAt: markedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(markedAt),
    );
  }

  factory ClassSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClassSession(
      id: serializer.fromJson<int>(json['id']),
      semesterId: serializer.fromJson<int>(json['semesterId']),
      date: serializer.fromJson<String>(json['date']),
      timetableSlotId: serializer.fromJson<int?>(json['timetableSlotId']),
      subjectId: serializer.fromJson<int>(json['subjectId']),
      originalSubjectId: serializer.fromJson<int?>(json['originalSubjectId']),
      startMinutes: serializer.fromJson<int>(json['startMinutes']),
      endMinutes: serializer.fromJson<int>(json['endMinutes']),
      room: serializer.fromJson<String>(json['room']),
      unitsOverride: serializer.fromJson<int?>(json['unitsOverride']),
      sessionKind: serializer.fromJson<String>(json['sessionKind']),
      rescheduledFromDate: serializer.fromJson<String?>(
        json['rescheduledFromDate'],
      ),
      rescheduledFromSlotId: serializer.fromJson<int?>(
        json['rescheduledFromSlotId'],
      ),
      status: serializer.fromJson<String>(json['status']),
      note: serializer.fromJson<String?>(json['note']),
      leaveLogId: serializer.fromJson<int?>(json['leaveLogId']),
      markedAt: serializer.fromJson<DateTime?>(json['markedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'semesterId': serializer.toJson<int>(semesterId),
      'date': serializer.toJson<String>(date),
      'timetableSlotId': serializer.toJson<int?>(timetableSlotId),
      'subjectId': serializer.toJson<int>(subjectId),
      'originalSubjectId': serializer.toJson<int?>(originalSubjectId),
      'startMinutes': serializer.toJson<int>(startMinutes),
      'endMinutes': serializer.toJson<int>(endMinutes),
      'room': serializer.toJson<String>(room),
      'unitsOverride': serializer.toJson<int?>(unitsOverride),
      'sessionKind': serializer.toJson<String>(sessionKind),
      'rescheduledFromDate': serializer.toJson<String?>(rescheduledFromDate),
      'rescheduledFromSlotId': serializer.toJson<int?>(rescheduledFromSlotId),
      'status': serializer.toJson<String>(status),
      'note': serializer.toJson<String?>(note),
      'leaveLogId': serializer.toJson<int?>(leaveLogId),
      'markedAt': serializer.toJson<DateTime?>(markedAt),
    };
  }

  ClassSession copyWith({
    int? id,
    int? semesterId,
    String? date,
    Value<int?> timetableSlotId = const Value.absent(),
    int? subjectId,
    Value<int?> originalSubjectId = const Value.absent(),
    int? startMinutes,
    int? endMinutes,
    String? room,
    Value<int?> unitsOverride = const Value.absent(),
    String? sessionKind,
    Value<String?> rescheduledFromDate = const Value.absent(),
    Value<int?> rescheduledFromSlotId = const Value.absent(),
    String? status,
    Value<String?> note = const Value.absent(),
    Value<int?> leaveLogId = const Value.absent(),
    Value<DateTime?> markedAt = const Value.absent(),
  }) => ClassSession(
    id: id ?? this.id,
    semesterId: semesterId ?? this.semesterId,
    date: date ?? this.date,
    timetableSlotId: timetableSlotId.present
        ? timetableSlotId.value
        : this.timetableSlotId,
    subjectId: subjectId ?? this.subjectId,
    originalSubjectId: originalSubjectId.present
        ? originalSubjectId.value
        : this.originalSubjectId,
    startMinutes: startMinutes ?? this.startMinutes,
    endMinutes: endMinutes ?? this.endMinutes,
    room: room ?? this.room,
    unitsOverride: unitsOverride.present
        ? unitsOverride.value
        : this.unitsOverride,
    sessionKind: sessionKind ?? this.sessionKind,
    rescheduledFromDate: rescheduledFromDate.present
        ? rescheduledFromDate.value
        : this.rescheduledFromDate,
    rescheduledFromSlotId: rescheduledFromSlotId.present
        ? rescheduledFromSlotId.value
        : this.rescheduledFromSlotId,
    status: status ?? this.status,
    note: note.present ? note.value : this.note,
    leaveLogId: leaveLogId.present ? leaveLogId.value : this.leaveLogId,
    markedAt: markedAt.present ? markedAt.value : this.markedAt,
  );
  ClassSession copyWithCompanion(ClassSessionsCompanion data) {
    return ClassSession(
      id: data.id.present ? data.id.value : this.id,
      semesterId: data.semesterId.present
          ? data.semesterId.value
          : this.semesterId,
      date: data.date.present ? data.date.value : this.date,
      timetableSlotId: data.timetableSlotId.present
          ? data.timetableSlotId.value
          : this.timetableSlotId,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      originalSubjectId: data.originalSubjectId.present
          ? data.originalSubjectId.value
          : this.originalSubjectId,
      startMinutes: data.startMinutes.present
          ? data.startMinutes.value
          : this.startMinutes,
      endMinutes: data.endMinutes.present
          ? data.endMinutes.value
          : this.endMinutes,
      room: data.room.present ? data.room.value : this.room,
      unitsOverride: data.unitsOverride.present
          ? data.unitsOverride.value
          : this.unitsOverride,
      sessionKind: data.sessionKind.present
          ? data.sessionKind.value
          : this.sessionKind,
      rescheduledFromDate: data.rescheduledFromDate.present
          ? data.rescheduledFromDate.value
          : this.rescheduledFromDate,
      rescheduledFromSlotId: data.rescheduledFromSlotId.present
          ? data.rescheduledFromSlotId.value
          : this.rescheduledFromSlotId,
      status: data.status.present ? data.status.value : this.status,
      note: data.note.present ? data.note.value : this.note,
      leaveLogId: data.leaveLogId.present
          ? data.leaveLogId.value
          : this.leaveLogId,
      markedAt: data.markedAt.present ? data.markedAt.value : this.markedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClassSession(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('date: $date, ')
          ..write('timetableSlotId: $timetableSlotId, ')
          ..write('subjectId: $subjectId, ')
          ..write('originalSubjectId: $originalSubjectId, ')
          ..write('startMinutes: $startMinutes, ')
          ..write('endMinutes: $endMinutes, ')
          ..write('room: $room, ')
          ..write('unitsOverride: $unitsOverride, ')
          ..write('sessionKind: $sessionKind, ')
          ..write('rescheduledFromDate: $rescheduledFromDate, ')
          ..write('rescheduledFromSlotId: $rescheduledFromSlotId, ')
          ..write('status: $status, ')
          ..write('note: $note, ')
          ..write('leaveLogId: $leaveLogId, ')
          ..write('markedAt: $markedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    semesterId,
    date,
    timetableSlotId,
    subjectId,
    originalSubjectId,
    startMinutes,
    endMinutes,
    room,
    unitsOverride,
    sessionKind,
    rescheduledFromDate,
    rescheduledFromSlotId,
    status,
    note,
    leaveLogId,
    markedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClassSession &&
          other.id == this.id &&
          other.semesterId == this.semesterId &&
          other.date == this.date &&
          other.timetableSlotId == this.timetableSlotId &&
          other.subjectId == this.subjectId &&
          other.originalSubjectId == this.originalSubjectId &&
          other.startMinutes == this.startMinutes &&
          other.endMinutes == this.endMinutes &&
          other.room == this.room &&
          other.unitsOverride == this.unitsOverride &&
          other.sessionKind == this.sessionKind &&
          other.rescheduledFromDate == this.rescheduledFromDate &&
          other.rescheduledFromSlotId == this.rescheduledFromSlotId &&
          other.status == this.status &&
          other.note == this.note &&
          other.leaveLogId == this.leaveLogId &&
          other.markedAt == this.markedAt);
}

class ClassSessionsCompanion extends UpdateCompanion<ClassSession> {
  final Value<int> id;
  final Value<int> semesterId;
  final Value<String> date;
  final Value<int?> timetableSlotId;
  final Value<int> subjectId;
  final Value<int?> originalSubjectId;
  final Value<int> startMinutes;
  final Value<int> endMinutes;
  final Value<String> room;
  final Value<int?> unitsOverride;
  final Value<String> sessionKind;
  final Value<String?> rescheduledFromDate;
  final Value<int?> rescheduledFromSlotId;
  final Value<String> status;
  final Value<String?> note;
  final Value<int?> leaveLogId;
  final Value<DateTime?> markedAt;
  const ClassSessionsCompanion({
    this.id = const Value.absent(),
    this.semesterId = const Value.absent(),
    this.date = const Value.absent(),
    this.timetableSlotId = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.originalSubjectId = const Value.absent(),
    this.startMinutes = const Value.absent(),
    this.endMinutes = const Value.absent(),
    this.room = const Value.absent(),
    this.unitsOverride = const Value.absent(),
    this.sessionKind = const Value.absent(),
    this.rescheduledFromDate = const Value.absent(),
    this.rescheduledFromSlotId = const Value.absent(),
    this.status = const Value.absent(),
    this.note = const Value.absent(),
    this.leaveLogId = const Value.absent(),
    this.markedAt = const Value.absent(),
  });
  ClassSessionsCompanion.insert({
    this.id = const Value.absent(),
    required int semesterId,
    required String date,
    this.timetableSlotId = const Value.absent(),
    required int subjectId,
    this.originalSubjectId = const Value.absent(),
    required int startMinutes,
    required int endMinutes,
    this.room = const Value.absent(),
    this.unitsOverride = const Value.absent(),
    this.sessionKind = const Value.absent(),
    this.rescheduledFromDate = const Value.absent(),
    this.rescheduledFromSlotId = const Value.absent(),
    this.status = const Value.absent(),
    this.note = const Value.absent(),
    this.leaveLogId = const Value.absent(),
    this.markedAt = const Value.absent(),
  }) : semesterId = Value(semesterId),
       date = Value(date),
       subjectId = Value(subjectId),
       startMinutes = Value(startMinutes),
       endMinutes = Value(endMinutes);
  static Insertable<ClassSession> custom({
    Expression<int>? id,
    Expression<int>? semesterId,
    Expression<String>? date,
    Expression<int>? timetableSlotId,
    Expression<int>? subjectId,
    Expression<int>? originalSubjectId,
    Expression<int>? startMinutes,
    Expression<int>? endMinutes,
    Expression<String>? room,
    Expression<int>? unitsOverride,
    Expression<String>? sessionKind,
    Expression<String>? rescheduledFromDate,
    Expression<int>? rescheduledFromSlotId,
    Expression<String>? status,
    Expression<String>? note,
    Expression<int>? leaveLogId,
    Expression<DateTime>? markedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (semesterId != null) 'semester_id': semesterId,
      if (date != null) 'date': date,
      if (timetableSlotId != null) 'timetable_slot_id': timetableSlotId,
      if (subjectId != null) 'subject_id': subjectId,
      if (originalSubjectId != null) 'original_subject_id': originalSubjectId,
      if (startMinutes != null) 'start_minutes': startMinutes,
      if (endMinutes != null) 'end_minutes': endMinutes,
      if (room != null) 'room': room,
      if (unitsOverride != null) 'units_override': unitsOverride,
      if (sessionKind != null) 'session_kind': sessionKind,
      if (rescheduledFromDate != null)
        'rescheduled_from_date': rescheduledFromDate,
      if (rescheduledFromSlotId != null)
        'rescheduled_from_slot_id': rescheduledFromSlotId,
      if (status != null) 'status': status,
      if (note != null) 'note': note,
      if (leaveLogId != null) 'leave_log_id': leaveLogId,
      if (markedAt != null) 'marked_at': markedAt,
    });
  }

  ClassSessionsCompanion copyWith({
    Value<int>? id,
    Value<int>? semesterId,
    Value<String>? date,
    Value<int?>? timetableSlotId,
    Value<int>? subjectId,
    Value<int?>? originalSubjectId,
    Value<int>? startMinutes,
    Value<int>? endMinutes,
    Value<String>? room,
    Value<int?>? unitsOverride,
    Value<String>? sessionKind,
    Value<String?>? rescheduledFromDate,
    Value<int?>? rescheduledFromSlotId,
    Value<String>? status,
    Value<String?>? note,
    Value<int?>? leaveLogId,
    Value<DateTime?>? markedAt,
  }) {
    return ClassSessionsCompanion(
      id: id ?? this.id,
      semesterId: semesterId ?? this.semesterId,
      date: date ?? this.date,
      timetableSlotId: timetableSlotId ?? this.timetableSlotId,
      subjectId: subjectId ?? this.subjectId,
      originalSubjectId: originalSubjectId ?? this.originalSubjectId,
      startMinutes: startMinutes ?? this.startMinutes,
      endMinutes: endMinutes ?? this.endMinutes,
      room: room ?? this.room,
      unitsOverride: unitsOverride ?? this.unitsOverride,
      sessionKind: sessionKind ?? this.sessionKind,
      rescheduledFromDate: rescheduledFromDate ?? this.rescheduledFromDate,
      rescheduledFromSlotId:
          rescheduledFromSlotId ?? this.rescheduledFromSlotId,
      status: status ?? this.status,
      note: note ?? this.note,
      leaveLogId: leaveLogId ?? this.leaveLogId,
      markedAt: markedAt ?? this.markedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (semesterId.present) {
      map['semester_id'] = Variable<int>(semesterId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (timetableSlotId.present) {
      map['timetable_slot_id'] = Variable<int>(timetableSlotId.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<int>(subjectId.value);
    }
    if (originalSubjectId.present) {
      map['original_subject_id'] = Variable<int>(originalSubjectId.value);
    }
    if (startMinutes.present) {
      map['start_minutes'] = Variable<int>(startMinutes.value);
    }
    if (endMinutes.present) {
      map['end_minutes'] = Variable<int>(endMinutes.value);
    }
    if (room.present) {
      map['room'] = Variable<String>(room.value);
    }
    if (unitsOverride.present) {
      map['units_override'] = Variable<int>(unitsOverride.value);
    }
    if (sessionKind.present) {
      map['session_kind'] = Variable<String>(sessionKind.value);
    }
    if (rescheduledFromDate.present) {
      map['rescheduled_from_date'] = Variable<String>(
        rescheduledFromDate.value,
      );
    }
    if (rescheduledFromSlotId.present) {
      map['rescheduled_from_slot_id'] = Variable<int>(
        rescheduledFromSlotId.value,
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (leaveLogId.present) {
      map['leave_log_id'] = Variable<int>(leaveLogId.value);
    }
    if (markedAt.present) {
      map['marked_at'] = Variable<DateTime>(markedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClassSessionsCompanion(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('date: $date, ')
          ..write('timetableSlotId: $timetableSlotId, ')
          ..write('subjectId: $subjectId, ')
          ..write('originalSubjectId: $originalSubjectId, ')
          ..write('startMinutes: $startMinutes, ')
          ..write('endMinutes: $endMinutes, ')
          ..write('room: $room, ')
          ..write('unitsOverride: $unitsOverride, ')
          ..write('sessionKind: $sessionKind, ')
          ..write('rescheduledFromDate: $rescheduledFromDate, ')
          ..write('rescheduledFromSlotId: $rescheduledFromSlotId, ')
          ..write('status: $status, ')
          ..write('note: $note, ')
          ..write('leaveLogId: $leaveLogId, ')
          ..write('markedAt: $markedAt')
          ..write(')'))
        .toString();
  }
}

class $PlannerItemsTable extends PlannerItems
    with TableInfo<$PlannerItemsTable, PlannerItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlannerItemsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _semesterIdMeta = const VerificationMeta(
    'semesterId',
  );
  @override
  late final GeneratedColumn<int> semesterId = GeneratedColumn<int>(
    'semester_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<int> subjectId = GeneratedColumn<int>(
    'subject_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('assignment'),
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
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reminderAtMeta = const VerificationMeta(
    'reminderAt',
  );
  @override
  late final GeneratedColumn<DateTime> reminderAt = GeneratedColumn<DateTime>(
    'reminder_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    semesterId,
    subjectId,
    kind,
    title,
    description,
    dueAt,
    reminderAt,
    isCompleted,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'planner_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlannerItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('semester_id')) {
      context.handle(
        _semesterIdMeta,
        semesterId.isAcceptableOrUnknown(data['semester_id']!, _semesterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_semesterIdMeta);
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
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
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('reminder_at')) {
      context.handle(
        _reminderAtMeta,
        reminderAt.isAcceptableOrUnknown(data['reminder_at']!, _reminderAtMeta),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlannerItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlannerItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      semesterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}semester_id'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subject_id'],
      ),
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      )!,
      reminderAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reminder_at'],
      ),
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $PlannerItemsTable createAlias(String alias) {
    return $PlannerItemsTable(attachedDatabase, alias);
  }
}

class PlannerItem extends DataClass implements Insertable<PlannerItem> {
  final int id;
  final int semesterId;
  final int? subjectId;
  final String kind;
  final String title;
  final String description;
  final DateTime dueAt;
  final DateTime? reminderAt;
  final bool isCompleted;
  final DateTime? completedAt;
  const PlannerItem({
    required this.id,
    required this.semesterId,
    this.subjectId,
    required this.kind,
    required this.title,
    required this.description,
    required this.dueAt,
    this.reminderAt,
    required this.isCompleted,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['semester_id'] = Variable<int>(semesterId);
    if (!nullToAbsent || subjectId != null) {
      map['subject_id'] = Variable<int>(subjectId);
    }
    map['kind'] = Variable<String>(kind);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['due_at'] = Variable<DateTime>(dueAt);
    if (!nullToAbsent || reminderAt != null) {
      map['reminder_at'] = Variable<DateTime>(reminderAt);
    }
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  PlannerItemsCompanion toCompanion(bool nullToAbsent) {
    return PlannerItemsCompanion(
      id: Value(id),
      semesterId: Value(semesterId),
      subjectId: subjectId == null && nullToAbsent
          ? const Value.absent()
          : Value(subjectId),
      kind: Value(kind),
      title: Value(title),
      description: Value(description),
      dueAt: Value(dueAt),
      reminderAt: reminderAt == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderAt),
      isCompleted: Value(isCompleted),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory PlannerItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlannerItem(
      id: serializer.fromJson<int>(json['id']),
      semesterId: serializer.fromJson<int>(json['semesterId']),
      subjectId: serializer.fromJson<int?>(json['subjectId']),
      kind: serializer.fromJson<String>(json['kind']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      dueAt: serializer.fromJson<DateTime>(json['dueAt']),
      reminderAt: serializer.fromJson<DateTime?>(json['reminderAt']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'semesterId': serializer.toJson<int>(semesterId),
      'subjectId': serializer.toJson<int?>(subjectId),
      'kind': serializer.toJson<String>(kind),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'dueAt': serializer.toJson<DateTime>(dueAt),
      'reminderAt': serializer.toJson<DateTime?>(reminderAt),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  PlannerItem copyWith({
    int? id,
    int? semesterId,
    Value<int?> subjectId = const Value.absent(),
    String? kind,
    String? title,
    String? description,
    DateTime? dueAt,
    Value<DateTime?> reminderAt = const Value.absent(),
    bool? isCompleted,
    Value<DateTime?> completedAt = const Value.absent(),
  }) => PlannerItem(
    id: id ?? this.id,
    semesterId: semesterId ?? this.semesterId,
    subjectId: subjectId.present ? subjectId.value : this.subjectId,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    description: description ?? this.description,
    dueAt: dueAt ?? this.dueAt,
    reminderAt: reminderAt.present ? reminderAt.value : this.reminderAt,
    isCompleted: isCompleted ?? this.isCompleted,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  PlannerItem copyWithCompanion(PlannerItemsCompanion data) {
    return PlannerItem(
      id: data.id.present ? data.id.value : this.id,
      semesterId: data.semesterId.present
          ? data.semesterId.value
          : this.semesterId,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      reminderAt: data.reminderAt.present
          ? data.reminderAt.value
          : this.reminderAt,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlannerItem(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('subjectId: $subjectId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('dueAt: $dueAt, ')
          ..write('reminderAt: $reminderAt, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    semesterId,
    subjectId,
    kind,
    title,
    description,
    dueAt,
    reminderAt,
    isCompleted,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlannerItem &&
          other.id == this.id &&
          other.semesterId == this.semesterId &&
          other.subjectId == this.subjectId &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.description == this.description &&
          other.dueAt == this.dueAt &&
          other.reminderAt == this.reminderAt &&
          other.isCompleted == this.isCompleted &&
          other.completedAt == this.completedAt);
}

class PlannerItemsCompanion extends UpdateCompanion<PlannerItem> {
  final Value<int> id;
  final Value<int> semesterId;
  final Value<int?> subjectId;
  final Value<String> kind;
  final Value<String> title;
  final Value<String> description;
  final Value<DateTime> dueAt;
  final Value<DateTime?> reminderAt;
  final Value<bool> isCompleted;
  final Value<DateTime?> completedAt;
  const PlannerItemsCompanion({
    this.id = const Value.absent(),
    this.semesterId = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.reminderAt = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  PlannerItemsCompanion.insert({
    this.id = const Value.absent(),
    required int semesterId,
    this.subjectId = const Value.absent(),
    this.kind = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    required DateTime dueAt,
    this.reminderAt = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.completedAt = const Value.absent(),
  }) : semesterId = Value(semesterId),
       title = Value(title),
       dueAt = Value(dueAt);
  static Insertable<PlannerItem> custom({
    Expression<int>? id,
    Expression<int>? semesterId,
    Expression<int>? subjectId,
    Expression<String>? kind,
    Expression<String>? title,
    Expression<String>? description,
    Expression<DateTime>? dueAt,
    Expression<DateTime>? reminderAt,
    Expression<bool>? isCompleted,
    Expression<DateTime>? completedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (semesterId != null) 'semester_id': semesterId,
      if (subjectId != null) 'subject_id': subjectId,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (dueAt != null) 'due_at': dueAt,
      if (reminderAt != null) 'reminder_at': reminderAt,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (completedAt != null) 'completed_at': completedAt,
    });
  }

  PlannerItemsCompanion copyWith({
    Value<int>? id,
    Value<int>? semesterId,
    Value<int?>? subjectId,
    Value<String>? kind,
    Value<String>? title,
    Value<String>? description,
    Value<DateTime>? dueAt,
    Value<DateTime?>? reminderAt,
    Value<bool>? isCompleted,
    Value<DateTime?>? completedAt,
  }) {
    return PlannerItemsCompanion(
      id: id ?? this.id,
      semesterId: semesterId ?? this.semesterId,
      subjectId: subjectId ?? this.subjectId,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      description: description ?? this.description,
      dueAt: dueAt ?? this.dueAt,
      reminderAt: reminderAt ?? this.reminderAt,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (semesterId.present) {
      map['semester_id'] = Variable<int>(semesterId.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<int>(subjectId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (reminderAt.present) {
      map['reminder_at'] = Variable<DateTime>(reminderAt.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlannerItemsCompanion(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('subjectId: $subjectId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('dueAt: $dueAt, ')
          ..write('reminderAt: $reminderAt, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }
}

class $InternalMarksTable extends InternalMarks
    with TableInfo<$InternalMarksTable, InternalMark> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InternalMarksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<int> subjectId = GeneratedColumn<int>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _obtainedMarksMeta = const VerificationMeta(
    'obtainedMarks',
  );
  @override
  late final GeneratedColumn<double> obtainedMarks = GeneratedColumn<double>(
    'obtained_marks',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxMarksMeta = const VerificationMeta(
    'maxMarks',
  );
  @override
  late final GeneratedColumn<double> maxMarks = GeneratedColumn<double>(
    'max_marks',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightPercentMeta = const VerificationMeta(
    'weightPercent',
  );
  @override
  late final GeneratedColumn<double> weightPercent = GeneratedColumn<double>(
    'weight_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    subjectId,
    title,
    obtainedMarks,
    maxMarks,
    weightPercent,
    recordedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'internal_marks';
  @override
  VerificationContext validateIntegrity(
    Insertable<InternalMark> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('obtained_marks')) {
      context.handle(
        _obtainedMarksMeta,
        obtainedMarks.isAcceptableOrUnknown(
          data['obtained_marks']!,
          _obtainedMarksMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_obtainedMarksMeta);
    }
    if (data.containsKey('max_marks')) {
      context.handle(
        _maxMarksMeta,
        maxMarks.isAcceptableOrUnknown(data['max_marks']!, _maxMarksMeta),
      );
    } else if (isInserting) {
      context.missing(_maxMarksMeta);
    }
    if (data.containsKey('weight_percent')) {
      context.handle(
        _weightPercentMeta,
        weightPercent.isAcceptableOrUnknown(
          data['weight_percent']!,
          _weightPercentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weightPercentMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InternalMark map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InternalMark(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subject_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      obtainedMarks: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}obtained_marks'],
      )!,
      maxMarks: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_marks'],
      )!,
      weightPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_percent'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
    );
  }

  @override
  $InternalMarksTable createAlias(String alias) {
    return $InternalMarksTable(attachedDatabase, alias);
  }
}

class InternalMark extends DataClass implements Insertable<InternalMark> {
  final int id;
  final int subjectId;
  final String title;
  final double obtainedMarks;
  final double maxMarks;
  final double weightPercent;
  final DateTime recordedAt;
  const InternalMark({
    required this.id,
    required this.subjectId,
    required this.title,
    required this.obtainedMarks,
    required this.maxMarks,
    required this.weightPercent,
    required this.recordedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['subject_id'] = Variable<int>(subjectId);
    map['title'] = Variable<String>(title);
    map['obtained_marks'] = Variable<double>(obtainedMarks);
    map['max_marks'] = Variable<double>(maxMarks);
    map['weight_percent'] = Variable<double>(weightPercent);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    return map;
  }

  InternalMarksCompanion toCompanion(bool nullToAbsent) {
    return InternalMarksCompanion(
      id: Value(id),
      subjectId: Value(subjectId),
      title: Value(title),
      obtainedMarks: Value(obtainedMarks),
      maxMarks: Value(maxMarks),
      weightPercent: Value(weightPercent),
      recordedAt: Value(recordedAt),
    );
  }

  factory InternalMark.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InternalMark(
      id: serializer.fromJson<int>(json['id']),
      subjectId: serializer.fromJson<int>(json['subjectId']),
      title: serializer.fromJson<String>(json['title']),
      obtainedMarks: serializer.fromJson<double>(json['obtainedMarks']),
      maxMarks: serializer.fromJson<double>(json['maxMarks']),
      weightPercent: serializer.fromJson<double>(json['weightPercent']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'subjectId': serializer.toJson<int>(subjectId),
      'title': serializer.toJson<String>(title),
      'obtainedMarks': serializer.toJson<double>(obtainedMarks),
      'maxMarks': serializer.toJson<double>(maxMarks),
      'weightPercent': serializer.toJson<double>(weightPercent),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
    };
  }

  InternalMark copyWith({
    int? id,
    int? subjectId,
    String? title,
    double? obtainedMarks,
    double? maxMarks,
    double? weightPercent,
    DateTime? recordedAt,
  }) => InternalMark(
    id: id ?? this.id,
    subjectId: subjectId ?? this.subjectId,
    title: title ?? this.title,
    obtainedMarks: obtainedMarks ?? this.obtainedMarks,
    maxMarks: maxMarks ?? this.maxMarks,
    weightPercent: weightPercent ?? this.weightPercent,
    recordedAt: recordedAt ?? this.recordedAt,
  );
  InternalMark copyWithCompanion(InternalMarksCompanion data) {
    return InternalMark(
      id: data.id.present ? data.id.value : this.id,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      title: data.title.present ? data.title.value : this.title,
      obtainedMarks: data.obtainedMarks.present
          ? data.obtainedMarks.value
          : this.obtainedMarks,
      maxMarks: data.maxMarks.present ? data.maxMarks.value : this.maxMarks,
      weightPercent: data.weightPercent.present
          ? data.weightPercent.value
          : this.weightPercent,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InternalMark(')
          ..write('id: $id, ')
          ..write('subjectId: $subjectId, ')
          ..write('title: $title, ')
          ..write('obtainedMarks: $obtainedMarks, ')
          ..write('maxMarks: $maxMarks, ')
          ..write('weightPercent: $weightPercent, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    subjectId,
    title,
    obtainedMarks,
    maxMarks,
    weightPercent,
    recordedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InternalMark &&
          other.id == this.id &&
          other.subjectId == this.subjectId &&
          other.title == this.title &&
          other.obtainedMarks == this.obtainedMarks &&
          other.maxMarks == this.maxMarks &&
          other.weightPercent == this.weightPercent &&
          other.recordedAt == this.recordedAt);
}

class InternalMarksCompanion extends UpdateCompanion<InternalMark> {
  final Value<int> id;
  final Value<int> subjectId;
  final Value<String> title;
  final Value<double> obtainedMarks;
  final Value<double> maxMarks;
  final Value<double> weightPercent;
  final Value<DateTime> recordedAt;
  const InternalMarksCompanion({
    this.id = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.title = const Value.absent(),
    this.obtainedMarks = const Value.absent(),
    this.maxMarks = const Value.absent(),
    this.weightPercent = const Value.absent(),
    this.recordedAt = const Value.absent(),
  });
  InternalMarksCompanion.insert({
    this.id = const Value.absent(),
    required int subjectId,
    required String title,
    required double obtainedMarks,
    required double maxMarks,
    required double weightPercent,
    this.recordedAt = const Value.absent(),
  }) : subjectId = Value(subjectId),
       title = Value(title),
       obtainedMarks = Value(obtainedMarks),
       maxMarks = Value(maxMarks),
       weightPercent = Value(weightPercent);
  static Insertable<InternalMark> custom({
    Expression<int>? id,
    Expression<int>? subjectId,
    Expression<String>? title,
    Expression<double>? obtainedMarks,
    Expression<double>? maxMarks,
    Expression<double>? weightPercent,
    Expression<DateTime>? recordedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (subjectId != null) 'subject_id': subjectId,
      if (title != null) 'title': title,
      if (obtainedMarks != null) 'obtained_marks': obtainedMarks,
      if (maxMarks != null) 'max_marks': maxMarks,
      if (weightPercent != null) 'weight_percent': weightPercent,
      if (recordedAt != null) 'recorded_at': recordedAt,
    });
  }

  InternalMarksCompanion copyWith({
    Value<int>? id,
    Value<int>? subjectId,
    Value<String>? title,
    Value<double>? obtainedMarks,
    Value<double>? maxMarks,
    Value<double>? weightPercent,
    Value<DateTime>? recordedAt,
  }) {
    return InternalMarksCompanion(
      id: id ?? this.id,
      subjectId: subjectId ?? this.subjectId,
      title: title ?? this.title,
      obtainedMarks: obtainedMarks ?? this.obtainedMarks,
      maxMarks: maxMarks ?? this.maxMarks,
      weightPercent: weightPercent ?? this.weightPercent,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<int>(subjectId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (obtainedMarks.present) {
      map['obtained_marks'] = Variable<double>(obtainedMarks.value);
    }
    if (maxMarks.present) {
      map['max_marks'] = Variable<double>(maxMarks.value);
    }
    if (weightPercent.present) {
      map['weight_percent'] = Variable<double>(weightPercent.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InternalMarksCompanion(')
          ..write('id: $id, ')
          ..write('subjectId: $subjectId, ')
          ..write('title: $title, ')
          ..write('obtainedMarks: $obtainedMarks, ')
          ..write('maxMarks: $maxMarks, ')
          ..write('weightPercent: $weightPercent, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }
}

class $GradeScalesTable extends GradeScales
    with TableInfo<$GradeScalesTable, GradeScale> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GradeScalesTable(this.attachedDatabase, [this._alias]);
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
  @override
  List<GeneratedColumn> get $columns => [id, name, isDefault];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grade_scales';
  @override
  VerificationContext validateIntegrity(
    Insertable<GradeScale> instance, {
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GradeScale map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GradeScale(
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
    );
  }

  @override
  $GradeScalesTable createAlias(String alias) {
    return $GradeScalesTable(attachedDatabase, alias);
  }
}

class GradeScale extends DataClass implements Insertable<GradeScale> {
  final int id;
  final String name;
  final bool isDefault;
  const GradeScale({
    required this.id,
    required this.name,
    required this.isDefault,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['is_default'] = Variable<bool>(isDefault);
    return map;
  }

  GradeScalesCompanion toCompanion(bool nullToAbsent) {
    return GradeScalesCompanion(
      id: Value(id),
      name: Value(name),
      isDefault: Value(isDefault),
    );
  }

  factory GradeScale.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GradeScale(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'isDefault': serializer.toJson<bool>(isDefault),
    };
  }

  GradeScale copyWith({int? id, String? name, bool? isDefault}) => GradeScale(
    id: id ?? this.id,
    name: name ?? this.name,
    isDefault: isDefault ?? this.isDefault,
  );
  GradeScale copyWithCompanion(GradeScalesCompanion data) {
    return GradeScale(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GradeScale(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isDefault: $isDefault')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, isDefault);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GradeScale &&
          other.id == this.id &&
          other.name == this.name &&
          other.isDefault == this.isDefault);
}

class GradeScalesCompanion extends UpdateCompanion<GradeScale> {
  final Value<int> id;
  final Value<String> name;
  final Value<bool> isDefault;
  const GradeScalesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isDefault = const Value.absent(),
  });
  GradeScalesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.isDefault = const Value.absent(),
  }) : name = Value(name);
  static Insertable<GradeScale> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<bool>? isDefault,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isDefault != null) 'is_default': isDefault,
    });
  }

  GradeScalesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<bool>? isDefault,
  }) {
    return GradeScalesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isDefault: isDefault ?? this.isDefault,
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GradeScalesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isDefault: $isDefault')
          ..write(')'))
        .toString();
  }
}

class $GradeScaleEntriesTable extends GradeScaleEntries
    with TableInfo<$GradeScaleEntriesTable, GradeScaleEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GradeScaleEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _scaleIdMeta = const VerificationMeta(
    'scaleId',
  );
  @override
  late final GeneratedColumn<int> scaleId = GeneratedColumn<int>(
    'scale_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _letterMeta = const VerificationMeta('letter');
  @override
  late final GeneratedColumn<String> letter = GeneratedColumn<String>(
    'letter',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minScoreMeta = const VerificationMeta(
    'minScore',
  );
  @override
  late final GeneratedColumn<double> minScore = GeneratedColumn<double>(
    'min_score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradePointMeta = const VerificationMeta(
    'gradePoint',
  );
  @override
  late final GeneratedColumn<double> gradePoint = GeneratedColumn<double>(
    'grade_point',
    aliasedName,
    false,
    type: DriftSqlType.double,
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
  List<GeneratedColumn> get $columns => [
    id,
    scaleId,
    letter,
    minScore,
    gradePoint,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grade_scale_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<GradeScaleEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('scale_id')) {
      context.handle(
        _scaleIdMeta,
        scaleId.isAcceptableOrUnknown(data['scale_id']!, _scaleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scaleIdMeta);
    }
    if (data.containsKey('letter')) {
      context.handle(
        _letterMeta,
        letter.isAcceptableOrUnknown(data['letter']!, _letterMeta),
      );
    } else if (isInserting) {
      context.missing(_letterMeta);
    }
    if (data.containsKey('min_score')) {
      context.handle(
        _minScoreMeta,
        minScore.isAcceptableOrUnknown(data['min_score']!, _minScoreMeta),
      );
    } else if (isInserting) {
      context.missing(_minScoreMeta);
    }
    if (data.containsKey('grade_point')) {
      context.handle(
        _gradePointMeta,
        gradePoint.isAcceptableOrUnknown(data['grade_point']!, _gradePointMeta),
      );
    } else if (isInserting) {
      context.missing(_gradePointMeta);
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
  GradeScaleEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GradeScaleEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      scaleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}scale_id'],
      )!,
      letter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}letter'],
      )!,
      minScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}min_score'],
      )!,
      gradePoint: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grade_point'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $GradeScaleEntriesTable createAlias(String alias) {
    return $GradeScaleEntriesTable(attachedDatabase, alias);
  }
}

class GradeScaleEntry extends DataClass implements Insertable<GradeScaleEntry> {
  final int id;
  final int scaleId;
  final String letter;
  final double minScore;
  final double gradePoint;
  final int sortOrder;
  const GradeScaleEntry({
    required this.id,
    required this.scaleId,
    required this.letter,
    required this.minScore,
    required this.gradePoint,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['scale_id'] = Variable<int>(scaleId);
    map['letter'] = Variable<String>(letter);
    map['min_score'] = Variable<double>(minScore);
    map['grade_point'] = Variable<double>(gradePoint);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  GradeScaleEntriesCompanion toCompanion(bool nullToAbsent) {
    return GradeScaleEntriesCompanion(
      id: Value(id),
      scaleId: Value(scaleId),
      letter: Value(letter),
      minScore: Value(minScore),
      gradePoint: Value(gradePoint),
      sortOrder: Value(sortOrder),
    );
  }

  factory GradeScaleEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GradeScaleEntry(
      id: serializer.fromJson<int>(json['id']),
      scaleId: serializer.fromJson<int>(json['scaleId']),
      letter: serializer.fromJson<String>(json['letter']),
      minScore: serializer.fromJson<double>(json['minScore']),
      gradePoint: serializer.fromJson<double>(json['gradePoint']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'scaleId': serializer.toJson<int>(scaleId),
      'letter': serializer.toJson<String>(letter),
      'minScore': serializer.toJson<double>(minScore),
      'gradePoint': serializer.toJson<double>(gradePoint),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  GradeScaleEntry copyWith({
    int? id,
    int? scaleId,
    String? letter,
    double? minScore,
    double? gradePoint,
    int? sortOrder,
  }) => GradeScaleEntry(
    id: id ?? this.id,
    scaleId: scaleId ?? this.scaleId,
    letter: letter ?? this.letter,
    minScore: minScore ?? this.minScore,
    gradePoint: gradePoint ?? this.gradePoint,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  GradeScaleEntry copyWithCompanion(GradeScaleEntriesCompanion data) {
    return GradeScaleEntry(
      id: data.id.present ? data.id.value : this.id,
      scaleId: data.scaleId.present ? data.scaleId.value : this.scaleId,
      letter: data.letter.present ? data.letter.value : this.letter,
      minScore: data.minScore.present ? data.minScore.value : this.minScore,
      gradePoint: data.gradePoint.present
          ? data.gradePoint.value
          : this.gradePoint,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GradeScaleEntry(')
          ..write('id: $id, ')
          ..write('scaleId: $scaleId, ')
          ..write('letter: $letter, ')
          ..write('minScore: $minScore, ')
          ..write('gradePoint: $gradePoint, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, scaleId, letter, minScore, gradePoint, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GradeScaleEntry &&
          other.id == this.id &&
          other.scaleId == this.scaleId &&
          other.letter == this.letter &&
          other.minScore == this.minScore &&
          other.gradePoint == this.gradePoint &&
          other.sortOrder == this.sortOrder);
}

class GradeScaleEntriesCompanion extends UpdateCompanion<GradeScaleEntry> {
  final Value<int> id;
  final Value<int> scaleId;
  final Value<String> letter;
  final Value<double> minScore;
  final Value<double> gradePoint;
  final Value<int> sortOrder;
  const GradeScaleEntriesCompanion({
    this.id = const Value.absent(),
    this.scaleId = const Value.absent(),
    this.letter = const Value.absent(),
    this.minScore = const Value.absent(),
    this.gradePoint = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  GradeScaleEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int scaleId,
    required String letter,
    required double minScore,
    required double gradePoint,
    this.sortOrder = const Value.absent(),
  }) : scaleId = Value(scaleId),
       letter = Value(letter),
       minScore = Value(minScore),
       gradePoint = Value(gradePoint);
  static Insertable<GradeScaleEntry> custom({
    Expression<int>? id,
    Expression<int>? scaleId,
    Expression<String>? letter,
    Expression<double>? minScore,
    Expression<double>? gradePoint,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scaleId != null) 'scale_id': scaleId,
      if (letter != null) 'letter': letter,
      if (minScore != null) 'min_score': minScore,
      if (gradePoint != null) 'grade_point': gradePoint,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  GradeScaleEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? scaleId,
    Value<String>? letter,
    Value<double>? minScore,
    Value<double>? gradePoint,
    Value<int>? sortOrder,
  }) {
    return GradeScaleEntriesCompanion(
      id: id ?? this.id,
      scaleId: scaleId ?? this.scaleId,
      letter: letter ?? this.letter,
      minScore: minScore ?? this.minScore,
      gradePoint: gradePoint ?? this.gradePoint,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (scaleId.present) {
      map['scale_id'] = Variable<int>(scaleId.value);
    }
    if (letter.present) {
      map['letter'] = Variable<String>(letter.value);
    }
    if (minScore.present) {
      map['min_score'] = Variable<double>(minScore.value);
    }
    if (gradePoint.present) {
      map['grade_point'] = Variable<double>(gradePoint.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GradeScaleEntriesCompanion(')
          ..write('id: $id, ')
          ..write('scaleId: $scaleId, ')
          ..write('letter: $letter, ')
          ..write('minScore: $minScore, ')
          ..write('gradePoint: $gradePoint, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $PastSemestersTable extends PastSemesters
    with TableInfo<$PastSemestersTable, PastSemester> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PastSemestersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _creditsMeta = const VerificationMeta(
    'credits',
  );
  @override
  late final GeneratedColumn<double> credits = GeneratedColumn<double>(
    'credits',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sgpaMeta = const VerificationMeta('sgpa');
  @override
  late final GeneratedColumn<double> sgpa = GeneratedColumn<double>(
    'sgpa',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, credits, sgpa];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'past_semesters';
  @override
  VerificationContext validateIntegrity(
    Insertable<PastSemester> instance, {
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
    if (data.containsKey('credits')) {
      context.handle(
        _creditsMeta,
        credits.isAcceptableOrUnknown(data['credits']!, _creditsMeta),
      );
    } else if (isInserting) {
      context.missing(_creditsMeta);
    }
    if (data.containsKey('sgpa')) {
      context.handle(
        _sgpaMeta,
        sgpa.isAcceptableOrUnknown(data['sgpa']!, _sgpaMeta),
      );
    } else if (isInserting) {
      context.missing(_sgpaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PastSemester map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PastSemester(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      credits: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credits'],
      )!,
      sgpa: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sgpa'],
      )!,
    );
  }

  @override
  $PastSemestersTable createAlias(String alias) {
    return $PastSemestersTable(attachedDatabase, alias);
  }
}

class PastSemester extends DataClass implements Insertable<PastSemester> {
  final int id;
  final String name;
  final double credits;
  final double sgpa;
  const PastSemester({
    required this.id,
    required this.name,
    required this.credits,
    required this.sgpa,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['credits'] = Variable<double>(credits);
    map['sgpa'] = Variable<double>(sgpa);
    return map;
  }

  PastSemestersCompanion toCompanion(bool nullToAbsent) {
    return PastSemestersCompanion(
      id: Value(id),
      name: Value(name),
      credits: Value(credits),
      sgpa: Value(sgpa),
    );
  }

  factory PastSemester.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PastSemester(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      credits: serializer.fromJson<double>(json['credits']),
      sgpa: serializer.fromJson<double>(json['sgpa']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'credits': serializer.toJson<double>(credits),
      'sgpa': serializer.toJson<double>(sgpa),
    };
  }

  PastSemester copyWith({
    int? id,
    String? name,
    double? credits,
    double? sgpa,
  }) => PastSemester(
    id: id ?? this.id,
    name: name ?? this.name,
    credits: credits ?? this.credits,
    sgpa: sgpa ?? this.sgpa,
  );
  PastSemester copyWithCompanion(PastSemestersCompanion data) {
    return PastSemester(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      credits: data.credits.present ? data.credits.value : this.credits,
      sgpa: data.sgpa.present ? data.sgpa.value : this.sgpa,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PastSemester(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('credits: $credits, ')
          ..write('sgpa: $sgpa')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, credits, sgpa);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PastSemester &&
          other.id == this.id &&
          other.name == this.name &&
          other.credits == this.credits &&
          other.sgpa == this.sgpa);
}

class PastSemestersCompanion extends UpdateCompanion<PastSemester> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> credits;
  final Value<double> sgpa;
  const PastSemestersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.credits = const Value.absent(),
    this.sgpa = const Value.absent(),
  });
  PastSemestersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required double credits,
    required double sgpa,
  }) : name = Value(name),
       credits = Value(credits),
       sgpa = Value(sgpa);
  static Insertable<PastSemester> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? credits,
    Expression<double>? sgpa,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (credits != null) 'credits': credits,
      if (sgpa != null) 'sgpa': sgpa,
    });
  }

  PastSemestersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<double>? credits,
    Value<double>? sgpa,
  }) {
    return PastSemestersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      credits: credits ?? this.credits,
      sgpa: sgpa ?? this.sgpa,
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
    if (credits.present) {
      map['credits'] = Variable<double>(credits.value);
    }
    if (sgpa.present) {
      map['sgpa'] = Variable<double>(sgpa.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PastSemestersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('credits: $credits, ')
          ..write('sgpa: $sgpa')
          ..write(')'))
        .toString();
  }
}

class $SubjectGradesTable extends SubjectGrades
    with TableInfo<$SubjectGradesTable, SubjectGrade> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubjectGradesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _semesterIdMeta = const VerificationMeta(
    'semesterId',
  );
  @override
  late final GeneratedColumn<int> semesterId = GeneratedColumn<int>(
    'semester_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<int> subjectId = GeneratedColumn<int>(
    'subject_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subjectNameMeta = const VerificationMeta(
    'subjectName',
  );
  @override
  late final GeneratedColumn<String> subjectName = GeneratedColumn<String>(
    'subject_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creditsMeta = const VerificationMeta(
    'credits',
  );
  @override
  late final GeneratedColumn<double> credits = GeneratedColumn<double>(
    'credits',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradeLetterMeta = const VerificationMeta(
    'gradeLetter',
  );
  @override
  late final GeneratedColumn<String> gradeLetter = GeneratedColumn<String>(
    'grade_letter',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradePointMeta = const VerificationMeta(
    'gradePoint',
  );
  @override
  late final GeneratedColumn<double> gradePoint = GeneratedColumn<double>(
    'grade_point',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    semesterId,
    subjectId,
    subjectName,
    credits,
    gradeLetter,
    gradePoint,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subject_grades';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubjectGrade> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('semester_id')) {
      context.handle(
        _semesterIdMeta,
        semesterId.isAcceptableOrUnknown(data['semester_id']!, _semesterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_semesterIdMeta);
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    }
    if (data.containsKey('subject_name')) {
      context.handle(
        _subjectNameMeta,
        subjectName.isAcceptableOrUnknown(
          data['subject_name']!,
          _subjectNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_subjectNameMeta);
    }
    if (data.containsKey('credits')) {
      context.handle(
        _creditsMeta,
        credits.isAcceptableOrUnknown(data['credits']!, _creditsMeta),
      );
    } else if (isInserting) {
      context.missing(_creditsMeta);
    }
    if (data.containsKey('grade_letter')) {
      context.handle(
        _gradeLetterMeta,
        gradeLetter.isAcceptableOrUnknown(
          data['grade_letter']!,
          _gradeLetterMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gradeLetterMeta);
    }
    if (data.containsKey('grade_point')) {
      context.handle(
        _gradePointMeta,
        gradePoint.isAcceptableOrUnknown(data['grade_point']!, _gradePointMeta),
      );
    } else if (isInserting) {
      context.missing(_gradePointMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubjectGrade map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubjectGrade(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      semesterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}semester_id'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subject_id'],
      ),
      subjectName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_name'],
      )!,
      credits: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credits'],
      )!,
      gradeLetter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grade_letter'],
      )!,
      gradePoint: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grade_point'],
      )!,
    );
  }

  @override
  $SubjectGradesTable createAlias(String alias) {
    return $SubjectGradesTable(attachedDatabase, alias);
  }
}

class SubjectGrade extends DataClass implements Insertable<SubjectGrade> {
  final int id;
  final int semesterId;
  final int? subjectId;
  final String subjectName;
  final double credits;
  final String gradeLetter;
  final double gradePoint;
  const SubjectGrade({
    required this.id,
    required this.semesterId,
    this.subjectId,
    required this.subjectName,
    required this.credits,
    required this.gradeLetter,
    required this.gradePoint,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['semester_id'] = Variable<int>(semesterId);
    if (!nullToAbsent || subjectId != null) {
      map['subject_id'] = Variable<int>(subjectId);
    }
    map['subject_name'] = Variable<String>(subjectName);
    map['credits'] = Variable<double>(credits);
    map['grade_letter'] = Variable<String>(gradeLetter);
    map['grade_point'] = Variable<double>(gradePoint);
    return map;
  }

  SubjectGradesCompanion toCompanion(bool nullToAbsent) {
    return SubjectGradesCompanion(
      id: Value(id),
      semesterId: Value(semesterId),
      subjectId: subjectId == null && nullToAbsent
          ? const Value.absent()
          : Value(subjectId),
      subjectName: Value(subjectName),
      credits: Value(credits),
      gradeLetter: Value(gradeLetter),
      gradePoint: Value(gradePoint),
    );
  }

  factory SubjectGrade.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubjectGrade(
      id: serializer.fromJson<int>(json['id']),
      semesterId: serializer.fromJson<int>(json['semesterId']),
      subjectId: serializer.fromJson<int?>(json['subjectId']),
      subjectName: serializer.fromJson<String>(json['subjectName']),
      credits: serializer.fromJson<double>(json['credits']),
      gradeLetter: serializer.fromJson<String>(json['gradeLetter']),
      gradePoint: serializer.fromJson<double>(json['gradePoint']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'semesterId': serializer.toJson<int>(semesterId),
      'subjectId': serializer.toJson<int?>(subjectId),
      'subjectName': serializer.toJson<String>(subjectName),
      'credits': serializer.toJson<double>(credits),
      'gradeLetter': serializer.toJson<String>(gradeLetter),
      'gradePoint': serializer.toJson<double>(gradePoint),
    };
  }

  SubjectGrade copyWith({
    int? id,
    int? semesterId,
    Value<int?> subjectId = const Value.absent(),
    String? subjectName,
    double? credits,
    String? gradeLetter,
    double? gradePoint,
  }) => SubjectGrade(
    id: id ?? this.id,
    semesterId: semesterId ?? this.semesterId,
    subjectId: subjectId.present ? subjectId.value : this.subjectId,
    subjectName: subjectName ?? this.subjectName,
    credits: credits ?? this.credits,
    gradeLetter: gradeLetter ?? this.gradeLetter,
    gradePoint: gradePoint ?? this.gradePoint,
  );
  SubjectGrade copyWithCompanion(SubjectGradesCompanion data) {
    return SubjectGrade(
      id: data.id.present ? data.id.value : this.id,
      semesterId: data.semesterId.present
          ? data.semesterId.value
          : this.semesterId,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      subjectName: data.subjectName.present
          ? data.subjectName.value
          : this.subjectName,
      credits: data.credits.present ? data.credits.value : this.credits,
      gradeLetter: data.gradeLetter.present
          ? data.gradeLetter.value
          : this.gradeLetter,
      gradePoint: data.gradePoint.present
          ? data.gradePoint.value
          : this.gradePoint,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubjectGrade(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('subjectId: $subjectId, ')
          ..write('subjectName: $subjectName, ')
          ..write('credits: $credits, ')
          ..write('gradeLetter: $gradeLetter, ')
          ..write('gradePoint: $gradePoint')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    semesterId,
    subjectId,
    subjectName,
    credits,
    gradeLetter,
    gradePoint,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubjectGrade &&
          other.id == this.id &&
          other.semesterId == this.semesterId &&
          other.subjectId == this.subjectId &&
          other.subjectName == this.subjectName &&
          other.credits == this.credits &&
          other.gradeLetter == this.gradeLetter &&
          other.gradePoint == this.gradePoint);
}

class SubjectGradesCompanion extends UpdateCompanion<SubjectGrade> {
  final Value<int> id;
  final Value<int> semesterId;
  final Value<int?> subjectId;
  final Value<String> subjectName;
  final Value<double> credits;
  final Value<String> gradeLetter;
  final Value<double> gradePoint;
  const SubjectGradesCompanion({
    this.id = const Value.absent(),
    this.semesterId = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.subjectName = const Value.absent(),
    this.credits = const Value.absent(),
    this.gradeLetter = const Value.absent(),
    this.gradePoint = const Value.absent(),
  });
  SubjectGradesCompanion.insert({
    this.id = const Value.absent(),
    required int semesterId,
    this.subjectId = const Value.absent(),
    required String subjectName,
    required double credits,
    required String gradeLetter,
    required double gradePoint,
  }) : semesterId = Value(semesterId),
       subjectName = Value(subjectName),
       credits = Value(credits),
       gradeLetter = Value(gradeLetter),
       gradePoint = Value(gradePoint);
  static Insertable<SubjectGrade> custom({
    Expression<int>? id,
    Expression<int>? semesterId,
    Expression<int>? subjectId,
    Expression<String>? subjectName,
    Expression<double>? credits,
    Expression<String>? gradeLetter,
    Expression<double>? gradePoint,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (semesterId != null) 'semester_id': semesterId,
      if (subjectId != null) 'subject_id': subjectId,
      if (subjectName != null) 'subject_name': subjectName,
      if (credits != null) 'credits': credits,
      if (gradeLetter != null) 'grade_letter': gradeLetter,
      if (gradePoint != null) 'grade_point': gradePoint,
    });
  }

  SubjectGradesCompanion copyWith({
    Value<int>? id,
    Value<int>? semesterId,
    Value<int?>? subjectId,
    Value<String>? subjectName,
    Value<double>? credits,
    Value<String>? gradeLetter,
    Value<double>? gradePoint,
  }) {
    return SubjectGradesCompanion(
      id: id ?? this.id,
      semesterId: semesterId ?? this.semesterId,
      subjectId: subjectId ?? this.subjectId,
      subjectName: subjectName ?? this.subjectName,
      credits: credits ?? this.credits,
      gradeLetter: gradeLetter ?? this.gradeLetter,
      gradePoint: gradePoint ?? this.gradePoint,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (semesterId.present) {
      map['semester_id'] = Variable<int>(semesterId.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<int>(subjectId.value);
    }
    if (subjectName.present) {
      map['subject_name'] = Variable<String>(subjectName.value);
    }
    if (credits.present) {
      map['credits'] = Variable<double>(credits.value);
    }
    if (gradeLetter.present) {
      map['grade_letter'] = Variable<String>(gradeLetter.value);
    }
    if (gradePoint.present) {
      map['grade_point'] = Variable<double>(gradePoint.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubjectGradesCompanion(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('subjectId: $subjectId, ')
          ..write('subjectName: $subjectName, ')
          ..write('credits: $credits, ')
          ..write('gradeLetter: $gradeLetter, ')
          ..write('gradePoint: $gradePoint')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTableTable extends AppSettingsTable
    with TableInfo<$AppSettingsTableTable, AppSettingsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _activeSemesterIdMeta = const VerificationMeta(
    'activeSemesterId',
  );
  @override
  late final GeneratedColumn<int> activeSemesterId = GeneratedColumn<int>(
    'active_semester_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latePolicyMeta = const VerificationMeta(
    'latePolicy',
  );
  @override
  late final GeneratedColumn<String> latePolicy = GeneratedColumn<String>(
    'late_policy',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('present'),
  );
  static const VerificationMeta _dutyLeavePolicyMeta = const VerificationMeta(
    'dutyLeavePolicy',
  );
  @override
  late final GeneratedColumn<String> dutyLeavePolicy = GeneratedColumn<String>(
    'duty_leave_policy',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('present'),
  );
  static const VerificationMeta _medicalLeavePolicyMeta =
      const VerificationMeta('medicalLeavePolicy');
  @override
  late final GeneratedColumn<String> medicalLeavePolicy =
      GeneratedColumn<String>(
        'medical_leave_policy',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('excused'),
      );
  static const VerificationMeta _preClassReminderMinutesMeta =
      const VerificationMeta('preClassReminderMinutes');
  @override
  late final GeneratedColumn<int> preClassReminderMinutes =
      GeneratedColumn<int>(
        'pre_class_reminder_minutes',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(10),
      );
  static const VerificationMeta _postClassPromptEnabledMeta =
      const VerificationMeta('postClassPromptEnabled');
  @override
  late final GeneratedColumn<bool> postClassPromptEnabled =
      GeneratedColumn<bool>(
        'post_class_prompt_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("post_class_prompt_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _postClassDelayMinutesMeta =
      const VerificationMeta('postClassDelayMinutes');
  @override
  late final GeneratedColumn<int> postClassDelayMinutes = GeneratedColumn<int>(
    'post_class_delay_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _eveningSummaryEnabledMeta =
      const VerificationMeta('eveningSummaryEnabled');
  @override
  late final GeneratedColumn<bool> eveningSummaryEnabled =
      GeneratedColumn<bool>(
        'evening_summary_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("evening_summary_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _eveningSummaryMinutesMeta =
      const VerificationMeta('eveningSummaryMinutes');
  @override
  late final GeneratedColumn<int> eveningSummaryMinutes = GeneratedColumn<int>(
    'evening_summary_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1200),
  );
  static const VerificationMeta _criticalAlertEnabledMeta =
      const VerificationMeta('criticalAlertEnabled');
  @override
  late final GeneratedColumn<bool> criticalAlertEnabled = GeneratedColumn<bool>(
    'critical_alert_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("critical_alert_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _lowHeadroomWarningEnabledMeta =
      const VerificationMeta('lowHeadroomWarningEnabled');
  @override
  late final GeneratedColumn<bool> lowHeadroomWarningEnabled =
      GeneratedColumn<bool>(
        'low_headroom_warning_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("low_headroom_warning_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    activeSemesterId,
    latePolicy,
    dutyLeavePolicy,
    medicalLeavePolicy,
    preClassReminderMinutes,
    postClassPromptEnabled,
    postClassDelayMinutes,
    eveningSummaryEnabled,
    eveningSummaryMinutes,
    criticalAlertEnabled,
    lowHeadroomWarningEnabled,
    themeMode,
    onboardingCompleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('active_semester_id')) {
      context.handle(
        _activeSemesterIdMeta,
        activeSemesterId.isAcceptableOrUnknown(
          data['active_semester_id']!,
          _activeSemesterIdMeta,
        ),
      );
    }
    if (data.containsKey('late_policy')) {
      context.handle(
        _latePolicyMeta,
        latePolicy.isAcceptableOrUnknown(data['late_policy']!, _latePolicyMeta),
      );
    }
    if (data.containsKey('duty_leave_policy')) {
      context.handle(
        _dutyLeavePolicyMeta,
        dutyLeavePolicy.isAcceptableOrUnknown(
          data['duty_leave_policy']!,
          _dutyLeavePolicyMeta,
        ),
      );
    }
    if (data.containsKey('medical_leave_policy')) {
      context.handle(
        _medicalLeavePolicyMeta,
        medicalLeavePolicy.isAcceptableOrUnknown(
          data['medical_leave_policy']!,
          _medicalLeavePolicyMeta,
        ),
      );
    }
    if (data.containsKey('pre_class_reminder_minutes')) {
      context.handle(
        _preClassReminderMinutesMeta,
        preClassReminderMinutes.isAcceptableOrUnknown(
          data['pre_class_reminder_minutes']!,
          _preClassReminderMinutesMeta,
        ),
      );
    }
    if (data.containsKey('post_class_prompt_enabled')) {
      context.handle(
        _postClassPromptEnabledMeta,
        postClassPromptEnabled.isAcceptableOrUnknown(
          data['post_class_prompt_enabled']!,
          _postClassPromptEnabledMeta,
        ),
      );
    }
    if (data.containsKey('post_class_delay_minutes')) {
      context.handle(
        _postClassDelayMinutesMeta,
        postClassDelayMinutes.isAcceptableOrUnknown(
          data['post_class_delay_minutes']!,
          _postClassDelayMinutesMeta,
        ),
      );
    }
    if (data.containsKey('evening_summary_enabled')) {
      context.handle(
        _eveningSummaryEnabledMeta,
        eveningSummaryEnabled.isAcceptableOrUnknown(
          data['evening_summary_enabled']!,
          _eveningSummaryEnabledMeta,
        ),
      );
    }
    if (data.containsKey('evening_summary_minutes')) {
      context.handle(
        _eveningSummaryMinutesMeta,
        eveningSummaryMinutes.isAcceptableOrUnknown(
          data['evening_summary_minutes']!,
          _eveningSummaryMinutesMeta,
        ),
      );
    }
    if (data.containsKey('critical_alert_enabled')) {
      context.handle(
        _criticalAlertEnabledMeta,
        criticalAlertEnabled.isAcceptableOrUnknown(
          data['critical_alert_enabled']!,
          _criticalAlertEnabledMeta,
        ),
      );
    }
    if (data.containsKey('low_headroom_warning_enabled')) {
      context.handle(
        _lowHeadroomWarningEnabledMeta,
        lowHeadroomWarningEnabled.isAcceptableOrUnknown(
          data['low_headroom_warning_enabled']!,
          _lowHeadroomWarningEnabledMeta,
        ),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettingsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      activeSemesterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active_semester_id'],
      ),
      latePolicy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}late_policy'],
      )!,
      dutyLeavePolicy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}duty_leave_policy'],
      )!,
      medicalLeavePolicy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medical_leave_policy'],
      )!,
      preClassReminderMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pre_class_reminder_minutes'],
      )!,
      postClassPromptEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}post_class_prompt_enabled'],
      )!,
      postClassDelayMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}post_class_delay_minutes'],
      )!,
      eveningSummaryEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}evening_summary_enabled'],
      )!,
      eveningSummaryMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}evening_summary_minutes'],
      )!,
      criticalAlertEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}critical_alert_enabled'],
      )!,
      lowHeadroomWarningEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}low_headroom_warning_enabled'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
    );
  }

  @override
  $AppSettingsTableTable createAlias(String alias) {
    return $AppSettingsTableTable(attachedDatabase, alias);
  }
}

class AppSettingsTableData extends DataClass
    implements Insertable<AppSettingsTableData> {
  final int id;
  final int? activeSemesterId;
  final String latePolicy;
  final String dutyLeavePolicy;
  final String medicalLeavePolicy;
  final int preClassReminderMinutes;
  final bool postClassPromptEnabled;
  final int postClassDelayMinutes;
  final bool eveningSummaryEnabled;
  final int eveningSummaryMinutes;
  final bool criticalAlertEnabled;
  final bool lowHeadroomWarningEnabled;
  final String themeMode;
  final bool onboardingCompleted;
  const AppSettingsTableData({
    required this.id,
    this.activeSemesterId,
    required this.latePolicy,
    required this.dutyLeavePolicy,
    required this.medicalLeavePolicy,
    required this.preClassReminderMinutes,
    required this.postClassPromptEnabled,
    required this.postClassDelayMinutes,
    required this.eveningSummaryEnabled,
    required this.eveningSummaryMinutes,
    required this.criticalAlertEnabled,
    required this.lowHeadroomWarningEnabled,
    required this.themeMode,
    required this.onboardingCompleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || activeSemesterId != null) {
      map['active_semester_id'] = Variable<int>(activeSemesterId);
    }
    map['late_policy'] = Variable<String>(latePolicy);
    map['duty_leave_policy'] = Variable<String>(dutyLeavePolicy);
    map['medical_leave_policy'] = Variable<String>(medicalLeavePolicy);
    map['pre_class_reminder_minutes'] = Variable<int>(preClassReminderMinutes);
    map['post_class_prompt_enabled'] = Variable<bool>(postClassPromptEnabled);
    map['post_class_delay_minutes'] = Variable<int>(postClassDelayMinutes);
    map['evening_summary_enabled'] = Variable<bool>(eveningSummaryEnabled);
    map['evening_summary_minutes'] = Variable<int>(eveningSummaryMinutes);
    map['critical_alert_enabled'] = Variable<bool>(criticalAlertEnabled);
    map['low_headroom_warning_enabled'] = Variable<bool>(
      lowHeadroomWarningEnabled,
    );
    map['theme_mode'] = Variable<String>(themeMode);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    return map;
  }

  AppSettingsTableCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsTableCompanion(
      id: Value(id),
      activeSemesterId: activeSemesterId == null && nullToAbsent
          ? const Value.absent()
          : Value(activeSemesterId),
      latePolicy: Value(latePolicy),
      dutyLeavePolicy: Value(dutyLeavePolicy),
      medicalLeavePolicy: Value(medicalLeavePolicy),
      preClassReminderMinutes: Value(preClassReminderMinutes),
      postClassPromptEnabled: Value(postClassPromptEnabled),
      postClassDelayMinutes: Value(postClassDelayMinutes),
      eveningSummaryEnabled: Value(eveningSummaryEnabled),
      eveningSummaryMinutes: Value(eveningSummaryMinutes),
      criticalAlertEnabled: Value(criticalAlertEnabled),
      lowHeadroomWarningEnabled: Value(lowHeadroomWarningEnabled),
      themeMode: Value(themeMode),
      onboardingCompleted: Value(onboardingCompleted),
    );
  }

  factory AppSettingsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingsTableData(
      id: serializer.fromJson<int>(json['id']),
      activeSemesterId: serializer.fromJson<int?>(json['activeSemesterId']),
      latePolicy: serializer.fromJson<String>(json['latePolicy']),
      dutyLeavePolicy: serializer.fromJson<String>(json['dutyLeavePolicy']),
      medicalLeavePolicy: serializer.fromJson<String>(
        json['medicalLeavePolicy'],
      ),
      preClassReminderMinutes: serializer.fromJson<int>(
        json['preClassReminderMinutes'],
      ),
      postClassPromptEnabled: serializer.fromJson<bool>(
        json['postClassPromptEnabled'],
      ),
      postClassDelayMinutes: serializer.fromJson<int>(
        json['postClassDelayMinutes'],
      ),
      eveningSummaryEnabled: serializer.fromJson<bool>(
        json['eveningSummaryEnabled'],
      ),
      eveningSummaryMinutes: serializer.fromJson<int>(
        json['eveningSummaryMinutes'],
      ),
      criticalAlertEnabled: serializer.fromJson<bool>(
        json['criticalAlertEnabled'],
      ),
      lowHeadroomWarningEnabled: serializer.fromJson<bool>(
        json['lowHeadroomWarningEnabled'],
      ),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'activeSemesterId': serializer.toJson<int?>(activeSemesterId),
      'latePolicy': serializer.toJson<String>(latePolicy),
      'dutyLeavePolicy': serializer.toJson<String>(dutyLeavePolicy),
      'medicalLeavePolicy': serializer.toJson<String>(medicalLeavePolicy),
      'preClassReminderMinutes': serializer.toJson<int>(
        preClassReminderMinutes,
      ),
      'postClassPromptEnabled': serializer.toJson<bool>(postClassPromptEnabled),
      'postClassDelayMinutes': serializer.toJson<int>(postClassDelayMinutes),
      'eveningSummaryEnabled': serializer.toJson<bool>(eveningSummaryEnabled),
      'eveningSummaryMinutes': serializer.toJson<int>(eveningSummaryMinutes),
      'criticalAlertEnabled': serializer.toJson<bool>(criticalAlertEnabled),
      'lowHeadroomWarningEnabled': serializer.toJson<bool>(
        lowHeadroomWarningEnabled,
      ),
      'themeMode': serializer.toJson<String>(themeMode),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
    };
  }

  AppSettingsTableData copyWith({
    int? id,
    Value<int?> activeSemesterId = const Value.absent(),
    String? latePolicy,
    String? dutyLeavePolicy,
    String? medicalLeavePolicy,
    int? preClassReminderMinutes,
    bool? postClassPromptEnabled,
    int? postClassDelayMinutes,
    bool? eveningSummaryEnabled,
    int? eveningSummaryMinutes,
    bool? criticalAlertEnabled,
    bool? lowHeadroomWarningEnabled,
    String? themeMode,
    bool? onboardingCompleted,
  }) => AppSettingsTableData(
    id: id ?? this.id,
    activeSemesterId: activeSemesterId.present
        ? activeSemesterId.value
        : this.activeSemesterId,
    latePolicy: latePolicy ?? this.latePolicy,
    dutyLeavePolicy: dutyLeavePolicy ?? this.dutyLeavePolicy,
    medicalLeavePolicy: medicalLeavePolicy ?? this.medicalLeavePolicy,
    preClassReminderMinutes:
        preClassReminderMinutes ?? this.preClassReminderMinutes,
    postClassPromptEnabled:
        postClassPromptEnabled ?? this.postClassPromptEnabled,
    postClassDelayMinutes: postClassDelayMinutes ?? this.postClassDelayMinutes,
    eveningSummaryEnabled: eveningSummaryEnabled ?? this.eveningSummaryEnabled,
    eveningSummaryMinutes: eveningSummaryMinutes ?? this.eveningSummaryMinutes,
    criticalAlertEnabled: criticalAlertEnabled ?? this.criticalAlertEnabled,
    lowHeadroomWarningEnabled:
        lowHeadroomWarningEnabled ?? this.lowHeadroomWarningEnabled,
    themeMode: themeMode ?? this.themeMode,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
  );
  AppSettingsTableData copyWithCompanion(AppSettingsTableCompanion data) {
    return AppSettingsTableData(
      id: data.id.present ? data.id.value : this.id,
      activeSemesterId: data.activeSemesterId.present
          ? data.activeSemesterId.value
          : this.activeSemesterId,
      latePolicy: data.latePolicy.present
          ? data.latePolicy.value
          : this.latePolicy,
      dutyLeavePolicy: data.dutyLeavePolicy.present
          ? data.dutyLeavePolicy.value
          : this.dutyLeavePolicy,
      medicalLeavePolicy: data.medicalLeavePolicy.present
          ? data.medicalLeavePolicy.value
          : this.medicalLeavePolicy,
      preClassReminderMinutes: data.preClassReminderMinutes.present
          ? data.preClassReminderMinutes.value
          : this.preClassReminderMinutes,
      postClassPromptEnabled: data.postClassPromptEnabled.present
          ? data.postClassPromptEnabled.value
          : this.postClassPromptEnabled,
      postClassDelayMinutes: data.postClassDelayMinutes.present
          ? data.postClassDelayMinutes.value
          : this.postClassDelayMinutes,
      eveningSummaryEnabled: data.eveningSummaryEnabled.present
          ? data.eveningSummaryEnabled.value
          : this.eveningSummaryEnabled,
      eveningSummaryMinutes: data.eveningSummaryMinutes.present
          ? data.eveningSummaryMinutes.value
          : this.eveningSummaryMinutes,
      criticalAlertEnabled: data.criticalAlertEnabled.present
          ? data.criticalAlertEnabled.value
          : this.criticalAlertEnabled,
      lowHeadroomWarningEnabled: data.lowHeadroomWarningEnabled.present
          ? data.lowHeadroomWarningEnabled.value
          : this.lowHeadroomWarningEnabled,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsTableData(')
          ..write('id: $id, ')
          ..write('activeSemesterId: $activeSemesterId, ')
          ..write('latePolicy: $latePolicy, ')
          ..write('dutyLeavePolicy: $dutyLeavePolicy, ')
          ..write('medicalLeavePolicy: $medicalLeavePolicy, ')
          ..write('preClassReminderMinutes: $preClassReminderMinutes, ')
          ..write('postClassPromptEnabled: $postClassPromptEnabled, ')
          ..write('postClassDelayMinutes: $postClassDelayMinutes, ')
          ..write('eveningSummaryEnabled: $eveningSummaryEnabled, ')
          ..write('eveningSummaryMinutes: $eveningSummaryMinutes, ')
          ..write('criticalAlertEnabled: $criticalAlertEnabled, ')
          ..write('lowHeadroomWarningEnabled: $lowHeadroomWarningEnabled, ')
          ..write('themeMode: $themeMode, ')
          ..write('onboardingCompleted: $onboardingCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    activeSemesterId,
    latePolicy,
    dutyLeavePolicy,
    medicalLeavePolicy,
    preClassReminderMinutes,
    postClassPromptEnabled,
    postClassDelayMinutes,
    eveningSummaryEnabled,
    eveningSummaryMinutes,
    criticalAlertEnabled,
    lowHeadroomWarningEnabled,
    themeMode,
    onboardingCompleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingsTableData &&
          other.id == this.id &&
          other.activeSemesterId == this.activeSemesterId &&
          other.latePolicy == this.latePolicy &&
          other.dutyLeavePolicy == this.dutyLeavePolicy &&
          other.medicalLeavePolicy == this.medicalLeavePolicy &&
          other.preClassReminderMinutes == this.preClassReminderMinutes &&
          other.postClassPromptEnabled == this.postClassPromptEnabled &&
          other.postClassDelayMinutes == this.postClassDelayMinutes &&
          other.eveningSummaryEnabled == this.eveningSummaryEnabled &&
          other.eveningSummaryMinutes == this.eveningSummaryMinutes &&
          other.criticalAlertEnabled == this.criticalAlertEnabled &&
          other.lowHeadroomWarningEnabled == this.lowHeadroomWarningEnabled &&
          other.themeMode == this.themeMode &&
          other.onboardingCompleted == this.onboardingCompleted);
}

class AppSettingsTableCompanion extends UpdateCompanion<AppSettingsTableData> {
  final Value<int> id;
  final Value<int?> activeSemesterId;
  final Value<String> latePolicy;
  final Value<String> dutyLeavePolicy;
  final Value<String> medicalLeavePolicy;
  final Value<int> preClassReminderMinutes;
  final Value<bool> postClassPromptEnabled;
  final Value<int> postClassDelayMinutes;
  final Value<bool> eveningSummaryEnabled;
  final Value<int> eveningSummaryMinutes;
  final Value<bool> criticalAlertEnabled;
  final Value<bool> lowHeadroomWarningEnabled;
  final Value<String> themeMode;
  final Value<bool> onboardingCompleted;
  const AppSettingsTableCompanion({
    this.id = const Value.absent(),
    this.activeSemesterId = const Value.absent(),
    this.latePolicy = const Value.absent(),
    this.dutyLeavePolicy = const Value.absent(),
    this.medicalLeavePolicy = const Value.absent(),
    this.preClassReminderMinutes = const Value.absent(),
    this.postClassPromptEnabled = const Value.absent(),
    this.postClassDelayMinutes = const Value.absent(),
    this.eveningSummaryEnabled = const Value.absent(),
    this.eveningSummaryMinutes = const Value.absent(),
    this.criticalAlertEnabled = const Value.absent(),
    this.lowHeadroomWarningEnabled = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
  });
  AppSettingsTableCompanion.insert({
    this.id = const Value.absent(),
    this.activeSemesterId = const Value.absent(),
    this.latePolicy = const Value.absent(),
    this.dutyLeavePolicy = const Value.absent(),
    this.medicalLeavePolicy = const Value.absent(),
    this.preClassReminderMinutes = const Value.absent(),
    this.postClassPromptEnabled = const Value.absent(),
    this.postClassDelayMinutes = const Value.absent(),
    this.eveningSummaryEnabled = const Value.absent(),
    this.eveningSummaryMinutes = const Value.absent(),
    this.criticalAlertEnabled = const Value.absent(),
    this.lowHeadroomWarningEnabled = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
  });
  static Insertable<AppSettingsTableData> custom({
    Expression<int>? id,
    Expression<int>? activeSemesterId,
    Expression<String>? latePolicy,
    Expression<String>? dutyLeavePolicy,
    Expression<String>? medicalLeavePolicy,
    Expression<int>? preClassReminderMinutes,
    Expression<bool>? postClassPromptEnabled,
    Expression<int>? postClassDelayMinutes,
    Expression<bool>? eveningSummaryEnabled,
    Expression<int>? eveningSummaryMinutes,
    Expression<bool>? criticalAlertEnabled,
    Expression<bool>? lowHeadroomWarningEnabled,
    Expression<String>? themeMode,
    Expression<bool>? onboardingCompleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (activeSemesterId != null) 'active_semester_id': activeSemesterId,
      if (latePolicy != null) 'late_policy': latePolicy,
      if (dutyLeavePolicy != null) 'duty_leave_policy': dutyLeavePolicy,
      if (medicalLeavePolicy != null)
        'medical_leave_policy': medicalLeavePolicy,
      if (preClassReminderMinutes != null)
        'pre_class_reminder_minutes': preClassReminderMinutes,
      if (postClassPromptEnabled != null)
        'post_class_prompt_enabled': postClassPromptEnabled,
      if (postClassDelayMinutes != null)
        'post_class_delay_minutes': postClassDelayMinutes,
      if (eveningSummaryEnabled != null)
        'evening_summary_enabled': eveningSummaryEnabled,
      if (eveningSummaryMinutes != null)
        'evening_summary_minutes': eveningSummaryMinutes,
      if (criticalAlertEnabled != null)
        'critical_alert_enabled': criticalAlertEnabled,
      if (lowHeadroomWarningEnabled != null)
        'low_headroom_warning_enabled': lowHeadroomWarningEnabled,
      if (themeMode != null) 'theme_mode': themeMode,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
    });
  }

  AppSettingsTableCompanion copyWith({
    Value<int>? id,
    Value<int?>? activeSemesterId,
    Value<String>? latePolicy,
    Value<String>? dutyLeavePolicy,
    Value<String>? medicalLeavePolicy,
    Value<int>? preClassReminderMinutes,
    Value<bool>? postClassPromptEnabled,
    Value<int>? postClassDelayMinutes,
    Value<bool>? eveningSummaryEnabled,
    Value<int>? eveningSummaryMinutes,
    Value<bool>? criticalAlertEnabled,
    Value<bool>? lowHeadroomWarningEnabled,
    Value<String>? themeMode,
    Value<bool>? onboardingCompleted,
  }) {
    return AppSettingsTableCompanion(
      id: id ?? this.id,
      activeSemesterId: activeSemesterId ?? this.activeSemesterId,
      latePolicy: latePolicy ?? this.latePolicy,
      dutyLeavePolicy: dutyLeavePolicy ?? this.dutyLeavePolicy,
      medicalLeavePolicy: medicalLeavePolicy ?? this.medicalLeavePolicy,
      preClassReminderMinutes:
          preClassReminderMinutes ?? this.preClassReminderMinutes,
      postClassPromptEnabled:
          postClassPromptEnabled ?? this.postClassPromptEnabled,
      postClassDelayMinutes:
          postClassDelayMinutes ?? this.postClassDelayMinutes,
      eveningSummaryEnabled:
          eveningSummaryEnabled ?? this.eveningSummaryEnabled,
      eveningSummaryMinutes:
          eveningSummaryMinutes ?? this.eveningSummaryMinutes,
      criticalAlertEnabled: criticalAlertEnabled ?? this.criticalAlertEnabled,
      lowHeadroomWarningEnabled:
          lowHeadroomWarningEnabled ?? this.lowHeadroomWarningEnabled,
      themeMode: themeMode ?? this.themeMode,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (activeSemesterId.present) {
      map['active_semester_id'] = Variable<int>(activeSemesterId.value);
    }
    if (latePolicy.present) {
      map['late_policy'] = Variable<String>(latePolicy.value);
    }
    if (dutyLeavePolicy.present) {
      map['duty_leave_policy'] = Variable<String>(dutyLeavePolicy.value);
    }
    if (medicalLeavePolicy.present) {
      map['medical_leave_policy'] = Variable<String>(medicalLeavePolicy.value);
    }
    if (preClassReminderMinutes.present) {
      map['pre_class_reminder_minutes'] = Variable<int>(
        preClassReminderMinutes.value,
      );
    }
    if (postClassPromptEnabled.present) {
      map['post_class_prompt_enabled'] = Variable<bool>(
        postClassPromptEnabled.value,
      );
    }
    if (postClassDelayMinutes.present) {
      map['post_class_delay_minutes'] = Variable<int>(
        postClassDelayMinutes.value,
      );
    }
    if (eveningSummaryEnabled.present) {
      map['evening_summary_enabled'] = Variable<bool>(
        eveningSummaryEnabled.value,
      );
    }
    if (eveningSummaryMinutes.present) {
      map['evening_summary_minutes'] = Variable<int>(
        eveningSummaryMinutes.value,
      );
    }
    if (criticalAlertEnabled.present) {
      map['critical_alert_enabled'] = Variable<bool>(
        criticalAlertEnabled.value,
      );
    }
    if (lowHeadroomWarningEnabled.present) {
      map['low_headroom_warning_enabled'] = Variable<bool>(
        lowHeadroomWarningEnabled.value,
      );
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('activeSemesterId: $activeSemesterId, ')
          ..write('latePolicy: $latePolicy, ')
          ..write('dutyLeavePolicy: $dutyLeavePolicy, ')
          ..write('medicalLeavePolicy: $medicalLeavePolicy, ')
          ..write('preClassReminderMinutes: $preClassReminderMinutes, ')
          ..write('postClassPromptEnabled: $postClassPromptEnabled, ')
          ..write('postClassDelayMinutes: $postClassDelayMinutes, ')
          ..write('eveningSummaryEnabled: $eveningSummaryEnabled, ')
          ..write('eveningSummaryMinutes: $eveningSummaryMinutes, ')
          ..write('criticalAlertEnabled: $criticalAlertEnabled, ')
          ..write('lowHeadroomWarningEnabled: $lowHeadroomWarningEnabled, ')
          ..write('themeMode: $themeMode, ')
          ..write('onboardingCompleted: $onboardingCompleted')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SemestersTable semesters = $SemestersTable(this);
  late final $SubjectsTable subjects = $SubjectsTable(this);
  late final $TimetableSlotsTable timetableSlots = $TimetableSlotsTable(this);
  late final $HolidaysTable holidays = $HolidaysTable(this);
  late final $LeaveLogsTable leaveLogs = $LeaveLogsTable(this);
  late final $ClassSessionsTable classSessions = $ClassSessionsTable(this);
  late final $PlannerItemsTable plannerItems = $PlannerItemsTable(this);
  late final $InternalMarksTable internalMarks = $InternalMarksTable(this);
  late final $GradeScalesTable gradeScales = $GradeScalesTable(this);
  late final $GradeScaleEntriesTable gradeScaleEntries =
      $GradeScaleEntriesTable(this);
  late final $PastSemestersTable pastSemesters = $PastSemestersTable(this);
  late final $SubjectGradesTable subjectGrades = $SubjectGradesTable(this);
  late final $AppSettingsTableTable appSettingsTable = $AppSettingsTableTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    semesters,
    subjects,
    timetableSlots,
    holidays,
    leaveLogs,
    classSessions,
    plannerItems,
    internalMarks,
    gradeScales,
    gradeScaleEntries,
    pastSemesters,
    subjectGrades,
    appSettingsTable,
  ];
}

typedef $$SemestersTableCreateCompanionBuilder =
    SemestersCompanion Function({
      Value<int> id,
      required String name,
      required String startDate,
      required String endDate,
      Value<int> defaultMinBps,
      Value<int> workingDaysMask,
      Value<bool> isActive,
      Value<DateTime> createdAt,
    });
typedef $$SemestersTableUpdateCompanionBuilder =
    SemestersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> startDate,
      Value<String> endDate,
      Value<int> defaultMinBps,
      Value<int> workingDaysMask,
      Value<bool> isActive,
      Value<DateTime> createdAt,
    });

class $$SemestersTableFilterComposer
    extends Composer<_$AppDatabase, $SemestersTable> {
  $$SemestersTableFilterComposer({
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

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultMinBps => $composableBuilder(
    column: $table.defaultMinBps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get workingDaysMask => $composableBuilder(
    column: $table.workingDaysMask,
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
}

class $$SemestersTableOrderingComposer
    extends Composer<_$AppDatabase, $SemestersTable> {
  $$SemestersTableOrderingComposer({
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

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultMinBps => $composableBuilder(
    column: $table.defaultMinBps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get workingDaysMask => $composableBuilder(
    column: $table.workingDaysMask,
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

class $$SemestersTableAnnotationComposer
    extends Composer<_$AppDatabase, $SemestersTable> {
  $$SemestersTableAnnotationComposer({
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

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<int> get defaultMinBps => $composableBuilder(
    column: $table.defaultMinBps,
    builder: (column) => column,
  );

  GeneratedColumn<int> get workingDaysMask => $composableBuilder(
    column: $table.workingDaysMask,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SemestersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SemestersTable,
          Semester,
          $$SemestersTableFilterComposer,
          $$SemestersTableOrderingComposer,
          $$SemestersTableAnnotationComposer,
          $$SemestersTableCreateCompanionBuilder,
          $$SemestersTableUpdateCompanionBuilder,
          (Semester, BaseReferences<_$AppDatabase, $SemestersTable, Semester>),
          Semester,
          PrefetchHooks Function()
        > {
  $$SemestersTableTableManager(_$AppDatabase db, $SemestersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SemestersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SemestersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SemestersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String> endDate = const Value.absent(),
                Value<int> defaultMinBps = const Value.absent(),
                Value<int> workingDaysMask = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SemestersCompanion(
                id: id,
                name: name,
                startDate: startDate,
                endDate: endDate,
                defaultMinBps: defaultMinBps,
                workingDaysMask: workingDaysMask,
                isActive: isActive,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String startDate,
                required String endDate,
                Value<int> defaultMinBps = const Value.absent(),
                Value<int> workingDaysMask = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SemestersCompanion.insert(
                id: id,
                name: name,
                startDate: startDate,
                endDate: endDate,
                defaultMinBps: defaultMinBps,
                workingDaysMask: workingDaysMask,
                isActive: isActive,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SemestersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SemestersTable,
      Semester,
      $$SemestersTableFilterComposer,
      $$SemestersTableOrderingComposer,
      $$SemestersTableAnnotationComposer,
      $$SemestersTableCreateCompanionBuilder,
      $$SemestersTableUpdateCompanionBuilder,
      (Semester, BaseReferences<_$AppDatabase, $SemestersTable, Semester>),
      Semester,
      PrefetchHooks Function()
    >;
typedef $$SubjectsTableCreateCompanionBuilder =
    SubjectsCompanion Function({
      Value<int> id,
      required int semesterId,
      required String code,
      required String name,
      Value<String> type,
      Value<String> faculty,
      Value<int> colorValue,
      Value<int?> minBpsOverride,
      Value<int> sessionUnits,
      Value<int> priorAttendedHalfUnits,
      Value<int> priorHeldHalfUnits,
      Value<double> credits,
      Value<int> sortOrder,
    });
typedef $$SubjectsTableUpdateCompanionBuilder =
    SubjectsCompanion Function({
      Value<int> id,
      Value<int> semesterId,
      Value<String> code,
      Value<String> name,
      Value<String> type,
      Value<String> faculty,
      Value<int> colorValue,
      Value<int?> minBpsOverride,
      Value<int> sessionUnits,
      Value<int> priorAttendedHalfUnits,
      Value<int> priorHeldHalfUnits,
      Value<double> credits,
      Value<int> sortOrder,
    });

class $$SubjectsTableFilterComposer
    extends Composer<_$AppDatabase, $SubjectsTable> {
  $$SubjectsTableFilterComposer({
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

  ColumnFilters<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get faculty => $composableBuilder(
    column: $table.faculty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minBpsOverride => $composableBuilder(
    column: $table.minBpsOverride,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionUnits => $composableBuilder(
    column: $table.sessionUnits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priorAttendedHalfUnits => $composableBuilder(
    column: $table.priorAttendedHalfUnits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priorHeldHalfUnits => $composableBuilder(
    column: $table.priorHeldHalfUnits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get credits => $composableBuilder(
    column: $table.credits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SubjectsTableOrderingComposer
    extends Composer<_$AppDatabase, $SubjectsTable> {
  $$SubjectsTableOrderingComposer({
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

  ColumnOrderings<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get faculty => $composableBuilder(
    column: $table.faculty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minBpsOverride => $composableBuilder(
    column: $table.minBpsOverride,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionUnits => $composableBuilder(
    column: $table.sessionUnits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priorAttendedHalfUnits => $composableBuilder(
    column: $table.priorAttendedHalfUnits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priorHeldHalfUnits => $composableBuilder(
    column: $table.priorHeldHalfUnits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get credits => $composableBuilder(
    column: $table.credits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SubjectsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubjectsTable> {
  $$SubjectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get faculty =>
      $composableBuilder(column: $table.faculty, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minBpsOverride => $composableBuilder(
    column: $table.minBpsOverride,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sessionUnits => $composableBuilder(
    column: $table.sessionUnits,
    builder: (column) => column,
  );

  GeneratedColumn<int> get priorAttendedHalfUnits => $composableBuilder(
    column: $table.priorAttendedHalfUnits,
    builder: (column) => column,
  );

  GeneratedColumn<int> get priorHeldHalfUnits => $composableBuilder(
    column: $table.priorHeldHalfUnits,
    builder: (column) => column,
  );

  GeneratedColumn<double> get credits =>
      $composableBuilder(column: $table.credits, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$SubjectsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SubjectsTable,
          Subject,
          $$SubjectsTableFilterComposer,
          $$SubjectsTableOrderingComposer,
          $$SubjectsTableAnnotationComposer,
          $$SubjectsTableCreateCompanionBuilder,
          $$SubjectsTableUpdateCompanionBuilder,
          (Subject, BaseReferences<_$AppDatabase, $SubjectsTable, Subject>),
          Subject,
          PrefetchHooks Function()
        > {
  $$SubjectsTableTableManager(_$AppDatabase db, $SubjectsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubjectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> semesterId = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> faculty = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<int?> minBpsOverride = const Value.absent(),
                Value<int> sessionUnits = const Value.absent(),
                Value<int> priorAttendedHalfUnits = const Value.absent(),
                Value<int> priorHeldHalfUnits = const Value.absent(),
                Value<double> credits = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => SubjectsCompanion(
                id: id,
                semesterId: semesterId,
                code: code,
                name: name,
                type: type,
                faculty: faculty,
                colorValue: colorValue,
                minBpsOverride: minBpsOverride,
                sessionUnits: sessionUnits,
                priorAttendedHalfUnits: priorAttendedHalfUnits,
                priorHeldHalfUnits: priorHeldHalfUnits,
                credits: credits,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int semesterId,
                required String code,
                required String name,
                Value<String> type = const Value.absent(),
                Value<String> faculty = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<int?> minBpsOverride = const Value.absent(),
                Value<int> sessionUnits = const Value.absent(),
                Value<int> priorAttendedHalfUnits = const Value.absent(),
                Value<int> priorHeldHalfUnits = const Value.absent(),
                Value<double> credits = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => SubjectsCompanion.insert(
                id: id,
                semesterId: semesterId,
                code: code,
                name: name,
                type: type,
                faculty: faculty,
                colorValue: colorValue,
                minBpsOverride: minBpsOverride,
                sessionUnits: sessionUnits,
                priorAttendedHalfUnits: priorAttendedHalfUnits,
                priorHeldHalfUnits: priorHeldHalfUnits,
                credits: credits,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SubjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SubjectsTable,
      Subject,
      $$SubjectsTableFilterComposer,
      $$SubjectsTableOrderingComposer,
      $$SubjectsTableAnnotationComposer,
      $$SubjectsTableCreateCompanionBuilder,
      $$SubjectsTableUpdateCompanionBuilder,
      (Subject, BaseReferences<_$AppDatabase, $SubjectsTable, Subject>),
      Subject,
      PrefetchHooks Function()
    >;
typedef $$TimetableSlotsTableCreateCompanionBuilder =
    TimetableSlotsCompanion Function({
      Value<int> id,
      required int semesterId,
      required int subjectId,
      required int dayOfWeek,
      required int startMinutes,
      required int endMinutes,
      Value<String> room,
      Value<bool> isActive,
    });
typedef $$TimetableSlotsTableUpdateCompanionBuilder =
    TimetableSlotsCompanion Function({
      Value<int> id,
      Value<int> semesterId,
      Value<int> subjectId,
      Value<int> dayOfWeek,
      Value<int> startMinutes,
      Value<int> endMinutes,
      Value<String> room,
      Value<bool> isActive,
    });

class $$TimetableSlotsTableFilterComposer
    extends Composer<_$AppDatabase, $TimetableSlotsTable> {
  $$TimetableSlotsTableFilterComposer({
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

  ColumnFilters<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayOfWeek => $composableBuilder(
    column: $table.dayOfWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endMinutes => $composableBuilder(
    column: $table.endMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TimetableSlotsTableOrderingComposer
    extends Composer<_$AppDatabase, $TimetableSlotsTable> {
  $$TimetableSlotsTableOrderingComposer({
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

  ColumnOrderings<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayOfWeek => $composableBuilder(
    column: $table.dayOfWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endMinutes => $composableBuilder(
    column: $table.endMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TimetableSlotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TimetableSlotsTable> {
  $$TimetableSlotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<int> get dayOfWeek =>
      $composableBuilder(column: $table.dayOfWeek, builder: (column) => column);

  GeneratedColumn<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endMinutes => $composableBuilder(
    column: $table.endMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get room =>
      $composableBuilder(column: $table.room, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$TimetableSlotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TimetableSlotsTable,
          TimetableSlot,
          $$TimetableSlotsTableFilterComposer,
          $$TimetableSlotsTableOrderingComposer,
          $$TimetableSlotsTableAnnotationComposer,
          $$TimetableSlotsTableCreateCompanionBuilder,
          $$TimetableSlotsTableUpdateCompanionBuilder,
          (
            TimetableSlot,
            BaseReferences<_$AppDatabase, $TimetableSlotsTable, TimetableSlot>,
          ),
          TimetableSlot,
          PrefetchHooks Function()
        > {
  $$TimetableSlotsTableTableManager(
    _$AppDatabase db,
    $TimetableSlotsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TimetableSlotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TimetableSlotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TimetableSlotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> semesterId = const Value.absent(),
                Value<int> subjectId = const Value.absent(),
                Value<int> dayOfWeek = const Value.absent(),
                Value<int> startMinutes = const Value.absent(),
                Value<int> endMinutes = const Value.absent(),
                Value<String> room = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => TimetableSlotsCompanion(
                id: id,
                semesterId: semesterId,
                subjectId: subjectId,
                dayOfWeek: dayOfWeek,
                startMinutes: startMinutes,
                endMinutes: endMinutes,
                room: room,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int semesterId,
                required int subjectId,
                required int dayOfWeek,
                required int startMinutes,
                required int endMinutes,
                Value<String> room = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => TimetableSlotsCompanion.insert(
                id: id,
                semesterId: semesterId,
                subjectId: subjectId,
                dayOfWeek: dayOfWeek,
                startMinutes: startMinutes,
                endMinutes: endMinutes,
                room: room,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TimetableSlotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TimetableSlotsTable,
      TimetableSlot,
      $$TimetableSlotsTableFilterComposer,
      $$TimetableSlotsTableOrderingComposer,
      $$TimetableSlotsTableAnnotationComposer,
      $$TimetableSlotsTableCreateCompanionBuilder,
      $$TimetableSlotsTableUpdateCompanionBuilder,
      (
        TimetableSlot,
        BaseReferences<_$AppDatabase, $TimetableSlotsTable, TimetableSlot>,
      ),
      TimetableSlot,
      PrefetchHooks Function()
    >;
typedef $$HolidaysTableCreateCompanionBuilder =
    HolidaysCompanion Function({
      Value<int> id,
      required int semesterId,
      required String date,
      required String label,
    });
typedef $$HolidaysTableUpdateCompanionBuilder =
    HolidaysCompanion Function({
      Value<int> id,
      Value<int> semesterId,
      Value<String> date,
      Value<String> label,
    });

class $$HolidaysTableFilterComposer
    extends Composer<_$AppDatabase, $HolidaysTable> {
  $$HolidaysTableFilterComposer({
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

  ColumnFilters<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HolidaysTableOrderingComposer
    extends Composer<_$AppDatabase, $HolidaysTable> {
  $$HolidaysTableOrderingComposer({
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

  ColumnOrderings<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HolidaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $HolidaysTable> {
  $$HolidaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);
}

class $$HolidaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HolidaysTable,
          Holiday,
          $$HolidaysTableFilterComposer,
          $$HolidaysTableOrderingComposer,
          $$HolidaysTableAnnotationComposer,
          $$HolidaysTableCreateCompanionBuilder,
          $$HolidaysTableUpdateCompanionBuilder,
          (Holiday, BaseReferences<_$AppDatabase, $HolidaysTable, Holiday>),
          Holiday,
          PrefetchHooks Function()
        > {
  $$HolidaysTableTableManager(_$AppDatabase db, $HolidaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HolidaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HolidaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HolidaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> semesterId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> label = const Value.absent(),
              }) => HolidaysCompanion(
                id: id,
                semesterId: semesterId,
                date: date,
                label: label,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int semesterId,
                required String date,
                required String label,
              }) => HolidaysCompanion.insert(
                id: id,
                semesterId: semesterId,
                date: date,
                label: label,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HolidaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HolidaysTable,
      Holiday,
      $$HolidaysTableFilterComposer,
      $$HolidaysTableOrderingComposer,
      $$HolidaysTableAnnotationComposer,
      $$HolidaysTableCreateCompanionBuilder,
      $$HolidaysTableUpdateCompanionBuilder,
      (Holiday, BaseReferences<_$AppDatabase, $HolidaysTable, Holiday>),
      Holiday,
      PrefetchHooks Function()
    >;
typedef $$LeaveLogsTableCreateCompanionBuilder =
    LeaveLogsCompanion Function({
      Value<int> id,
      required int semesterId,
      required String title,
      Value<String> leaveType,
      required String startDate,
      required String endDate,
      Value<String> reason,
      Value<String?> attachmentPath,
      Value<DateTime> createdAt,
    });
typedef $$LeaveLogsTableUpdateCompanionBuilder =
    LeaveLogsCompanion Function({
      Value<int> id,
      Value<int> semesterId,
      Value<String> title,
      Value<String> leaveType,
      Value<String> startDate,
      Value<String> endDate,
      Value<String> reason,
      Value<String?> attachmentPath,
      Value<DateTime> createdAt,
    });

class $$LeaveLogsTableFilterComposer
    extends Composer<_$AppDatabase, $LeaveLogsTable> {
  $$LeaveLogsTableFilterComposer({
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

  ColumnFilters<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get leaveType => $composableBuilder(
    column: $table.leaveType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attachmentPath => $composableBuilder(
    column: $table.attachmentPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LeaveLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $LeaveLogsTable> {
  $$LeaveLogsTableOrderingComposer({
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

  ColumnOrderings<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get leaveType => $composableBuilder(
    column: $table.leaveType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attachmentPath => $composableBuilder(
    column: $table.attachmentPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LeaveLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LeaveLogsTable> {
  $$LeaveLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get leaveType =>
      $composableBuilder(column: $table.leaveType, builder: (column) => column);

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get attachmentPath => $composableBuilder(
    column: $table.attachmentPath,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LeaveLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LeaveLogsTable,
          LeaveLog,
          $$LeaveLogsTableFilterComposer,
          $$LeaveLogsTableOrderingComposer,
          $$LeaveLogsTableAnnotationComposer,
          $$LeaveLogsTableCreateCompanionBuilder,
          $$LeaveLogsTableUpdateCompanionBuilder,
          (LeaveLog, BaseReferences<_$AppDatabase, $LeaveLogsTable, LeaveLog>),
          LeaveLog,
          PrefetchHooks Function()
        > {
  $$LeaveLogsTableTableManager(_$AppDatabase db, $LeaveLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LeaveLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LeaveLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LeaveLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> semesterId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> leaveType = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String> endDate = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<String?> attachmentPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => LeaveLogsCompanion(
                id: id,
                semesterId: semesterId,
                title: title,
                leaveType: leaveType,
                startDate: startDate,
                endDate: endDate,
                reason: reason,
                attachmentPath: attachmentPath,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int semesterId,
                required String title,
                Value<String> leaveType = const Value.absent(),
                required String startDate,
                required String endDate,
                Value<String> reason = const Value.absent(),
                Value<String?> attachmentPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => LeaveLogsCompanion.insert(
                id: id,
                semesterId: semesterId,
                title: title,
                leaveType: leaveType,
                startDate: startDate,
                endDate: endDate,
                reason: reason,
                attachmentPath: attachmentPath,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LeaveLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LeaveLogsTable,
      LeaveLog,
      $$LeaveLogsTableFilterComposer,
      $$LeaveLogsTableOrderingComposer,
      $$LeaveLogsTableAnnotationComposer,
      $$LeaveLogsTableCreateCompanionBuilder,
      $$LeaveLogsTableUpdateCompanionBuilder,
      (LeaveLog, BaseReferences<_$AppDatabase, $LeaveLogsTable, LeaveLog>),
      LeaveLog,
      PrefetchHooks Function()
    >;
typedef $$ClassSessionsTableCreateCompanionBuilder =
    ClassSessionsCompanion Function({
      Value<int> id,
      required int semesterId,
      required String date,
      Value<int?> timetableSlotId,
      required int subjectId,
      Value<int?> originalSubjectId,
      required int startMinutes,
      required int endMinutes,
      Value<String> room,
      Value<int?> unitsOverride,
      Value<String> sessionKind,
      Value<String?> rescheduledFromDate,
      Value<int?> rescheduledFromSlotId,
      Value<String> status,
      Value<String?> note,
      Value<int?> leaveLogId,
      Value<DateTime?> markedAt,
    });
typedef $$ClassSessionsTableUpdateCompanionBuilder =
    ClassSessionsCompanion Function({
      Value<int> id,
      Value<int> semesterId,
      Value<String> date,
      Value<int?> timetableSlotId,
      Value<int> subjectId,
      Value<int?> originalSubjectId,
      Value<int> startMinutes,
      Value<int> endMinutes,
      Value<String> room,
      Value<int?> unitsOverride,
      Value<String> sessionKind,
      Value<String?> rescheduledFromDate,
      Value<int?> rescheduledFromSlotId,
      Value<String> status,
      Value<String?> note,
      Value<int?> leaveLogId,
      Value<DateTime?> markedAt,
    });

class $$ClassSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $ClassSessionsTable> {
  $$ClassSessionsTableFilterComposer({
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

  ColumnFilters<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timetableSlotId => $composableBuilder(
    column: $table.timetableSlotId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get originalSubjectId => $composableBuilder(
    column: $table.originalSubjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endMinutes => $composableBuilder(
    column: $table.endMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitsOverride => $composableBuilder(
    column: $table.unitsOverride,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionKind => $composableBuilder(
    column: $table.sessionKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rescheduledFromDate => $composableBuilder(
    column: $table.rescheduledFromDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rescheduledFromSlotId => $composableBuilder(
    column: $table.rescheduledFromSlotId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get leaveLogId => $composableBuilder(
    column: $table.leaveLogId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get markedAt => $composableBuilder(
    column: $table.markedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClassSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClassSessionsTable> {
  $$ClassSessionsTableOrderingComposer({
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

  ColumnOrderings<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timetableSlotId => $composableBuilder(
    column: $table.timetableSlotId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get originalSubjectId => $composableBuilder(
    column: $table.originalSubjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endMinutes => $composableBuilder(
    column: $table.endMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitsOverride => $composableBuilder(
    column: $table.unitsOverride,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionKind => $composableBuilder(
    column: $table.sessionKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rescheduledFromDate => $composableBuilder(
    column: $table.rescheduledFromDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rescheduledFromSlotId => $composableBuilder(
    column: $table.rescheduledFromSlotId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get leaveLogId => $composableBuilder(
    column: $table.leaveLogId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get markedAt => $composableBuilder(
    column: $table.markedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClassSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClassSessionsTable> {
  $$ClassSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get timetableSlotId => $composableBuilder(
    column: $table.timetableSlotId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<int> get originalSubjectId => $composableBuilder(
    column: $table.originalSubjectId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endMinutes => $composableBuilder(
    column: $table.endMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get room =>
      $composableBuilder(column: $table.room, builder: (column) => column);

  GeneratedColumn<int> get unitsOverride => $composableBuilder(
    column: $table.unitsOverride,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sessionKind => $composableBuilder(
    column: $table.sessionKind,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rescheduledFromDate => $composableBuilder(
    column: $table.rescheduledFromDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rescheduledFromSlotId => $composableBuilder(
    column: $table.rescheduledFromSlotId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get leaveLogId => $composableBuilder(
    column: $table.leaveLogId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get markedAt =>
      $composableBuilder(column: $table.markedAt, builder: (column) => column);
}

class $$ClassSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClassSessionsTable,
          ClassSession,
          $$ClassSessionsTableFilterComposer,
          $$ClassSessionsTableOrderingComposer,
          $$ClassSessionsTableAnnotationComposer,
          $$ClassSessionsTableCreateCompanionBuilder,
          $$ClassSessionsTableUpdateCompanionBuilder,
          (
            ClassSession,
            BaseReferences<_$AppDatabase, $ClassSessionsTable, ClassSession>,
          ),
          ClassSession,
          PrefetchHooks Function()
        > {
  $$ClassSessionsTableTableManager(_$AppDatabase db, $ClassSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClassSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClassSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClassSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> semesterId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<int?> timetableSlotId = const Value.absent(),
                Value<int> subjectId = const Value.absent(),
                Value<int?> originalSubjectId = const Value.absent(),
                Value<int> startMinutes = const Value.absent(),
                Value<int> endMinutes = const Value.absent(),
                Value<String> room = const Value.absent(),
                Value<int?> unitsOverride = const Value.absent(),
                Value<String> sessionKind = const Value.absent(),
                Value<String?> rescheduledFromDate = const Value.absent(),
                Value<int?> rescheduledFromSlotId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> leaveLogId = const Value.absent(),
                Value<DateTime?> markedAt = const Value.absent(),
              }) => ClassSessionsCompanion(
                id: id,
                semesterId: semesterId,
                date: date,
                timetableSlotId: timetableSlotId,
                subjectId: subjectId,
                originalSubjectId: originalSubjectId,
                startMinutes: startMinutes,
                endMinutes: endMinutes,
                room: room,
                unitsOverride: unitsOverride,
                sessionKind: sessionKind,
                rescheduledFromDate: rescheduledFromDate,
                rescheduledFromSlotId: rescheduledFromSlotId,
                status: status,
                note: note,
                leaveLogId: leaveLogId,
                markedAt: markedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int semesterId,
                required String date,
                Value<int?> timetableSlotId = const Value.absent(),
                required int subjectId,
                Value<int?> originalSubjectId = const Value.absent(),
                required int startMinutes,
                required int endMinutes,
                Value<String> room = const Value.absent(),
                Value<int?> unitsOverride = const Value.absent(),
                Value<String> sessionKind = const Value.absent(),
                Value<String?> rescheduledFromDate = const Value.absent(),
                Value<int?> rescheduledFromSlotId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> leaveLogId = const Value.absent(),
                Value<DateTime?> markedAt = const Value.absent(),
              }) => ClassSessionsCompanion.insert(
                id: id,
                semesterId: semesterId,
                date: date,
                timetableSlotId: timetableSlotId,
                subjectId: subjectId,
                originalSubjectId: originalSubjectId,
                startMinutes: startMinutes,
                endMinutes: endMinutes,
                room: room,
                unitsOverride: unitsOverride,
                sessionKind: sessionKind,
                rescheduledFromDate: rescheduledFromDate,
                rescheduledFromSlotId: rescheduledFromSlotId,
                status: status,
                note: note,
                leaveLogId: leaveLogId,
                markedAt: markedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClassSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClassSessionsTable,
      ClassSession,
      $$ClassSessionsTableFilterComposer,
      $$ClassSessionsTableOrderingComposer,
      $$ClassSessionsTableAnnotationComposer,
      $$ClassSessionsTableCreateCompanionBuilder,
      $$ClassSessionsTableUpdateCompanionBuilder,
      (
        ClassSession,
        BaseReferences<_$AppDatabase, $ClassSessionsTable, ClassSession>,
      ),
      ClassSession,
      PrefetchHooks Function()
    >;
typedef $$PlannerItemsTableCreateCompanionBuilder =
    PlannerItemsCompanion Function({
      Value<int> id,
      required int semesterId,
      Value<int?> subjectId,
      Value<String> kind,
      required String title,
      Value<String> description,
      required DateTime dueAt,
      Value<DateTime?> reminderAt,
      Value<bool> isCompleted,
      Value<DateTime?> completedAt,
    });
typedef $$PlannerItemsTableUpdateCompanionBuilder =
    PlannerItemsCompanion Function({
      Value<int> id,
      Value<int> semesterId,
      Value<int?> subjectId,
      Value<String> kind,
      Value<String> title,
      Value<String> description,
      Value<DateTime> dueAt,
      Value<DateTime?> reminderAt,
      Value<bool> isCompleted,
      Value<DateTime?> completedAt,
    });

class $$PlannerItemsTableFilterComposer
    extends Composer<_$AppDatabase, $PlannerItemsTable> {
  $$PlannerItemsTableFilterComposer({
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

  ColumnFilters<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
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

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reminderAt => $composableBuilder(
    column: $table.reminderAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlannerItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlannerItemsTable> {
  $$PlannerItemsTableOrderingComposer({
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

  ColumnOrderings<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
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

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reminderAt => $composableBuilder(
    column: $table.reminderAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlannerItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlannerItemsTable> {
  $$PlannerItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<DateTime> get reminderAt => $composableBuilder(
    column: $table.reminderAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$PlannerItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlannerItemsTable,
          PlannerItem,
          $$PlannerItemsTableFilterComposer,
          $$PlannerItemsTableOrderingComposer,
          $$PlannerItemsTableAnnotationComposer,
          $$PlannerItemsTableCreateCompanionBuilder,
          $$PlannerItemsTableUpdateCompanionBuilder,
          (
            PlannerItem,
            BaseReferences<_$AppDatabase, $PlannerItemsTable, PlannerItem>,
          ),
          PlannerItem,
          PrefetchHooks Function()
        > {
  $$PlannerItemsTableTableManager(_$AppDatabase db, $PlannerItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlannerItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlannerItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlannerItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> semesterId = const Value.absent(),
                Value<int?> subjectId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<DateTime> dueAt = const Value.absent(),
                Value<DateTime?> reminderAt = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => PlannerItemsCompanion(
                id: id,
                semesterId: semesterId,
                subjectId: subjectId,
                kind: kind,
                title: title,
                description: description,
                dueAt: dueAt,
                reminderAt: reminderAt,
                isCompleted: isCompleted,
                completedAt: completedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int semesterId,
                Value<int?> subjectId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                required String title,
                Value<String> description = const Value.absent(),
                required DateTime dueAt,
                Value<DateTime?> reminderAt = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => PlannerItemsCompanion.insert(
                id: id,
                semesterId: semesterId,
                subjectId: subjectId,
                kind: kind,
                title: title,
                description: description,
                dueAt: dueAt,
                reminderAt: reminderAt,
                isCompleted: isCompleted,
                completedAt: completedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlannerItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlannerItemsTable,
      PlannerItem,
      $$PlannerItemsTableFilterComposer,
      $$PlannerItemsTableOrderingComposer,
      $$PlannerItemsTableAnnotationComposer,
      $$PlannerItemsTableCreateCompanionBuilder,
      $$PlannerItemsTableUpdateCompanionBuilder,
      (
        PlannerItem,
        BaseReferences<_$AppDatabase, $PlannerItemsTable, PlannerItem>,
      ),
      PlannerItem,
      PrefetchHooks Function()
    >;
typedef $$InternalMarksTableCreateCompanionBuilder =
    InternalMarksCompanion Function({
      Value<int> id,
      required int subjectId,
      required String title,
      required double obtainedMarks,
      required double maxMarks,
      required double weightPercent,
      Value<DateTime> recordedAt,
    });
typedef $$InternalMarksTableUpdateCompanionBuilder =
    InternalMarksCompanion Function({
      Value<int> id,
      Value<int> subjectId,
      Value<String> title,
      Value<double> obtainedMarks,
      Value<double> maxMarks,
      Value<double> weightPercent,
      Value<DateTime> recordedAt,
    });

class $$InternalMarksTableFilterComposer
    extends Composer<_$AppDatabase, $InternalMarksTable> {
  $$InternalMarksTableFilterComposer({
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

  ColumnFilters<int> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get obtainedMarks => $composableBuilder(
    column: $table.obtainedMarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxMarks => $composableBuilder(
    column: $table.maxMarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightPercent => $composableBuilder(
    column: $table.weightPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InternalMarksTableOrderingComposer
    extends Composer<_$AppDatabase, $InternalMarksTable> {
  $$InternalMarksTableOrderingComposer({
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

  ColumnOrderings<int> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get obtainedMarks => $composableBuilder(
    column: $table.obtainedMarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxMarks => $composableBuilder(
    column: $table.maxMarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightPercent => $composableBuilder(
    column: $table.weightPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InternalMarksTableAnnotationComposer
    extends Composer<_$AppDatabase, $InternalMarksTable> {
  $$InternalMarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<double> get obtainedMarks => $composableBuilder(
    column: $table.obtainedMarks,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxMarks =>
      $composableBuilder(column: $table.maxMarks, builder: (column) => column);

  GeneratedColumn<double> get weightPercent => $composableBuilder(
    column: $table.weightPercent,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );
}

class $$InternalMarksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InternalMarksTable,
          InternalMark,
          $$InternalMarksTableFilterComposer,
          $$InternalMarksTableOrderingComposer,
          $$InternalMarksTableAnnotationComposer,
          $$InternalMarksTableCreateCompanionBuilder,
          $$InternalMarksTableUpdateCompanionBuilder,
          (
            InternalMark,
            BaseReferences<_$AppDatabase, $InternalMarksTable, InternalMark>,
          ),
          InternalMark,
          PrefetchHooks Function()
        > {
  $$InternalMarksTableTableManager(_$AppDatabase db, $InternalMarksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InternalMarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InternalMarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InternalMarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> subjectId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<double> obtainedMarks = const Value.absent(),
                Value<double> maxMarks = const Value.absent(),
                Value<double> weightPercent = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
              }) => InternalMarksCompanion(
                id: id,
                subjectId: subjectId,
                title: title,
                obtainedMarks: obtainedMarks,
                maxMarks: maxMarks,
                weightPercent: weightPercent,
                recordedAt: recordedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int subjectId,
                required String title,
                required double obtainedMarks,
                required double maxMarks,
                required double weightPercent,
                Value<DateTime> recordedAt = const Value.absent(),
              }) => InternalMarksCompanion.insert(
                id: id,
                subjectId: subjectId,
                title: title,
                obtainedMarks: obtainedMarks,
                maxMarks: maxMarks,
                weightPercent: weightPercent,
                recordedAt: recordedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InternalMarksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InternalMarksTable,
      InternalMark,
      $$InternalMarksTableFilterComposer,
      $$InternalMarksTableOrderingComposer,
      $$InternalMarksTableAnnotationComposer,
      $$InternalMarksTableCreateCompanionBuilder,
      $$InternalMarksTableUpdateCompanionBuilder,
      (
        InternalMark,
        BaseReferences<_$AppDatabase, $InternalMarksTable, InternalMark>,
      ),
      InternalMark,
      PrefetchHooks Function()
    >;
typedef $$GradeScalesTableCreateCompanionBuilder =
    GradeScalesCompanion Function({
      Value<int> id,
      required String name,
      Value<bool> isDefault,
    });
typedef $$GradeScalesTableUpdateCompanionBuilder =
    GradeScalesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<bool> isDefault,
    });

class $$GradeScalesTableFilterComposer
    extends Composer<_$AppDatabase, $GradeScalesTable> {
  $$GradeScalesTableFilterComposer({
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
}

class $$GradeScalesTableOrderingComposer
    extends Composer<_$AppDatabase, $GradeScalesTable> {
  $$GradeScalesTableOrderingComposer({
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
}

class $$GradeScalesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GradeScalesTable> {
  $$GradeScalesTableAnnotationComposer({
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
}

class $$GradeScalesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GradeScalesTable,
          GradeScale,
          $$GradeScalesTableFilterComposer,
          $$GradeScalesTableOrderingComposer,
          $$GradeScalesTableAnnotationComposer,
          $$GradeScalesTableCreateCompanionBuilder,
          $$GradeScalesTableUpdateCompanionBuilder,
          (
            GradeScale,
            BaseReferences<_$AppDatabase, $GradeScalesTable, GradeScale>,
          ),
          GradeScale,
          PrefetchHooks Function()
        > {
  $$GradeScalesTableTableManager(_$AppDatabase db, $GradeScalesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GradeScalesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GradeScalesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GradeScalesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
              }) => GradeScalesCompanion(
                id: id,
                name: name,
                isDefault: isDefault,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<bool> isDefault = const Value.absent(),
              }) => GradeScalesCompanion.insert(
                id: id,
                name: name,
                isDefault: isDefault,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GradeScalesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GradeScalesTable,
      GradeScale,
      $$GradeScalesTableFilterComposer,
      $$GradeScalesTableOrderingComposer,
      $$GradeScalesTableAnnotationComposer,
      $$GradeScalesTableCreateCompanionBuilder,
      $$GradeScalesTableUpdateCompanionBuilder,
      (
        GradeScale,
        BaseReferences<_$AppDatabase, $GradeScalesTable, GradeScale>,
      ),
      GradeScale,
      PrefetchHooks Function()
    >;
typedef $$GradeScaleEntriesTableCreateCompanionBuilder =
    GradeScaleEntriesCompanion Function({
      Value<int> id,
      required int scaleId,
      required String letter,
      required double minScore,
      required double gradePoint,
      Value<int> sortOrder,
    });
typedef $$GradeScaleEntriesTableUpdateCompanionBuilder =
    GradeScaleEntriesCompanion Function({
      Value<int> id,
      Value<int> scaleId,
      Value<String> letter,
      Value<double> minScore,
      Value<double> gradePoint,
      Value<int> sortOrder,
    });

class $$GradeScaleEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $GradeScaleEntriesTable> {
  $$GradeScaleEntriesTableFilterComposer({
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

  ColumnFilters<int> get scaleId => $composableBuilder(
    column: $table.scaleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get letter => $composableBuilder(
    column: $table.letter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get minScore => $composableBuilder(
    column: $table.minScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gradePoint => $composableBuilder(
    column: $table.gradePoint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GradeScaleEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $GradeScaleEntriesTable> {
  $$GradeScaleEntriesTableOrderingComposer({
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

  ColumnOrderings<int> get scaleId => $composableBuilder(
    column: $table.scaleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get letter => $composableBuilder(
    column: $table.letter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get minScore => $composableBuilder(
    column: $table.minScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gradePoint => $composableBuilder(
    column: $table.gradePoint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GradeScaleEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GradeScaleEntriesTable> {
  $$GradeScaleEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get scaleId =>
      $composableBuilder(column: $table.scaleId, builder: (column) => column);

  GeneratedColumn<String> get letter =>
      $composableBuilder(column: $table.letter, builder: (column) => column);

  GeneratedColumn<double> get minScore =>
      $composableBuilder(column: $table.minScore, builder: (column) => column);

  GeneratedColumn<double> get gradePoint => $composableBuilder(
    column: $table.gradePoint,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$GradeScaleEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GradeScaleEntriesTable,
          GradeScaleEntry,
          $$GradeScaleEntriesTableFilterComposer,
          $$GradeScaleEntriesTableOrderingComposer,
          $$GradeScaleEntriesTableAnnotationComposer,
          $$GradeScaleEntriesTableCreateCompanionBuilder,
          $$GradeScaleEntriesTableUpdateCompanionBuilder,
          (
            GradeScaleEntry,
            BaseReferences<
              _$AppDatabase,
              $GradeScaleEntriesTable,
              GradeScaleEntry
            >,
          ),
          GradeScaleEntry,
          PrefetchHooks Function()
        > {
  $$GradeScaleEntriesTableTableManager(
    _$AppDatabase db,
    $GradeScaleEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GradeScaleEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GradeScaleEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GradeScaleEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> scaleId = const Value.absent(),
                Value<String> letter = const Value.absent(),
                Value<double> minScore = const Value.absent(),
                Value<double> gradePoint = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => GradeScaleEntriesCompanion(
                id: id,
                scaleId: scaleId,
                letter: letter,
                minScore: minScore,
                gradePoint: gradePoint,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int scaleId,
                required String letter,
                required double minScore,
                required double gradePoint,
                Value<int> sortOrder = const Value.absent(),
              }) => GradeScaleEntriesCompanion.insert(
                id: id,
                scaleId: scaleId,
                letter: letter,
                minScore: minScore,
                gradePoint: gradePoint,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GradeScaleEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GradeScaleEntriesTable,
      GradeScaleEntry,
      $$GradeScaleEntriesTableFilterComposer,
      $$GradeScaleEntriesTableOrderingComposer,
      $$GradeScaleEntriesTableAnnotationComposer,
      $$GradeScaleEntriesTableCreateCompanionBuilder,
      $$GradeScaleEntriesTableUpdateCompanionBuilder,
      (
        GradeScaleEntry,
        BaseReferences<_$AppDatabase, $GradeScaleEntriesTable, GradeScaleEntry>,
      ),
      GradeScaleEntry,
      PrefetchHooks Function()
    >;
typedef $$PastSemestersTableCreateCompanionBuilder =
    PastSemestersCompanion Function({
      Value<int> id,
      required String name,
      required double credits,
      required double sgpa,
    });
typedef $$PastSemestersTableUpdateCompanionBuilder =
    PastSemestersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<double> credits,
      Value<double> sgpa,
    });

class $$PastSemestersTableFilterComposer
    extends Composer<_$AppDatabase, $PastSemestersTable> {
  $$PastSemestersTableFilterComposer({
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

  ColumnFilters<double> get credits => $composableBuilder(
    column: $table.credits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sgpa => $composableBuilder(
    column: $table.sgpa,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PastSemestersTableOrderingComposer
    extends Composer<_$AppDatabase, $PastSemestersTable> {
  $$PastSemestersTableOrderingComposer({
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

  ColumnOrderings<double> get credits => $composableBuilder(
    column: $table.credits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sgpa => $composableBuilder(
    column: $table.sgpa,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PastSemestersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PastSemestersTable> {
  $$PastSemestersTableAnnotationComposer({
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

  GeneratedColumn<double> get credits =>
      $composableBuilder(column: $table.credits, builder: (column) => column);

  GeneratedColumn<double> get sgpa =>
      $composableBuilder(column: $table.sgpa, builder: (column) => column);
}

class $$PastSemestersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PastSemestersTable,
          PastSemester,
          $$PastSemestersTableFilterComposer,
          $$PastSemestersTableOrderingComposer,
          $$PastSemestersTableAnnotationComposer,
          $$PastSemestersTableCreateCompanionBuilder,
          $$PastSemestersTableUpdateCompanionBuilder,
          (
            PastSemester,
            BaseReferences<_$AppDatabase, $PastSemestersTable, PastSemester>,
          ),
          PastSemester,
          PrefetchHooks Function()
        > {
  $$PastSemestersTableTableManager(_$AppDatabase db, $PastSemestersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PastSemestersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PastSemestersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PastSemestersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> credits = const Value.absent(),
                Value<double> sgpa = const Value.absent(),
              }) => PastSemestersCompanion(
                id: id,
                name: name,
                credits: credits,
                sgpa: sgpa,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required double credits,
                required double sgpa,
              }) => PastSemestersCompanion.insert(
                id: id,
                name: name,
                credits: credits,
                sgpa: sgpa,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PastSemestersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PastSemestersTable,
      PastSemester,
      $$PastSemestersTableFilterComposer,
      $$PastSemestersTableOrderingComposer,
      $$PastSemestersTableAnnotationComposer,
      $$PastSemestersTableCreateCompanionBuilder,
      $$PastSemestersTableUpdateCompanionBuilder,
      (
        PastSemester,
        BaseReferences<_$AppDatabase, $PastSemestersTable, PastSemester>,
      ),
      PastSemester,
      PrefetchHooks Function()
    >;
typedef $$SubjectGradesTableCreateCompanionBuilder =
    SubjectGradesCompanion Function({
      Value<int> id,
      required int semesterId,
      Value<int?> subjectId,
      required String subjectName,
      required double credits,
      required String gradeLetter,
      required double gradePoint,
    });
typedef $$SubjectGradesTableUpdateCompanionBuilder =
    SubjectGradesCompanion Function({
      Value<int> id,
      Value<int> semesterId,
      Value<int?> subjectId,
      Value<String> subjectName,
      Value<double> credits,
      Value<String> gradeLetter,
      Value<double> gradePoint,
    });

class $$SubjectGradesTableFilterComposer
    extends Composer<_$AppDatabase, $SubjectGradesTable> {
  $$SubjectGradesTableFilterComposer({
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

  ColumnFilters<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subjectName => $composableBuilder(
    column: $table.subjectName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get credits => $composableBuilder(
    column: $table.credits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gradeLetter => $composableBuilder(
    column: $table.gradeLetter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gradePoint => $composableBuilder(
    column: $table.gradePoint,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SubjectGradesTableOrderingComposer
    extends Composer<_$AppDatabase, $SubjectGradesTable> {
  $$SubjectGradesTableOrderingComposer({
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

  ColumnOrderings<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subjectName => $composableBuilder(
    column: $table.subjectName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get credits => $composableBuilder(
    column: $table.credits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gradeLetter => $composableBuilder(
    column: $table.gradeLetter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gradePoint => $composableBuilder(
    column: $table.gradePoint,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SubjectGradesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubjectGradesTable> {
  $$SubjectGradesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<String> get subjectName => $composableBuilder(
    column: $table.subjectName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get credits =>
      $composableBuilder(column: $table.credits, builder: (column) => column);

  GeneratedColumn<String> get gradeLetter => $composableBuilder(
    column: $table.gradeLetter,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gradePoint => $composableBuilder(
    column: $table.gradePoint,
    builder: (column) => column,
  );
}

class $$SubjectGradesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SubjectGradesTable,
          SubjectGrade,
          $$SubjectGradesTableFilterComposer,
          $$SubjectGradesTableOrderingComposer,
          $$SubjectGradesTableAnnotationComposer,
          $$SubjectGradesTableCreateCompanionBuilder,
          $$SubjectGradesTableUpdateCompanionBuilder,
          (
            SubjectGrade,
            BaseReferences<_$AppDatabase, $SubjectGradesTable, SubjectGrade>,
          ),
          SubjectGrade,
          PrefetchHooks Function()
        > {
  $$SubjectGradesTableTableManager(_$AppDatabase db, $SubjectGradesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubjectGradesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubjectGradesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubjectGradesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> semesterId = const Value.absent(),
                Value<int?> subjectId = const Value.absent(),
                Value<String> subjectName = const Value.absent(),
                Value<double> credits = const Value.absent(),
                Value<String> gradeLetter = const Value.absent(),
                Value<double> gradePoint = const Value.absent(),
              }) => SubjectGradesCompanion(
                id: id,
                semesterId: semesterId,
                subjectId: subjectId,
                subjectName: subjectName,
                credits: credits,
                gradeLetter: gradeLetter,
                gradePoint: gradePoint,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int semesterId,
                Value<int?> subjectId = const Value.absent(),
                required String subjectName,
                required double credits,
                required String gradeLetter,
                required double gradePoint,
              }) => SubjectGradesCompanion.insert(
                id: id,
                semesterId: semesterId,
                subjectId: subjectId,
                subjectName: subjectName,
                credits: credits,
                gradeLetter: gradeLetter,
                gradePoint: gradePoint,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SubjectGradesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SubjectGradesTable,
      SubjectGrade,
      $$SubjectGradesTableFilterComposer,
      $$SubjectGradesTableOrderingComposer,
      $$SubjectGradesTableAnnotationComposer,
      $$SubjectGradesTableCreateCompanionBuilder,
      $$SubjectGradesTableUpdateCompanionBuilder,
      (
        SubjectGrade,
        BaseReferences<_$AppDatabase, $SubjectGradesTable, SubjectGrade>,
      ),
      SubjectGrade,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableTableCreateCompanionBuilder =
    AppSettingsTableCompanion Function({
      Value<int> id,
      Value<int?> activeSemesterId,
      Value<String> latePolicy,
      Value<String> dutyLeavePolicy,
      Value<String> medicalLeavePolicy,
      Value<int> preClassReminderMinutes,
      Value<bool> postClassPromptEnabled,
      Value<int> postClassDelayMinutes,
      Value<bool> eveningSummaryEnabled,
      Value<int> eveningSummaryMinutes,
      Value<bool> criticalAlertEnabled,
      Value<bool> lowHeadroomWarningEnabled,
      Value<String> themeMode,
      Value<bool> onboardingCompleted,
    });
typedef $$AppSettingsTableTableUpdateCompanionBuilder =
    AppSettingsTableCompanion Function({
      Value<int> id,
      Value<int?> activeSemesterId,
      Value<String> latePolicy,
      Value<String> dutyLeavePolicy,
      Value<String> medicalLeavePolicy,
      Value<int> preClassReminderMinutes,
      Value<bool> postClassPromptEnabled,
      Value<int> postClassDelayMinutes,
      Value<bool> eveningSummaryEnabled,
      Value<int> eveningSummaryMinutes,
      Value<bool> criticalAlertEnabled,
      Value<bool> lowHeadroomWarningEnabled,
      Value<String> themeMode,
      Value<bool> onboardingCompleted,
    });

class $$AppSettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableFilterComposer({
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

  ColumnFilters<int> get activeSemesterId => $composableBuilder(
    column: $table.activeSemesterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get latePolicy => $composableBuilder(
    column: $table.latePolicy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dutyLeavePolicy => $composableBuilder(
    column: $table.dutyLeavePolicy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicalLeavePolicy => $composableBuilder(
    column: $table.medicalLeavePolicy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get preClassReminderMinutes => $composableBuilder(
    column: $table.preClassReminderMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get postClassPromptEnabled => $composableBuilder(
    column: $table.postClassPromptEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get postClassDelayMinutes => $composableBuilder(
    column: $table.postClassDelayMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eveningSummaryEnabled => $composableBuilder(
    column: $table.eveningSummaryEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eveningSummaryMinutes => $composableBuilder(
    column: $table.eveningSummaryMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get criticalAlertEnabled => $composableBuilder(
    column: $table.criticalAlertEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get lowHeadroomWarningEnabled => $composableBuilder(
    column: $table.lowHeadroomWarningEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableOrderingComposer({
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

  ColumnOrderings<int> get activeSemesterId => $composableBuilder(
    column: $table.activeSemesterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get latePolicy => $composableBuilder(
    column: $table.latePolicy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dutyLeavePolicy => $composableBuilder(
    column: $table.dutyLeavePolicy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicalLeavePolicy => $composableBuilder(
    column: $table.medicalLeavePolicy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get preClassReminderMinutes => $composableBuilder(
    column: $table.preClassReminderMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get postClassPromptEnabled => $composableBuilder(
    column: $table.postClassPromptEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get postClassDelayMinutes => $composableBuilder(
    column: $table.postClassDelayMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eveningSummaryEnabled => $composableBuilder(
    column: $table.eveningSummaryEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eveningSummaryMinutes => $composableBuilder(
    column: $table.eveningSummaryMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get criticalAlertEnabled => $composableBuilder(
    column: $table.criticalAlertEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get lowHeadroomWarningEnabled => $composableBuilder(
    column: $table.lowHeadroomWarningEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get activeSemesterId => $composableBuilder(
    column: $table.activeSemesterId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get latePolicy => $composableBuilder(
    column: $table.latePolicy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dutyLeavePolicy => $composableBuilder(
    column: $table.dutyLeavePolicy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get medicalLeavePolicy => $composableBuilder(
    column: $table.medicalLeavePolicy,
    builder: (column) => column,
  );

  GeneratedColumn<int> get preClassReminderMinutes => $composableBuilder(
    column: $table.preClassReminderMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get postClassPromptEnabled => $composableBuilder(
    column: $table.postClassPromptEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get postClassDelayMinutes => $composableBuilder(
    column: $table.postClassDelayMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eveningSummaryEnabled => $composableBuilder(
    column: $table.eveningSummaryEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get eveningSummaryMinutes => $composableBuilder(
    column: $table.eveningSummaryMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get criticalAlertEnabled => $composableBuilder(
    column: $table.criticalAlertEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get lowHeadroomWarningEnabled => $composableBuilder(
    column: $table.lowHeadroomWarningEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTableTable,
          AppSettingsTableData,
          $$AppSettingsTableTableFilterComposer,
          $$AppSettingsTableTableOrderingComposer,
          $$AppSettingsTableTableAnnotationComposer,
          $$AppSettingsTableTableCreateCompanionBuilder,
          $$AppSettingsTableTableUpdateCompanionBuilder,
          (
            AppSettingsTableData,
            BaseReferences<
              _$AppDatabase,
              $AppSettingsTableTable,
              AppSettingsTableData
            >,
          ),
          AppSettingsTableData,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableTableManager(
    _$AppDatabase db,
    $AppSettingsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> activeSemesterId = const Value.absent(),
                Value<String> latePolicy = const Value.absent(),
                Value<String> dutyLeavePolicy = const Value.absent(),
                Value<String> medicalLeavePolicy = const Value.absent(),
                Value<int> preClassReminderMinutes = const Value.absent(),
                Value<bool> postClassPromptEnabled = const Value.absent(),
                Value<int> postClassDelayMinutes = const Value.absent(),
                Value<bool> eveningSummaryEnabled = const Value.absent(),
                Value<int> eveningSummaryMinutes = const Value.absent(),
                Value<bool> criticalAlertEnabled = const Value.absent(),
                Value<bool> lowHeadroomWarningEnabled = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
              }) => AppSettingsTableCompanion(
                id: id,
                activeSemesterId: activeSemesterId,
                latePolicy: latePolicy,
                dutyLeavePolicy: dutyLeavePolicy,
                medicalLeavePolicy: medicalLeavePolicy,
                preClassReminderMinutes: preClassReminderMinutes,
                postClassPromptEnabled: postClassPromptEnabled,
                postClassDelayMinutes: postClassDelayMinutes,
                eveningSummaryEnabled: eveningSummaryEnabled,
                eveningSummaryMinutes: eveningSummaryMinutes,
                criticalAlertEnabled: criticalAlertEnabled,
                lowHeadroomWarningEnabled: lowHeadroomWarningEnabled,
                themeMode: themeMode,
                onboardingCompleted: onboardingCompleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> activeSemesterId = const Value.absent(),
                Value<String> latePolicy = const Value.absent(),
                Value<String> dutyLeavePolicy = const Value.absent(),
                Value<String> medicalLeavePolicy = const Value.absent(),
                Value<int> preClassReminderMinutes = const Value.absent(),
                Value<bool> postClassPromptEnabled = const Value.absent(),
                Value<int> postClassDelayMinutes = const Value.absent(),
                Value<bool> eveningSummaryEnabled = const Value.absent(),
                Value<int> eveningSummaryMinutes = const Value.absent(),
                Value<bool> criticalAlertEnabled = const Value.absent(),
                Value<bool> lowHeadroomWarningEnabled = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
              }) => AppSettingsTableCompanion.insert(
                id: id,
                activeSemesterId: activeSemesterId,
                latePolicy: latePolicy,
                dutyLeavePolicy: dutyLeavePolicy,
                medicalLeavePolicy: medicalLeavePolicy,
                preClassReminderMinutes: preClassReminderMinutes,
                postClassPromptEnabled: postClassPromptEnabled,
                postClassDelayMinutes: postClassDelayMinutes,
                eveningSummaryEnabled: eveningSummaryEnabled,
                eveningSummaryMinutes: eveningSummaryMinutes,
                criticalAlertEnabled: criticalAlertEnabled,
                lowHeadroomWarningEnabled: lowHeadroomWarningEnabled,
                themeMode: themeMode,
                onboardingCompleted: onboardingCompleted,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTableTable,
      AppSettingsTableData,
      $$AppSettingsTableTableFilterComposer,
      $$AppSettingsTableTableOrderingComposer,
      $$AppSettingsTableTableAnnotationComposer,
      $$AppSettingsTableTableCreateCompanionBuilder,
      $$AppSettingsTableTableUpdateCompanionBuilder,
      (
        AppSettingsTableData,
        BaseReferences<
          _$AppDatabase,
          $AppSettingsTableTable,
          AppSettingsTableData
        >,
      ),
      AppSettingsTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SemestersTableTableManager get semesters =>
      $$SemestersTableTableManager(_db, _db.semesters);
  $$SubjectsTableTableManager get subjects =>
      $$SubjectsTableTableManager(_db, _db.subjects);
  $$TimetableSlotsTableTableManager get timetableSlots =>
      $$TimetableSlotsTableTableManager(_db, _db.timetableSlots);
  $$HolidaysTableTableManager get holidays =>
      $$HolidaysTableTableManager(_db, _db.holidays);
  $$LeaveLogsTableTableManager get leaveLogs =>
      $$LeaveLogsTableTableManager(_db, _db.leaveLogs);
  $$ClassSessionsTableTableManager get classSessions =>
      $$ClassSessionsTableTableManager(_db, _db.classSessions);
  $$PlannerItemsTableTableManager get plannerItems =>
      $$PlannerItemsTableTableManager(_db, _db.plannerItems);
  $$InternalMarksTableTableManager get internalMarks =>
      $$InternalMarksTableTableManager(_db, _db.internalMarks);
  $$GradeScalesTableTableManager get gradeScales =>
      $$GradeScalesTableTableManager(_db, _db.gradeScales);
  $$GradeScaleEntriesTableTableManager get gradeScaleEntries =>
      $$GradeScaleEntriesTableTableManager(_db, _db.gradeScaleEntries);
  $$PastSemestersTableTableManager get pastSemesters =>
      $$PastSemestersTableTableManager(_db, _db.pastSemesters);
  $$SubjectGradesTableTableManager get subjectGrades =>
      $$SubjectGradesTableTableManager(_db, _db.subjectGrades);
  $$AppSettingsTableTableTableManager get appSettingsTable =>
      $$AppSettingsTableTableTableManager(_db, _db.appSettingsTable);
}
