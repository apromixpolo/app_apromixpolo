// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class Routine extends Table with TableInfo<Routine, RoutineData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Routine(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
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
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (priority BETWEEN 1 AND 3)',
  );
  static const VerificationMeta _weekdaysMeta = const VerificationMeta(
    'weekdays',
  );
  late final GeneratedColumn<String> weekdays = GeneratedColumn<String>(
    'weekdays',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _minimumVersionMeta = const VerificationMeta(
    'minimumVersion',
  );
  late final GeneratedColumn<String> minimumVersion = GeneratedColumn<String>(
    'minimum_version',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _autoStartMeta = const VerificationMeta(
    'autoStart',
  );
  late final GeneratedColumn<int> autoStart = GeneratedColumn<int>(
    'auto_start',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (auto_start IN (0, 1))',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  late final GeneratedColumn<int> isActive = GeneratedColumn<int>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (is_active IN (0, 1))',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT (datetime(\'now\', \'localtime\'))',
    defaultValue: const CustomExpression('datetime(\'now\', \'localtime\')'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    reason,
    priority,
    weekdays,
    time,
    minimumVersion,
    autoStart,
    isActive,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routine';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoutineData> instance, {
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
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    if (data.containsKey('weekdays')) {
      context.handle(
        _weekdaysMeta,
        weekdays.isAcceptableOrUnknown(data['weekdays']!, _weekdaysMeta),
      );
    } else if (isInserting) {
      context.missing(_weekdaysMeta);
    }
    if (data.containsKey('time')) {
      context.handle(
        _timeMeta,
        time.isAcceptableOrUnknown(data['time']!, _timeMeta),
      );
    }
    if (data.containsKey('minimum_version')) {
      context.handle(
        _minimumVersionMeta,
        minimumVersion.isAcceptableOrUnknown(
          data['minimum_version']!,
          _minimumVersionMeta,
        ),
      );
    }
    if (data.containsKey('auto_start')) {
      context.handle(
        _autoStartMeta,
        autoStart.isAcceptableOrUnknown(data['auto_start']!, _autoStartMeta),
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
  RoutineData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoutineData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
      weekdays: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weekdays'],
      )!,
      time: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time'],
      ),
      minimumVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}minimum_version'],
      ),
      autoStart: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}auto_start'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  Routine createAlias(String alias) {
    return Routine(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK(auto_start = 0 OR time IS NOT NULL)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class RoutineData extends DataClass implements Insertable<RoutineData> {
  final int id;
  final String name;
  final String? reason;
  final int priority;
  final String weekdays;

  /// '1,3,5' (1 = Monday)
  final String? time;

  /// 'HH:MM'
  final String? minimumVersion;
  final int autoStart;
  final int isActive;
  final String createdAt;
  const RoutineData({
    required this.id,
    required this.name,
    this.reason,
    required this.priority,
    required this.weekdays,
    this.time,
    this.minimumVersion,
    required this.autoStart,
    required this.isActive,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['priority'] = Variable<int>(priority);
    map['weekdays'] = Variable<String>(weekdays);
    if (!nullToAbsent || time != null) {
      map['time'] = Variable<String>(time);
    }
    if (!nullToAbsent || minimumVersion != null) {
      map['minimum_version'] = Variable<String>(minimumVersion);
    }
    map['auto_start'] = Variable<int>(autoStart);
    map['is_active'] = Variable<int>(isActive);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  RoutineCompanion toCompanion(bool nullToAbsent) {
    return RoutineCompanion(
      id: Value(id),
      name: Value(name),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      priority: Value(priority),
      weekdays: Value(weekdays),
      time: time == null && nullToAbsent ? const Value.absent() : Value(time),
      minimumVersion: minimumVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(minimumVersion),
      autoStart: Value(autoStart),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
    );
  }

  factory RoutineData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoutineData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      reason: serializer.fromJson<String?>(json['reason']),
      priority: serializer.fromJson<int>(json['priority']),
      weekdays: serializer.fromJson<String>(json['weekdays']),
      time: serializer.fromJson<String?>(json['time']),
      minimumVersion: serializer.fromJson<String?>(json['minimum_version']),
      autoStart: serializer.fromJson<int>(json['auto_start']),
      isActive: serializer.fromJson<int>(json['is_active']),
      createdAt: serializer.fromJson<String>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'reason': serializer.toJson<String?>(reason),
      'priority': serializer.toJson<int>(priority),
      'weekdays': serializer.toJson<String>(weekdays),
      'time': serializer.toJson<String?>(time),
      'minimum_version': serializer.toJson<String?>(minimumVersion),
      'auto_start': serializer.toJson<int>(autoStart),
      'is_active': serializer.toJson<int>(isActive),
      'created_at': serializer.toJson<String>(createdAt),
    };
  }

  RoutineData copyWith({
    int? id,
    String? name,
    Value<String?> reason = const Value.absent(),
    int? priority,
    String? weekdays,
    Value<String?> time = const Value.absent(),
    Value<String?> minimumVersion = const Value.absent(),
    int? autoStart,
    int? isActive,
    String? createdAt,
  }) => RoutineData(
    id: id ?? this.id,
    name: name ?? this.name,
    reason: reason.present ? reason.value : this.reason,
    priority: priority ?? this.priority,
    weekdays: weekdays ?? this.weekdays,
    time: time.present ? time.value : this.time,
    minimumVersion: minimumVersion.present
        ? minimumVersion.value
        : this.minimumVersion,
    autoStart: autoStart ?? this.autoStart,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
  );
  RoutineData copyWithCompanion(RoutineCompanion data) {
    return RoutineData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      reason: data.reason.present ? data.reason.value : this.reason,
      priority: data.priority.present ? data.priority.value : this.priority,
      weekdays: data.weekdays.present ? data.weekdays.value : this.weekdays,
      time: data.time.present ? data.time.value : this.time,
      minimumVersion: data.minimumVersion.present
          ? data.minimumVersion.value
          : this.minimumVersion,
      autoStart: data.autoStart.present ? data.autoStart.value : this.autoStart,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoutineData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('reason: $reason, ')
          ..write('priority: $priority, ')
          ..write('weekdays: $weekdays, ')
          ..write('time: $time, ')
          ..write('minimumVersion: $minimumVersion, ')
          ..write('autoStart: $autoStart, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    reason,
    priority,
    weekdays,
    time,
    minimumVersion,
    autoStart,
    isActive,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoutineData &&
          other.id == this.id &&
          other.name == this.name &&
          other.reason == this.reason &&
          other.priority == this.priority &&
          other.weekdays == this.weekdays &&
          other.time == this.time &&
          other.minimumVersion == this.minimumVersion &&
          other.autoStart == this.autoStart &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt);
}

class RoutineCompanion extends UpdateCompanion<RoutineData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> reason;
  final Value<int> priority;
  final Value<String> weekdays;
  final Value<String?> time;
  final Value<String?> minimumVersion;
  final Value<int> autoStart;
  final Value<int> isActive;
  final Value<String> createdAt;
  const RoutineCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.reason = const Value.absent(),
    this.priority = const Value.absent(),
    this.weekdays = const Value.absent(),
    this.time = const Value.absent(),
    this.minimumVersion = const Value.absent(),
    this.autoStart = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  RoutineCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.reason = const Value.absent(),
    required int priority,
    required String weekdays,
    this.time = const Value.absent(),
    this.minimumVersion = const Value.absent(),
    this.autoStart = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       priority = Value(priority),
       weekdays = Value(weekdays);
  static Insertable<RoutineData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? reason,
    Expression<int>? priority,
    Expression<String>? weekdays,
    Expression<String>? time,
    Expression<String>? minimumVersion,
    Expression<int>? autoStart,
    Expression<int>? isActive,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (reason != null) 'reason': reason,
      if (priority != null) 'priority': priority,
      if (weekdays != null) 'weekdays': weekdays,
      if (time != null) 'time': time,
      if (minimumVersion != null) 'minimum_version': minimumVersion,
      if (autoStart != null) 'auto_start': autoStart,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  RoutineCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? reason,
    Value<int>? priority,
    Value<String>? weekdays,
    Value<String?>? time,
    Value<String?>? minimumVersion,
    Value<int>? autoStart,
    Value<int>? isActive,
    Value<String>? createdAt,
  }) {
    return RoutineCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      reason: reason ?? this.reason,
      priority: priority ?? this.priority,
      weekdays: weekdays ?? this.weekdays,
      time: time ?? this.time,
      minimumVersion: minimumVersion ?? this.minimumVersion,
      autoStart: autoStart ?? this.autoStart,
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
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (weekdays.present) {
      map['weekdays'] = Variable<String>(weekdays.value);
    }
    if (time.present) {
      map['time'] = Variable<String>(time.value);
    }
    if (minimumVersion.present) {
      map['minimum_version'] = Variable<String>(minimumVersion.value);
    }
    if (autoStart.present) {
      map['auto_start'] = Variable<int>(autoStart.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<int>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutineCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('reason: $reason, ')
          ..write('priority: $priority, ')
          ..write('weekdays: $weekdays, ')
          ..write('time: $time, ')
          ..write('minimumVersion: $minimumVersion, ')
          ..write('autoStart: $autoStart, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class Subtask extends Table with TableInfo<Subtask, SubtaskData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Subtask(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _routineIdMeta = const VerificationMeta(
    'routineId',
  );
  late final GeneratedColumn<int> routineId = GeneratedColumn<int>(
    'routine_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES routine(id)ON DELETE CASCADE',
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
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [id, routineId, name, position];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subtask';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubtaskData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('routine_id')) {
      context.handle(
        _routineIdMeta,
        routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta),
      );
    } else if (isInserting) {
      context.missing(_routineIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubtaskData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubtaskData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      routineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}routine_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  Subtask createAlias(String alias) {
    return Subtask(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class SubtaskData extends DataClass implements Insertable<SubtaskData> {
  final int id;
  final int routineId;
  final String name;
  final int position;
  const SubtaskData({
    required this.id,
    required this.routineId,
    required this.name,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['routine_id'] = Variable<int>(routineId);
    map['name'] = Variable<String>(name);
    map['position'] = Variable<int>(position);
    return map;
  }

  SubtaskCompanion toCompanion(bool nullToAbsent) {
    return SubtaskCompanion(
      id: Value(id),
      routineId: Value(routineId),
      name: Value(name),
      position: Value(position),
    );
  }

  factory SubtaskData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubtaskData(
      id: serializer.fromJson<int>(json['id']),
      routineId: serializer.fromJson<int>(json['routine_id']),
      name: serializer.fromJson<String>(json['name']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'routine_id': serializer.toJson<int>(routineId),
      'name': serializer.toJson<String>(name),
      'position': serializer.toJson<int>(position),
    };
  }

  SubtaskData copyWith({
    int? id,
    int? routineId,
    String? name,
    int? position,
  }) => SubtaskData(
    id: id ?? this.id,
    routineId: routineId ?? this.routineId,
    name: name ?? this.name,
    position: position ?? this.position,
  );
  SubtaskData copyWithCompanion(SubtaskCompanion data) {
    return SubtaskData(
      id: data.id.present ? data.id.value : this.id,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      name: data.name.present ? data.name.value : this.name,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubtaskData(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('name: $name, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, routineId, name, position);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubtaskData &&
          other.id == this.id &&
          other.routineId == this.routineId &&
          other.name == this.name &&
          other.position == this.position);
}

class SubtaskCompanion extends UpdateCompanion<SubtaskData> {
  final Value<int> id;
  final Value<int> routineId;
  final Value<String> name;
  final Value<int> position;
  const SubtaskCompanion({
    this.id = const Value.absent(),
    this.routineId = const Value.absent(),
    this.name = const Value.absent(),
    this.position = const Value.absent(),
  });
  SubtaskCompanion.insert({
    this.id = const Value.absent(),
    required int routineId,
    required String name,
    required int position,
  }) : routineId = Value(routineId),
       name = Value(name),
       position = Value(position);
  static Insertable<SubtaskData> custom({
    Expression<int>? id,
    Expression<int>? routineId,
    Expression<String>? name,
    Expression<int>? position,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (routineId != null) 'routine_id': routineId,
      if (name != null) 'name': name,
      if (position != null) 'position': position,
    });
  }

  SubtaskCompanion copyWith({
    Value<int>? id,
    Value<int>? routineId,
    Value<String>? name,
    Value<int>? position,
  }) {
    return SubtaskCompanion(
      id: id ?? this.id,
      routineId: routineId ?? this.routineId,
      name: name ?? this.name,
      position: position ?? this.position,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<int>(routineId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubtaskCompanion(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('name: $name, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }
}

class RoutineLog extends Table with TableInfo<RoutineLog, RoutineLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  RoutineLog(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _routineIdMeta = const VerificationMeta(
    'routineId',
  );
  late final GeneratedColumn<int> routineId = GeneratedColumn<int>(
    'routine_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES routine(id)',
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT \'pending\' CHECK (status IN (\'pending\', \'done\', \'minimum\', \'missed\'))',
    defaultValue: const CustomExpression('\'pending\''),
  );
  static const VerificationMeta _emotionMeta = const VerificationMeta(
    'emotion',
  );
  late final GeneratedColumn<String> emotion = GeneratedColumn<String>(
    'emotion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    routineId,
    date,
    status,
    emotion,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routine_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoutineLogData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('routine_id')) {
      context.handle(
        _routineIdMeta,
        routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta),
      );
    } else if (isInserting) {
      context.missing(_routineIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('emotion')) {
      context.handle(
        _emotionMeta,
        emotion.isAcceptableOrUnknown(data['emotion']!, _emotionMeta),
      );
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {routineId, date},
  ];
  @override
  RoutineLogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoutineLogData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      routineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}routine_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      emotion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emotion'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  RoutineLog createAlias(String alias) {
    return RoutineLog(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE(routine_id, date)'];
  @override
  bool get dontWriteConstraints => true;
}

class RoutineLogData extends DataClass implements Insertable<RoutineLogData> {
  final int id;
  final int routineId;
  final String date;
  final String status;
  final String? emotion;
  final String? note;
  const RoutineLogData({
    required this.id,
    required this.routineId,
    required this.date,
    required this.status,
    this.emotion,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['routine_id'] = Variable<int>(routineId);
    map['date'] = Variable<String>(date);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || emotion != null) {
      map['emotion'] = Variable<String>(emotion);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  RoutineLogCompanion toCompanion(bool nullToAbsent) {
    return RoutineLogCompanion(
      id: Value(id),
      routineId: Value(routineId),
      date: Value(date),
      status: Value(status),
      emotion: emotion == null && nullToAbsent
          ? const Value.absent()
          : Value(emotion),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory RoutineLogData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoutineLogData(
      id: serializer.fromJson<int>(json['id']),
      routineId: serializer.fromJson<int>(json['routine_id']),
      date: serializer.fromJson<String>(json['date']),
      status: serializer.fromJson<String>(json['status']),
      emotion: serializer.fromJson<String?>(json['emotion']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'routine_id': serializer.toJson<int>(routineId),
      'date': serializer.toJson<String>(date),
      'status': serializer.toJson<String>(status),
      'emotion': serializer.toJson<String?>(emotion),
      'note': serializer.toJson<String?>(note),
    };
  }

  RoutineLogData copyWith({
    int? id,
    int? routineId,
    String? date,
    String? status,
    Value<String?> emotion = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => RoutineLogData(
    id: id ?? this.id,
    routineId: routineId ?? this.routineId,
    date: date ?? this.date,
    status: status ?? this.status,
    emotion: emotion.present ? emotion.value : this.emotion,
    note: note.present ? note.value : this.note,
  );
  RoutineLogData copyWithCompanion(RoutineLogCompanion data) {
    return RoutineLogData(
      id: data.id.present ? data.id.value : this.id,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      date: data.date.present ? data.date.value : this.date,
      status: data.status.present ? data.status.value : this.status,
      emotion: data.emotion.present ? data.emotion.value : this.emotion,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoutineLogData(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('date: $date, ')
          ..write('status: $status, ')
          ..write('emotion: $emotion, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, routineId, date, status, emotion, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoutineLogData &&
          other.id == this.id &&
          other.routineId == this.routineId &&
          other.date == this.date &&
          other.status == this.status &&
          other.emotion == this.emotion &&
          other.note == this.note);
}

class RoutineLogCompanion extends UpdateCompanion<RoutineLogData> {
  final Value<int> id;
  final Value<int> routineId;
  final Value<String> date;
  final Value<String> status;
  final Value<String?> emotion;
  final Value<String?> note;
  const RoutineLogCompanion({
    this.id = const Value.absent(),
    this.routineId = const Value.absent(),
    this.date = const Value.absent(),
    this.status = const Value.absent(),
    this.emotion = const Value.absent(),
    this.note = const Value.absent(),
  });
  RoutineLogCompanion.insert({
    this.id = const Value.absent(),
    required int routineId,
    required String date,
    this.status = const Value.absent(),
    this.emotion = const Value.absent(),
    this.note = const Value.absent(),
  }) : routineId = Value(routineId),
       date = Value(date);
  static Insertable<RoutineLogData> custom({
    Expression<int>? id,
    Expression<int>? routineId,
    Expression<String>? date,
    Expression<String>? status,
    Expression<String>? emotion,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (routineId != null) 'routine_id': routineId,
      if (date != null) 'date': date,
      if (status != null) 'status': status,
      if (emotion != null) 'emotion': emotion,
      if (note != null) 'note': note,
    });
  }

  RoutineLogCompanion copyWith({
    Value<int>? id,
    Value<int>? routineId,
    Value<String>? date,
    Value<String>? status,
    Value<String?>? emotion,
    Value<String?>? note,
  }) {
    return RoutineLogCompanion(
      id: id ?? this.id,
      routineId: routineId ?? this.routineId,
      date: date ?? this.date,
      status: status ?? this.status,
      emotion: emotion ?? this.emotion,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<int>(routineId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (emotion.present) {
      map['emotion'] = Variable<String>(emotion.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutineLogCompanion(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('date: $date, ')
          ..write('status: $status, ')
          ..write('emotion: $emotion, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class RoutineLogSubtask extends Table
    with TableInfo<RoutineLogSubtask, RoutineLogSubtaskData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  RoutineLogSubtask(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _routineLogIdMeta = const VerificationMeta(
    'routineLogId',
  );
  late final GeneratedColumn<int> routineLogId = GeneratedColumn<int>(
    'routine_log_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES routine_log(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _subtaskIdMeta = const VerificationMeta(
    'subtaskId',
  );
  late final GeneratedColumn<int> subtaskId = GeneratedColumn<int>(
    'subtask_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES subtask(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  late final GeneratedColumn<int> completed = GeneratedColumn<int>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (completed IN (0, 1))',
    defaultValue: const CustomExpression('0'),
  );
  @override
  List<GeneratedColumn> get $columns => [routineLogId, subtaskId, completed];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routine_log_subtask';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoutineLogSubtaskData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('routine_log_id')) {
      context.handle(
        _routineLogIdMeta,
        routineLogId.isAcceptableOrUnknown(
          data['routine_log_id']!,
          _routineLogIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_routineLogIdMeta);
    }
    if (data.containsKey('subtask_id')) {
      context.handle(
        _subtaskIdMeta,
        subtaskId.isAcceptableOrUnknown(data['subtask_id']!, _subtaskIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subtaskIdMeta);
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {routineLogId, subtaskId};
  @override
  RoutineLogSubtaskData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoutineLogSubtaskData(
      routineLogId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}routine_log_id'],
      )!,
      subtaskId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtask_id'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed'],
      )!,
    );
  }

  @override
  RoutineLogSubtask createAlias(String alias) {
    return RoutineLogSubtask(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY(routine_log_id, subtask_id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class RoutineLogSubtaskData extends DataClass
    implements Insertable<RoutineLogSubtaskData> {
  final int routineLogId;
  final int subtaskId;
  final int completed;
  const RoutineLogSubtaskData({
    required this.routineLogId,
    required this.subtaskId,
    required this.completed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['routine_log_id'] = Variable<int>(routineLogId);
    map['subtask_id'] = Variable<int>(subtaskId);
    map['completed'] = Variable<int>(completed);
    return map;
  }

  RoutineLogSubtaskCompanion toCompanion(bool nullToAbsent) {
    return RoutineLogSubtaskCompanion(
      routineLogId: Value(routineLogId),
      subtaskId: Value(subtaskId),
      completed: Value(completed),
    );
  }

  factory RoutineLogSubtaskData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoutineLogSubtaskData(
      routineLogId: serializer.fromJson<int>(json['routine_log_id']),
      subtaskId: serializer.fromJson<int>(json['subtask_id']),
      completed: serializer.fromJson<int>(json['completed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'routine_log_id': serializer.toJson<int>(routineLogId),
      'subtask_id': serializer.toJson<int>(subtaskId),
      'completed': serializer.toJson<int>(completed),
    };
  }

  RoutineLogSubtaskData copyWith({
    int? routineLogId,
    int? subtaskId,
    int? completed,
  }) => RoutineLogSubtaskData(
    routineLogId: routineLogId ?? this.routineLogId,
    subtaskId: subtaskId ?? this.subtaskId,
    completed: completed ?? this.completed,
  );
  RoutineLogSubtaskData copyWithCompanion(RoutineLogSubtaskCompanion data) {
    return RoutineLogSubtaskData(
      routineLogId: data.routineLogId.present
          ? data.routineLogId.value
          : this.routineLogId,
      subtaskId: data.subtaskId.present ? data.subtaskId.value : this.subtaskId,
      completed: data.completed.present ? data.completed.value : this.completed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoutineLogSubtaskData(')
          ..write('routineLogId: $routineLogId, ')
          ..write('subtaskId: $subtaskId, ')
          ..write('completed: $completed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(routineLogId, subtaskId, completed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoutineLogSubtaskData &&
          other.routineLogId == this.routineLogId &&
          other.subtaskId == this.subtaskId &&
          other.completed == this.completed);
}

class RoutineLogSubtaskCompanion
    extends UpdateCompanion<RoutineLogSubtaskData> {
  final Value<int> routineLogId;
  final Value<int> subtaskId;
  final Value<int> completed;
  final Value<int> rowid;
  const RoutineLogSubtaskCompanion({
    this.routineLogId = const Value.absent(),
    this.subtaskId = const Value.absent(),
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoutineLogSubtaskCompanion.insert({
    required int routineLogId,
    required int subtaskId,
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : routineLogId = Value(routineLogId),
       subtaskId = Value(subtaskId);
  static Insertable<RoutineLogSubtaskData> custom({
    Expression<int>? routineLogId,
    Expression<int>? subtaskId,
    Expression<int>? completed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (routineLogId != null) 'routine_log_id': routineLogId,
      if (subtaskId != null) 'subtask_id': subtaskId,
      if (completed != null) 'completed': completed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoutineLogSubtaskCompanion copyWith({
    Value<int>? routineLogId,
    Value<int>? subtaskId,
    Value<int>? completed,
    Value<int>? rowid,
  }) {
    return RoutineLogSubtaskCompanion(
      routineLogId: routineLogId ?? this.routineLogId,
      subtaskId: subtaskId ?? this.subtaskId,
      completed: completed ?? this.completed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (routineLogId.present) {
      map['routine_log_id'] = Variable<int>(routineLogId.value);
    }
    if (subtaskId.present) {
      map['subtask_id'] = Variable<int>(subtaskId.value);
    }
    if (completed.present) {
      map['completed'] = Variable<int>(completed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutineLogSubtaskCompanion(')
          ..write('routineLogId: $routineLogId, ')
          ..write('subtaskId: $subtaskId, ')
          ..write('completed: $completed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class App extends Table with TableInfo<App, AppData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  App(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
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
  static const VerificationMeta _packageNameMeta = const VerificationMeta(
    'packageName',
  );
  late final GeneratedColumn<String> packageName = GeneratedColumn<String>(
    'package_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL UNIQUE',
  );
  static const VerificationMeta _isBlacklistedMeta = const VerificationMeta(
    'isBlacklisted',
  );
  late final GeneratedColumn<int> isBlacklisted = GeneratedColumn<int>(
    'is_blacklisted',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (is_blacklisted IN (0, 1))',
    defaultValue: const CustomExpression('0'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, packageName, isBlacklisted];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppData> instance, {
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
    if (data.containsKey('package_name')) {
      context.handle(
        _packageNameMeta,
        packageName.isAcceptableOrUnknown(
          data['package_name']!,
          _packageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageNameMeta);
    }
    if (data.containsKey('is_blacklisted')) {
      context.handle(
        _isBlacklistedMeta,
        isBlacklisted.isAcceptableOrUnknown(
          data['is_blacklisted']!,
          _isBlacklistedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      packageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name'],
      )!,
      isBlacklisted: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_blacklisted'],
      )!,
    );
  }

  @override
  App createAlias(String alias) {
    return App(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class AppData extends DataClass implements Insertable<AppData> {
  final int id;
  final String name;
  final String packageName;

  /// e.g. com.instagram.android
  final int isBlacklisted;
  const AppData({
    required this.id,
    required this.name,
    required this.packageName,
    required this.isBlacklisted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['package_name'] = Variable<String>(packageName);
    map['is_blacklisted'] = Variable<int>(isBlacklisted);
    return map;
  }

  AppCompanion toCompanion(bool nullToAbsent) {
    return AppCompanion(
      id: Value(id),
      name: Value(name),
      packageName: Value(packageName),
      isBlacklisted: Value(isBlacklisted),
    );
  }

  factory AppData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      packageName: serializer.fromJson<String>(json['package_name']),
      isBlacklisted: serializer.fromJson<int>(json['is_blacklisted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'package_name': serializer.toJson<String>(packageName),
      'is_blacklisted': serializer.toJson<int>(isBlacklisted),
    };
  }

  AppData copyWith({
    int? id,
    String? name,
    String? packageName,
    int? isBlacklisted,
  }) => AppData(
    id: id ?? this.id,
    name: name ?? this.name,
    packageName: packageName ?? this.packageName,
    isBlacklisted: isBlacklisted ?? this.isBlacklisted,
  );
  AppData copyWithCompanion(AppCompanion data) {
    return AppData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      packageName: data.packageName.present
          ? data.packageName.value
          : this.packageName,
      isBlacklisted: data.isBlacklisted.present
          ? data.isBlacklisted.value
          : this.isBlacklisted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('packageName: $packageName, ')
          ..write('isBlacklisted: $isBlacklisted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, packageName, isBlacklisted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppData &&
          other.id == this.id &&
          other.name == this.name &&
          other.packageName == this.packageName &&
          other.isBlacklisted == this.isBlacklisted);
}

class AppCompanion extends UpdateCompanion<AppData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> packageName;
  final Value<int> isBlacklisted;
  const AppCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.packageName = const Value.absent(),
    this.isBlacklisted = const Value.absent(),
  });
  AppCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String packageName,
    this.isBlacklisted = const Value.absent(),
  }) : name = Value(name),
       packageName = Value(packageName);
  static Insertable<AppData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? packageName,
    Expression<int>? isBlacklisted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (packageName != null) 'package_name': packageName,
      if (isBlacklisted != null) 'is_blacklisted': isBlacklisted,
    });
  }

  AppCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? packageName,
    Value<int>? isBlacklisted,
  }) {
    return AppCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      packageName: packageName ?? this.packageName,
      isBlacklisted: isBlacklisted ?? this.isBlacklisted,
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
    if (packageName.present) {
      map['package_name'] = Variable<String>(packageName.value);
    }
    if (isBlacklisted.present) {
      map['is_blacklisted'] = Variable<int>(isBlacklisted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('packageName: $packageName, ')
          ..write('isBlacklisted: $isBlacklisted')
          ..write(')'))
        .toString();
  }
}

class RoutineApp extends Table with TableInfo<RoutineApp, RoutineAppData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  RoutineApp(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _routineIdMeta = const VerificationMeta(
    'routineId',
  );
  late final GeneratedColumn<int> routineId = GeneratedColumn<int>(
    'routine_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES routine(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _appIdMeta = const VerificationMeta('appId');
  late final GeneratedColumn<int> appId = GeneratedColumn<int>(
    'app_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES app(id)',
  );
  static const VerificationMeta _classificationMeta = const VerificationMeta(
    'classification',
  );
  late final GeneratedColumn<String> classification = GeneratedColumn<String>(
    'classification',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (classification IN (\'helps\', \'distracts\', \'exception\'))',
  );
  @override
  List<GeneratedColumn> get $columns => [routineId, appId, classification];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routine_app';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoutineAppData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('routine_id')) {
      context.handle(
        _routineIdMeta,
        routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta),
      );
    } else if (isInserting) {
      context.missing(_routineIdMeta);
    }
    if (data.containsKey('app_id')) {
      context.handle(
        _appIdMeta,
        appId.isAcceptableOrUnknown(data['app_id']!, _appIdMeta),
      );
    } else if (isInserting) {
      context.missing(_appIdMeta);
    }
    if (data.containsKey('classification')) {
      context.handle(
        _classificationMeta,
        classification.isAcceptableOrUnknown(
          data['classification']!,
          _classificationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_classificationMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {routineId, appId};
  @override
  RoutineAppData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoutineAppData(
      routineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}routine_id'],
      )!,
      appId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}app_id'],
      )!,
      classification: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}classification'],
      )!,
    );
  }

  @override
  RoutineApp createAlias(String alias) {
    return RoutineApp(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY(routine_id, app_id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class RoutineAppData extends DataClass implements Insertable<RoutineAppData> {
  final int routineId;
  final int appId;
  final String classification;
  const RoutineAppData({
    required this.routineId,
    required this.appId,
    required this.classification,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['routine_id'] = Variable<int>(routineId);
    map['app_id'] = Variable<int>(appId);
    map['classification'] = Variable<String>(classification);
    return map;
  }

  RoutineAppCompanion toCompanion(bool nullToAbsent) {
    return RoutineAppCompanion(
      routineId: Value(routineId),
      appId: Value(appId),
      classification: Value(classification),
    );
  }

  factory RoutineAppData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoutineAppData(
      routineId: serializer.fromJson<int>(json['routine_id']),
      appId: serializer.fromJson<int>(json['app_id']),
      classification: serializer.fromJson<String>(json['classification']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'routine_id': serializer.toJson<int>(routineId),
      'app_id': serializer.toJson<int>(appId),
      'classification': serializer.toJson<String>(classification),
    };
  }

  RoutineAppData copyWith({
    int? routineId,
    int? appId,
    String? classification,
  }) => RoutineAppData(
    routineId: routineId ?? this.routineId,
    appId: appId ?? this.appId,
    classification: classification ?? this.classification,
  );
  RoutineAppData copyWithCompanion(RoutineAppCompanion data) {
    return RoutineAppData(
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      appId: data.appId.present ? data.appId.value : this.appId,
      classification: data.classification.present
          ? data.classification.value
          : this.classification,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoutineAppData(')
          ..write('routineId: $routineId, ')
          ..write('appId: $appId, ')
          ..write('classification: $classification')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(routineId, appId, classification);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoutineAppData &&
          other.routineId == this.routineId &&
          other.appId == this.appId &&
          other.classification == this.classification);
}

class RoutineAppCompanion extends UpdateCompanion<RoutineAppData> {
  final Value<int> routineId;
  final Value<int> appId;
  final Value<String> classification;
  final Value<int> rowid;
  const RoutineAppCompanion({
    this.routineId = const Value.absent(),
    this.appId = const Value.absent(),
    this.classification = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoutineAppCompanion.insert({
    required int routineId,
    required int appId,
    required String classification,
    this.rowid = const Value.absent(),
  }) : routineId = Value(routineId),
       appId = Value(appId),
       classification = Value(classification);
  static Insertable<RoutineAppData> custom({
    Expression<int>? routineId,
    Expression<int>? appId,
    Expression<String>? classification,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (routineId != null) 'routine_id': routineId,
      if (appId != null) 'app_id': appId,
      if (classification != null) 'classification': classification,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoutineAppCompanion copyWith({
    Value<int>? routineId,
    Value<int>? appId,
    Value<String>? classification,
    Value<int>? rowid,
  }) {
    return RoutineAppCompanion(
      routineId: routineId ?? this.routineId,
      appId: appId ?? this.appId,
      classification: classification ?? this.classification,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (routineId.present) {
      map['routine_id'] = Variable<int>(routineId.value);
    }
    if (appId.present) {
      map['app_id'] = Variable<int>(appId.value);
    }
    if (classification.present) {
      map['classification'] = Variable<String>(classification.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutineAppCompanion(')
          ..write('routineId: $routineId, ')
          ..write('appId: $appId, ')
          ..write('classification: $classification, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class FocusSession extends Table
    with TableInfo<FocusSession, FocusSessionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  FocusSession(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _routineIdMeta = const VerificationMeta(
    'routineId',
  );
  late final GeneratedColumn<int> routineId = GeneratedColumn<int>(
    'routine_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES routine(id)',
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  late final GeneratedColumn<String> startedAt = GeneratedColumn<String>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  late final GeneratedColumn<String> endedAt = GeneratedColumn<String>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _plannedMinutesMeta = const VerificationMeta(
    'plannedMinutes',
  );
  late final GeneratedColumn<int> plannedMinutes = GeneratedColumn<int>(
    'planned_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (planned_minutes > 0)',
  );
  static const VerificationMeta _actualMinutesMeta = const VerificationMeta(
    'actualMinutes',
  );
  late final GeneratedColumn<int> actualMinutes = GeneratedColumn<int>(
    'actual_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (actual_minutes >= 0)',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT \'in_progress\' CHECK (status IN (\'in_progress\', \'completed\', \'interrupted\'))',
    defaultValue: const CustomExpression('\'in_progress\''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    routineId,
    startedAt,
    endedAt,
    plannedMinutes,
    actualMinutes,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'focus_session';
  @override
  VerificationContext validateIntegrity(
    Insertable<FocusSessionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('routine_id')) {
      context.handle(
        _routineIdMeta,
        routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('planned_minutes')) {
      context.handle(
        _plannedMinutesMeta,
        plannedMinutes.isAcceptableOrUnknown(
          data['planned_minutes']!,
          _plannedMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plannedMinutesMeta);
    }
    if (data.containsKey('actual_minutes')) {
      context.handle(
        _actualMinutesMeta,
        actualMinutes.isAcceptableOrUnknown(
          data['actual_minutes']!,
          _actualMinutesMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FocusSessionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FocusSessionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      routineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}routine_id'],
      ),
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ended_at'],
      ),
      plannedMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}planned_minutes'],
      )!,
      actualMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actual_minutes'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  FocusSession createAlias(String alias) {
    return FocusSession(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class FocusSessionData extends DataClass
    implements Insertable<FocusSessionData> {
  final int id;
  final int? routineId;

  /// NULL = free session
  final String startedAt;
  final String? endedAt;
  final int plannedMinutes;
  final int? actualMinutes;
  final String status;
  const FocusSessionData({
    required this.id,
    this.routineId,
    required this.startedAt,
    this.endedAt,
    required this.plannedMinutes,
    this.actualMinutes,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || routineId != null) {
      map['routine_id'] = Variable<int>(routineId);
    }
    map['started_at'] = Variable<String>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<String>(endedAt);
    }
    map['planned_minutes'] = Variable<int>(plannedMinutes);
    if (!nullToAbsent || actualMinutes != null) {
      map['actual_minutes'] = Variable<int>(actualMinutes);
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  FocusSessionCompanion toCompanion(bool nullToAbsent) {
    return FocusSessionCompanion(
      id: Value(id),
      routineId: routineId == null && nullToAbsent
          ? const Value.absent()
          : Value(routineId),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      plannedMinutes: Value(plannedMinutes),
      actualMinutes: actualMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(actualMinutes),
      status: Value(status),
    );
  }

  factory FocusSessionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FocusSessionData(
      id: serializer.fromJson<int>(json['id']),
      routineId: serializer.fromJson<int?>(json['routine_id']),
      startedAt: serializer.fromJson<String>(json['started_at']),
      endedAt: serializer.fromJson<String?>(json['ended_at']),
      plannedMinutes: serializer.fromJson<int>(json['planned_minutes']),
      actualMinutes: serializer.fromJson<int?>(json['actual_minutes']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'routine_id': serializer.toJson<int?>(routineId),
      'started_at': serializer.toJson<String>(startedAt),
      'ended_at': serializer.toJson<String?>(endedAt),
      'planned_minutes': serializer.toJson<int>(plannedMinutes),
      'actual_minutes': serializer.toJson<int?>(actualMinutes),
      'status': serializer.toJson<String>(status),
    };
  }

  FocusSessionData copyWith({
    int? id,
    Value<int?> routineId = const Value.absent(),
    String? startedAt,
    Value<String?> endedAt = const Value.absent(),
    int? plannedMinutes,
    Value<int?> actualMinutes = const Value.absent(),
    String? status,
  }) => FocusSessionData(
    id: id ?? this.id,
    routineId: routineId.present ? routineId.value : this.routineId,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    plannedMinutes: plannedMinutes ?? this.plannedMinutes,
    actualMinutes: actualMinutes.present
        ? actualMinutes.value
        : this.actualMinutes,
    status: status ?? this.status,
  );
  FocusSessionData copyWithCompanion(FocusSessionCompanion data) {
    return FocusSessionData(
      id: data.id.present ? data.id.value : this.id,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      plannedMinutes: data.plannedMinutes.present
          ? data.plannedMinutes.value
          : this.plannedMinutes,
      actualMinutes: data.actualMinutes.present
          ? data.actualMinutes.value
          : this.actualMinutes,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionData(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('plannedMinutes: $plannedMinutes, ')
          ..write('actualMinutes: $actualMinutes, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    routineId,
    startedAt,
    endedAt,
    plannedMinutes,
    actualMinutes,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FocusSessionData &&
          other.id == this.id &&
          other.routineId == this.routineId &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.plannedMinutes == this.plannedMinutes &&
          other.actualMinutes == this.actualMinutes &&
          other.status == this.status);
}

class FocusSessionCompanion extends UpdateCompanion<FocusSessionData> {
  final Value<int> id;
  final Value<int?> routineId;
  final Value<String> startedAt;
  final Value<String?> endedAt;
  final Value<int> plannedMinutes;
  final Value<int?> actualMinutes;
  final Value<String> status;
  const FocusSessionCompanion({
    this.id = const Value.absent(),
    this.routineId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.plannedMinutes = const Value.absent(),
    this.actualMinutes = const Value.absent(),
    this.status = const Value.absent(),
  });
  FocusSessionCompanion.insert({
    this.id = const Value.absent(),
    this.routineId = const Value.absent(),
    required String startedAt,
    this.endedAt = const Value.absent(),
    required int plannedMinutes,
    this.actualMinutes = const Value.absent(),
    this.status = const Value.absent(),
  }) : startedAt = Value(startedAt),
       plannedMinutes = Value(plannedMinutes);
  static Insertable<FocusSessionData> custom({
    Expression<int>? id,
    Expression<int>? routineId,
    Expression<String>? startedAt,
    Expression<String>? endedAt,
    Expression<int>? plannedMinutes,
    Expression<int>? actualMinutes,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (routineId != null) 'routine_id': routineId,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (plannedMinutes != null) 'planned_minutes': plannedMinutes,
      if (actualMinutes != null) 'actual_minutes': actualMinutes,
      if (status != null) 'status': status,
    });
  }

  FocusSessionCompanion copyWith({
    Value<int>? id,
    Value<int?>? routineId,
    Value<String>? startedAt,
    Value<String?>? endedAt,
    Value<int>? plannedMinutes,
    Value<int?>? actualMinutes,
    Value<String>? status,
  }) {
    return FocusSessionCompanion(
      id: id ?? this.id,
      routineId: routineId ?? this.routineId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      plannedMinutes: plannedMinutes ?? this.plannedMinutes,
      actualMinutes: actualMinutes ?? this.actualMinutes,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<int>(routineId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<String>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<String>(endedAt.value);
    }
    if (plannedMinutes.present) {
      map['planned_minutes'] = Variable<int>(plannedMinutes.value);
    }
    if (actualMinutes.present) {
      map['actual_minutes'] = Variable<int>(actualMinutes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionCompanion(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('plannedMinutes: $plannedMinutes, ')
          ..write('actualMinutes: $actualMinutes, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class FocusSessionApp extends Table
    with TableInfo<FocusSessionApp, FocusSessionAppData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  FocusSessionApp(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL REFERENCES focus_session(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _appIdMeta = const VerificationMeta('appId');
  late final GeneratedColumn<int> appId = GeneratedColumn<int>(
    'app_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES app(id)',
  );
  @override
  List<GeneratedColumn> get $columns => [sessionId, appId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'focus_session_app';
  @override
  VerificationContext validateIntegrity(
    Insertable<FocusSessionAppData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('app_id')) {
      context.handle(
        _appIdMeta,
        appId.isAcceptableOrUnknown(data['app_id']!, _appIdMeta),
      );
    } else if (isInserting) {
      context.missing(_appIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sessionId, appId};
  @override
  FocusSessionAppData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FocusSessionAppData(
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_id'],
      )!,
      appId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}app_id'],
      )!,
    );
  }

  @override
  FocusSessionApp createAlias(String alias) {
    return FocusSessionApp(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY(session_id, app_id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class FocusSessionAppData extends DataClass
    implements Insertable<FocusSessionAppData> {
  final int sessionId;
  final int appId;
  const FocusSessionAppData({required this.sessionId, required this.appId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['session_id'] = Variable<int>(sessionId);
    map['app_id'] = Variable<int>(appId);
    return map;
  }

  FocusSessionAppCompanion toCompanion(bool nullToAbsent) {
    return FocusSessionAppCompanion(
      sessionId: Value(sessionId),
      appId: Value(appId),
    );
  }

  factory FocusSessionAppData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FocusSessionAppData(
      sessionId: serializer.fromJson<int>(json['session_id']),
      appId: serializer.fromJson<int>(json['app_id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'session_id': serializer.toJson<int>(sessionId),
      'app_id': serializer.toJson<int>(appId),
    };
  }

  FocusSessionAppData copyWith({int? sessionId, int? appId}) =>
      FocusSessionAppData(
        sessionId: sessionId ?? this.sessionId,
        appId: appId ?? this.appId,
      );
  FocusSessionAppData copyWithCompanion(FocusSessionAppCompanion data) {
    return FocusSessionAppData(
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      appId: data.appId.present ? data.appId.value : this.appId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionAppData(')
          ..write('sessionId: $sessionId, ')
          ..write('appId: $appId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(sessionId, appId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FocusSessionAppData &&
          other.sessionId == this.sessionId &&
          other.appId == this.appId);
}

class FocusSessionAppCompanion extends UpdateCompanion<FocusSessionAppData> {
  final Value<int> sessionId;
  final Value<int> appId;
  final Value<int> rowid;
  const FocusSessionAppCompanion({
    this.sessionId = const Value.absent(),
    this.appId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FocusSessionAppCompanion.insert({
    required int sessionId,
    required int appId,
    this.rowid = const Value.absent(),
  }) : sessionId = Value(sessionId),
       appId = Value(appId);
  static Insertable<FocusSessionAppData> custom({
    Expression<int>? sessionId,
    Expression<int>? appId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sessionId != null) 'session_id': sessionId,
      if (appId != null) 'app_id': appId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FocusSessionAppCompanion copyWith({
    Value<int>? sessionId,
    Value<int>? appId,
    Value<int>? rowid,
  }) {
    return FocusSessionAppCompanion(
      sessionId: sessionId ?? this.sessionId,
      appId: appId ?? this.appId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (appId.present) {
      map['app_id'] = Variable<int>(appId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionAppCompanion(')
          ..write('sessionId: $sessionId, ')
          ..write('appId: $appId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Day extends Table with TableInfo<Day, DayData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Day(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT \'in_progress\' CHECK (status IN (\'in_progress\', \'done\', \'pending_challenge\', \'recovered\', \'lost\', \'no_routines\'))',
    defaultValue: const CustomExpression('\'in_progress\''),
  );
  static const VerificationMeta _rewardHourStartedAtMeta =
      const VerificationMeta('rewardHourStartedAt');
  late final GeneratedColumn<String> rewardHourStartedAt =
      GeneratedColumn<String>(
        'reward_hour_started_at',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  @override
  List<GeneratedColumn> get $columns => [date, status, rewardHourStartedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'day';
  @override
  VerificationContext validateIntegrity(
    Insertable<DayData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('reward_hour_started_at')) {
      context.handle(
        _rewardHourStartedAtMeta,
        rewardHourStartedAt.isAcceptableOrUnknown(
          data['reward_hour_started_at']!,
          _rewardHourStartedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {date};
  @override
  DayData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DayData(
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      rewardHourStartedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reward_hour_started_at'],
      ),
    );
  }

  @override
  Day createAlias(String alias) {
    return Day(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class DayData extends DataClass implements Insertable<DayData> {
  final String? date;
  final String status;
  final String? rewardHourStartedAt;
  const DayData({this.date, required this.status, this.rewardHourStartedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || date != null) {
      map['date'] = Variable<String>(date);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || rewardHourStartedAt != null) {
      map['reward_hour_started_at'] = Variable<String>(rewardHourStartedAt);
    }
    return map;
  }

  DayCompanion toCompanion(bool nullToAbsent) {
    return DayCompanion(
      date: date == null && nullToAbsent ? const Value.absent() : Value(date),
      status: Value(status),
      rewardHourStartedAt: rewardHourStartedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(rewardHourStartedAt),
    );
  }

  factory DayData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DayData(
      date: serializer.fromJson<String?>(json['date']),
      status: serializer.fromJson<String>(json['status']),
      rewardHourStartedAt: serializer.fromJson<String?>(
        json['reward_hour_started_at'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'date': serializer.toJson<String?>(date),
      'status': serializer.toJson<String>(status),
      'reward_hour_started_at': serializer.toJson<String?>(rewardHourStartedAt),
    };
  }

  DayData copyWith({
    Value<String?> date = const Value.absent(),
    String? status,
    Value<String?> rewardHourStartedAt = const Value.absent(),
  }) => DayData(
    date: date.present ? date.value : this.date,
    status: status ?? this.status,
    rewardHourStartedAt: rewardHourStartedAt.present
        ? rewardHourStartedAt.value
        : this.rewardHourStartedAt,
  );
  DayData copyWithCompanion(DayCompanion data) {
    return DayData(
      date: data.date.present ? data.date.value : this.date,
      status: data.status.present ? data.status.value : this.status,
      rewardHourStartedAt: data.rewardHourStartedAt.present
          ? data.rewardHourStartedAt.value
          : this.rewardHourStartedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DayData(')
          ..write('date: $date, ')
          ..write('status: $status, ')
          ..write('rewardHourStartedAt: $rewardHourStartedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(date, status, rewardHourStartedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DayData &&
          other.date == this.date &&
          other.status == this.status &&
          other.rewardHourStartedAt == this.rewardHourStartedAt);
}

class DayCompanion extends UpdateCompanion<DayData> {
  final Value<String?> date;
  final Value<String> status;
  final Value<String?> rewardHourStartedAt;
  final Value<int> rowid;
  const DayCompanion({
    this.date = const Value.absent(),
    this.status = const Value.absent(),
    this.rewardHourStartedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DayCompanion.insert({
    this.date = const Value.absent(),
    this.status = const Value.absent(),
    this.rewardHourStartedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<DayData> custom({
    Expression<String>? date,
    Expression<String>? status,
    Expression<String>? rewardHourStartedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (date != null) 'date': date,
      if (status != null) 'status': status,
      if (rewardHourStartedAt != null)
        'reward_hour_started_at': rewardHourStartedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DayCompanion copyWith({
    Value<String?>? date,
    Value<String>? status,
    Value<String?>? rewardHourStartedAt,
    Value<int>? rowid,
  }) {
    return DayCompanion(
      date: date ?? this.date,
      status: status ?? this.status,
      rewardHourStartedAt: rewardHourStartedAt ?? this.rewardHourStartedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rewardHourStartedAt.present) {
      map['reward_hour_started_at'] = Variable<String>(
        rewardHourStartedAt.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DayCompanion(')
          ..write('date: $date, ')
          ..write('status: $status, ')
          ..write('rewardHourStartedAt: $rewardHourStartedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Challenge extends Table with TableInfo<Challenge, ChallengeData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Challenge(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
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
  static const VerificationMeta _instructionMeta = const VerificationMeta(
    'instruction',
  );
  late final GeneratedColumn<String> instruction = GeneratedColumn<String>(
    'instruction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (level BETWEEN 1 AND 3)',
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, instruction, level];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'challenge';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChallengeData> instance, {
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
    if (data.containsKey('instruction')) {
      context.handle(
        _instructionMeta,
        instruction.isAcceptableOrUnknown(
          data['instruction']!,
          _instructionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instructionMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChallengeData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChallengeData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      instruction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instruction'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
    );
  }

  @override
  Challenge createAlias(String alias) {
    return Challenge(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ChallengeData extends DataClass implements Insertable<ChallengeData> {
  final int id;
  final String title;
  final String instruction;
  final int level;
  const ChallengeData({
    required this.id,
    required this.title,
    required this.instruction,
    required this.level,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['instruction'] = Variable<String>(instruction);
    map['level'] = Variable<int>(level);
    return map;
  }

  ChallengeCompanion toCompanion(bool nullToAbsent) {
    return ChallengeCompanion(
      id: Value(id),
      title: Value(title),
      instruction: Value(instruction),
      level: Value(level),
    );
  }

  factory ChallengeData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChallengeData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      instruction: serializer.fromJson<String>(json['instruction']),
      level: serializer.fromJson<int>(json['level']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'instruction': serializer.toJson<String>(instruction),
      'level': serializer.toJson<int>(level),
    };
  }

  ChallengeData copyWith({
    int? id,
    String? title,
    String? instruction,
    int? level,
  }) => ChallengeData(
    id: id ?? this.id,
    title: title ?? this.title,
    instruction: instruction ?? this.instruction,
    level: level ?? this.level,
  );
  ChallengeData copyWithCompanion(ChallengeCompanion data) {
    return ChallengeData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      instruction: data.instruction.present
          ? data.instruction.value
          : this.instruction,
      level: data.level.present ? data.level.value : this.level,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChallengeData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('instruction: $instruction, ')
          ..write('level: $level')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, instruction, level);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChallengeData &&
          other.id == this.id &&
          other.title == this.title &&
          other.instruction == this.instruction &&
          other.level == this.level);
}

class ChallengeCompanion extends UpdateCompanion<ChallengeData> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> instruction;
  final Value<int> level;
  const ChallengeCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.instruction = const Value.absent(),
    this.level = const Value.absent(),
  });
  ChallengeCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String instruction,
    required int level,
  }) : title = Value(title),
       instruction = Value(instruction),
       level = Value(level);
  static Insertable<ChallengeData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? instruction,
    Expression<int>? level,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (instruction != null) 'instruction': instruction,
      if (level != null) 'level': level,
    });
  }

  ChallengeCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? instruction,
    Value<int>? level,
  }) {
    return ChallengeCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      instruction: instruction ?? this.instruction,
      level: level ?? this.level,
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
    if (instruction.present) {
      map['instruction'] = Variable<String>(instruction.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChallengeCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('instruction: $instruction, ')
          ..write('level: $level')
          ..write(')'))
        .toString();
  }
}

class ChallengeAssignment extends Table
    with TableInfo<ChallengeAssignment, ChallengeAssignmentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ChallengeAssignment(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _challengeIdMeta = const VerificationMeta(
    'challengeId',
  );
  late final GeneratedColumn<int> challengeId = GeneratedColumn<int>(
    'challenge_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES challenge(id)',
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (type IN (\'recover_streak\', \'remove_from_blacklist\'))',
  );
  static const VerificationMeta _dayDateMeta = const VerificationMeta(
    'dayDate',
  );
  late final GeneratedColumn<String> dayDate = GeneratedColumn<String>(
    'day_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES day(date)',
  );
  static const VerificationMeta _routineLogIdMeta = const VerificationMeta(
    'routineLogId',
  );
  late final GeneratedColumn<int> routineLogId = GeneratedColumn<int>(
    'routine_log_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES routine_log(id)',
  );
  static const VerificationMeta _appIdMeta = const VerificationMeta('appId');
  late final GeneratedColumn<int> appId = GeneratedColumn<int>(
    'app_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES app(id)',
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  late final GeneratedColumn<String> dueAt = GeneratedColumn<String>(
    'due_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _reflectionMeta = const VerificationMeta(
    'reflection',
  );
  late final GeneratedColumn<String> reflection = GeneratedColumn<String>(
    'reflection',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  late final GeneratedColumn<String> completedAt = GeneratedColumn<String>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT \'pending\' CHECK (status IN (\'pending\', \'completed\', \'expired\', \'cancelled\'))',
    defaultValue: const CustomExpression('\'pending\''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    challengeId,
    type,
    dayDate,
    routineLogId,
    appId,
    dueAt,
    reflection,
    completedAt,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'challenge_assignment';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChallengeAssignmentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('challenge_id')) {
      context.handle(
        _challengeIdMeta,
        challengeId.isAcceptableOrUnknown(
          data['challenge_id']!,
          _challengeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_challengeIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('day_date')) {
      context.handle(
        _dayDateMeta,
        dayDate.isAcceptableOrUnknown(data['day_date']!, _dayDateMeta),
      );
    }
    if (data.containsKey('routine_log_id')) {
      context.handle(
        _routineLogIdMeta,
        routineLogId.isAcceptableOrUnknown(
          data['routine_log_id']!,
          _routineLogIdMeta,
        ),
      );
    }
    if (data.containsKey('app_id')) {
      context.handle(
        _appIdMeta,
        appId.isAcceptableOrUnknown(data['app_id']!, _appIdMeta),
      );
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    }
    if (data.containsKey('reflection')) {
      context.handle(
        _reflectionMeta,
        reflection.isAcceptableOrUnknown(data['reflection']!, _reflectionMeta),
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
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChallengeAssignmentData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChallengeAssignmentData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      challengeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}challenge_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      dayDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day_date'],
      ),
      routineLogId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}routine_log_id'],
      ),
      appId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}app_id'],
      ),
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_at'],
      ),
      reflection: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reflection'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}completed_at'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  ChallengeAssignment createAlias(String alias) {
    return ChallengeAssignment(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK((type = \'recover_streak\' AND day_date IS NOT NULL AND routine_log_id IS NOT NULL AND due_at IS NOT NULL AND app_id IS NULL)OR(type = \'remove_from_blacklist\' AND app_id IS NOT NULL AND day_date IS NULL AND routine_log_id IS NULL AND due_at IS NULL))',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ChallengeAssignmentData extends DataClass
    implements Insertable<ChallengeAssignmentData> {
  final int id;
  final int challengeId;
  final String type;
  final String? dayDate;
  final int? routineLogId;
  final int? appId;
  final String? dueAt;
  final String? reflection;
  final String? completedAt;
  final String status;
  const ChallengeAssignmentData({
    required this.id,
    required this.challengeId,
    required this.type,
    this.dayDate,
    this.routineLogId,
    this.appId,
    this.dueAt,
    this.reflection,
    this.completedAt,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['challenge_id'] = Variable<int>(challengeId);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || dayDate != null) {
      map['day_date'] = Variable<String>(dayDate);
    }
    if (!nullToAbsent || routineLogId != null) {
      map['routine_log_id'] = Variable<int>(routineLogId);
    }
    if (!nullToAbsent || appId != null) {
      map['app_id'] = Variable<int>(appId);
    }
    if (!nullToAbsent || dueAt != null) {
      map['due_at'] = Variable<String>(dueAt);
    }
    if (!nullToAbsent || reflection != null) {
      map['reflection'] = Variable<String>(reflection);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<String>(completedAt);
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  ChallengeAssignmentCompanion toCompanion(bool nullToAbsent) {
    return ChallengeAssignmentCompanion(
      id: Value(id),
      challengeId: Value(challengeId),
      type: Value(type),
      dayDate: dayDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dayDate),
      routineLogId: routineLogId == null && nullToAbsent
          ? const Value.absent()
          : Value(routineLogId),
      appId: appId == null && nullToAbsent
          ? const Value.absent()
          : Value(appId),
      dueAt: dueAt == null && nullToAbsent
          ? const Value.absent()
          : Value(dueAt),
      reflection: reflection == null && nullToAbsent
          ? const Value.absent()
          : Value(reflection),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      status: Value(status),
    );
  }

  factory ChallengeAssignmentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChallengeAssignmentData(
      id: serializer.fromJson<int>(json['id']),
      challengeId: serializer.fromJson<int>(json['challenge_id']),
      type: serializer.fromJson<String>(json['type']),
      dayDate: serializer.fromJson<String?>(json['day_date']),
      routineLogId: serializer.fromJson<int?>(json['routine_log_id']),
      appId: serializer.fromJson<int?>(json['app_id']),
      dueAt: serializer.fromJson<String?>(json['due_at']),
      reflection: serializer.fromJson<String?>(json['reflection']),
      completedAt: serializer.fromJson<String?>(json['completed_at']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'challenge_id': serializer.toJson<int>(challengeId),
      'type': serializer.toJson<String>(type),
      'day_date': serializer.toJson<String?>(dayDate),
      'routine_log_id': serializer.toJson<int?>(routineLogId),
      'app_id': serializer.toJson<int?>(appId),
      'due_at': serializer.toJson<String?>(dueAt),
      'reflection': serializer.toJson<String?>(reflection),
      'completed_at': serializer.toJson<String?>(completedAt),
      'status': serializer.toJson<String>(status),
    };
  }

  ChallengeAssignmentData copyWith({
    int? id,
    int? challengeId,
    String? type,
    Value<String?> dayDate = const Value.absent(),
    Value<int?> routineLogId = const Value.absent(),
    Value<int?> appId = const Value.absent(),
    Value<String?> dueAt = const Value.absent(),
    Value<String?> reflection = const Value.absent(),
    Value<String?> completedAt = const Value.absent(),
    String? status,
  }) => ChallengeAssignmentData(
    id: id ?? this.id,
    challengeId: challengeId ?? this.challengeId,
    type: type ?? this.type,
    dayDate: dayDate.present ? dayDate.value : this.dayDate,
    routineLogId: routineLogId.present ? routineLogId.value : this.routineLogId,
    appId: appId.present ? appId.value : this.appId,
    dueAt: dueAt.present ? dueAt.value : this.dueAt,
    reflection: reflection.present ? reflection.value : this.reflection,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    status: status ?? this.status,
  );
  ChallengeAssignmentData copyWithCompanion(ChallengeAssignmentCompanion data) {
    return ChallengeAssignmentData(
      id: data.id.present ? data.id.value : this.id,
      challengeId: data.challengeId.present
          ? data.challengeId.value
          : this.challengeId,
      type: data.type.present ? data.type.value : this.type,
      dayDate: data.dayDate.present ? data.dayDate.value : this.dayDate,
      routineLogId: data.routineLogId.present
          ? data.routineLogId.value
          : this.routineLogId,
      appId: data.appId.present ? data.appId.value : this.appId,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      reflection: data.reflection.present
          ? data.reflection.value
          : this.reflection,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChallengeAssignmentData(')
          ..write('id: $id, ')
          ..write('challengeId: $challengeId, ')
          ..write('type: $type, ')
          ..write('dayDate: $dayDate, ')
          ..write('routineLogId: $routineLogId, ')
          ..write('appId: $appId, ')
          ..write('dueAt: $dueAt, ')
          ..write('reflection: $reflection, ')
          ..write('completedAt: $completedAt, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    challengeId,
    type,
    dayDate,
    routineLogId,
    appId,
    dueAt,
    reflection,
    completedAt,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChallengeAssignmentData &&
          other.id == this.id &&
          other.challengeId == this.challengeId &&
          other.type == this.type &&
          other.dayDate == this.dayDate &&
          other.routineLogId == this.routineLogId &&
          other.appId == this.appId &&
          other.dueAt == this.dueAt &&
          other.reflection == this.reflection &&
          other.completedAt == this.completedAt &&
          other.status == this.status);
}

class ChallengeAssignmentCompanion
    extends UpdateCompanion<ChallengeAssignmentData> {
  final Value<int> id;
  final Value<int> challengeId;
  final Value<String> type;
  final Value<String?> dayDate;
  final Value<int?> routineLogId;
  final Value<int?> appId;
  final Value<String?> dueAt;
  final Value<String?> reflection;
  final Value<String?> completedAt;
  final Value<String> status;
  const ChallengeAssignmentCompanion({
    this.id = const Value.absent(),
    this.challengeId = const Value.absent(),
    this.type = const Value.absent(),
    this.dayDate = const Value.absent(),
    this.routineLogId = const Value.absent(),
    this.appId = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.reflection = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.status = const Value.absent(),
  });
  ChallengeAssignmentCompanion.insert({
    this.id = const Value.absent(),
    required int challengeId,
    required String type,
    this.dayDate = const Value.absent(),
    this.routineLogId = const Value.absent(),
    this.appId = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.reflection = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.status = const Value.absent(),
  }) : challengeId = Value(challengeId),
       type = Value(type);
  static Insertable<ChallengeAssignmentData> custom({
    Expression<int>? id,
    Expression<int>? challengeId,
    Expression<String>? type,
    Expression<String>? dayDate,
    Expression<int>? routineLogId,
    Expression<int>? appId,
    Expression<String>? dueAt,
    Expression<String>? reflection,
    Expression<String>? completedAt,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (challengeId != null) 'challenge_id': challengeId,
      if (type != null) 'type': type,
      if (dayDate != null) 'day_date': dayDate,
      if (routineLogId != null) 'routine_log_id': routineLogId,
      if (appId != null) 'app_id': appId,
      if (dueAt != null) 'due_at': dueAt,
      if (reflection != null) 'reflection': reflection,
      if (completedAt != null) 'completed_at': completedAt,
      if (status != null) 'status': status,
    });
  }

  ChallengeAssignmentCompanion copyWith({
    Value<int>? id,
    Value<int>? challengeId,
    Value<String>? type,
    Value<String?>? dayDate,
    Value<int?>? routineLogId,
    Value<int?>? appId,
    Value<String?>? dueAt,
    Value<String?>? reflection,
    Value<String?>? completedAt,
    Value<String>? status,
  }) {
    return ChallengeAssignmentCompanion(
      id: id ?? this.id,
      challengeId: challengeId ?? this.challengeId,
      type: type ?? this.type,
      dayDate: dayDate ?? this.dayDate,
      routineLogId: routineLogId ?? this.routineLogId,
      appId: appId ?? this.appId,
      dueAt: dueAt ?? this.dueAt,
      reflection: reflection ?? this.reflection,
      completedAt: completedAt ?? this.completedAt,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (challengeId.present) {
      map['challenge_id'] = Variable<int>(challengeId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (dayDate.present) {
      map['day_date'] = Variable<String>(dayDate.value);
    }
    if (routineLogId.present) {
      map['routine_log_id'] = Variable<int>(routineLogId.value);
    }
    if (appId.present) {
      map['app_id'] = Variable<int>(appId.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<String>(dueAt.value);
    }
    if (reflection.present) {
      map['reflection'] = Variable<String>(reflection.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<String>(completedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChallengeAssignmentCompanion(')
          ..write('id: $id, ')
          ..write('challengeId: $challengeId, ')
          ..write('type: $type, ')
          ..write('dayDate: $dayDate, ')
          ..write('routineLogId: $routineLogId, ')
          ..write('appId: $appId, ')
          ..write('dueAt: $dueAt, ')
          ..write('reflection: $reflection, ')
          ..write('completedAt: $completedAt, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class DailyUsage extends Table with TableInfo<DailyUsage, DailyUsageData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  DailyUsage(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _appIdMeta = const VerificationMeta('appId');
  late final GeneratedColumn<int> appId = GeneratedColumn<int>(
    'app_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES app(id)',
  );
  static const VerificationMeta _minutesMeta = const VerificationMeta(
    'minutes',
  );
  late final GeneratedColumn<int> minutes = GeneratedColumn<int>(
    'minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (minutes >= 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [date, appId, minutes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_usage';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyUsageData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('app_id')) {
      context.handle(
        _appIdMeta,
        appId.isAcceptableOrUnknown(data['app_id']!, _appIdMeta),
      );
    } else if (isInserting) {
      context.missing(_appIdMeta);
    }
    if (data.containsKey('minutes')) {
      context.handle(
        _minutesMeta,
        minutes.isAcceptableOrUnknown(data['minutes']!, _minutesMeta),
      );
    } else if (isInserting) {
      context.missing(_minutesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {date, appId};
  @override
  DailyUsageData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyUsageData(
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      appId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}app_id'],
      )!,
      minutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes'],
      )!,
    );
  }

  @override
  DailyUsage createAlias(String alias) {
    return DailyUsage(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY(date, app_id)'];
  @override
  bool get dontWriteConstraints => true;
}

class DailyUsageData extends DataClass implements Insertable<DailyUsageData> {
  final String date;
  final int appId;
  final int minutes;
  const DailyUsageData({
    required this.date,
    required this.appId,
    required this.minutes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['date'] = Variable<String>(date);
    map['app_id'] = Variable<int>(appId);
    map['minutes'] = Variable<int>(minutes);
    return map;
  }

  DailyUsageCompanion toCompanion(bool nullToAbsent) {
    return DailyUsageCompanion(
      date: Value(date),
      appId: Value(appId),
      minutes: Value(minutes),
    );
  }

  factory DailyUsageData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyUsageData(
      date: serializer.fromJson<String>(json['date']),
      appId: serializer.fromJson<int>(json['app_id']),
      minutes: serializer.fromJson<int>(json['minutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'date': serializer.toJson<String>(date),
      'app_id': serializer.toJson<int>(appId),
      'minutes': serializer.toJson<int>(minutes),
    };
  }

  DailyUsageData copyWith({String? date, int? appId, int? minutes}) =>
      DailyUsageData(
        date: date ?? this.date,
        appId: appId ?? this.appId,
        minutes: minutes ?? this.minutes,
      );
  DailyUsageData copyWithCompanion(DailyUsageCompanion data) {
    return DailyUsageData(
      date: data.date.present ? data.date.value : this.date,
      appId: data.appId.present ? data.appId.value : this.appId,
      minutes: data.minutes.present ? data.minutes.value : this.minutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyUsageData(')
          ..write('date: $date, ')
          ..write('appId: $appId, ')
          ..write('minutes: $minutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(date, appId, minutes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyUsageData &&
          other.date == this.date &&
          other.appId == this.appId &&
          other.minutes == this.minutes);
}

class DailyUsageCompanion extends UpdateCompanion<DailyUsageData> {
  final Value<String> date;
  final Value<int> appId;
  final Value<int> minutes;
  final Value<int> rowid;
  const DailyUsageCompanion({
    this.date = const Value.absent(),
    this.appId = const Value.absent(),
    this.minutes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyUsageCompanion.insert({
    required String date,
    required int appId,
    required int minutes,
    this.rowid = const Value.absent(),
  }) : date = Value(date),
       appId = Value(appId),
       minutes = Value(minutes);
  static Insertable<DailyUsageData> custom({
    Expression<String>? date,
    Expression<int>? appId,
    Expression<int>? minutes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (date != null) 'date': date,
      if (appId != null) 'app_id': appId,
      if (minutes != null) 'minutes': minutes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyUsageCompanion copyWith({
    Value<String>? date,
    Value<int>? appId,
    Value<int>? minutes,
    Value<int>? rowid,
  }) {
    return DailyUsageCompanion(
      date: date ?? this.date,
      appId: appId ?? this.appId,
      minutes: minutes ?? this.minutes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (appId.present) {
      map['app_id'] = Variable<int>(appId.value);
    }
    if (minutes.present) {
      map['minutes'] = Variable<int>(minutes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyUsageCompanion(')
          ..write('date: $date, ')
          ..write('appId: $appId, ')
          ..write('minutes: $minutes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Setting extends Table with TableInfo<Setting, SettingData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Setting(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY CHECK (id = 1)',
  );
  static const VerificationMeta _dailyLimitMinutesMeta = const VerificationMeta(
    'dailyLimitMinutes',
  );
  late final GeneratedColumn<int> dailyLimitMinutes = GeneratedColumn<int>(
    'daily_limit_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints:
        'NOT NULL DEFAULT 45 CHECK (daily_limit_minutes IN (30, 45, 60, 90))',
    defaultValue: const CustomExpression('45'),
  );
  static const VerificationMeta _smallNoticeMinutesMeta =
      const VerificationMeta('smallNoticeMinutes');
  late final GeneratedColumn<int> smallNoticeMinutes = GeneratedColumn<int>(
    'small_notice_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 15',
    defaultValue: const CustomExpression('15'),
  );
  static const VerificationMeta _fullscreenNoticeMinutesMeta =
      const VerificationMeta('fullscreenNoticeMinutes');
  late final GeneratedColumn<int> fullscreenNoticeMinutes =
      GeneratedColumn<int>(
        'fullscreen_notice_minutes',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        $customConstraints: 'NOT NULL DEFAULT 30',
        defaultValue: const CustomExpression('30'),
      );
  static const VerificationMeta _themeMeta = const VerificationMeta('theme');
  late final GeneratedColumn<String> theme = GeneratedColumn<String>(
    'theme',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints:
        'NOT NULL DEFAULT \'dark\' CHECK (theme IN (\'dark\', \'light\'))',
    defaultValue: const CustomExpression('\'dark\''),
  );
  static const VerificationMeta _personalReasonMeta = const VerificationMeta(
    'personalReason',
  );
  late final GeneratedColumn<String> personalReason = GeneratedColumn<String>(
    'personal_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _remindersEnabledMeta = const VerificationMeta(
    'remindersEnabled',
  );
  late final GeneratedColumn<int> remindersEnabled = GeneratedColumn<int>(
    'reminders_enabled',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints:
        'NOT NULL DEFAULT 0 CHECK (reminders_enabled IN (0, 1))',
    defaultValue: const CustomExpression('0'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dailyLimitMinutes,
    smallNoticeMinutes,
    fullscreenNoticeMinutes,
    theme,
    personalReason,
    remindersEnabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'setting';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('daily_limit_minutes')) {
      context.handle(
        _dailyLimitMinutesMeta,
        dailyLimitMinutes.isAcceptableOrUnknown(
          data['daily_limit_minutes']!,
          _dailyLimitMinutesMeta,
        ),
      );
    }
    if (data.containsKey('small_notice_minutes')) {
      context.handle(
        _smallNoticeMinutesMeta,
        smallNoticeMinutes.isAcceptableOrUnknown(
          data['small_notice_minutes']!,
          _smallNoticeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('fullscreen_notice_minutes')) {
      context.handle(
        _fullscreenNoticeMinutesMeta,
        fullscreenNoticeMinutes.isAcceptableOrUnknown(
          data['fullscreen_notice_minutes']!,
          _fullscreenNoticeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('theme')) {
      context.handle(
        _themeMeta,
        theme.isAcceptableOrUnknown(data['theme']!, _themeMeta),
      );
    }
    if (data.containsKey('personal_reason')) {
      context.handle(
        _personalReasonMeta,
        personalReason.isAcceptableOrUnknown(
          data['personal_reason']!,
          _personalReasonMeta,
        ),
      );
    }
    if (data.containsKey('reminders_enabled')) {
      context.handle(
        _remindersEnabledMeta,
        remindersEnabled.isAcceptableOrUnknown(
          data['reminders_enabled']!,
          _remindersEnabledMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettingData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dailyLimitMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_limit_minutes'],
      )!,
      smallNoticeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}small_notice_minutes'],
      )!,
      fullscreenNoticeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fullscreen_notice_minutes'],
      )!,
      theme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme'],
      )!,
      personalReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}personal_reason'],
      ),
      remindersEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminders_enabled'],
      )!,
    );
  }

  @override
  Setting createAlias(String alias) {
    return Setting(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class SettingData extends DataClass implements Insertable<SettingData> {
  final int id;
  final int dailyLimitMinutes;
  final int smallNoticeMinutes;
  final int fullscreenNoticeMinutes;
  final String theme;
  final String? personalReason;
  final int remindersEnabled;
  const SettingData({
    required this.id,
    required this.dailyLimitMinutes,
    required this.smallNoticeMinutes,
    required this.fullscreenNoticeMinutes,
    required this.theme,
    this.personalReason,
    required this.remindersEnabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['daily_limit_minutes'] = Variable<int>(dailyLimitMinutes);
    map['small_notice_minutes'] = Variable<int>(smallNoticeMinutes);
    map['fullscreen_notice_minutes'] = Variable<int>(fullscreenNoticeMinutes);
    map['theme'] = Variable<String>(theme);
    if (!nullToAbsent || personalReason != null) {
      map['personal_reason'] = Variable<String>(personalReason);
    }
    map['reminders_enabled'] = Variable<int>(remindersEnabled);
    return map;
  }

  SettingCompanion toCompanion(bool nullToAbsent) {
    return SettingCompanion(
      id: Value(id),
      dailyLimitMinutes: Value(dailyLimitMinutes),
      smallNoticeMinutes: Value(smallNoticeMinutes),
      fullscreenNoticeMinutes: Value(fullscreenNoticeMinutes),
      theme: Value(theme),
      personalReason: personalReason == null && nullToAbsent
          ? const Value.absent()
          : Value(personalReason),
      remindersEnabled: Value(remindersEnabled),
    );
  }

  factory SettingData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingData(
      id: serializer.fromJson<int>(json['id']),
      dailyLimitMinutes: serializer.fromJson<int>(json['daily_limit_minutes']),
      smallNoticeMinutes: serializer.fromJson<int>(
        json['small_notice_minutes'],
      ),
      fullscreenNoticeMinutes: serializer.fromJson<int>(
        json['fullscreen_notice_minutes'],
      ),
      theme: serializer.fromJson<String>(json['theme']),
      personalReason: serializer.fromJson<String?>(json['personal_reason']),
      remindersEnabled: serializer.fromJson<int>(json['reminders_enabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'daily_limit_minutes': serializer.toJson<int>(dailyLimitMinutes),
      'small_notice_minutes': serializer.toJson<int>(smallNoticeMinutes),
      'fullscreen_notice_minutes': serializer.toJson<int>(
        fullscreenNoticeMinutes,
      ),
      'theme': serializer.toJson<String>(theme),
      'personal_reason': serializer.toJson<String?>(personalReason),
      'reminders_enabled': serializer.toJson<int>(remindersEnabled),
    };
  }

  SettingData copyWith({
    int? id,
    int? dailyLimitMinutes,
    int? smallNoticeMinutes,
    int? fullscreenNoticeMinutes,
    String? theme,
    Value<String?> personalReason = const Value.absent(),
    int? remindersEnabled,
  }) => SettingData(
    id: id ?? this.id,
    dailyLimitMinutes: dailyLimitMinutes ?? this.dailyLimitMinutes,
    smallNoticeMinutes: smallNoticeMinutes ?? this.smallNoticeMinutes,
    fullscreenNoticeMinutes:
        fullscreenNoticeMinutes ?? this.fullscreenNoticeMinutes,
    theme: theme ?? this.theme,
    personalReason: personalReason.present
        ? personalReason.value
        : this.personalReason,
    remindersEnabled: remindersEnabled ?? this.remindersEnabled,
  );
  SettingData copyWithCompanion(SettingCompanion data) {
    return SettingData(
      id: data.id.present ? data.id.value : this.id,
      dailyLimitMinutes: data.dailyLimitMinutes.present
          ? data.dailyLimitMinutes.value
          : this.dailyLimitMinutes,
      smallNoticeMinutes: data.smallNoticeMinutes.present
          ? data.smallNoticeMinutes.value
          : this.smallNoticeMinutes,
      fullscreenNoticeMinutes: data.fullscreenNoticeMinutes.present
          ? data.fullscreenNoticeMinutes.value
          : this.fullscreenNoticeMinutes,
      theme: data.theme.present ? data.theme.value : this.theme,
      personalReason: data.personalReason.present
          ? data.personalReason.value
          : this.personalReason,
      remindersEnabled: data.remindersEnabled.present
          ? data.remindersEnabled.value
          : this.remindersEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingData(')
          ..write('id: $id, ')
          ..write('dailyLimitMinutes: $dailyLimitMinutes, ')
          ..write('smallNoticeMinutes: $smallNoticeMinutes, ')
          ..write('fullscreenNoticeMinutes: $fullscreenNoticeMinutes, ')
          ..write('theme: $theme, ')
          ..write('personalReason: $personalReason, ')
          ..write('remindersEnabled: $remindersEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dailyLimitMinutes,
    smallNoticeMinutes,
    fullscreenNoticeMinutes,
    theme,
    personalReason,
    remindersEnabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingData &&
          other.id == this.id &&
          other.dailyLimitMinutes == this.dailyLimitMinutes &&
          other.smallNoticeMinutes == this.smallNoticeMinutes &&
          other.fullscreenNoticeMinutes == this.fullscreenNoticeMinutes &&
          other.theme == this.theme &&
          other.personalReason == this.personalReason &&
          other.remindersEnabled == this.remindersEnabled);
}

class SettingCompanion extends UpdateCompanion<SettingData> {
  final Value<int> id;
  final Value<int> dailyLimitMinutes;
  final Value<int> smallNoticeMinutes;
  final Value<int> fullscreenNoticeMinutes;
  final Value<String> theme;
  final Value<String?> personalReason;
  final Value<int> remindersEnabled;
  const SettingCompanion({
    this.id = const Value.absent(),
    this.dailyLimitMinutes = const Value.absent(),
    this.smallNoticeMinutes = const Value.absent(),
    this.fullscreenNoticeMinutes = const Value.absent(),
    this.theme = const Value.absent(),
    this.personalReason = const Value.absent(),
    this.remindersEnabled = const Value.absent(),
  });
  SettingCompanion.insert({
    this.id = const Value.absent(),
    this.dailyLimitMinutes = const Value.absent(),
    this.smallNoticeMinutes = const Value.absent(),
    this.fullscreenNoticeMinutes = const Value.absent(),
    this.theme = const Value.absent(),
    this.personalReason = const Value.absent(),
    this.remindersEnabled = const Value.absent(),
  });
  static Insertable<SettingData> custom({
    Expression<int>? id,
    Expression<int>? dailyLimitMinutes,
    Expression<int>? smallNoticeMinutes,
    Expression<int>? fullscreenNoticeMinutes,
    Expression<String>? theme,
    Expression<String>? personalReason,
    Expression<int>? remindersEnabled,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dailyLimitMinutes != null) 'daily_limit_minutes': dailyLimitMinutes,
      if (smallNoticeMinutes != null)
        'small_notice_minutes': smallNoticeMinutes,
      if (fullscreenNoticeMinutes != null)
        'fullscreen_notice_minutes': fullscreenNoticeMinutes,
      if (theme != null) 'theme': theme,
      if (personalReason != null) 'personal_reason': personalReason,
      if (remindersEnabled != null) 'reminders_enabled': remindersEnabled,
    });
  }

  SettingCompanion copyWith({
    Value<int>? id,
    Value<int>? dailyLimitMinutes,
    Value<int>? smallNoticeMinutes,
    Value<int>? fullscreenNoticeMinutes,
    Value<String>? theme,
    Value<String?>? personalReason,
    Value<int>? remindersEnabled,
  }) {
    return SettingCompanion(
      id: id ?? this.id,
      dailyLimitMinutes: dailyLimitMinutes ?? this.dailyLimitMinutes,
      smallNoticeMinutes: smallNoticeMinutes ?? this.smallNoticeMinutes,
      fullscreenNoticeMinutes:
          fullscreenNoticeMinutes ?? this.fullscreenNoticeMinutes,
      theme: theme ?? this.theme,
      personalReason: personalReason ?? this.personalReason,
      remindersEnabled: remindersEnabled ?? this.remindersEnabled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dailyLimitMinutes.present) {
      map['daily_limit_minutes'] = Variable<int>(dailyLimitMinutes.value);
    }
    if (smallNoticeMinutes.present) {
      map['small_notice_minutes'] = Variable<int>(smallNoticeMinutes.value);
    }
    if (fullscreenNoticeMinutes.present) {
      map['fullscreen_notice_minutes'] = Variable<int>(
        fullscreenNoticeMinutes.value,
      );
    }
    if (theme.present) {
      map['theme'] = Variable<String>(theme.value);
    }
    if (personalReason.present) {
      map['personal_reason'] = Variable<String>(personalReason.value);
    }
    if (remindersEnabled.present) {
      map['reminders_enabled'] = Variable<int>(remindersEnabled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingCompanion(')
          ..write('id: $id, ')
          ..write('dailyLimitMinutes: $dailyLimitMinutes, ')
          ..write('smallNoticeMinutes: $smallNoticeMinutes, ')
          ..write('fullscreenNoticeMinutes: $fullscreenNoticeMinutes, ')
          ..write('theme: $theme, ')
          ..write('personalReason: $personalReason, ')
          ..write('remindersEnabled: $remindersEnabled')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final Routine routine = Routine(this);
  late final Subtask subtask = Subtask(this);
  late final RoutineLog routineLog = RoutineLog(this);
  late final RoutineLogSubtask routineLogSubtask = RoutineLogSubtask(this);
  late final App app = App(this);
  late final RoutineApp routineApp = RoutineApp(this);
  late final FocusSession focusSession = FocusSession(this);
  late final FocusSessionApp focusSessionApp = FocusSessionApp(this);
  late final Day day = Day(this);
  late final Challenge challenge = Challenge(this);
  late final ChallengeAssignment challengeAssignment = ChallengeAssignment(
    this,
  );
  late final Index uxChallengePerDay = Index(
    'ux_challenge_per_day',
    'CREATE UNIQUE INDEX ux_challenge_per_day ON challenge_assignment (day_date) WHERE type = \'recover_streak\'',
  );
  late final DailyUsage dailyUsage = DailyUsage(this);
  late final Setting setting = Setting(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    routine,
    subtask,
    routineLog,
    routineLogSubtask,
    app,
    routineApp,
    focusSession,
    focusSessionApp,
    day,
    challenge,
    challengeAssignment,
    uxChallengePerDay,
    dailyUsage,
    setting,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routine',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('subtask', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routine_log',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('routine_log_subtask', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'subtask',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('routine_log_subtask', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routine',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('routine_app', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'focus_session',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('focus_session_app', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $RoutineCreateCompanionBuilder = RoutineCompanion Function({
  Value<int> id,
  required String name,
  Value<String?> reason,
  required int priority,
  required String weekdays,
  Value<String?> time,
  Value<String?> minimumVersion,
  Value<int> autoStart,
  Value<int> isActive,
  Value<String> createdAt,
});
typedef $RoutineUpdateCompanionBuilder = RoutineCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String?> reason,
  Value<int> priority,
  Value<String> weekdays,
  Value<String?> time,
  Value<String?> minimumVersion,
  Value<int> autoStart,
  Value<int> isActive,
  Value<String> createdAt,
});

final class $RoutineReferences
    extends BaseReferences<_$AppDatabase, Routine, RoutineData> {
  $RoutineReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<Subtask, List<SubtaskData>> _subtaskRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.subtask,
    aliasName: 'routine__id__subtask__routine_id',
  );

  $SubtaskProcessedTableManager get subtaskRefs {
    final manager = $SubtaskTableManager(
      $_db,
      $_db.subtask,
    ).filter((f) => f.routineId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_subtaskRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<RoutineLog, List<RoutineLogData>>
  _routineLogRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.routineLog,
    aliasName: 'routine__id__routine_log__routine_id',
  );

  $RoutineLogProcessedTableManager get routineLogRefs {
    final manager = $RoutineLogTableManager(
      $_db,
      $_db.routineLog,
    ).filter((f) => f.routineId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_routineLogRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<RoutineApp, List<RoutineAppData>>
  _routineAppRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.routineApp,
    aliasName: 'routine__id__routine_app__routine_id',
  );

  $RoutineAppProcessedTableManager get routineAppRefs {
    final manager = $RoutineAppTableManager(
      $_db,
      $_db.routineApp,
    ).filter((f) => f.routineId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_routineAppRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<FocusSession, List<FocusSessionData>>
  _focusSessionRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.focusSession,
    aliasName: 'routine__id__focus_session__routine_id',
  );

  $FocusSessionProcessedTableManager get focusSessionRefs {
    final manager = $FocusSessionTableManager(
      $_db,
      $_db.focusSession,
    ).filter((f) => f.routineId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_focusSessionRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $RoutineFilterComposer extends Composer<_$AppDatabase, Routine> {
  $RoutineFilterComposer({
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

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get minimumVersion => $composableBuilder(
    column: $table.minimumVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get autoStart => $composableBuilder(
    column: $table.autoStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> subtaskRefs(
    Expression<bool> Function($SubtaskFilterComposer f) f,
  ) {
    final $SubtaskFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.subtask,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SubtaskFilterComposer(
            $db: $db,
            $table: $db.subtask,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> routineLogRefs(
    Expression<bool> Function($RoutineLogFilterComposer f) f,
  ) {
    final $RoutineLogFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineLog,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineLogFilterComposer(
            $db: $db,
            $table: $db.routineLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> routineAppRefs(
    Expression<bool> Function($RoutineAppFilterComposer f) f,
  ) {
    final $RoutineAppFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineApp,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineAppFilterComposer(
            $db: $db,
            $table: $db.routineApp,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> focusSessionRefs(
    Expression<bool> Function($FocusSessionFilterComposer f) f,
  ) {
    final $FocusSessionFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.focusSession,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FocusSessionFilterComposer(
            $db: $db,
            $table: $db.focusSession,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $RoutineOrderingComposer extends Composer<_$AppDatabase, Routine> {
  $RoutineOrderingComposer({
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

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get minimumVersion => $composableBuilder(
    column: $table.minimumVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get autoStart => $composableBuilder(
    column: $table.autoStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $RoutineAnnotationComposer extends Composer<_$AppDatabase, Routine> {
  $RoutineAnnotationComposer({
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

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get weekdays =>
      $composableBuilder(column: $table.weekdays, builder: (column) => column);

  GeneratedColumn<String> get time =>
      $composableBuilder(column: $table.time, builder: (column) => column);

  GeneratedColumn<String> get minimumVersion => $composableBuilder(
    column: $table.minimumVersion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get autoStart =>
      $composableBuilder(column: $table.autoStart, builder: (column) => column);

  GeneratedColumn<int> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> subtaskRefs<T extends Object>(
    Expression<T> Function($SubtaskAnnotationComposer a) f,
  ) {
    final $SubtaskAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.subtask,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SubtaskAnnotationComposer(
            $db: $db,
            $table: $db.subtask,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> routineLogRefs<T extends Object>(
    Expression<T> Function($RoutineLogAnnotationComposer a) f,
  ) {
    final $RoutineLogAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineLog,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineLogAnnotationComposer(
            $db: $db,
            $table: $db.routineLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> routineAppRefs<T extends Object>(
    Expression<T> Function($RoutineAppAnnotationComposer a) f,
  ) {
    final $RoutineAppAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineApp,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineAppAnnotationComposer(
            $db: $db,
            $table: $db.routineApp,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> focusSessionRefs<T extends Object>(
    Expression<T> Function($FocusSessionAnnotationComposer a) f,
  ) {
    final $FocusSessionAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.focusSession,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FocusSessionAnnotationComposer(
            $db: $db,
            $table: $db.focusSession,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $RoutineTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Routine,
          RoutineData,
          $RoutineFilterComposer,
          $RoutineOrderingComposer,
          $RoutineAnnotationComposer,
          $RoutineCreateCompanionBuilder,
          $RoutineUpdateCompanionBuilder,
          (RoutineData, $RoutineReferences),
          RoutineData,
          PrefetchHooks Function({
            bool subtaskRefs,
            bool routineLogRefs,
            bool routineAppRefs,
            bool focusSessionRefs,
          })
        > {
  $RoutineTableManager(_$AppDatabase db, Routine table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $RoutineFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $RoutineOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $RoutineAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<String> weekdays = const Value.absent(),
                Value<String?> time = const Value.absent(),
                Value<String?> minimumVersion = const Value.absent(),
                Value<int> autoStart = const Value.absent(),
                Value<int> isActive = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => RoutineCompanion(
                id: id,
                name: name,
                reason: reason,
                priority: priority,
                weekdays: weekdays,
                time: time,
                minimumVersion: minimumVersion,
                autoStart: autoStart,
                isActive: isActive,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> reason = const Value.absent(),
                required int priority,
                required String weekdays,
                Value<String?> time = const Value.absent(),
                Value<String?> minimumVersion = const Value.absent(),
                Value<int> autoStart = const Value.absent(),
                Value<int> isActive = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => RoutineCompanion.insert(
                id: id,
                name: name,
                reason: reason,
                priority: priority,
                weekdays: weekdays,
                time: time,
                minimumVersion: minimumVersion,
                autoStart: autoStart,
                isActive: isActive,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Routine, RoutineData>(table),
                  $RoutineReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                subtaskRefs = false,
                routineLogRefs = false,
                routineAppRefs = false,
                focusSessionRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (subtaskRefs) db.subtask,
                    if (routineLogRefs) db.routineLog,
                    if (routineAppRefs) db.routineApp,
                    if (focusSessionRefs) db.focusSession,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (subtaskRefs)
                        await $_getPrefetchedDataByColumns<
                          RoutineData,
                          Routine,
                          SubtaskData,
                          Subtask
                        >(
                          currentTable: table,
                          referencedTable: $RoutineReferences._subtaskRefsTable(
                            db,
                          ),
                          managerFromTypedResult: (p0) =>
                              $RoutineReferences(db, table, p0).subtaskRefs,
                          currentColumn: 'id',
                          referencedColumn: 'routine_id',
                          typedResults: items,
                        ),
                      if (routineLogRefs)
                        await $_getPrefetchedDataByColumns<
                          RoutineData,
                          Routine,
                          RoutineLogData,
                          RoutineLog
                        >(
                          currentTable: table,
                          referencedTable: $RoutineReferences
                              ._routineLogRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $RoutineReferences(db, table, p0).routineLogRefs,
                          currentColumn: 'id',
                          referencedColumn: 'routine_id',
                          typedResults: items,
                        ),
                      if (routineAppRefs)
                        await $_getPrefetchedDataByColumns<
                          RoutineData,
                          Routine,
                          RoutineAppData,
                          RoutineApp
                        >(
                          currentTable: table,
                          referencedTable: $RoutineReferences
                              ._routineAppRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $RoutineReferences(db, table, p0).routineAppRefs,
                          currentColumn: 'id',
                          referencedColumn: 'routine_id',
                          typedResults: items,
                        ),
                      if (focusSessionRefs)
                        await $_getPrefetchedDataByColumns<
                          RoutineData,
                          Routine,
                          FocusSessionData,
                          FocusSession
                        >(
                          currentTable: table,
                          referencedTable: $RoutineReferences
                              ._focusSessionRefsTable(db),
                          managerFromTypedResult: (p0) => $RoutineReferences(
                            db,
                            table,
                            p0,
                          ).focusSessionRefs,
                          currentColumn: 'id',
                          referencedColumn: 'routine_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $RoutineProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Routine,
      RoutineData,
      $RoutineFilterComposer,
      $RoutineOrderingComposer,
      $RoutineAnnotationComposer,
      $RoutineCreateCompanionBuilder,
      $RoutineUpdateCompanionBuilder,
      (RoutineData, $RoutineReferences),
      RoutineData,
      PrefetchHooks Function({
        bool subtaskRefs,
        bool routineLogRefs,
        bool routineAppRefs,
        bool focusSessionRefs,
      })
    >;
typedef $SubtaskCreateCompanionBuilder = SubtaskCompanion Function({
  Value<int> id,
  required int routineId,
  required String name,
  required int position,
});
typedef $SubtaskUpdateCompanionBuilder = SubtaskCompanion Function({
  Value<int> id,
  Value<int> routineId,
  Value<String> name,
  Value<int> position,
});

final class $SubtaskReferences
    extends BaseReferences<_$AppDatabase, Subtask, SubtaskData> {
  $SubtaskReferences(super.$_db, super.$_table, super.$_typedResult);

  static Routine _routineIdTable(_$AppDatabase db) =>
      db.routine.createAlias('subtask__routine_id__routine__id');

  $RoutineProcessedTableManager get routineId {
    final $_column = $_itemColumn<int>('routine_id')!;

    final manager = $RoutineTableManager(
      $_db,
      $_db.routine,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<RoutineLogSubtask, List<RoutineLogSubtaskData>>
  _routineLogSubtaskRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.routineLogSubtask,
        aliasName: 'subtask__id__routine_log_subtask__subtask_id',
      );

  $RoutineLogSubtaskProcessedTableManager get routineLogSubtaskRefs {
    final manager = $RoutineLogSubtaskTableManager(
      $_db,
      $_db.routineLogSubtask,
    ).filter((f) => f.subtaskId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _routineLogSubtaskRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $SubtaskFilterComposer extends Composer<_$AppDatabase, Subtask> {
  $SubtaskFilterComposer({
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

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  $RoutineFilterComposer get routineId {
    final $RoutineFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routine,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineFilterComposer(
            $db: $db,
            $table: $db.routine,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> routineLogSubtaskRefs(
    Expression<bool> Function($RoutineLogSubtaskFilterComposer f) f,
  ) {
    final $RoutineLogSubtaskFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineLogSubtask,
      getReferencedColumn: (t) => t.subtaskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineLogSubtaskFilterComposer(
            $db: $db,
            $table: $db.routineLogSubtask,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $SubtaskOrderingComposer extends Composer<_$AppDatabase, Subtask> {
  $SubtaskOrderingComposer({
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

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  $RoutineOrderingComposer get routineId {
    final $RoutineOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routine,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineOrderingComposer(
            $db: $db,
            $table: $db.routine,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $SubtaskAnnotationComposer extends Composer<_$AppDatabase, Subtask> {
  $SubtaskAnnotationComposer({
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

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  $RoutineAnnotationComposer get routineId {
    final $RoutineAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routine,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineAnnotationComposer(
            $db: $db,
            $table: $db.routine,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> routineLogSubtaskRefs<T extends Object>(
    Expression<T> Function($RoutineLogSubtaskAnnotationComposer a) f,
  ) {
    final $RoutineLogSubtaskAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineLogSubtask,
      getReferencedColumn: (t) => t.subtaskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineLogSubtaskAnnotationComposer(
            $db: $db,
            $table: $db.routineLogSubtask,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $SubtaskTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Subtask,
          SubtaskData,
          $SubtaskFilterComposer,
          $SubtaskOrderingComposer,
          $SubtaskAnnotationComposer,
          $SubtaskCreateCompanionBuilder,
          $SubtaskUpdateCompanionBuilder,
          (SubtaskData, $SubtaskReferences),
          SubtaskData,
          PrefetchHooks Function({bool routineId, bool routineLogSubtaskRefs})
        > {
  $SubtaskTableManager(_$AppDatabase db, Subtask table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $SubtaskFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $SubtaskOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $SubtaskAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> routineId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> position = const Value.absent(),
              }) => SubtaskCompanion(
                id: id,
                routineId: routineId,
                name: name,
                position: position,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int routineId,
                required String name,
                required int position,
              }) => SubtaskCompanion.insert(
                id: id,
                routineId: routineId,
                name: name,
                position: position,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Subtask, SubtaskData>(table),
                  $SubtaskReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({routineId = false, routineLogSubtaskRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (routineLogSubtaskRefs) db.routineLogSubtask,
                  ],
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
                        if (routineId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.routineId,
                            referencedTable: $SubtaskReferences._routineIdTable(
                              db,
                            ),
                            referencedColumn: $SubtaskReferences
                                ._routineIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (routineLogSubtaskRefs)
                        await $_getPrefetchedDataByColumns<
                          SubtaskData,
                          Subtask,
                          RoutineLogSubtaskData,
                          RoutineLogSubtask
                        >(
                          currentTable: table,
                          referencedTable: $SubtaskReferences
                              ._routineLogSubtaskRefsTable(db),
                          managerFromTypedResult: (p0) => $SubtaskReferences(
                            db,
                            table,
                            p0,
                          ).routineLogSubtaskRefs,
                          currentColumn: 'id',
                          referencedColumn: 'subtask_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $SubtaskProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Subtask,
      SubtaskData,
      $SubtaskFilterComposer,
      $SubtaskOrderingComposer,
      $SubtaskAnnotationComposer,
      $SubtaskCreateCompanionBuilder,
      $SubtaskUpdateCompanionBuilder,
      (SubtaskData, $SubtaskReferences),
      SubtaskData,
      PrefetchHooks Function({bool routineId, bool routineLogSubtaskRefs})
    >;
typedef $RoutineLogCreateCompanionBuilder = RoutineLogCompanion Function({
  Value<int> id,
  required int routineId,
  required String date,
  Value<String> status,
  Value<String?> emotion,
  Value<String?> note,
});
typedef $RoutineLogUpdateCompanionBuilder = RoutineLogCompanion Function({
  Value<int> id,
  Value<int> routineId,
  Value<String> date,
  Value<String> status,
  Value<String?> emotion,
  Value<String?> note,
});

final class $RoutineLogReferences
    extends BaseReferences<_$AppDatabase, RoutineLog, RoutineLogData> {
  $RoutineLogReferences(super.$_db, super.$_table, super.$_typedResult);

  static Routine _routineIdTable(_$AppDatabase db) =>
      db.routine.createAlias('routine_log__routine_id__routine__id');

  $RoutineProcessedTableManager get routineId {
    final $_column = $_itemColumn<int>('routine_id')!;

    final manager = $RoutineTableManager(
      $_db,
      $_db.routine,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<RoutineLogSubtask, List<RoutineLogSubtaskData>>
  _routineLogSubtaskRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.routineLogSubtask,
        aliasName: 'routine_log__id__routine_log_subtask__routine_log_id',
      );

  $RoutineLogSubtaskProcessedTableManager get routineLogSubtaskRefs {
    final manager = $RoutineLogSubtaskTableManager(
      $_db,
      $_db.routineLogSubtask,
    ).filter((f) => f.routineLogId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _routineLogSubtaskRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<ChallengeAssignment, List<ChallengeAssignmentData>>
  _challengeAssignmentRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.challengeAssignment,
        aliasName: 'routine_log__id__challenge_assignment__routine_log_id',
      );

  $ChallengeAssignmentProcessedTableManager get challengeAssignmentRefs {
    final manager = $ChallengeAssignmentTableManager(
      $_db,
      $_db.challengeAssignment,
    ).filter((f) => f.routineLogId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _challengeAssignmentRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $RoutineLogFilterComposer extends Composer<_$AppDatabase, RoutineLog> {
  $RoutineLogFilterComposer({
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

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emotion => $composableBuilder(
    column: $table.emotion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $RoutineFilterComposer get routineId {
    final $RoutineFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routine,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineFilterComposer(
            $db: $db,
            $table: $db.routine,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> routineLogSubtaskRefs(
    Expression<bool> Function($RoutineLogSubtaskFilterComposer f) f,
  ) {
    final $RoutineLogSubtaskFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineLogSubtask,
      getReferencedColumn: (t) => t.routineLogId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineLogSubtaskFilterComposer(
            $db: $db,
            $table: $db.routineLogSubtask,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> challengeAssignmentRefs(
    Expression<bool> Function($ChallengeAssignmentFilterComposer f) f,
  ) {
    final $ChallengeAssignmentFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.challengeAssignment,
      getReferencedColumn: (t) => t.routineLogId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ChallengeAssignmentFilterComposer(
            $db: $db,
            $table: $db.challengeAssignment,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $RoutineLogOrderingComposer extends Composer<_$AppDatabase, RoutineLog> {
  $RoutineLogOrderingComposer({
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

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emotion => $composableBuilder(
    column: $table.emotion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $RoutineOrderingComposer get routineId {
    final $RoutineOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routine,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineOrderingComposer(
            $db: $db,
            $table: $db.routine,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $RoutineLogAnnotationComposer
    extends Composer<_$AppDatabase, RoutineLog> {
  $RoutineLogAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get emotion =>
      $composableBuilder(column: $table.emotion, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $RoutineAnnotationComposer get routineId {
    final $RoutineAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routine,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineAnnotationComposer(
            $db: $db,
            $table: $db.routine,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> routineLogSubtaskRefs<T extends Object>(
    Expression<T> Function($RoutineLogSubtaskAnnotationComposer a) f,
  ) {
    final $RoutineLogSubtaskAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineLogSubtask,
      getReferencedColumn: (t) => t.routineLogId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineLogSubtaskAnnotationComposer(
            $db: $db,
            $table: $db.routineLogSubtask,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> challengeAssignmentRefs<T extends Object>(
    Expression<T> Function($ChallengeAssignmentAnnotationComposer a) f,
  ) {
    final $ChallengeAssignmentAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.challengeAssignment,
      getReferencedColumn: (t) => t.routineLogId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ChallengeAssignmentAnnotationComposer(
            $db: $db,
            $table: $db.challengeAssignment,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $RoutineLogTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          RoutineLog,
          RoutineLogData,
          $RoutineLogFilterComposer,
          $RoutineLogOrderingComposer,
          $RoutineLogAnnotationComposer,
          $RoutineLogCreateCompanionBuilder,
          $RoutineLogUpdateCompanionBuilder,
          (RoutineLogData, $RoutineLogReferences),
          RoutineLogData,
          PrefetchHooks Function({
            bool routineId,
            bool routineLogSubtaskRefs,
            bool challengeAssignmentRefs,
          })
        > {
  $RoutineLogTableManager(_$AppDatabase db, RoutineLog table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $RoutineLogFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $RoutineLogOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $RoutineLogAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> routineId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> emotion = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => RoutineLogCompanion(
                id: id,
                routineId: routineId,
                date: date,
                status: status,
                emotion: emotion,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int routineId,
                required String date,
                Value<String> status = const Value.absent(),
                Value<String?> emotion = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => RoutineLogCompanion.insert(
                id: id,
                routineId: routineId,
                date: date,
                status: status,
                emotion: emotion,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<RoutineLog, RoutineLogData>(table),
                  $RoutineLogReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                routineId = false,
                routineLogSubtaskRefs = false,
                challengeAssignmentRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (routineLogSubtaskRefs) db.routineLogSubtask,
                    if (challengeAssignmentRefs) db.challengeAssignment,
                  ],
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
                        if (routineId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.routineId,
                            referencedTable: $RoutineLogReferences
                                ._routineIdTable(db),
                            referencedColumn: $RoutineLogReferences
                                ._routineIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (routineLogSubtaskRefs)
                        await $_getPrefetchedDataByColumns<
                          RoutineLogData,
                          RoutineLog,
                          RoutineLogSubtaskData,
                          RoutineLogSubtask
                        >(
                          currentTable: table,
                          referencedTable: $RoutineLogReferences
                              ._routineLogSubtaskRefsTable(db),
                          managerFromTypedResult: (p0) => $RoutineLogReferences(
                            db,
                            table,
                            p0,
                          ).routineLogSubtaskRefs,
                          currentColumn: 'id',
                          referencedColumn: 'routine_log_id',
                          typedResults: items,
                        ),
                      if (challengeAssignmentRefs)
                        await $_getPrefetchedDataByColumns<
                          RoutineLogData,
                          RoutineLog,
                          ChallengeAssignmentData,
                          ChallengeAssignment
                        >(
                          currentTable: table,
                          referencedTable: $RoutineLogReferences
                              ._challengeAssignmentRefsTable(db),
                          managerFromTypedResult: (p0) => $RoutineLogReferences(
                            db,
                            table,
                            p0,
                          ).challengeAssignmentRefs,
                          currentColumn: 'id',
                          referencedColumn: 'routine_log_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $RoutineLogProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      RoutineLog,
      RoutineLogData,
      $RoutineLogFilterComposer,
      $RoutineLogOrderingComposer,
      $RoutineLogAnnotationComposer,
      $RoutineLogCreateCompanionBuilder,
      $RoutineLogUpdateCompanionBuilder,
      (RoutineLogData, $RoutineLogReferences),
      RoutineLogData,
      PrefetchHooks Function({
        bool routineId,
        bool routineLogSubtaskRefs,
        bool challengeAssignmentRefs,
      })
    >;
typedef $RoutineLogSubtaskCreateCompanionBuilder =
    RoutineLogSubtaskCompanion Function({
      required int routineLogId,
      required int subtaskId,
      Value<int> completed,
      Value<int> rowid,
    });
typedef $RoutineLogSubtaskUpdateCompanionBuilder =
    RoutineLogSubtaskCompanion Function({
      Value<int> routineLogId,
      Value<int> subtaskId,
      Value<int> completed,
      Value<int> rowid,
    });

final class $RoutineLogSubtaskReferences
    extends
        BaseReferences<
          _$AppDatabase,
          RoutineLogSubtask,
          RoutineLogSubtaskData
        > {
  $RoutineLogSubtaskReferences(super.$_db, super.$_table, super.$_typedResult);

  static RoutineLog _routineLogIdTable(_$AppDatabase db) => db.routineLog
      .createAlias('routine_log_subtask__routine_log_id__routine_log__id');

  $RoutineLogProcessedTableManager get routineLogId {
    final $_column = $_itemColumn<int>('routine_log_id')!;

    final manager = $RoutineLogTableManager(
      $_db,
      $_db.routineLog,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineLogIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static Subtask _subtaskIdTable(_$AppDatabase db) =>
      db.subtask.createAlias('routine_log_subtask__subtask_id__subtask__id');

  $SubtaskProcessedTableManager get subtaskId {
    final $_column = $_itemColumn<int>('subtask_id')!;

    final manager = $SubtaskTableManager(
      $_db,
      $_db.subtask,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_subtaskIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $RoutineLogSubtaskFilterComposer
    extends Composer<_$AppDatabase, RoutineLogSubtask> {
  $RoutineLogSubtaskFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );

  $RoutineLogFilterComposer get routineLogId {
    final $RoutineLogFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineLogId,
      referencedTable: $db.routineLog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineLogFilterComposer(
            $db: $db,
            $table: $db.routineLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $SubtaskFilterComposer get subtaskId {
    final $SubtaskFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subtaskId,
      referencedTable: $db.subtask,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SubtaskFilterComposer(
            $db: $db,
            $table: $db.subtask,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $RoutineLogSubtaskOrderingComposer
    extends Composer<_$AppDatabase, RoutineLogSubtask> {
  $RoutineLogSubtaskOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );

  $RoutineLogOrderingComposer get routineLogId {
    final $RoutineLogOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineLogId,
      referencedTable: $db.routineLog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineLogOrderingComposer(
            $db: $db,
            $table: $db.routineLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $SubtaskOrderingComposer get subtaskId {
    final $SubtaskOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subtaskId,
      referencedTable: $db.subtask,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SubtaskOrderingComposer(
            $db: $db,
            $table: $db.subtask,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $RoutineLogSubtaskAnnotationComposer
    extends Composer<_$AppDatabase, RoutineLogSubtask> {
  $RoutineLogSubtaskAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);

  $RoutineLogAnnotationComposer get routineLogId {
    final $RoutineLogAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineLogId,
      referencedTable: $db.routineLog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineLogAnnotationComposer(
            $db: $db,
            $table: $db.routineLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $SubtaskAnnotationComposer get subtaskId {
    final $SubtaskAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subtaskId,
      referencedTable: $db.subtask,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SubtaskAnnotationComposer(
            $db: $db,
            $table: $db.subtask,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $RoutineLogSubtaskTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          RoutineLogSubtask,
          RoutineLogSubtaskData,
          $RoutineLogSubtaskFilterComposer,
          $RoutineLogSubtaskOrderingComposer,
          $RoutineLogSubtaskAnnotationComposer,
          $RoutineLogSubtaskCreateCompanionBuilder,
          $RoutineLogSubtaskUpdateCompanionBuilder,
          (RoutineLogSubtaskData, $RoutineLogSubtaskReferences),
          RoutineLogSubtaskData,
          PrefetchHooks Function({bool routineLogId, bool subtaskId})
        > {
  $RoutineLogSubtaskTableManager(_$AppDatabase db, RoutineLogSubtask table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $RoutineLogSubtaskFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $RoutineLogSubtaskOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $RoutineLogSubtaskAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> routineLogId = const Value.absent(),
                Value<int> subtaskId = const Value.absent(),
                Value<int> completed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutineLogSubtaskCompanion(
                routineLogId: routineLogId,
                subtaskId: subtaskId,
                completed: completed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int routineLogId,
                required int subtaskId,
                Value<int> completed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutineLogSubtaskCompanion.insert(
                routineLogId: routineLogId,
                subtaskId: subtaskId,
                completed: completed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<RoutineLogSubtask, RoutineLogSubtaskData>(table),
                  $RoutineLogSubtaskReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({routineLogId = false, subtaskId = false}) {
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
                    if (routineLogId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.routineLogId,
                        referencedTable: $RoutineLogSubtaskReferences
                            ._routineLogIdTable(db),
                        referencedColumn: $RoutineLogSubtaskReferences
                            ._routineLogIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (subtaskId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.subtaskId,
                        referencedTable: $RoutineLogSubtaskReferences
                            ._subtaskIdTable(db),
                        referencedColumn: $RoutineLogSubtaskReferences
                            ._subtaskIdTable(db)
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

typedef $RoutineLogSubtaskProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      RoutineLogSubtask,
      RoutineLogSubtaskData,
      $RoutineLogSubtaskFilterComposer,
      $RoutineLogSubtaskOrderingComposer,
      $RoutineLogSubtaskAnnotationComposer,
      $RoutineLogSubtaskCreateCompanionBuilder,
      $RoutineLogSubtaskUpdateCompanionBuilder,
      (RoutineLogSubtaskData, $RoutineLogSubtaskReferences),
      RoutineLogSubtaskData,
      PrefetchHooks Function({bool routineLogId, bool subtaskId})
    >;
typedef $AppCreateCompanionBuilder = AppCompanion Function({
  Value<int> id,
  required String name,
  required String packageName,
  Value<int> isBlacklisted,
});
typedef $AppUpdateCompanionBuilder = AppCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> packageName,
  Value<int> isBlacklisted,
});

final class $AppReferences extends BaseReferences<_$AppDatabase, App, AppData> {
  $AppReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<RoutineApp, List<RoutineAppData>>
  _routineAppRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.routineApp,
    aliasName: 'app__id__routine_app__app_id',
  );

  $RoutineAppProcessedTableManager get routineAppRefs {
    final manager = $RoutineAppTableManager(
      $_db,
      $_db.routineApp,
    ).filter((f) => f.appId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_routineAppRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<FocusSessionApp, List<FocusSessionAppData>>
  _focusSessionAppRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.focusSessionApp,
    aliasName: 'app__id__focus_session_app__app_id',
  );

  $FocusSessionAppProcessedTableManager get focusSessionAppRefs {
    final manager = $FocusSessionAppTableManager(
      $_db,
      $_db.focusSessionApp,
    ).filter((f) => f.appId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _focusSessionAppRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<ChallengeAssignment, List<ChallengeAssignmentData>>
  _challengeAssignmentRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.challengeAssignment,
        aliasName: 'app__id__challenge_assignment__app_id',
      );

  $ChallengeAssignmentProcessedTableManager get challengeAssignmentRefs {
    final manager = $ChallengeAssignmentTableManager(
      $_db,
      $_db.challengeAssignment,
    ).filter((f) => f.appId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _challengeAssignmentRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<DailyUsage, List<DailyUsageData>>
  _dailyUsageRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dailyUsage,
    aliasName: 'app__id__daily_usage__app_id',
  );

  $DailyUsageProcessedTableManager get dailyUsageRefs {
    final manager = $DailyUsageTableManager(
      $_db,
      $_db.dailyUsage,
    ).filter((f) => f.appId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dailyUsageRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $AppFilterComposer extends Composer<_$AppDatabase, App> {
  $AppFilterComposer({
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

  ColumnFilters<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isBlacklisted => $composableBuilder(
    column: $table.isBlacklisted,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> routineAppRefs(
    Expression<bool> Function($RoutineAppFilterComposer f) f,
  ) {
    final $RoutineAppFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineApp,
      getReferencedColumn: (t) => t.appId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineAppFilterComposer(
            $db: $db,
            $table: $db.routineApp,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> focusSessionAppRefs(
    Expression<bool> Function($FocusSessionAppFilterComposer f) f,
  ) {
    final $FocusSessionAppFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.focusSessionApp,
      getReferencedColumn: (t) => t.appId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FocusSessionAppFilterComposer(
            $db: $db,
            $table: $db.focusSessionApp,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> challengeAssignmentRefs(
    Expression<bool> Function($ChallengeAssignmentFilterComposer f) f,
  ) {
    final $ChallengeAssignmentFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.challengeAssignment,
      getReferencedColumn: (t) => t.appId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ChallengeAssignmentFilterComposer(
            $db: $db,
            $table: $db.challengeAssignment,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dailyUsageRefs(
    Expression<bool> Function($DailyUsageFilterComposer f) f,
  ) {
    final $DailyUsageFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dailyUsage,
      getReferencedColumn: (t) => t.appId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $DailyUsageFilterComposer(
            $db: $db,
            $table: $db.dailyUsage,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $AppOrderingComposer extends Composer<_$AppDatabase, App> {
  $AppOrderingComposer({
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

  ColumnOrderings<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isBlacklisted => $composableBuilder(
    column: $table.isBlacklisted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $AppAnnotationComposer extends Composer<_$AppDatabase, App> {
  $AppAnnotationComposer({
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

  GeneratedColumn<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get isBlacklisted => $composableBuilder(
    column: $table.isBlacklisted,
    builder: (column) => column,
  );

  Expression<T> routineAppRefs<T extends Object>(
    Expression<T> Function($RoutineAppAnnotationComposer a) f,
  ) {
    final $RoutineAppAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineApp,
      getReferencedColumn: (t) => t.appId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineAppAnnotationComposer(
            $db: $db,
            $table: $db.routineApp,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> focusSessionAppRefs<T extends Object>(
    Expression<T> Function($FocusSessionAppAnnotationComposer a) f,
  ) {
    final $FocusSessionAppAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.focusSessionApp,
      getReferencedColumn: (t) => t.appId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FocusSessionAppAnnotationComposer(
            $db: $db,
            $table: $db.focusSessionApp,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> challengeAssignmentRefs<T extends Object>(
    Expression<T> Function($ChallengeAssignmentAnnotationComposer a) f,
  ) {
    final $ChallengeAssignmentAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.challengeAssignment,
      getReferencedColumn: (t) => t.appId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ChallengeAssignmentAnnotationComposer(
            $db: $db,
            $table: $db.challengeAssignment,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dailyUsageRefs<T extends Object>(
    Expression<T> Function($DailyUsageAnnotationComposer a) f,
  ) {
    final $DailyUsageAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dailyUsage,
      getReferencedColumn: (t) => t.appId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $DailyUsageAnnotationComposer(
            $db: $db,
            $table: $db.dailyUsage,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $AppTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          App,
          AppData,
          $AppFilterComposer,
          $AppOrderingComposer,
          $AppAnnotationComposer,
          $AppCreateCompanionBuilder,
          $AppUpdateCompanionBuilder,
          (AppData, $AppReferences),
          AppData,
          PrefetchHooks Function({
            bool routineAppRefs,
            bool focusSessionAppRefs,
            bool challengeAssignmentRefs,
            bool dailyUsageRefs,
          })
        > {
  $AppTableManager(_$AppDatabase db, App table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $AppFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $AppOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $AppAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> packageName = const Value.absent(),
                Value<int> isBlacklisted = const Value.absent(),
              }) => AppCompanion(
                id: id,
                name: name,
                packageName: packageName,
                isBlacklisted: isBlacklisted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String packageName,
                Value<int> isBlacklisted = const Value.absent(),
              }) => AppCompanion.insert(
                id: id,
                name: name,
                packageName: packageName,
                isBlacklisted: isBlacklisted,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<App, AppData>(table),
                  $AppReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                routineAppRefs = false,
                focusSessionAppRefs = false,
                challengeAssignmentRefs = false,
                dailyUsageRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (routineAppRefs) db.routineApp,
                    if (focusSessionAppRefs) db.focusSessionApp,
                    if (challengeAssignmentRefs) db.challengeAssignment,
                    if (dailyUsageRefs) db.dailyUsage,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (routineAppRefs)
                        await $_getPrefetchedDataByColumns<
                          AppData,
                          App,
                          RoutineAppData,
                          RoutineApp
                        >(
                          currentTable: table,
                          referencedTable: $AppReferences._routineAppRefsTable(
                            db,
                          ),
                          managerFromTypedResult: (p0) =>
                              $AppReferences(db, table, p0).routineAppRefs,
                          currentColumn: 'id',
                          referencedColumn: 'app_id',
                          typedResults: items,
                        ),
                      if (focusSessionAppRefs)
                        await $_getPrefetchedDataByColumns<
                          AppData,
                          App,
                          FocusSessionAppData,
                          FocusSessionApp
                        >(
                          currentTable: table,
                          referencedTable: $AppReferences
                              ._focusSessionAppRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $AppReferences(db, table, p0).focusSessionAppRefs,
                          currentColumn: 'id',
                          referencedColumn: 'app_id',
                          typedResults: items,
                        ),
                      if (challengeAssignmentRefs)
                        await $_getPrefetchedDataByColumns<
                          AppData,
                          App,
                          ChallengeAssignmentData,
                          ChallengeAssignment
                        >(
                          currentTable: table,
                          referencedTable: $AppReferences
                              ._challengeAssignmentRefsTable(db),
                          managerFromTypedResult: (p0) => $AppReferences(
                            db,
                            table,
                            p0,
                          ).challengeAssignmentRefs,
                          currentColumn: 'id',
                          referencedColumn: 'app_id',
                          typedResults: items,
                        ),
                      if (dailyUsageRefs)
                        await $_getPrefetchedDataByColumns<
                          AppData,
                          App,
                          DailyUsageData,
                          DailyUsage
                        >(
                          currentTable: table,
                          referencedTable: $AppReferences._dailyUsageRefsTable(
                            db,
                          ),
                          managerFromTypedResult: (p0) =>
                              $AppReferences(db, table, p0).dailyUsageRefs,
                          currentColumn: 'id',
                          referencedColumn: 'app_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $AppProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      App,
      AppData,
      $AppFilterComposer,
      $AppOrderingComposer,
      $AppAnnotationComposer,
      $AppCreateCompanionBuilder,
      $AppUpdateCompanionBuilder,
      (AppData, $AppReferences),
      AppData,
      PrefetchHooks Function({
        bool routineAppRefs,
        bool focusSessionAppRefs,
        bool challengeAssignmentRefs,
        bool dailyUsageRefs,
      })
    >;
typedef $RoutineAppCreateCompanionBuilder = RoutineAppCompanion Function({
  required int routineId,
  required int appId,
  required String classification,
  Value<int> rowid,
});
typedef $RoutineAppUpdateCompanionBuilder = RoutineAppCompanion Function({
  Value<int> routineId,
  Value<int> appId,
  Value<String> classification,
  Value<int> rowid,
});

final class $RoutineAppReferences
    extends BaseReferences<_$AppDatabase, RoutineApp, RoutineAppData> {
  $RoutineAppReferences(super.$_db, super.$_table, super.$_typedResult);

  static Routine _routineIdTable(_$AppDatabase db) =>
      db.routine.createAlias('routine_app__routine_id__routine__id');

  $RoutineProcessedTableManager get routineId {
    final $_column = $_itemColumn<int>('routine_id')!;

    final manager = $RoutineTableManager(
      $_db,
      $_db.routine,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static App _appIdTable(_$AppDatabase db) =>
      db.app.createAlias('routine_app__app_id__app__id');

  $AppProcessedTableManager get appId {
    final $_column = $_itemColumn<int>('app_id')!;

    final manager = $AppTableManager(
      $_db,
      $_db.app,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_appIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $RoutineAppFilterComposer extends Composer<_$AppDatabase, RoutineApp> {
  $RoutineAppFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get classification => $composableBuilder(
    column: $table.classification,
    builder: (column) => ColumnFilters(column),
  );

  $RoutineFilterComposer get routineId {
    final $RoutineFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routine,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineFilterComposer(
            $db: $db,
            $table: $db.routine,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $AppFilterComposer get appId {
    final $AppFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appId,
      referencedTable: $db.app,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AppFilterComposer(
            $db: $db,
            $table: $db.app,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $RoutineAppOrderingComposer extends Composer<_$AppDatabase, RoutineApp> {
  $RoutineAppOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get classification => $composableBuilder(
    column: $table.classification,
    builder: (column) => ColumnOrderings(column),
  );

  $RoutineOrderingComposer get routineId {
    final $RoutineOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routine,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineOrderingComposer(
            $db: $db,
            $table: $db.routine,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $AppOrderingComposer get appId {
    final $AppOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appId,
      referencedTable: $db.app,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AppOrderingComposer(
            $db: $db,
            $table: $db.app,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $RoutineAppAnnotationComposer
    extends Composer<_$AppDatabase, RoutineApp> {
  $RoutineAppAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get classification => $composableBuilder(
    column: $table.classification,
    builder: (column) => column,
  );

  $RoutineAnnotationComposer get routineId {
    final $RoutineAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routine,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineAnnotationComposer(
            $db: $db,
            $table: $db.routine,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $AppAnnotationComposer get appId {
    final $AppAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appId,
      referencedTable: $db.app,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AppAnnotationComposer(
            $db: $db,
            $table: $db.app,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $RoutineAppTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          RoutineApp,
          RoutineAppData,
          $RoutineAppFilterComposer,
          $RoutineAppOrderingComposer,
          $RoutineAppAnnotationComposer,
          $RoutineAppCreateCompanionBuilder,
          $RoutineAppUpdateCompanionBuilder,
          (RoutineAppData, $RoutineAppReferences),
          RoutineAppData,
          PrefetchHooks Function({bool routineId, bool appId})
        > {
  $RoutineAppTableManager(_$AppDatabase db, RoutineApp table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $RoutineAppFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $RoutineAppOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $RoutineAppAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> routineId = const Value.absent(),
                Value<int> appId = const Value.absent(),
                Value<String> classification = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutineAppCompanion(
                routineId: routineId,
                appId: appId,
                classification: classification,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int routineId,
                required int appId,
                required String classification,
                Value<int> rowid = const Value.absent(),
              }) => RoutineAppCompanion.insert(
                routineId: routineId,
                appId: appId,
                classification: classification,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<RoutineApp, RoutineAppData>(table),
                  $RoutineAppReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({routineId = false, appId = false}) {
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
                    if (routineId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.routineId,
                        referencedTable: $RoutineAppReferences._routineIdTable(
                          db,
                        ),
                        referencedColumn: $RoutineAppReferences
                            ._routineIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (appId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.appId,
                        referencedTable: $RoutineAppReferences._appIdTable(db),
                        referencedColumn: $RoutineAppReferences
                            ._appIdTable(db)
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

typedef $RoutineAppProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      RoutineApp,
      RoutineAppData,
      $RoutineAppFilterComposer,
      $RoutineAppOrderingComposer,
      $RoutineAppAnnotationComposer,
      $RoutineAppCreateCompanionBuilder,
      $RoutineAppUpdateCompanionBuilder,
      (RoutineAppData, $RoutineAppReferences),
      RoutineAppData,
      PrefetchHooks Function({bool routineId, bool appId})
    >;
typedef $FocusSessionCreateCompanionBuilder = FocusSessionCompanion Function({
  Value<int> id,
  Value<int?> routineId,
  required String startedAt,
  Value<String?> endedAt,
  required int plannedMinutes,
  Value<int?> actualMinutes,
  Value<String> status,
});
typedef $FocusSessionUpdateCompanionBuilder = FocusSessionCompanion Function({
  Value<int> id,
  Value<int?> routineId,
  Value<String> startedAt,
  Value<String?> endedAt,
  Value<int> plannedMinutes,
  Value<int?> actualMinutes,
  Value<String> status,
});

final class $FocusSessionReferences
    extends BaseReferences<_$AppDatabase, FocusSession, FocusSessionData> {
  $FocusSessionReferences(super.$_db, super.$_table, super.$_typedResult);

  static Routine _routineIdTable(_$AppDatabase db) =>
      db.routine.createAlias('focus_session__routine_id__routine__id');

  $RoutineProcessedTableManager? get routineId {
    final $_column = $_itemColumn<int>('routine_id');
    if ($_column == null) return null;
    final manager = $RoutineTableManager(
      $_db,
      $_db.routine,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<FocusSessionApp, List<FocusSessionAppData>>
  _focusSessionAppRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.focusSessionApp,
    aliasName: 'focus_session__id__focus_session_app__session_id',
  );

  $FocusSessionAppProcessedTableManager get focusSessionAppRefs {
    final manager = $FocusSessionAppTableManager(
      $_db,
      $_db.focusSessionApp,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _focusSessionAppRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $FocusSessionFilterComposer
    extends Composer<_$AppDatabase, FocusSession> {
  $FocusSessionFilterComposer({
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

  ColumnFilters<String> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plannedMinutes => $composableBuilder(
    column: $table.plannedMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualMinutes => $composableBuilder(
    column: $table.actualMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $RoutineFilterComposer get routineId {
    final $RoutineFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routine,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineFilterComposer(
            $db: $db,
            $table: $db.routine,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> focusSessionAppRefs(
    Expression<bool> Function($FocusSessionAppFilterComposer f) f,
  ) {
    final $FocusSessionAppFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.focusSessionApp,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FocusSessionAppFilterComposer(
            $db: $db,
            $table: $db.focusSessionApp,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $FocusSessionOrderingComposer
    extends Composer<_$AppDatabase, FocusSession> {
  $FocusSessionOrderingComposer({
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

  ColumnOrderings<String> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plannedMinutes => $composableBuilder(
    column: $table.plannedMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualMinutes => $composableBuilder(
    column: $table.actualMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $RoutineOrderingComposer get routineId {
    final $RoutineOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routine,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineOrderingComposer(
            $db: $db,
            $table: $db.routine,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $FocusSessionAnnotationComposer
    extends Composer<_$AppDatabase, FocusSession> {
  $FocusSessionAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<String> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get plannedMinutes => $composableBuilder(
    column: $table.plannedMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get actualMinutes => $composableBuilder(
    column: $table.actualMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $RoutineAnnotationComposer get routineId {
    final $RoutineAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routine,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineAnnotationComposer(
            $db: $db,
            $table: $db.routine,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> focusSessionAppRefs<T extends Object>(
    Expression<T> Function($FocusSessionAppAnnotationComposer a) f,
  ) {
    final $FocusSessionAppAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.focusSessionApp,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FocusSessionAppAnnotationComposer(
            $db: $db,
            $table: $db.focusSessionApp,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $FocusSessionTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          FocusSession,
          FocusSessionData,
          $FocusSessionFilterComposer,
          $FocusSessionOrderingComposer,
          $FocusSessionAnnotationComposer,
          $FocusSessionCreateCompanionBuilder,
          $FocusSessionUpdateCompanionBuilder,
          (FocusSessionData, $FocusSessionReferences),
          FocusSessionData,
          PrefetchHooks Function({bool routineId, bool focusSessionAppRefs})
        > {
  $FocusSessionTableManager(_$AppDatabase db, FocusSession table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $FocusSessionFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $FocusSessionOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $FocusSessionAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> routineId = const Value.absent(),
                Value<String> startedAt = const Value.absent(),
                Value<String?> endedAt = const Value.absent(),
                Value<int> plannedMinutes = const Value.absent(),
                Value<int?> actualMinutes = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => FocusSessionCompanion(
                id: id,
                routineId: routineId,
                startedAt: startedAt,
                endedAt: endedAt,
                plannedMinutes: plannedMinutes,
                actualMinutes: actualMinutes,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> routineId = const Value.absent(),
                required String startedAt,
                Value<String?> endedAt = const Value.absent(),
                required int plannedMinutes,
                Value<int?> actualMinutes = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => FocusSessionCompanion.insert(
                id: id,
                routineId: routineId,
                startedAt: startedAt,
                endedAt: endedAt,
                plannedMinutes: plannedMinutes,
                actualMinutes: actualMinutes,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<FocusSession, FocusSessionData>(table),
                  $FocusSessionReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({routineId = false, focusSessionAppRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (focusSessionAppRefs) db.focusSessionApp,
                  ],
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
                        if (routineId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.routineId,
                            referencedTable: $FocusSessionReferences
                                ._routineIdTable(db),
                            referencedColumn: $FocusSessionReferences
                                ._routineIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (focusSessionAppRefs)
                        await $_getPrefetchedDataByColumns<
                          FocusSessionData,
                          FocusSession,
                          FocusSessionAppData,
                          FocusSessionApp
                        >(
                          currentTable: table,
                          referencedTable: $FocusSessionReferences
                              ._focusSessionAppRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $FocusSessionReferences(
                                db,
                                table,
                                p0,
                              ).focusSessionAppRefs,
                          currentColumn: 'id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $FocusSessionProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      FocusSession,
      FocusSessionData,
      $FocusSessionFilterComposer,
      $FocusSessionOrderingComposer,
      $FocusSessionAnnotationComposer,
      $FocusSessionCreateCompanionBuilder,
      $FocusSessionUpdateCompanionBuilder,
      (FocusSessionData, $FocusSessionReferences),
      FocusSessionData,
      PrefetchHooks Function({bool routineId, bool focusSessionAppRefs})
    >;
typedef $FocusSessionAppCreateCompanionBuilder =
    FocusSessionAppCompanion Function({
      required int sessionId,
      required int appId,
      Value<int> rowid,
    });
typedef $FocusSessionAppUpdateCompanionBuilder =
    FocusSessionAppCompanion Function({
      Value<int> sessionId,
      Value<int> appId,
      Value<int> rowid,
    });

final class $FocusSessionAppReferences
    extends
        BaseReferences<_$AppDatabase, FocusSessionApp, FocusSessionAppData> {
  $FocusSessionAppReferences(super.$_db, super.$_table, super.$_typedResult);

  static FocusSession _sessionIdTable(_$AppDatabase db) => db.focusSession
      .createAlias('focus_session_app__session_id__focus_session__id');

  $FocusSessionProcessedTableManager get sessionId {
    final $_column = $_itemColumn<int>('session_id')!;

    final manager = $FocusSessionTableManager(
      $_db,
      $_db.focusSession,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static App _appIdTable(_$AppDatabase db) =>
      db.app.createAlias('focus_session_app__app_id__app__id');

  $AppProcessedTableManager get appId {
    final $_column = $_itemColumn<int>('app_id')!;

    final manager = $AppTableManager(
      $_db,
      $_db.app,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_appIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $FocusSessionAppFilterComposer
    extends Composer<_$AppDatabase, FocusSessionApp> {
  $FocusSessionAppFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $FocusSessionFilterComposer get sessionId {
    final $FocusSessionFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.focusSession,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FocusSessionFilterComposer(
            $db: $db,
            $table: $db.focusSession,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $AppFilterComposer get appId {
    final $AppFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appId,
      referencedTable: $db.app,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AppFilterComposer(
            $db: $db,
            $table: $db.app,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $FocusSessionAppOrderingComposer
    extends Composer<_$AppDatabase, FocusSessionApp> {
  $FocusSessionAppOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $FocusSessionOrderingComposer get sessionId {
    final $FocusSessionOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.focusSession,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FocusSessionOrderingComposer(
            $db: $db,
            $table: $db.focusSession,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $AppOrderingComposer get appId {
    final $AppOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appId,
      referencedTable: $db.app,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AppOrderingComposer(
            $db: $db,
            $table: $db.app,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $FocusSessionAppAnnotationComposer
    extends Composer<_$AppDatabase, FocusSessionApp> {
  $FocusSessionAppAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $FocusSessionAnnotationComposer get sessionId {
    final $FocusSessionAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.focusSession,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FocusSessionAnnotationComposer(
            $db: $db,
            $table: $db.focusSession,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $AppAnnotationComposer get appId {
    final $AppAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appId,
      referencedTable: $db.app,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AppAnnotationComposer(
            $db: $db,
            $table: $db.app,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $FocusSessionAppTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          FocusSessionApp,
          FocusSessionAppData,
          $FocusSessionAppFilterComposer,
          $FocusSessionAppOrderingComposer,
          $FocusSessionAppAnnotationComposer,
          $FocusSessionAppCreateCompanionBuilder,
          $FocusSessionAppUpdateCompanionBuilder,
          (FocusSessionAppData, $FocusSessionAppReferences),
          FocusSessionAppData,
          PrefetchHooks Function({bool sessionId, bool appId})
        > {
  $FocusSessionAppTableManager(_$AppDatabase db, FocusSessionApp table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $FocusSessionAppFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $FocusSessionAppOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $FocusSessionAppAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> sessionId = const Value.absent(),
                Value<int> appId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FocusSessionAppCompanion(
                sessionId: sessionId,
                appId: appId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int sessionId,
                required int appId,
                Value<int> rowid = const Value.absent(),
              }) => FocusSessionAppCompanion.insert(
                sessionId: sessionId,
                appId: appId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<FocusSessionApp, FocusSessionAppData>(table),
                  $FocusSessionAppReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false, appId = false}) {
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
                    if (sessionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sessionId,
                        referencedTable: $FocusSessionAppReferences
                            ._sessionIdTable(db),
                        referencedColumn: $FocusSessionAppReferences
                            ._sessionIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (appId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.appId,
                        referencedTable: $FocusSessionAppReferences._appIdTable(
                          db,
                        ),
                        referencedColumn: $FocusSessionAppReferences
                            ._appIdTable(db)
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

typedef $FocusSessionAppProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      FocusSessionApp,
      FocusSessionAppData,
      $FocusSessionAppFilterComposer,
      $FocusSessionAppOrderingComposer,
      $FocusSessionAppAnnotationComposer,
      $FocusSessionAppCreateCompanionBuilder,
      $FocusSessionAppUpdateCompanionBuilder,
      (FocusSessionAppData, $FocusSessionAppReferences),
      FocusSessionAppData,
      PrefetchHooks Function({bool sessionId, bool appId})
    >;
typedef $DayCreateCompanionBuilder = DayCompanion Function({
  Value<String?> date,
  Value<String> status,
  Value<String?> rewardHourStartedAt,
  Value<int> rowid,
});
typedef $DayUpdateCompanionBuilder = DayCompanion Function({
  Value<String?> date,
  Value<String> status,
  Value<String?> rewardHourStartedAt,
  Value<int> rowid,
});

final class $DayReferences extends BaseReferences<_$AppDatabase, Day, DayData> {
  $DayReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<ChallengeAssignment, List<ChallengeAssignmentData>>
  _challengeAssignmentRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.challengeAssignment,
        aliasName: 'day__date__challenge_assignment__day_date',
      );

  $ChallengeAssignmentProcessedTableManager get challengeAssignmentRefs {
    final manager = $ChallengeAssignmentTableManager(
      $_db,
      $_db.challengeAssignment,
    ).filter((f) => f.dayDate.date.sqlEquals($_itemColumn<String>('date')));

    final cache = $_typedResult.readTableOrNull(
      _challengeAssignmentRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $DayFilterComposer extends Composer<_$AppDatabase, Day> {
  $DayFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rewardHourStartedAt => $composableBuilder(
    column: $table.rewardHourStartedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> challengeAssignmentRefs(
    Expression<bool> Function($ChallengeAssignmentFilterComposer f) f,
  ) {
    final $ChallengeAssignmentFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.date,
      referencedTable: $db.challengeAssignment,
      getReferencedColumn: (t) => t.dayDate,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ChallengeAssignmentFilterComposer(
            $db: $db,
            $table: $db.challengeAssignment,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $DayOrderingComposer extends Composer<_$AppDatabase, Day> {
  $DayOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rewardHourStartedAt => $composableBuilder(
    column: $table.rewardHourStartedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $DayAnnotationComposer extends Composer<_$AppDatabase, Day> {
  $DayAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get rewardHourStartedAt => $composableBuilder(
    column: $table.rewardHourStartedAt,
    builder: (column) => column,
  );

  Expression<T> challengeAssignmentRefs<T extends Object>(
    Expression<T> Function($ChallengeAssignmentAnnotationComposer a) f,
  ) {
    final $ChallengeAssignmentAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.date,
      referencedTable: $db.challengeAssignment,
      getReferencedColumn: (t) => t.dayDate,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ChallengeAssignmentAnnotationComposer(
            $db: $db,
            $table: $db.challengeAssignment,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $DayTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Day,
          DayData,
          $DayFilterComposer,
          $DayOrderingComposer,
          $DayAnnotationComposer,
          $DayCreateCompanionBuilder,
          $DayUpdateCompanionBuilder,
          (DayData, $DayReferences),
          DayData,
          PrefetchHooks Function({bool challengeAssignmentRefs})
        > {
  $DayTableManager(_$AppDatabase db, Day table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $DayFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $DayOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $DayAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> date = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> rewardHourStartedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DayCompanion(
                date: date,
                status: status,
                rewardHourStartedAt: rewardHourStartedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> date = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> rewardHourStartedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DayCompanion.insert(
                date: date,
                status: status,
                rewardHourStartedAt: rewardHourStartedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Day, DayData>(table),
                  $DayReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({challengeAssignmentRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (challengeAssignmentRefs) db.challengeAssignment,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (challengeAssignmentRefs)
                    await $_getPrefetchedDataByColumns<
                      DayData,
                      Day,
                      ChallengeAssignmentData,
                      ChallengeAssignment
                    >(
                      currentTable: table,
                      referencedTable: $DayReferences
                          ._challengeAssignmentRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $DayReferences(db, table, p0).challengeAssignmentRefs,
                      currentColumn: 'date',
                      referencedColumn: 'day_date',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $DayProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Day,
      DayData,
      $DayFilterComposer,
      $DayOrderingComposer,
      $DayAnnotationComposer,
      $DayCreateCompanionBuilder,
      $DayUpdateCompanionBuilder,
      (DayData, $DayReferences),
      DayData,
      PrefetchHooks Function({bool challengeAssignmentRefs})
    >;
typedef $ChallengeCreateCompanionBuilder = ChallengeCompanion Function({
  Value<int> id,
  required String title,
  required String instruction,
  required int level,
});
typedef $ChallengeUpdateCompanionBuilder = ChallengeCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String> instruction,
  Value<int> level,
});

final class $ChallengeReferences
    extends BaseReferences<_$AppDatabase, Challenge, ChallengeData> {
  $ChallengeReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<ChallengeAssignment, List<ChallengeAssignmentData>>
  _challengeAssignmentRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.challengeAssignment,
        aliasName: 'challenge__id__challenge_assignment__challenge_id',
      );

  $ChallengeAssignmentProcessedTableManager get challengeAssignmentRefs {
    final manager = $ChallengeAssignmentTableManager(
      $_db,
      $_db.challengeAssignment,
    ).filter((f) => f.challengeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _challengeAssignmentRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $ChallengeFilterComposer extends Composer<_$AppDatabase, Challenge> {
  $ChallengeFilterComposer({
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

  ColumnFilters<String> get instruction => $composableBuilder(
    column: $table.instruction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> challengeAssignmentRefs(
    Expression<bool> Function($ChallengeAssignmentFilterComposer f) f,
  ) {
    final $ChallengeAssignmentFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.challengeAssignment,
      getReferencedColumn: (t) => t.challengeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ChallengeAssignmentFilterComposer(
            $db: $db,
            $table: $db.challengeAssignment,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $ChallengeOrderingComposer extends Composer<_$AppDatabase, Challenge> {
  $ChallengeOrderingComposer({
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

  ColumnOrderings<String> get instruction => $composableBuilder(
    column: $table.instruction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ChallengeAnnotationComposer extends Composer<_$AppDatabase, Challenge> {
  $ChallengeAnnotationComposer({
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

  GeneratedColumn<String> get instruction => $composableBuilder(
    column: $table.instruction,
    builder: (column) => column,
  );

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  Expression<T> challengeAssignmentRefs<T extends Object>(
    Expression<T> Function($ChallengeAssignmentAnnotationComposer a) f,
  ) {
    final $ChallengeAssignmentAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.challengeAssignment,
      getReferencedColumn: (t) => t.challengeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ChallengeAssignmentAnnotationComposer(
            $db: $db,
            $table: $db.challengeAssignment,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $ChallengeTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Challenge,
          ChallengeData,
          $ChallengeFilterComposer,
          $ChallengeOrderingComposer,
          $ChallengeAnnotationComposer,
          $ChallengeCreateCompanionBuilder,
          $ChallengeUpdateCompanionBuilder,
          (ChallengeData, $ChallengeReferences),
          ChallengeData,
          PrefetchHooks Function({bool challengeAssignmentRefs})
        > {
  $ChallengeTableManager(_$AppDatabase db, Challenge table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ChallengeFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ChallengeOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ChallengeAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> instruction = const Value.absent(),
                Value<int> level = const Value.absent(),
              }) => ChallengeCompanion(
                id: id,
                title: title,
                instruction: instruction,
                level: level,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String instruction,
                required int level,
              }) => ChallengeCompanion.insert(
                id: id,
                title: title,
                instruction: instruction,
                level: level,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Challenge, ChallengeData>(table),
                  $ChallengeReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({challengeAssignmentRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (challengeAssignmentRefs) db.challengeAssignment,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (challengeAssignmentRefs)
                    await $_getPrefetchedDataByColumns<
                      ChallengeData,
                      Challenge,
                      ChallengeAssignmentData,
                      ChallengeAssignment
                    >(
                      currentTable: table,
                      referencedTable: $ChallengeReferences
                          ._challengeAssignmentRefsTable(db),
                      managerFromTypedResult: (p0) => $ChallengeReferences(
                        db,
                        table,
                        p0,
                      ).challengeAssignmentRefs,
                      currentColumn: 'id',
                      referencedColumn: 'challenge_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $ChallengeProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Challenge,
      ChallengeData,
      $ChallengeFilterComposer,
      $ChallengeOrderingComposer,
      $ChallengeAnnotationComposer,
      $ChallengeCreateCompanionBuilder,
      $ChallengeUpdateCompanionBuilder,
      (ChallengeData, $ChallengeReferences),
      ChallengeData,
      PrefetchHooks Function({bool challengeAssignmentRefs})
    >;
typedef $ChallengeAssignmentCreateCompanionBuilder =
    ChallengeAssignmentCompanion Function({
      Value<int> id,
      required int challengeId,
      required String type,
      Value<String?> dayDate,
      Value<int?> routineLogId,
      Value<int?> appId,
      Value<String?> dueAt,
      Value<String?> reflection,
      Value<String?> completedAt,
      Value<String> status,
    });
typedef $ChallengeAssignmentUpdateCompanionBuilder =
    ChallengeAssignmentCompanion Function({
      Value<int> id,
      Value<int> challengeId,
      Value<String> type,
      Value<String?> dayDate,
      Value<int?> routineLogId,
      Value<int?> appId,
      Value<String?> dueAt,
      Value<String?> reflection,
      Value<String?> completedAt,
      Value<String> status,
    });

final class $ChallengeAssignmentReferences
    extends
        BaseReferences<
          _$AppDatabase,
          ChallengeAssignment,
          ChallengeAssignmentData
        > {
  $ChallengeAssignmentReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static Challenge _challengeIdTable(_$AppDatabase db) => db.challenge
      .createAlias('challenge_assignment__challenge_id__challenge__id');

  $ChallengeProcessedTableManager get challengeId {
    final $_column = $_itemColumn<int>('challenge_id')!;

    final manager = $ChallengeTableManager(
      $_db,
      $_db.challenge,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_challengeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static Day _dayDateTable(_$AppDatabase db) =>
      db.day.createAlias('challenge_assignment__day_date__day__date');

  $DayProcessedTableManager? get dayDate {
    final $_column = $_itemColumn<String>('day_date');
    if ($_column == null) return null;
    final manager = $DayTableManager(
      $_db,
      $_db.day,
    ).filter((f) => f.date.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_dayDateTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static RoutineLog _routineLogIdTable(_$AppDatabase db) => db.routineLog
      .createAlias('challenge_assignment__routine_log_id__routine_log__id');

  $RoutineLogProcessedTableManager? get routineLogId {
    final $_column = $_itemColumn<int>('routine_log_id');
    if ($_column == null) return null;
    final manager = $RoutineLogTableManager(
      $_db,
      $_db.routineLog,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineLogIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static App _appIdTable(_$AppDatabase db) =>
      db.app.createAlias('challenge_assignment__app_id__app__id');

  $AppProcessedTableManager? get appId {
    final $_column = $_itemColumn<int>('app_id');
    if ($_column == null) return null;
    final manager = $AppTableManager(
      $_db,
      $_db.app,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_appIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $ChallengeAssignmentFilterComposer
    extends Composer<_$AppDatabase, ChallengeAssignment> {
  $ChallengeAssignmentFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reflection => $composableBuilder(
    column: $table.reflection,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $ChallengeFilterComposer get challengeId {
    final $ChallengeFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.challengeId,
      referencedTable: $db.challenge,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ChallengeFilterComposer(
            $db: $db,
            $table: $db.challenge,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $DayFilterComposer get dayDate {
    final $DayFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dayDate,
      referencedTable: $db.day,
      getReferencedColumn: (t) => t.date,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $DayFilterComposer(
            $db: $db,
            $table: $db.day,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $RoutineLogFilterComposer get routineLogId {
    final $RoutineLogFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineLogId,
      referencedTable: $db.routineLog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineLogFilterComposer(
            $db: $db,
            $table: $db.routineLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $AppFilterComposer get appId {
    final $AppFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appId,
      referencedTable: $db.app,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AppFilterComposer(
            $db: $db,
            $table: $db.app,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ChallengeAssignmentOrderingComposer
    extends Composer<_$AppDatabase, ChallengeAssignment> {
  $ChallengeAssignmentOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reflection => $composableBuilder(
    column: $table.reflection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $ChallengeOrderingComposer get challengeId {
    final $ChallengeOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.challengeId,
      referencedTable: $db.challenge,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ChallengeOrderingComposer(
            $db: $db,
            $table: $db.challenge,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $DayOrderingComposer get dayDate {
    final $DayOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dayDate,
      referencedTable: $db.day,
      getReferencedColumn: (t) => t.date,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $DayOrderingComposer(
            $db: $db,
            $table: $db.day,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $RoutineLogOrderingComposer get routineLogId {
    final $RoutineLogOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineLogId,
      referencedTable: $db.routineLog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineLogOrderingComposer(
            $db: $db,
            $table: $db.routineLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $AppOrderingComposer get appId {
    final $AppOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appId,
      referencedTable: $db.app,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AppOrderingComposer(
            $db: $db,
            $table: $db.app,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ChallengeAssignmentAnnotationComposer
    extends Composer<_$AppDatabase, ChallengeAssignment> {
  $ChallengeAssignmentAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<String> get reflection => $composableBuilder(
    column: $table.reflection,
    builder: (column) => column,
  );

  GeneratedColumn<String> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $ChallengeAnnotationComposer get challengeId {
    final $ChallengeAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.challengeId,
      referencedTable: $db.challenge,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ChallengeAnnotationComposer(
            $db: $db,
            $table: $db.challenge,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $DayAnnotationComposer get dayDate {
    final $DayAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dayDate,
      referencedTable: $db.day,
      getReferencedColumn: (t) => t.date,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $DayAnnotationComposer(
            $db: $db,
            $table: $db.day,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $RoutineLogAnnotationComposer get routineLogId {
    final $RoutineLogAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineLogId,
      referencedTable: $db.routineLog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RoutineLogAnnotationComposer(
            $db: $db,
            $table: $db.routineLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $AppAnnotationComposer get appId {
    final $AppAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appId,
      referencedTable: $db.app,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AppAnnotationComposer(
            $db: $db,
            $table: $db.app,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ChallengeAssignmentTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          ChallengeAssignment,
          ChallengeAssignmentData,
          $ChallengeAssignmentFilterComposer,
          $ChallengeAssignmentOrderingComposer,
          $ChallengeAssignmentAnnotationComposer,
          $ChallengeAssignmentCreateCompanionBuilder,
          $ChallengeAssignmentUpdateCompanionBuilder,
          (ChallengeAssignmentData, $ChallengeAssignmentReferences),
          ChallengeAssignmentData,
          PrefetchHooks Function({
            bool challengeId,
            bool dayDate,
            bool routineLogId,
            bool appId,
          })
        > {
  $ChallengeAssignmentTableManager(_$AppDatabase db, ChallengeAssignment table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ChallengeAssignmentFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ChallengeAssignmentOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ChallengeAssignmentAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> challengeId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> dayDate = const Value.absent(),
                Value<int?> routineLogId = const Value.absent(),
                Value<int?> appId = const Value.absent(),
                Value<String?> dueAt = const Value.absent(),
                Value<String?> reflection = const Value.absent(),
                Value<String?> completedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => ChallengeAssignmentCompanion(
                id: id,
                challengeId: challengeId,
                type: type,
                dayDate: dayDate,
                routineLogId: routineLogId,
                appId: appId,
                dueAt: dueAt,
                reflection: reflection,
                completedAt: completedAt,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int challengeId,
                required String type,
                Value<String?> dayDate = const Value.absent(),
                Value<int?> routineLogId = const Value.absent(),
                Value<int?> appId = const Value.absent(),
                Value<String?> dueAt = const Value.absent(),
                Value<String?> reflection = const Value.absent(),
                Value<String?> completedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => ChallengeAssignmentCompanion.insert(
                id: id,
                challengeId: challengeId,
                type: type,
                dayDate: dayDate,
                routineLogId: routineLogId,
                appId: appId,
                dueAt: dueAt,
                reflection: reflection,
                completedAt: completedAt,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<ChallengeAssignment, ChallengeAssignmentData>(
                    table,
                  ),
                  $ChallengeAssignmentReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                challengeId = false,
                dayDate = false,
                routineLogId = false,
                appId = false,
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
                        if (challengeId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.challengeId,
                            referencedTable: $ChallengeAssignmentReferences
                                ._challengeIdTable(db),
                            referencedColumn: $ChallengeAssignmentReferences
                                ._challengeIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (dayDate) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.dayDate,
                            referencedTable: $ChallengeAssignmentReferences
                                ._dayDateTable(db),
                            referencedColumn: $ChallengeAssignmentReferences
                                ._dayDateTable(db)
                                .date,
                          ) as T;
                        }
                        if (routineLogId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.routineLogId,
                            referencedTable: $ChallengeAssignmentReferences
                                ._routineLogIdTable(db),
                            referencedColumn: $ChallengeAssignmentReferences
                                ._routineLogIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (appId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.appId,
                            referencedTable: $ChallengeAssignmentReferences
                                ._appIdTable(db),
                            referencedColumn: $ChallengeAssignmentReferences
                                ._appIdTable(db)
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

typedef $ChallengeAssignmentProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      ChallengeAssignment,
      ChallengeAssignmentData,
      $ChallengeAssignmentFilterComposer,
      $ChallengeAssignmentOrderingComposer,
      $ChallengeAssignmentAnnotationComposer,
      $ChallengeAssignmentCreateCompanionBuilder,
      $ChallengeAssignmentUpdateCompanionBuilder,
      (ChallengeAssignmentData, $ChallengeAssignmentReferences),
      ChallengeAssignmentData,
      PrefetchHooks Function({
        bool challengeId,
        bool dayDate,
        bool routineLogId,
        bool appId,
      })
    >;
typedef $DailyUsageCreateCompanionBuilder = DailyUsageCompanion Function({
  required String date,
  required int appId,
  required int minutes,
  Value<int> rowid,
});
typedef $DailyUsageUpdateCompanionBuilder = DailyUsageCompanion Function({
  Value<String> date,
  Value<int> appId,
  Value<int> minutes,
  Value<int> rowid,
});

final class $DailyUsageReferences
    extends BaseReferences<_$AppDatabase, DailyUsage, DailyUsageData> {
  $DailyUsageReferences(super.$_db, super.$_table, super.$_typedResult);

  static App _appIdTable(_$AppDatabase db) =>
      db.app.createAlias('daily_usage__app_id__app__id');

  $AppProcessedTableManager get appId {
    final $_column = $_itemColumn<int>('app_id')!;

    final manager = $AppTableManager(
      $_db,
      $_db.app,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_appIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $DailyUsageFilterComposer extends Composer<_$AppDatabase, DailyUsage> {
  $DailyUsageFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnFilters(column),
  );

  $AppFilterComposer get appId {
    final $AppFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appId,
      referencedTable: $db.app,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AppFilterComposer(
            $db: $db,
            $table: $db.app,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $DailyUsageOrderingComposer extends Composer<_$AppDatabase, DailyUsage> {
  $DailyUsageOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnOrderings(column),
  );

  $AppOrderingComposer get appId {
    final $AppOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appId,
      referencedTable: $db.app,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AppOrderingComposer(
            $db: $db,
            $table: $db.app,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $DailyUsageAnnotationComposer
    extends Composer<_$AppDatabase, DailyUsage> {
  $DailyUsageAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get minutes =>
      $composableBuilder(column: $table.minutes, builder: (column) => column);

  $AppAnnotationComposer get appId {
    final $AppAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appId,
      referencedTable: $db.app,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AppAnnotationComposer(
            $db: $db,
            $table: $db.app,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $DailyUsageTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          DailyUsage,
          DailyUsageData,
          $DailyUsageFilterComposer,
          $DailyUsageOrderingComposer,
          $DailyUsageAnnotationComposer,
          $DailyUsageCreateCompanionBuilder,
          $DailyUsageUpdateCompanionBuilder,
          (DailyUsageData, $DailyUsageReferences),
          DailyUsageData,
          PrefetchHooks Function({bool appId})
        > {
  $DailyUsageTableManager(_$AppDatabase db, DailyUsage table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $DailyUsageFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $DailyUsageOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $DailyUsageAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> date = const Value.absent(),
                Value<int> appId = const Value.absent(),
                Value<int> minutes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyUsageCompanion(
                date: date,
                appId: appId,
                minutes: minutes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String date,
                required int appId,
                required int minutes,
                Value<int> rowid = const Value.absent(),
              }) => DailyUsageCompanion.insert(
                date: date,
                appId: appId,
                minutes: minutes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<DailyUsage, DailyUsageData>(table),
                  $DailyUsageReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({appId = false}) {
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
                    if (appId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.appId,
                        referencedTable: $DailyUsageReferences._appIdTable(db),
                        referencedColumn: $DailyUsageReferences
                            ._appIdTable(db)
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

typedef $DailyUsageProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      DailyUsage,
      DailyUsageData,
      $DailyUsageFilterComposer,
      $DailyUsageOrderingComposer,
      $DailyUsageAnnotationComposer,
      $DailyUsageCreateCompanionBuilder,
      $DailyUsageUpdateCompanionBuilder,
      (DailyUsageData, $DailyUsageReferences),
      DailyUsageData,
      PrefetchHooks Function({bool appId})
    >;
typedef $SettingCreateCompanionBuilder = SettingCompanion Function({
  Value<int> id,
  Value<int> dailyLimitMinutes,
  Value<int> smallNoticeMinutes,
  Value<int> fullscreenNoticeMinutes,
  Value<String> theme,
  Value<String?> personalReason,
  Value<int> remindersEnabled,
});
typedef $SettingUpdateCompanionBuilder = SettingCompanion Function({
  Value<int> id,
  Value<int> dailyLimitMinutes,
  Value<int> smallNoticeMinutes,
  Value<int> fullscreenNoticeMinutes,
  Value<String> theme,
  Value<String?> personalReason,
  Value<int> remindersEnabled,
});

class $SettingFilterComposer extends Composer<_$AppDatabase, Setting> {
  $SettingFilterComposer({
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

  ColumnFilters<int> get dailyLimitMinutes => $composableBuilder(
    column: $table.dailyLimitMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get smallNoticeMinutes => $composableBuilder(
    column: $table.smallNoticeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fullscreenNoticeMinutes => $composableBuilder(
    column: $table.fullscreenNoticeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get personalReason => $composableBuilder(
    column: $table.personalReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remindersEnabled => $composableBuilder(
    column: $table.remindersEnabled,
    builder: (column) => ColumnFilters(column),
  );
}

class $SettingOrderingComposer extends Composer<_$AppDatabase, Setting> {
  $SettingOrderingComposer({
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

  ColumnOrderings<int> get dailyLimitMinutes => $composableBuilder(
    column: $table.dailyLimitMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get smallNoticeMinutes => $composableBuilder(
    column: $table.smallNoticeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fullscreenNoticeMinutes => $composableBuilder(
    column: $table.fullscreenNoticeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get personalReason => $composableBuilder(
    column: $table.personalReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remindersEnabled => $composableBuilder(
    column: $table.remindersEnabled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $SettingAnnotationComposer extends Composer<_$AppDatabase, Setting> {
  $SettingAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dailyLimitMinutes => $composableBuilder(
    column: $table.dailyLimitMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get smallNoticeMinutes => $composableBuilder(
    column: $table.smallNoticeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fullscreenNoticeMinutes => $composableBuilder(
    column: $table.fullscreenNoticeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get theme =>
      $composableBuilder(column: $table.theme, builder: (column) => column);

  GeneratedColumn<String> get personalReason => $composableBuilder(
    column: $table.personalReason,
    builder: (column) => column,
  );

  GeneratedColumn<int> get remindersEnabled => $composableBuilder(
    column: $table.remindersEnabled,
    builder: (column) => column,
  );
}

class $SettingTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Setting,
          SettingData,
          $SettingFilterComposer,
          $SettingOrderingComposer,
          $SettingAnnotationComposer,
          $SettingCreateCompanionBuilder,
          $SettingUpdateCompanionBuilder,
          (SettingData, BaseReferences<_$AppDatabase, Setting, SettingData>),
          SettingData,
          PrefetchHooks Function()
        > {
  $SettingTableManager(_$AppDatabase db, Setting table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $SettingFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $SettingOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $SettingAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> dailyLimitMinutes = const Value.absent(),
                Value<int> smallNoticeMinutes = const Value.absent(),
                Value<int> fullscreenNoticeMinutes = const Value.absent(),
                Value<String> theme = const Value.absent(),
                Value<String?> personalReason = const Value.absent(),
                Value<int> remindersEnabled = const Value.absent(),
              }) => SettingCompanion(
                id: id,
                dailyLimitMinutes: dailyLimitMinutes,
                smallNoticeMinutes: smallNoticeMinutes,
                fullscreenNoticeMinutes: fullscreenNoticeMinutes,
                theme: theme,
                personalReason: personalReason,
                remindersEnabled: remindersEnabled,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> dailyLimitMinutes = const Value.absent(),
                Value<int> smallNoticeMinutes = const Value.absent(),
                Value<int> fullscreenNoticeMinutes = const Value.absent(),
                Value<String> theme = const Value.absent(),
                Value<String?> personalReason = const Value.absent(),
                Value<int> remindersEnabled = const Value.absent(),
              }) => SettingCompanion.insert(
                id: id,
                dailyLimitMinutes: dailyLimitMinutes,
                smallNoticeMinutes: smallNoticeMinutes,
                fullscreenNoticeMinutes: fullscreenNoticeMinutes,
                theme: theme,
                personalReason: personalReason,
                remindersEnabled: remindersEnabled,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Setting, SettingData>(table),
                  BaseReferences<_$AppDatabase, Setting, SettingData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $SettingProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Setting,
      SettingData,
      $SettingFilterComposer,
      $SettingOrderingComposer,
      $SettingAnnotationComposer,
      $SettingCreateCompanionBuilder,
      $SettingUpdateCompanionBuilder,
      (SettingData, BaseReferences<_$AppDatabase, Setting, SettingData>),
      SettingData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $RoutineTableManager get routine => $RoutineTableManager(_db, _db.routine);
  $SubtaskTableManager get subtask => $SubtaskTableManager(_db, _db.subtask);
  $RoutineLogTableManager get routineLog =>
      $RoutineLogTableManager(_db, _db.routineLog);
  $RoutineLogSubtaskTableManager get routineLogSubtask =>
      $RoutineLogSubtaskTableManager(_db, _db.routineLogSubtask);
  $AppTableManager get app => $AppTableManager(_db, _db.app);
  $RoutineAppTableManager get routineApp =>
      $RoutineAppTableManager(_db, _db.routineApp);
  $FocusSessionTableManager get focusSession =>
      $FocusSessionTableManager(_db, _db.focusSession);
  $FocusSessionAppTableManager get focusSessionApp =>
      $FocusSessionAppTableManager(_db, _db.focusSessionApp);
  $DayTableManager get day => $DayTableManager(_db, _db.day);
  $ChallengeTableManager get challenge =>
      $ChallengeTableManager(_db, _db.challenge);
  $ChallengeAssignmentTableManager get challengeAssignment =>
      $ChallengeAssignmentTableManager(_db, _db.challengeAssignment);
  $DailyUsageTableManager get dailyUsage =>
      $DailyUsageTableManager(_db, _db.dailyUsage);
  $SettingTableManager get setting => $SettingTableManager(_db, _db.setting);
}
