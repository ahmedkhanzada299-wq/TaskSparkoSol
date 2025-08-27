// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsersTable extends Users with TableInfo<$UsersTable, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userDataIdMeta = const VerificationMeta(
    'userDataId',
  );
  @override
  late final GeneratedColumn<int> userDataId = GeneratedColumn<int>(
    'user_data_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fNameMeta = const VerificationMeta('fName');
  @override
  late final GeneratedColumn<String> fName = GeneratedColumn<String>(
    'f_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lNameMeta = const VerificationMeta('lName');
  @override
  late final GeneratedColumn<String> lName = GeneratedColumn<String>(
    'l_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _birthYearMeta = const VerificationMeta(
    'birthYear',
  );
  @override
  late final GeneratedColumn<String> birthYear = GeneratedColumn<String>(
    'birth_year',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
    'age',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nationalityMeta = const VerificationMeta(
    'nationality',
  );
  @override
  late final GeneratedColumn<String> nationality = GeneratedColumn<String>(
    'nationality',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    createdAt,
    userDataId,
    fName,
    lName,
    birthYear,
    age,
    nationality,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(
    Insertable<User> instance, {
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
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('user_data_id')) {
      context.handle(
        _userDataIdMeta,
        userDataId.isAcceptableOrUnknown(
          data['user_data_id']!,
          _userDataIdMeta,
        ),
      );
    }
    if (data.containsKey('f_name')) {
      context.handle(
        _fNameMeta,
        fName.isAcceptableOrUnknown(data['f_name']!, _fNameMeta),
      );
    }
    if (data.containsKey('l_name')) {
      context.handle(
        _lNameMeta,
        lName.isAcceptableOrUnknown(data['l_name']!, _lNameMeta),
      );
    }
    if (data.containsKey('birth_year')) {
      context.handle(
        _birthYearMeta,
        birthYear.isAcceptableOrUnknown(data['birth_year']!, _birthYearMeta),
      );
    }
    if (data.containsKey('age')) {
      context.handle(
        _ageMeta,
        age.isAcceptableOrUnknown(data['age']!, _ageMeta),
      );
    }
    if (data.containsKey('nationality')) {
      context.handle(
        _nationalityMeta,
        nationality.isAcceptableOrUnknown(
          data['nationality']!,
          _nationalityMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      ),
      userDataId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_data_id'],
      ),
      fName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}f_name'],
      ),
      lName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}l_name'],
      ),
      birthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}birth_year'],
      ),
      age: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age'],
      ),
      nationality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nationality'],
      ),
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final String id;
  final String? name;
  final String? createdAt;
  final int? userDataId;
  final String? fName;
  final String? lName;
  final String? birthYear;
  final int? age;
  final String? nationality;
  const User({
    required this.id,
    this.name,
    this.createdAt,
    this.userDataId,
    this.fName,
    this.lName,
    this.birthYear,
    this.age,
    this.nationality,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    if (!nullToAbsent || userDataId != null) {
      map['user_data_id'] = Variable<int>(userDataId);
    }
    if (!nullToAbsent || fName != null) {
      map['f_name'] = Variable<String>(fName);
    }
    if (!nullToAbsent || lName != null) {
      map['l_name'] = Variable<String>(lName);
    }
    if (!nullToAbsent || birthYear != null) {
      map['birth_year'] = Variable<String>(birthYear);
    }
    if (!nullToAbsent || age != null) {
      map['age'] = Variable<int>(age);
    }
    if (!nullToAbsent || nationality != null) {
      map['nationality'] = Variable<String>(nationality);
    }
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      userDataId: userDataId == null && nullToAbsent
          ? const Value.absent()
          : Value(userDataId),
      fName: fName == null && nullToAbsent
          ? const Value.absent()
          : Value(fName),
      lName: lName == null && nullToAbsent
          ? const Value.absent()
          : Value(lName),
      birthYear: birthYear == null && nullToAbsent
          ? const Value.absent()
          : Value(birthYear),
      age: age == null && nullToAbsent ? const Value.absent() : Value(age),
      nationality: nationality == null && nullToAbsent
          ? const Value.absent()
          : Value(nationality),
    );
  }

  factory User.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
      userDataId: serializer.fromJson<int?>(json['userDataId']),
      fName: serializer.fromJson<String?>(json['fName']),
      lName: serializer.fromJson<String?>(json['lName']),
      birthYear: serializer.fromJson<String?>(json['birthYear']),
      age: serializer.fromJson<int?>(json['age']),
      nationality: serializer.fromJson<String?>(json['nationality']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String?>(name),
      'createdAt': serializer.toJson<String?>(createdAt),
      'userDataId': serializer.toJson<int?>(userDataId),
      'fName': serializer.toJson<String?>(fName),
      'lName': serializer.toJson<String?>(lName),
      'birthYear': serializer.toJson<String?>(birthYear),
      'age': serializer.toJson<int?>(age),
      'nationality': serializer.toJson<String?>(nationality),
    };
  }

  User copyWith({
    String? id,
    Value<String?> name = const Value.absent(),
    Value<String?> createdAt = const Value.absent(),
    Value<int?> userDataId = const Value.absent(),
    Value<String?> fName = const Value.absent(),
    Value<String?> lName = const Value.absent(),
    Value<String?> birthYear = const Value.absent(),
    Value<int?> age = const Value.absent(),
    Value<String?> nationality = const Value.absent(),
  }) => User(
    id: id ?? this.id,
    name: name.present ? name.value : this.name,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    userDataId: userDataId.present ? userDataId.value : this.userDataId,
    fName: fName.present ? fName.value : this.fName,
    lName: lName.present ? lName.value : this.lName,
    birthYear: birthYear.present ? birthYear.value : this.birthYear,
    age: age.present ? age.value : this.age,
    nationality: nationality.present ? nationality.value : this.nationality,
  );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      userDataId: data.userDataId.present
          ? data.userDataId.value
          : this.userDataId,
      fName: data.fName.present ? data.fName.value : this.fName,
      lName: data.lName.present ? data.lName.value : this.lName,
      birthYear: data.birthYear.present ? data.birthYear.value : this.birthYear,
      age: data.age.present ? data.age.value : this.age,
      nationality: data.nationality.present
          ? data.nationality.value
          : this.nationality,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('userDataId: $userDataId, ')
          ..write('fName: $fName, ')
          ..write('lName: $lName, ')
          ..write('birthYear: $birthYear, ')
          ..write('age: $age, ')
          ..write('nationality: $nationality')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    createdAt,
    userDataId,
    fName,
    lName,
    birthYear,
    age,
    nationality,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAt == this.createdAt &&
          other.userDataId == this.userDataId &&
          other.fName == this.fName &&
          other.lName == this.lName &&
          other.birthYear == this.birthYear &&
          other.age == this.age &&
          other.nationality == this.nationality);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<String> id;
  final Value<String?> name;
  final Value<String?> createdAt;
  final Value<int?> userDataId;
  final Value<String?> fName;
  final Value<String?> lName;
  final Value<String?> birthYear;
  final Value<int?> age;
  final Value<String?> nationality;
  final Value<int> rowid;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.userDataId = const Value.absent(),
    this.fName = const Value.absent(),
    this.lName = const Value.absent(),
    this.birthYear = const Value.absent(),
    this.age = const Value.absent(),
    this.nationality = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersCompanion.insert({
    required String id,
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.userDataId = const Value.absent(),
    this.fName = const Value.absent(),
    this.lName = const Value.absent(),
    this.birthYear = const Value.absent(),
    this.age = const Value.absent(),
    this.nationality = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<User> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? createdAt,
    Expression<int>? userDataId,
    Expression<String>? fName,
    Expression<String>? lName,
    Expression<String>? birthYear,
    Expression<int>? age,
    Expression<String>? nationality,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
      if (userDataId != null) 'user_data_id': userDataId,
      if (fName != null) 'f_name': fName,
      if (lName != null) 'l_name': lName,
      if (birthYear != null) 'birth_year': birthYear,
      if (age != null) 'age': age,
      if (nationality != null) 'nationality': nationality,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersCompanion copyWith({
    Value<String>? id,
    Value<String?>? name,
    Value<String?>? createdAt,
    Value<int?>? userDataId,
    Value<String?>? fName,
    Value<String?>? lName,
    Value<String?>? birthYear,
    Value<int?>? age,
    Value<String?>? nationality,
    Value<int>? rowid,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      userDataId: userDataId ?? this.userDataId,
      fName: fName ?? this.fName,
      lName: lName ?? this.lName,
      birthYear: birthYear ?? this.birthYear,
      age: age ?? this.age,
      nationality: nationality ?? this.nationality,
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
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (userDataId.present) {
      map['user_data_id'] = Variable<int>(userDataId.value);
    }
    if (fName.present) {
      map['f_name'] = Variable<String>(fName.value);
    }
    if (lName.present) {
      map['l_name'] = Variable<String>(lName.value);
    }
    if (birthYear.present) {
      map['birth_year'] = Variable<String>(birthYear.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (nationality.present) {
      map['nationality'] = Variable<String>(nationality.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('userDataId: $userDataId, ')
          ..write('fName: $fName, ')
          ..write('lName: $lName, ')
          ..write('birthYear: $birthYear, ')
          ..write('age: $age, ')
          ..write('nationality: $nationality, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTable users = $UsersTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [users];
}

typedef $$UsersTableCreateCompanionBuilder =
    UsersCompanion Function({
      required String id,
      Value<String?> name,
      Value<String?> createdAt,
      Value<int?> userDataId,
      Value<String?> fName,
      Value<String?> lName,
      Value<String?> birthYear,
      Value<int?> age,
      Value<String?> nationality,
      Value<int> rowid,
    });
typedef $$UsersTableUpdateCompanionBuilder =
    UsersCompanion Function({
      Value<String> id,
      Value<String?> name,
      Value<String?> createdAt,
      Value<int?> userDataId,
      Value<String?> fName,
      Value<String?> lName,
      Value<String?> birthYear,
      Value<int?> age,
      Value<String?> nationality,
      Value<int> rowid,
    });

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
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

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userDataId => $composableBuilder(
    column: $table.userDataId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fName => $composableBuilder(
    column: $table.fName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lName => $composableBuilder(
    column: $table.lName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get birthYear => $composableBuilder(
    column: $table.birthYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsersTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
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

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userDataId => $composableBuilder(
    column: $table.userDataId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fName => $composableBuilder(
    column: $table.fName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lName => $composableBuilder(
    column: $table.lName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get birthYear => $composableBuilder(
    column: $table.birthYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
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

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get userDataId => $composableBuilder(
    column: $table.userDataId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fName =>
      $composableBuilder(column: $table.fName, builder: (column) => column);

  GeneratedColumn<String> get lName =>
      $composableBuilder(column: $table.lName, builder: (column) => column);

  GeneratedColumn<String> get birthYear =>
      $composableBuilder(column: $table.birthYear, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => column,
  );
}

class $$UsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTable,
          User,
          $$UsersTableFilterComposer,
          $$UsersTableOrderingComposer,
          $$UsersTableAnnotationComposer,
          $$UsersTableCreateCompanionBuilder,
          $$UsersTableUpdateCompanionBuilder,
          (User, BaseReferences<_$AppDatabase, $UsersTable, User>),
          User,
          PrefetchHooks Function()
        > {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<int?> userDataId = const Value.absent(),
                Value<String?> fName = const Value.absent(),
                Value<String?> lName = const Value.absent(),
                Value<String?> birthYear = const Value.absent(),
                Value<int?> age = const Value.absent(),
                Value<String?> nationality = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                name: name,
                createdAt: createdAt,
                userDataId: userDataId,
                fName: fName,
                lName: lName,
                birthYear: birthYear,
                age: age,
                nationality: nationality,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> name = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<int?> userDataId = const Value.absent(),
                Value<String?> fName = const Value.absent(),
                Value<String?> lName = const Value.absent(),
                Value<String?> birthYear = const Value.absent(),
                Value<int?> age = const Value.absent(),
                Value<String?> nationality = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                name: name,
                createdAt: createdAt,
                userDataId: userDataId,
                fName: fName,
                lName: lName,
                birthYear: birthYear,
                age: age,
                nationality: nationality,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTable,
      User,
      $$UsersTableFilterComposer,
      $$UsersTableOrderingComposer,
      $$UsersTableAnnotationComposer,
      $$UsersTableCreateCompanionBuilder,
      $$UsersTableUpdateCompanionBuilder,
      (User, BaseReferences<_$AppDatabase, $UsersTable, User>),
      User,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
}
