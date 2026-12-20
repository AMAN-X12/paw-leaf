// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CareItemRowsTable extends CareItemRows
    with TableInfo<$CareItemRowsTable, CareItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CareItemRowsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _speciesNameMeta = const VerificationMeta(
    'speciesName',
  );
  @override
  late final GeneratedColumn<String> speciesName = GeneratedColumn<String>(
    'species_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _speciesIdMeta = const VerificationMeta(
    'speciesId',
  );
  @override
  late final GeneratedColumn<String> speciesId = GeneratedColumn<String>(
    'species_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sinceMeta = const VerificationMeta('since');
  @override
  late final GeneratedColumn<String> since = GeneratedColumn<String>(
    'since',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    type,
    speciesName,
    speciesId,
    since,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'care_item_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<CareItemRow> instance, {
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
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('species_name')) {
      context.handle(
        _speciesNameMeta,
        speciesName.isAcceptableOrUnknown(
          data['species_name']!,
          _speciesNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_speciesNameMeta);
    }
    if (data.containsKey('species_id')) {
      context.handle(
        _speciesIdMeta,
        speciesId.isAcceptableOrUnknown(data['species_id']!, _speciesIdMeta),
      );
    } else if (isInserting) {
      context.missing(_speciesIdMeta);
    }
    if (data.containsKey('since')) {
      context.handle(
        _sinceMeta,
        since.isAcceptableOrUnknown(data['since']!, _sinceMeta),
      );
    } else if (isInserting) {
      context.missing(_sinceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CareItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CareItemRow(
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
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      speciesName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_name'],
      )!,
      speciesId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_id'],
      )!,
      since: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}since'],
      )!,
    );
  }

  @override
  $CareItemRowsTable createAlias(String alias) {
    return $CareItemRowsTable(attachedDatabase, alias);
  }
}

class CareItemRow extends DataClass implements Insertable<CareItemRow> {
  final String id;
  final String name;
  final String description;
  final String type;
  final String speciesName;
  final String speciesId;
  final String since;
  const CareItemRow({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.speciesName,
    required this.speciesId,
    required this.since,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['type'] = Variable<String>(type);
    map['species_name'] = Variable<String>(speciesName);
    map['species_id'] = Variable<String>(speciesId);
    map['since'] = Variable<String>(since);
    return map;
  }

  CareItemRowsCompanion toCompanion(bool nullToAbsent) {
    return CareItemRowsCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      type: Value(type),
      speciesName: Value(speciesName),
      speciesId: Value(speciesId),
      since: Value(since),
    );
  }

  factory CareItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CareItemRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      type: serializer.fromJson<String>(json['type']),
      speciesName: serializer.fromJson<String>(json['speciesName']),
      speciesId: serializer.fromJson<String>(json['speciesId']),
      since: serializer.fromJson<String>(json['since']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'type': serializer.toJson<String>(type),
      'speciesName': serializer.toJson<String>(speciesName),
      'speciesId': serializer.toJson<String>(speciesId),
      'since': serializer.toJson<String>(since),
    };
  }

  CareItemRow copyWith({
    String? id,
    String? name,
    String? description,
    String? type,
    String? speciesName,
    String? speciesId,
    String? since,
  }) => CareItemRow(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    type: type ?? this.type,
    speciesName: speciesName ?? this.speciesName,
    speciesId: speciesId ?? this.speciesId,
    since: since ?? this.since,
  );
  CareItemRow copyWithCompanion(CareItemRowsCompanion data) {
    return CareItemRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      type: data.type.present ? data.type.value : this.type,
      speciesName: data.speciesName.present
          ? data.speciesName.value
          : this.speciesName,
      speciesId: data.speciesId.present ? data.speciesId.value : this.speciesId,
      since: data.since.present ? data.since.value : this.since,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CareItemRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('type: $type, ')
          ..write('speciesName: $speciesName, ')
          ..write('speciesId: $speciesId, ')
          ..write('since: $since')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, description, type, speciesName, speciesId, since);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CareItemRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.type == this.type &&
          other.speciesName == this.speciesName &&
          other.speciesId == this.speciesId &&
          other.since == this.since);
}

class CareItemRowsCompanion extends UpdateCompanion<CareItemRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> description;
  final Value<String> type;
  final Value<String> speciesName;
  final Value<String> speciesId;
  final Value<String> since;
  final Value<int> rowid;
  const CareItemRowsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.type = const Value.absent(),
    this.speciesName = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.since = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CareItemRowsCompanion.insert({
    required String id,
    required String name,
    this.description = const Value.absent(),
    required String type,
    required String speciesName,
    required String speciesId,
    required String since,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       type = Value(type),
       speciesName = Value(speciesName),
       speciesId = Value(speciesId),
       since = Value(since);
  static Insertable<CareItemRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? type,
    Expression<String>? speciesName,
    Expression<String>? speciesId,
    Expression<String>? since,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (type != null) 'type': type,
      if (speciesName != null) 'species_name': speciesName,
      if (speciesId != null) 'species_id': speciesId,
      if (since != null) 'since': since,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CareItemRowsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? description,
    Value<String>? type,
    Value<String>? speciesName,
    Value<String>? speciesId,
    Value<String>? since,
    Value<int>? rowid,
  }) {
    return CareItemRowsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      type: type ?? this.type,
      speciesName: speciesName ?? this.speciesName,
      speciesId: speciesId ?? this.speciesId,
      since: since ?? this.since,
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
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (speciesName.present) {
      map['species_name'] = Variable<String>(speciesName.value);
    }
    if (speciesId.present) {
      map['species_id'] = Variable<String>(speciesId.value);
    }
    if (since.present) {
      map['since'] = Variable<String>(since.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CareItemRowsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('type: $type, ')
          ..write('speciesName: $speciesName, ')
          ..write('speciesId: $speciesId, ')
          ..write('since: $since, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BreedRowsTable extends BreedRows
    with TableInfo<$BreedRowsTable, BreedRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BreedRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'breed_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<BreedRow> instance, {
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {name};
  @override
  BreedRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BreedRow(
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $BreedRowsTable createAlias(String alias) {
    return $BreedRowsTable(attachedDatabase, alias);
  }
}

class BreedRow extends DataClass implements Insertable<BreedRow> {
  final String name;
  const BreedRow({required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['name'] = Variable<String>(name);
    return map;
  }

  BreedRowsCompanion toCompanion(bool nullToAbsent) {
    return BreedRowsCompanion(name: Value(name));
  }

  factory BreedRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BreedRow(name: serializer.fromJson<String>(json['name']));
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'name': serializer.toJson<String>(name)};
  }

  BreedRow copyWith({String? name}) => BreedRow(name: name ?? this.name);
  BreedRow copyWithCompanion(BreedRowsCompanion data) {
    return BreedRow(name: data.name.present ? data.name.value : this.name);
  }

  @override
  String toString() {
    return (StringBuffer('BreedRow(')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => name.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is BreedRow && other.name == this.name);
}

class BreedRowsCompanion extends UpdateCompanion<BreedRow> {
  final Value<String> name;
  final Value<int> rowid;
  const BreedRowsCompanion({
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BreedRowsCompanion.insert({
    required String name,
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<BreedRow> custom({
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BreedRowsCompanion copyWith({Value<String>? name, Value<int>? rowid}) {
    return BreedRowsCompanion(
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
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
    return (StringBuffer('BreedRowsCompanion(')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReminderRowsTable extends ReminderRows
    with TableInfo<$ReminderRowsTable, ReminderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _forNameMeta = const VerificationMeta(
    'forName',
  );
  @override
  late final GeneratedColumn<String> forName = GeneratedColumn<String>(
    'for_name',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repeatMeta = const VerificationMeta('repeat');
  @override
  late final GeneratedColumn<String> repeat = GeneratedColumn<String>(
    'repeat',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _doneMeta = const VerificationMeta('done');
  @override
  late final GeneratedColumn<bool> done = GeneratedColumn<bool>(
    'done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    itemId,
    forName,
    type,
    repeat,
    dueAt,
    done,
    enabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('for_name')) {
      context.handle(
        _forNameMeta,
        forName.isAcceptableOrUnknown(data['for_name']!, _forNameMeta),
      );
    } else if (isInserting) {
      context.missing(_forNameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('repeat')) {
      context.handle(
        _repeatMeta,
        repeat.isAcceptableOrUnknown(data['repeat']!, _repeatMeta),
      );
    } else if (isInserting) {
      context.missing(_repeatMeta);
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('done')) {
      context.handle(
        _doneMeta,
        done.isAcceptableOrUnknown(data['done']!, _doneMeta),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      forName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}for_name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      repeat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}repeat'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      )!,
      done: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}done'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
    );
  }

  @override
  $ReminderRowsTable createAlias(String alias) {
    return $ReminderRowsTable(attachedDatabase, alias);
  }
}

class ReminderRow extends DataClass implements Insertable<ReminderRow> {
  final String id;
  final String title;
  final String itemId;
  final String forName;
  final String type;
  final String repeat;
  final DateTime dueAt;
  final bool done;
  final bool enabled;
  const ReminderRow({
    required this.id,
    required this.title,
    required this.itemId,
    required this.forName,
    required this.type,
    required this.repeat,
    required this.dueAt,
    required this.done,
    required this.enabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['item_id'] = Variable<String>(itemId);
    map['for_name'] = Variable<String>(forName);
    map['type'] = Variable<String>(type);
    map['repeat'] = Variable<String>(repeat);
    map['due_at'] = Variable<DateTime>(dueAt);
    map['done'] = Variable<bool>(done);
    map['enabled'] = Variable<bool>(enabled);
    return map;
  }

  ReminderRowsCompanion toCompanion(bool nullToAbsent) {
    return ReminderRowsCompanion(
      id: Value(id),
      title: Value(title),
      itemId: Value(itemId),
      forName: Value(forName),
      type: Value(type),
      repeat: Value(repeat),
      dueAt: Value(dueAt),
      done: Value(done),
      enabled: Value(enabled),
    );
  }

  factory ReminderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      itemId: serializer.fromJson<String>(json['itemId']),
      forName: serializer.fromJson<String>(json['forName']),
      type: serializer.fromJson<String>(json['type']),
      repeat: serializer.fromJson<String>(json['repeat']),
      dueAt: serializer.fromJson<DateTime>(json['dueAt']),
      done: serializer.fromJson<bool>(json['done']),
      enabled: serializer.fromJson<bool>(json['enabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'itemId': serializer.toJson<String>(itemId),
      'forName': serializer.toJson<String>(forName),
      'type': serializer.toJson<String>(type),
      'repeat': serializer.toJson<String>(repeat),
      'dueAt': serializer.toJson<DateTime>(dueAt),
      'done': serializer.toJson<bool>(done),
      'enabled': serializer.toJson<bool>(enabled),
    };
  }

  ReminderRow copyWith({
    String? id,
    String? title,
    String? itemId,
    String? forName,
    String? type,
    String? repeat,
    DateTime? dueAt,
    bool? done,
    bool? enabled,
  }) => ReminderRow(
    id: id ?? this.id,
    title: title ?? this.title,
    itemId: itemId ?? this.itemId,
    forName: forName ?? this.forName,
    type: type ?? this.type,
    repeat: repeat ?? this.repeat,
    dueAt: dueAt ?? this.dueAt,
    done: done ?? this.done,
    enabled: enabled ?? this.enabled,
  );
  ReminderRow copyWithCompanion(ReminderRowsCompanion data) {
    return ReminderRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      forName: data.forName.present ? data.forName.value : this.forName,
      type: data.type.present ? data.type.value : this.type,
      repeat: data.repeat.present ? data.repeat.value : this.repeat,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      done: data.done.present ? data.done.value : this.done,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('itemId: $itemId, ')
          ..write('forName: $forName, ')
          ..write('type: $type, ')
          ..write('repeat: $repeat, ')
          ..write('dueAt: $dueAt, ')
          ..write('done: $done, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    itemId,
    forName,
    type,
    repeat,
    dueAt,
    done,
    enabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.itemId == this.itemId &&
          other.forName == this.forName &&
          other.type == this.type &&
          other.repeat == this.repeat &&
          other.dueAt == this.dueAt &&
          other.done == this.done &&
          other.enabled == this.enabled);
}

class ReminderRowsCompanion extends UpdateCompanion<ReminderRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> itemId;
  final Value<String> forName;
  final Value<String> type;
  final Value<String> repeat;
  final Value<DateTime> dueAt;
  final Value<bool> done;
  final Value<bool> enabled;
  final Value<int> rowid;
  const ReminderRowsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.itemId = const Value.absent(),
    this.forName = const Value.absent(),
    this.type = const Value.absent(),
    this.repeat = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.done = const Value.absent(),
    this.enabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReminderRowsCompanion.insert({
    required String id,
    required String title,
    required String itemId,
    required String forName,
    required String type,
    required String repeat,
    required DateTime dueAt,
    this.done = const Value.absent(),
    this.enabled = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       itemId = Value(itemId),
       forName = Value(forName),
       type = Value(type),
       repeat = Value(repeat),
       dueAt = Value(dueAt);
  static Insertable<ReminderRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? itemId,
    Expression<String>? forName,
    Expression<String>? type,
    Expression<String>? repeat,
    Expression<DateTime>? dueAt,
    Expression<bool>? done,
    Expression<bool>? enabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (itemId != null) 'item_id': itemId,
      if (forName != null) 'for_name': forName,
      if (type != null) 'type': type,
      if (repeat != null) 'repeat': repeat,
      if (dueAt != null) 'due_at': dueAt,
      if (done != null) 'done': done,
      if (enabled != null) 'enabled': enabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReminderRowsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? itemId,
    Value<String>? forName,
    Value<String>? type,
    Value<String>? repeat,
    Value<DateTime>? dueAt,
    Value<bool>? done,
    Value<bool>? enabled,
    Value<int>? rowid,
  }) {
    return ReminderRowsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      itemId: itemId ?? this.itemId,
      forName: forName ?? this.forName,
      type: type ?? this.type,
      repeat: repeat ?? this.repeat,
      dueAt: dueAt ?? this.dueAt,
      done: done ?? this.done,
      enabled: enabled ?? this.enabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (forName.present) {
      map['for_name'] = Variable<String>(forName.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (repeat.present) {
      map['repeat'] = Variable<String>(repeat.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (done.present) {
      map['done'] = Variable<bool>(done.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderRowsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('itemId: $itemId, ')
          ..write('forName: $forName, ')
          ..write('type: $type, ')
          ..write('repeat: $repeat, ')
          ..write('dueAt: $dueAt, ')
          ..write('done: $done, ')
          ..write('enabled: $enabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PhotoRowsTable extends PhotoRows
    with TableInfo<$PhotoRowsTable, PhotoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhotoRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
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
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<String> month = GeneratedColumn<String>(
    'month',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<Uint8List> data = GeneratedColumn<Uint8List>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    label,
    month,
    takenAt,
    data,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'photo_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<PhotoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PhotoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PhotoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}month'],
      )!,
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}data'],
      )!,
    );
  }

  @override
  $PhotoRowsTable createAlias(String alias) {
    return $PhotoRowsTable(attachedDatabase, alias);
  }
}

class PhotoRow extends DataClass implements Insertable<PhotoRow> {
  final String id;
  final String itemId;
  final String label;
  final String month;
  final DateTime takenAt;
  final Uint8List data;
  const PhotoRow({
    required this.id,
    required this.itemId,
    required this.label,
    required this.month,
    required this.takenAt,
    required this.data,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['item_id'] = Variable<String>(itemId);
    map['label'] = Variable<String>(label);
    map['month'] = Variable<String>(month);
    map['taken_at'] = Variable<DateTime>(takenAt);
    map['data'] = Variable<Uint8List>(data);
    return map;
  }

  PhotoRowsCompanion toCompanion(bool nullToAbsent) {
    return PhotoRowsCompanion(
      id: Value(id),
      itemId: Value(itemId),
      label: Value(label),
      month: Value(month),
      takenAt: Value(takenAt),
      data: Value(data),
    );
  }

  factory PhotoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PhotoRow(
      id: serializer.fromJson<String>(json['id']),
      itemId: serializer.fromJson<String>(json['itemId']),
      label: serializer.fromJson<String>(json['label']),
      month: serializer.fromJson<String>(json['month']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      data: serializer.fromJson<Uint8List>(json['data']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'itemId': serializer.toJson<String>(itemId),
      'label': serializer.toJson<String>(label),
      'month': serializer.toJson<String>(month),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'data': serializer.toJson<Uint8List>(data),
    };
  }

  PhotoRow copyWith({
    String? id,
    String? itemId,
    String? label,
    String? month,
    DateTime? takenAt,
    Uint8List? data,
  }) => PhotoRow(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    label: label ?? this.label,
    month: month ?? this.month,
    takenAt: takenAt ?? this.takenAt,
    data: data ?? this.data,
  );
  PhotoRow copyWithCompanion(PhotoRowsCompanion data) {
    return PhotoRow(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      label: data.label.present ? data.label.value : this.label,
      month: data.month.present ? data.month.value : this.month,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      data: data.data.present ? data.data.value : this.data,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PhotoRow(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('label: $label, ')
          ..write('month: $month, ')
          ..write('takenAt: $takenAt, ')
          ..write('data: $data')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    itemId,
    label,
    month,
    takenAt,
    $driftBlobEquality.hash(data),
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PhotoRow &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.label == this.label &&
          other.month == this.month &&
          other.takenAt == this.takenAt &&
          $driftBlobEquality.equals(other.data, this.data));
}

class PhotoRowsCompanion extends UpdateCompanion<PhotoRow> {
  final Value<String> id;
  final Value<String> itemId;
  final Value<String> label;
  final Value<String> month;
  final Value<DateTime> takenAt;
  final Value<Uint8List> data;
  final Value<int> rowid;
  const PhotoRowsCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.label = const Value.absent(),
    this.month = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.data = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PhotoRowsCompanion.insert({
    required String id,
    required String itemId,
    required String label,
    required String month,
    required DateTime takenAt,
    required Uint8List data,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       itemId = Value(itemId),
       label = Value(label),
       month = Value(month),
       takenAt = Value(takenAt),
       data = Value(data);
  static Insertable<PhotoRow> custom({
    Expression<String>? id,
    Expression<String>? itemId,
    Expression<String>? label,
    Expression<String>? month,
    Expression<DateTime>? takenAt,
    Expression<Uint8List>? data,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (label != null) 'label': label,
      if (month != null) 'month': month,
      if (takenAt != null) 'taken_at': takenAt,
      if (data != null) 'data': data,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PhotoRowsCompanion copyWith({
    Value<String>? id,
    Value<String>? itemId,
    Value<String>? label,
    Value<String>? month,
    Value<DateTime>? takenAt,
    Value<Uint8List>? data,
    Value<int>? rowid,
  }) {
    return PhotoRowsCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      label: label ?? this.label,
      month: month ?? this.month,
      takenAt: takenAt ?? this.takenAt,
      data: data ?? this.data,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (month.present) {
      map['month'] = Variable<String>(month.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (data.present) {
      map['data'] = Variable<Uint8List>(data.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhotoRowsCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('label: $label, ')
          ..write('month: $month, ')
          ..write('takenAt: $takenAt, ')
          ..write('data: $data, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CareItemRowsTable careItemRows = $CareItemRowsTable(this);
  late final $BreedRowsTable breedRows = $BreedRowsTable(this);
  late final $ReminderRowsTable reminderRows = $ReminderRowsTable(this);
  late final $PhotoRowsTable photoRows = $PhotoRowsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    careItemRows,
    breedRows,
    reminderRows,
    photoRows,
  ];
}

typedef $$CareItemRowsTableCreateCompanionBuilder =
    CareItemRowsCompanion Function({
      required String id,
      required String name,
      Value<String> description,
      required String type,
      required String speciesName,
      required String speciesId,
      required String since,
      Value<int> rowid,
    });
typedef $$CareItemRowsTableUpdateCompanionBuilder =
    CareItemRowsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> description,
      Value<String> type,
      Value<String> speciesName,
      Value<String> speciesId,
      Value<String> since,
      Value<int> rowid,
    });

class $$CareItemRowsTableFilterComposer
    extends Composer<_$AppDatabase, $CareItemRowsTable> {
  $$CareItemRowsTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speciesName => $composableBuilder(
    column: $table.speciesName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get since => $composableBuilder(
    column: $table.since,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CareItemRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $CareItemRowsTable> {
  $$CareItemRowsTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesName => $composableBuilder(
    column: $table.speciesName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get since => $composableBuilder(
    column: $table.since,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CareItemRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CareItemRowsTable> {
  $$CareItemRowsTableAnnotationComposer({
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

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get speciesName => $composableBuilder(
    column: $table.speciesName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get speciesId =>
      $composableBuilder(column: $table.speciesId, builder: (column) => column);

  GeneratedColumn<String> get since =>
      $composableBuilder(column: $table.since, builder: (column) => column);
}

class $$CareItemRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CareItemRowsTable,
          CareItemRow,
          $$CareItemRowsTableFilterComposer,
          $$CareItemRowsTableOrderingComposer,
          $$CareItemRowsTableAnnotationComposer,
          $$CareItemRowsTableCreateCompanionBuilder,
          $$CareItemRowsTableUpdateCompanionBuilder,
          (
            CareItemRow,
            BaseReferences<_$AppDatabase, $CareItemRowsTable, CareItemRow>,
          ),
          CareItemRow,
          PrefetchHooks Function()
        > {
  $$CareItemRowsTableTableManager(_$AppDatabase db, $CareItemRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CareItemRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CareItemRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CareItemRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> speciesName = const Value.absent(),
                Value<String> speciesId = const Value.absent(),
                Value<String> since = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CareItemRowsCompanion(
                id: id,
                name: name,
                description: description,
                type: type,
                speciesName: speciesName,
                speciesId: speciesId,
                since: since,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> description = const Value.absent(),
                required String type,
                required String speciesName,
                required String speciesId,
                required String since,
                Value<int> rowid = const Value.absent(),
              }) => CareItemRowsCompanion.insert(
                id: id,
                name: name,
                description: description,
                type: type,
                speciesName: speciesName,
                speciesId: speciesId,
                since: since,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CareItemRowsTable, CareItemRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CareItemRowsTable,
                    CareItemRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CareItemRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CareItemRowsTable,
      CareItemRow,
      $$CareItemRowsTableFilterComposer,
      $$CareItemRowsTableOrderingComposer,
      $$CareItemRowsTableAnnotationComposer,
      $$CareItemRowsTableCreateCompanionBuilder,
      $$CareItemRowsTableUpdateCompanionBuilder,
      (
        CareItemRow,
        BaseReferences<_$AppDatabase, $CareItemRowsTable, CareItemRow>,
      ),
      CareItemRow,
      PrefetchHooks Function()
    >;
typedef $$BreedRowsTableCreateCompanionBuilder = BreedRowsCompanion Function({
  required String name,
  Value<int> rowid,
});
typedef $$BreedRowsTableUpdateCompanionBuilder = BreedRowsCompanion Function({
  Value<String> name,
  Value<int> rowid,
});

class $$BreedRowsTableFilterComposer
    extends Composer<_$AppDatabase, $BreedRowsTable> {
  $$BreedRowsTableFilterComposer({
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
}

class $$BreedRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $BreedRowsTable> {
  $$BreedRowsTableOrderingComposer({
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
}

class $$BreedRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BreedRowsTable> {
  $$BreedRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);
}

class $$BreedRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BreedRowsTable,
          BreedRow,
          $$BreedRowsTableFilterComposer,
          $$BreedRowsTableOrderingComposer,
          $$BreedRowsTableAnnotationComposer,
          $$BreedRowsTableCreateCompanionBuilder,
          $$BreedRowsTableUpdateCompanionBuilder,
          (BreedRow, BaseReferences<_$AppDatabase, $BreedRowsTable, BreedRow>),
          BreedRow,
          PrefetchHooks Function()
        > {
  $$BreedRowsTableTableManager(_$AppDatabase db, $BreedRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BreedRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BreedRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BreedRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> name = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => BreedRowsCompanion(name: name, rowid: rowid),
          createCompanionCallback: ({
            required String name,
            Value<int> rowid = const Value.absent(),
          }) => BreedRowsCompanion.insert(name: name, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BreedRowsTable, BreedRow>(table),
                  BaseReferences<_$AppDatabase, $BreedRowsTable, BreedRow>(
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

typedef $$BreedRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BreedRowsTable,
      BreedRow,
      $$BreedRowsTableFilterComposer,
      $$BreedRowsTableOrderingComposer,
      $$BreedRowsTableAnnotationComposer,
      $$BreedRowsTableCreateCompanionBuilder,
      $$BreedRowsTableUpdateCompanionBuilder,
      (BreedRow, BaseReferences<_$AppDatabase, $BreedRowsTable, BreedRow>),
      BreedRow,
      PrefetchHooks Function()
    >;
typedef $$ReminderRowsTableCreateCompanionBuilder =
    ReminderRowsCompanion Function({
      required String id,
      required String title,
      required String itemId,
      required String forName,
      required String type,
      required String repeat,
      required DateTime dueAt,
      Value<bool> done,
      Value<bool> enabled,
      Value<int> rowid,
    });
typedef $$ReminderRowsTableUpdateCompanionBuilder =
    ReminderRowsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> itemId,
      Value<String> forName,
      Value<String> type,
      Value<String> repeat,
      Value<DateTime> dueAt,
      Value<bool> done,
      Value<bool> enabled,
      Value<int> rowid,
    });

class $$ReminderRowsTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderRowsTable> {
  $$ReminderRowsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get forName => $composableBuilder(
    column: $table.forName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get repeat => $composableBuilder(
    column: $table.repeat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReminderRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderRowsTable> {
  $$ReminderRowsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get forName => $composableBuilder(
    column: $table.forName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repeat => $composableBuilder(
    column: $table.repeat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReminderRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderRowsTable> {
  $$ReminderRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get forName =>
      $composableBuilder(column: $table.forName, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get repeat =>
      $composableBuilder(column: $table.repeat, builder: (column) => column);

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<bool> get done =>
      $composableBuilder(column: $table.done, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);
}

class $$ReminderRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderRowsTable,
          ReminderRow,
          $$ReminderRowsTableFilterComposer,
          $$ReminderRowsTableOrderingComposer,
          $$ReminderRowsTableAnnotationComposer,
          $$ReminderRowsTableCreateCompanionBuilder,
          $$ReminderRowsTableUpdateCompanionBuilder,
          (
            ReminderRow,
            BaseReferences<_$AppDatabase, $ReminderRowsTable, ReminderRow>,
          ),
          ReminderRow,
          PrefetchHooks Function()
        > {
  $$ReminderRowsTableTableManager(_$AppDatabase db, $ReminderRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> forName = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> repeat = const Value.absent(),
                Value<DateTime> dueAt = const Value.absent(),
                Value<bool> done = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderRowsCompanion(
                id: id,
                title: title,
                itemId: itemId,
                forName: forName,
                type: type,
                repeat: repeat,
                dueAt: dueAt,
                done: done,
                enabled: enabled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String itemId,
                required String forName,
                required String type,
                required String repeat,
                required DateTime dueAt,
                Value<bool> done = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderRowsCompanion.insert(
                id: id,
                title: title,
                itemId: itemId,
                forName: forName,
                type: type,
                repeat: repeat,
                dueAt: dueAt,
                done: done,
                enabled: enabled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReminderRowsTable, ReminderRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ReminderRowsTable,
                    ReminderRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReminderRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderRowsTable,
      ReminderRow,
      $$ReminderRowsTableFilterComposer,
      $$ReminderRowsTableOrderingComposer,
      $$ReminderRowsTableAnnotationComposer,
      $$ReminderRowsTableCreateCompanionBuilder,
      $$ReminderRowsTableUpdateCompanionBuilder,
      (
        ReminderRow,
        BaseReferences<_$AppDatabase, $ReminderRowsTable, ReminderRow>,
      ),
      ReminderRow,
      PrefetchHooks Function()
    >;
typedef $$PhotoRowsTableCreateCompanionBuilder = PhotoRowsCompanion Function({
  required String id,
  required String itemId,
  required String label,
  required String month,
  required DateTime takenAt,
  required Uint8List data,
  Value<int> rowid,
});
typedef $$PhotoRowsTableUpdateCompanionBuilder = PhotoRowsCompanion Function({
  Value<String> id,
  Value<String> itemId,
  Value<String> label,
  Value<String> month,
  Value<DateTime> takenAt,
  Value<Uint8List> data,
  Value<int> rowid,
});

class $$PhotoRowsTableFilterComposer
    extends Composer<_$AppDatabase, $PhotoRowsTable> {
  $$PhotoRowsTableFilterComposer({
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

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PhotoRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $PhotoRowsTable> {
  $$PhotoRowsTableOrderingComposer({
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

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PhotoRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhotoRowsTable> {
  $$PhotoRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<Uint8List> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);
}

class $$PhotoRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PhotoRowsTable,
          PhotoRow,
          $$PhotoRowsTableFilterComposer,
          $$PhotoRowsTableOrderingComposer,
          $$PhotoRowsTableAnnotationComposer,
          $$PhotoRowsTableCreateCompanionBuilder,
          $$PhotoRowsTableUpdateCompanionBuilder,
          (PhotoRow, BaseReferences<_$AppDatabase, $PhotoRowsTable, PhotoRow>),
          PhotoRow,
          PrefetchHooks Function()
        > {
  $$PhotoRowsTableTableManager(_$AppDatabase db, $PhotoRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhotoRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhotoRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhotoRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> month = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
                Value<Uint8List> data = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhotoRowsCompanion(
                id: id,
                itemId: itemId,
                label: label,
                month: month,
                takenAt: takenAt,
                data: data,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String itemId,
                required String label,
                required String month,
                required DateTime takenAt,
                required Uint8List data,
                Value<int> rowid = const Value.absent(),
              }) => PhotoRowsCompanion.insert(
                id: id,
                itemId: itemId,
                label: label,
                month: month,
                takenAt: takenAt,
                data: data,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PhotoRowsTable, PhotoRow>(table),
                  BaseReferences<_$AppDatabase, $PhotoRowsTable, PhotoRow>(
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

typedef $$PhotoRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PhotoRowsTable,
      PhotoRow,
      $$PhotoRowsTableFilterComposer,
      $$PhotoRowsTableOrderingComposer,
      $$PhotoRowsTableAnnotationComposer,
      $$PhotoRowsTableCreateCompanionBuilder,
      $$PhotoRowsTableUpdateCompanionBuilder,
      (PhotoRow, BaseReferences<_$AppDatabase, $PhotoRowsTable, PhotoRow>),
      PhotoRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CareItemRowsTableTableManager get careItemRows =>
      $$CareItemRowsTableTableManager(_db, _db.careItemRows);
  $$BreedRowsTableTableManager get breedRows =>
      $$BreedRowsTableTableManager(_db, _db.breedRows);
  $$ReminderRowsTableTableManager get reminderRows =>
      $$ReminderRowsTableTableManager(_db, _db.reminderRows);
  $$PhotoRowsTableTableManager get photoRows =>
      $$PhotoRowsTableTableManager(_db, _db.photoRows);
}
