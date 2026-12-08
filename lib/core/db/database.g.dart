// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $UserProfileTable extends UserProfile
    with TableInfo<$UserProfileTable, UserProfileData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfileTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
      'age', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
      'weight', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<double> height = GeneratedColumn<double>(
      'height', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _sexMeta = const VerificationMeta('sex');
  @override
  late final GeneratedColumn<String> sex = GeneratedColumn<String>(
      'sex', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _addictionTypeMeta =
      const VerificationMeta('addictionType');
  @override
  late final GeneratedColumn<String> addictionType = GeneratedColumn<String>(
      'addiction_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _rootCauseMeta =
      const VerificationMeta('rootCause');
  @override
  late final GeneratedColumn<String> rootCause = GeneratedColumn<String>(
      'root_cause', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _durationMonthsMeta =
      const VerificationMeta('durationMonths');
  @override
  late final GeneratedColumn<int> durationMonths = GeneratedColumn<int>(
      'duration_months', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _goalMeta = const VerificationMeta('goal');
  @override
  late final GeneratedColumn<String> goal = GeneratedColumn<String>(
      'goal', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _assistAuditScoreMeta =
      const VerificationMeta('assistAuditScore');
  @override
  late final GeneratedColumn<int> assistAuditScore = GeneratedColumn<int>(
      'assist_audit_score', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _preferredLanguageMeta =
      const VerificationMeta('preferredLanguage');
  @override
  late final GeneratedColumn<String> preferredLanguage =
      GeneratedColumn<String>('preferred_language', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('hi'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        age,
        weight,
        height,
        sex,
        addictionType,
        rootCause,
        durationMonths,
        goal,
        assistAuditScore,
        preferredLanguage,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profile';
  @override
  VerificationContext validateIntegrity(Insertable<UserProfileData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('age')) {
      context.handle(
          _ageMeta, age.isAcceptableOrUnknown(data['age']!, _ageMeta));
    }
    if (data.containsKey('weight')) {
      context.handle(_weightMeta,
          weight.isAcceptableOrUnknown(data['weight']!, _weightMeta));
    }
    if (data.containsKey('height')) {
      context.handle(_heightMeta,
          height.isAcceptableOrUnknown(data['height']!, _heightMeta));
    }
    if (data.containsKey('sex')) {
      context.handle(
          _sexMeta, sex.isAcceptableOrUnknown(data['sex']!, _sexMeta));
    }
    if (data.containsKey('addiction_type')) {
      context.handle(
          _addictionTypeMeta,
          addictionType.isAcceptableOrUnknown(
              data['addiction_type']!, _addictionTypeMeta));
    }
    if (data.containsKey('root_cause')) {
      context.handle(_rootCauseMeta,
          rootCause.isAcceptableOrUnknown(data['root_cause']!, _rootCauseMeta));
    }
    if (data.containsKey('duration_months')) {
      context.handle(
          _durationMonthsMeta,
          durationMonths.isAcceptableOrUnknown(
              data['duration_months']!, _durationMonthsMeta));
    }
    if (data.containsKey('goal')) {
      context.handle(
          _goalMeta, goal.isAcceptableOrUnknown(data['goal']!, _goalMeta));
    }
    if (data.containsKey('assist_audit_score')) {
      context.handle(
          _assistAuditScoreMeta,
          assistAuditScore.isAcceptableOrUnknown(
              data['assist_audit_score']!, _assistAuditScoreMeta));
    }
    if (data.containsKey('preferred_language')) {
      context.handle(
          _preferredLanguageMeta,
          preferredLanguage.isAcceptableOrUnknown(
              data['preferred_language']!, _preferredLanguageMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfileData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfileData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      age: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}age']),
      weight: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}weight']),
      height: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}height']),
      sex: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sex']),
      addictionType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}addiction_type']),
      rootCause: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}root_cause']),
      durationMonths: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_months']),
      goal: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}goal']),
      assistAuditScore: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}assist_audit_score']),
      preferredLanguage: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}preferred_language'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  $UserProfileTable createAlias(String alias) {
    return $UserProfileTable(attachedDatabase, alias);
  }
}

class UserProfileData extends DataClass implements Insertable<UserProfileData> {
  final int id;
  final int? age;
  final double? weight;
  final double? height;
  final String? sex;
  final String? addictionType;
  final String? rootCause;
  final int? durationMonths;
  final String? goal;
  final int? assistAuditScore;
  final String preferredLanguage;
  final DateTime createdAt;
  final DateTime? updatedAt;
  const UserProfileData(
      {required this.id,
      this.age,
      this.weight,
      this.height,
      this.sex,
      this.addictionType,
      this.rootCause,
      this.durationMonths,
      this.goal,
      this.assistAuditScore,
      required this.preferredLanguage,
      required this.createdAt,
      this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || age != null) {
      map['age'] = Variable<int>(age);
    }
    if (!nullToAbsent || weight != null) {
      map['weight'] = Variable<double>(weight);
    }
    if (!nullToAbsent || height != null) {
      map['height'] = Variable<double>(height);
    }
    if (!nullToAbsent || sex != null) {
      map['sex'] = Variable<String>(sex);
    }
    if (!nullToAbsent || addictionType != null) {
      map['addiction_type'] = Variable<String>(addictionType);
    }
    if (!nullToAbsent || rootCause != null) {
      map['root_cause'] = Variable<String>(rootCause);
    }
    if (!nullToAbsent || durationMonths != null) {
      map['duration_months'] = Variable<int>(durationMonths);
    }
    if (!nullToAbsent || goal != null) {
      map['goal'] = Variable<String>(goal);
    }
    if (!nullToAbsent || assistAuditScore != null) {
      map['assist_audit_score'] = Variable<int>(assistAuditScore);
    }
    map['preferred_language'] = Variable<String>(preferredLanguage);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  UserProfileCompanion toCompanion(bool nullToAbsent) {
    return UserProfileCompanion(
      id: Value(id),
      age: age == null && nullToAbsent ? const Value.absent() : Value(age),
      weight:
          weight == null && nullToAbsent ? const Value.absent() : Value(weight),
      height:
          height == null && nullToAbsent ? const Value.absent() : Value(height),
      sex: sex == null && nullToAbsent ? const Value.absent() : Value(sex),
      addictionType: addictionType == null && nullToAbsent
          ? const Value.absent()
          : Value(addictionType),
      rootCause: rootCause == null && nullToAbsent
          ? const Value.absent()
          : Value(rootCause),
      durationMonths: durationMonths == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMonths),
      goal: goal == null && nullToAbsent ? const Value.absent() : Value(goal),
      assistAuditScore: assistAuditScore == null && nullToAbsent
          ? const Value.absent()
          : Value(assistAuditScore),
      preferredLanguage: Value(preferredLanguage),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory UserProfileData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfileData(
      id: serializer.fromJson<int>(json['id']),
      age: serializer.fromJson<int?>(json['age']),
      weight: serializer.fromJson<double?>(json['weight']),
      height: serializer.fromJson<double?>(json['height']),
      sex: serializer.fromJson<String?>(json['sex']),
      addictionType: serializer.fromJson<String?>(json['addictionType']),
      rootCause: serializer.fromJson<String?>(json['rootCause']),
      durationMonths: serializer.fromJson<int?>(json['durationMonths']),
      goal: serializer.fromJson<String?>(json['goal']),
      assistAuditScore: serializer.fromJson<int?>(json['assistAuditScore']),
      preferredLanguage: serializer.fromJson<String>(json['preferredLanguage']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'age': serializer.toJson<int?>(age),
      'weight': serializer.toJson<double?>(weight),
      'height': serializer.toJson<double?>(height),
      'sex': serializer.toJson<String?>(sex),
      'addictionType': serializer.toJson<String?>(addictionType),
      'rootCause': serializer.toJson<String?>(rootCause),
      'durationMonths': serializer.toJson<int?>(durationMonths),
      'goal': serializer.toJson<String?>(goal),
      'assistAuditScore': serializer.toJson<int?>(assistAuditScore),
      'preferredLanguage': serializer.toJson<String>(preferredLanguage),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  UserProfileData copyWith(
          {int? id,
          Value<int?> age = const Value.absent(),
          Value<double?> weight = const Value.absent(),
          Value<double?> height = const Value.absent(),
          Value<String?> sex = const Value.absent(),
          Value<String?> addictionType = const Value.absent(),
          Value<String?> rootCause = const Value.absent(),
          Value<int?> durationMonths = const Value.absent(),
          Value<String?> goal = const Value.absent(),
          Value<int?> assistAuditScore = const Value.absent(),
          String? preferredLanguage,
          DateTime? createdAt,
          Value<DateTime?> updatedAt = const Value.absent()}) =>
      UserProfileData(
        id: id ?? this.id,
        age: age.present ? age.value : this.age,
        weight: weight.present ? weight.value : this.weight,
        height: height.present ? height.value : this.height,
        sex: sex.present ? sex.value : this.sex,
        addictionType:
            addictionType.present ? addictionType.value : this.addictionType,
        rootCause: rootCause.present ? rootCause.value : this.rootCause,
        durationMonths:
            durationMonths.present ? durationMonths.value : this.durationMonths,
        goal: goal.present ? goal.value : this.goal,
        assistAuditScore: assistAuditScore.present
            ? assistAuditScore.value
            : this.assistAuditScore,
        preferredLanguage: preferredLanguage ?? this.preferredLanguage,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
      );
  UserProfileData copyWithCompanion(UserProfileCompanion data) {
    return UserProfileData(
      id: data.id.present ? data.id.value : this.id,
      age: data.age.present ? data.age.value : this.age,
      weight: data.weight.present ? data.weight.value : this.weight,
      height: data.height.present ? data.height.value : this.height,
      sex: data.sex.present ? data.sex.value : this.sex,
      addictionType: data.addictionType.present
          ? data.addictionType.value
          : this.addictionType,
      rootCause: data.rootCause.present ? data.rootCause.value : this.rootCause,
      durationMonths: data.durationMonths.present
          ? data.durationMonths.value
          : this.durationMonths,
      goal: data.goal.present ? data.goal.value : this.goal,
      assistAuditScore: data.assistAuditScore.present
          ? data.assistAuditScore.value
          : this.assistAuditScore,
      preferredLanguage: data.preferredLanguage.present
          ? data.preferredLanguage.value
          : this.preferredLanguage,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileData(')
          ..write('id: $id, ')
          ..write('age: $age, ')
          ..write('weight: $weight, ')
          ..write('height: $height, ')
          ..write('sex: $sex, ')
          ..write('addictionType: $addictionType, ')
          ..write('rootCause: $rootCause, ')
          ..write('durationMonths: $durationMonths, ')
          ..write('goal: $goal, ')
          ..write('assistAuditScore: $assistAuditScore, ')
          ..write('preferredLanguage: $preferredLanguage, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      age,
      weight,
      height,
      sex,
      addictionType,
      rootCause,
      durationMonths,
      goal,
      assistAuditScore,
      preferredLanguage,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfileData &&
          other.id == this.id &&
          other.age == this.age &&
          other.weight == this.weight &&
          other.height == this.height &&
          other.sex == this.sex &&
          other.addictionType == this.addictionType &&
          other.rootCause == this.rootCause &&
          other.durationMonths == this.durationMonths &&
          other.goal == this.goal &&
          other.assistAuditScore == this.assistAuditScore &&
          other.preferredLanguage == this.preferredLanguage &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserProfileCompanion extends UpdateCompanion<UserProfileData> {
  final Value<int> id;
  final Value<int?> age;
  final Value<double?> weight;
  final Value<double?> height;
  final Value<String?> sex;
  final Value<String?> addictionType;
  final Value<String?> rootCause;
  final Value<int?> durationMonths;
  final Value<String?> goal;
  final Value<int?> assistAuditScore;
  final Value<String> preferredLanguage;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  const UserProfileCompanion({
    this.id = const Value.absent(),
    this.age = const Value.absent(),
    this.weight = const Value.absent(),
    this.height = const Value.absent(),
    this.sex = const Value.absent(),
    this.addictionType = const Value.absent(),
    this.rootCause = const Value.absent(),
    this.durationMonths = const Value.absent(),
    this.goal = const Value.absent(),
    this.assistAuditScore = const Value.absent(),
    this.preferredLanguage = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UserProfileCompanion.insert({
    this.id = const Value.absent(),
    this.age = const Value.absent(),
    this.weight = const Value.absent(),
    this.height = const Value.absent(),
    this.sex = const Value.absent(),
    this.addictionType = const Value.absent(),
    this.rootCause = const Value.absent(),
    this.durationMonths = const Value.absent(),
    this.goal = const Value.absent(),
    this.assistAuditScore = const Value.absent(),
    this.preferredLanguage = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<UserProfileData> custom({
    Expression<int>? id,
    Expression<int>? age,
    Expression<double>? weight,
    Expression<double>? height,
    Expression<String>? sex,
    Expression<String>? addictionType,
    Expression<String>? rootCause,
    Expression<int>? durationMonths,
    Expression<String>? goal,
    Expression<int>? assistAuditScore,
    Expression<String>? preferredLanguage,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (age != null) 'age': age,
      if (weight != null) 'weight': weight,
      if (height != null) 'height': height,
      if (sex != null) 'sex': sex,
      if (addictionType != null) 'addiction_type': addictionType,
      if (rootCause != null) 'root_cause': rootCause,
      if (durationMonths != null) 'duration_months': durationMonths,
      if (goal != null) 'goal': goal,
      if (assistAuditScore != null) 'assist_audit_score': assistAuditScore,
      if (preferredLanguage != null) 'preferred_language': preferredLanguage,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UserProfileCompanion copyWith(
      {Value<int>? id,
      Value<int?>? age,
      Value<double?>? weight,
      Value<double?>? height,
      Value<String?>? sex,
      Value<String?>? addictionType,
      Value<String?>? rootCause,
      Value<int?>? durationMonths,
      Value<String?>? goal,
      Value<int?>? assistAuditScore,
      Value<String>? preferredLanguage,
      Value<DateTime>? createdAt,
      Value<DateTime?>? updatedAt}) {
    return UserProfileCompanion(
      id: id ?? this.id,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      sex: sex ?? this.sex,
      addictionType: addictionType ?? this.addictionType,
      rootCause: rootCause ?? this.rootCause,
      durationMonths: durationMonths ?? this.durationMonths,
      goal: goal ?? this.goal,
      assistAuditScore: assistAuditScore ?? this.assistAuditScore,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    if (height.present) {
      map['height'] = Variable<double>(height.value);
    }
    if (sex.present) {
      map['sex'] = Variable<String>(sex.value);
    }
    if (addictionType.present) {
      map['addiction_type'] = Variable<String>(addictionType.value);
    }
    if (rootCause.present) {
      map['root_cause'] = Variable<String>(rootCause.value);
    }
    if (durationMonths.present) {
      map['duration_months'] = Variable<int>(durationMonths.value);
    }
    if (goal.present) {
      map['goal'] = Variable<String>(goal.value);
    }
    if (assistAuditScore.present) {
      map['assist_audit_score'] = Variable<int>(assistAuditScore.value);
    }
    if (preferredLanguage.present) {
      map['preferred_language'] = Variable<String>(preferredLanguage.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileCompanion(')
          ..write('id: $id, ')
          ..write('age: $age, ')
          ..write('weight: $weight, ')
          ..write('height: $height, ')
          ..write('sex: $sex, ')
          ..write('addictionType: $addictionType, ')
          ..write('rootCause: $rootCause, ')
          ..write('durationMonths: $durationMonths, ')
          ..write('goal: $goal, ')
          ..write('assistAuditScore: $assistAuditScore, ')
          ..write('preferredLanguage: $preferredLanguage, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $StreaksTable extends Streaks with TableInfo<$StreaksTable, Streak> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StreaksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _lastCheckinDateMeta =
      const VerificationMeta('lastCheckinDate');
  @override
  late final GeneratedColumn<DateTime> lastCheckinDate =
      GeneratedColumn<DateTime>('last_checkin_date', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _currentStreakDaysMeta =
      const VerificationMeta('currentStreakDays');
  @override
  late final GeneratedColumn<int> currentStreakDays = GeneratedColumn<int>(
      'current_streak_days', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _longestStreakDaysMeta =
      const VerificationMeta('longestStreakDays');
  @override
  late final GeneratedColumn<int> longestStreakDays = GeneratedColumn<int>(
      'longest_streak_days', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _relapseCountMeta =
      const VerificationMeta('relapseCount');
  @override
  late final GeneratedColumn<int> relapseCount = GeneratedColumn<int>(
      'relapse_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        startDate,
        lastCheckinDate,
        currentStreakDays,
        longestStreakDays,
        relapseCount,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'streaks';
  @override
  VerificationContext validateIntegrity(Insertable<Streak> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('last_checkin_date')) {
      context.handle(
          _lastCheckinDateMeta,
          lastCheckinDate.isAcceptableOrUnknown(
              data['last_checkin_date']!, _lastCheckinDateMeta));
    }
    if (data.containsKey('current_streak_days')) {
      context.handle(
          _currentStreakDaysMeta,
          currentStreakDays.isAcceptableOrUnknown(
              data['current_streak_days']!, _currentStreakDaysMeta));
    }
    if (data.containsKey('longest_streak_days')) {
      context.handle(
          _longestStreakDaysMeta,
          longestStreakDays.isAcceptableOrUnknown(
              data['longest_streak_days']!, _longestStreakDaysMeta));
    }
    if (data.containsKey('relapse_count')) {
      context.handle(
          _relapseCountMeta,
          relapseCount.isAcceptableOrUnknown(
              data['relapse_count']!, _relapseCountMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Streak map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Streak(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      lastCheckinDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_checkin_date']),
      currentStreakDays: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}current_streak_days'])!,
      longestStreakDays: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}longest_streak_days'])!,
      relapseCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}relapse_count'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $StreaksTable createAlias(String alias) {
    return $StreaksTable(attachedDatabase, alias);
  }
}

class Streak extends DataClass implements Insertable<Streak> {
  final int id;
  final DateTime startDate;
  final DateTime? lastCheckinDate;
  final int currentStreakDays;
  final int longestStreakDays;
  final int relapseCount;
  final DateTime createdAt;
  const Streak(
      {required this.id,
      required this.startDate,
      this.lastCheckinDate,
      required this.currentStreakDays,
      required this.longestStreakDays,
      required this.relapseCount,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || lastCheckinDate != null) {
      map['last_checkin_date'] = Variable<DateTime>(lastCheckinDate);
    }
    map['current_streak_days'] = Variable<int>(currentStreakDays);
    map['longest_streak_days'] = Variable<int>(longestStreakDays);
    map['relapse_count'] = Variable<int>(relapseCount);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StreaksCompanion toCompanion(bool nullToAbsent) {
    return StreaksCompanion(
      id: Value(id),
      startDate: Value(startDate),
      lastCheckinDate: lastCheckinDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCheckinDate),
      currentStreakDays: Value(currentStreakDays),
      longestStreakDays: Value(longestStreakDays),
      relapseCount: Value(relapseCount),
      createdAt: Value(createdAt),
    );
  }

  factory Streak.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Streak(
      id: serializer.fromJson<int>(json['id']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      lastCheckinDate: serializer.fromJson<DateTime?>(json['lastCheckinDate']),
      currentStreakDays: serializer.fromJson<int>(json['currentStreakDays']),
      longestStreakDays: serializer.fromJson<int>(json['longestStreakDays']),
      relapseCount: serializer.fromJson<int>(json['relapseCount']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startDate': serializer.toJson<DateTime>(startDate),
      'lastCheckinDate': serializer.toJson<DateTime?>(lastCheckinDate),
      'currentStreakDays': serializer.toJson<int>(currentStreakDays),
      'longestStreakDays': serializer.toJson<int>(longestStreakDays),
      'relapseCount': serializer.toJson<int>(relapseCount),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Streak copyWith(
          {int? id,
          DateTime? startDate,
          Value<DateTime?> lastCheckinDate = const Value.absent(),
          int? currentStreakDays,
          int? longestStreakDays,
          int? relapseCount,
          DateTime? createdAt}) =>
      Streak(
        id: id ?? this.id,
        startDate: startDate ?? this.startDate,
        lastCheckinDate: lastCheckinDate.present
            ? lastCheckinDate.value
            : this.lastCheckinDate,
        currentStreakDays: currentStreakDays ?? this.currentStreakDays,
        longestStreakDays: longestStreakDays ?? this.longestStreakDays,
        relapseCount: relapseCount ?? this.relapseCount,
        createdAt: createdAt ?? this.createdAt,
      );
  Streak copyWithCompanion(StreaksCompanion data) {
    return Streak(
      id: data.id.present ? data.id.value : this.id,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      lastCheckinDate: data.lastCheckinDate.present
          ? data.lastCheckinDate.value
          : this.lastCheckinDate,
      currentStreakDays: data.currentStreakDays.present
          ? data.currentStreakDays.value
          : this.currentStreakDays,
      longestStreakDays: data.longestStreakDays.present
          ? data.longestStreakDays.value
          : this.longestStreakDays,
      relapseCount: data.relapseCount.present
          ? data.relapseCount.value
          : this.relapseCount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Streak(')
          ..write('id: $id, ')
          ..write('startDate: $startDate, ')
          ..write('lastCheckinDate: $lastCheckinDate, ')
          ..write('currentStreakDays: $currentStreakDays, ')
          ..write('longestStreakDays: $longestStreakDays, ')
          ..write('relapseCount: $relapseCount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, startDate, lastCheckinDate,
      currentStreakDays, longestStreakDays, relapseCount, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Streak &&
          other.id == this.id &&
          other.startDate == this.startDate &&
          other.lastCheckinDate == this.lastCheckinDate &&
          other.currentStreakDays == this.currentStreakDays &&
          other.longestStreakDays == this.longestStreakDays &&
          other.relapseCount == this.relapseCount &&
          other.createdAt == this.createdAt);
}

class StreaksCompanion extends UpdateCompanion<Streak> {
  final Value<int> id;
  final Value<DateTime> startDate;
  final Value<DateTime?> lastCheckinDate;
  final Value<int> currentStreakDays;
  final Value<int> longestStreakDays;
  final Value<int> relapseCount;
  final Value<DateTime> createdAt;
  const StreaksCompanion({
    this.id = const Value.absent(),
    this.startDate = const Value.absent(),
    this.lastCheckinDate = const Value.absent(),
    this.currentStreakDays = const Value.absent(),
    this.longestStreakDays = const Value.absent(),
    this.relapseCount = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  StreaksCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startDate,
    this.lastCheckinDate = const Value.absent(),
    this.currentStreakDays = const Value.absent(),
    this.longestStreakDays = const Value.absent(),
    this.relapseCount = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : startDate = Value(startDate);
  static Insertable<Streak> custom({
    Expression<int>? id,
    Expression<DateTime>? startDate,
    Expression<DateTime>? lastCheckinDate,
    Expression<int>? currentStreakDays,
    Expression<int>? longestStreakDays,
    Expression<int>? relapseCount,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startDate != null) 'start_date': startDate,
      if (lastCheckinDate != null) 'last_checkin_date': lastCheckinDate,
      if (currentStreakDays != null) 'current_streak_days': currentStreakDays,
      if (longestStreakDays != null) 'longest_streak_days': longestStreakDays,
      if (relapseCount != null) 'relapse_count': relapseCount,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  StreaksCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? startDate,
      Value<DateTime?>? lastCheckinDate,
      Value<int>? currentStreakDays,
      Value<int>? longestStreakDays,
      Value<int>? relapseCount,
      Value<DateTime>? createdAt}) {
    return StreaksCompanion(
      id: id ?? this.id,
      startDate: startDate ?? this.startDate,
      lastCheckinDate: lastCheckinDate ?? this.lastCheckinDate,
      currentStreakDays: currentStreakDays ?? this.currentStreakDays,
      longestStreakDays: longestStreakDays ?? this.longestStreakDays,
      relapseCount: relapseCount ?? this.relapseCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (lastCheckinDate.present) {
      map['last_checkin_date'] = Variable<DateTime>(lastCheckinDate.value);
    }
    if (currentStreakDays.present) {
      map['current_streak_days'] = Variable<int>(currentStreakDays.value);
    }
    if (longestStreakDays.present) {
      map['longest_streak_days'] = Variable<int>(longestStreakDays.value);
    }
    if (relapseCount.present) {
      map['relapse_count'] = Variable<int>(relapseCount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StreaksCompanion(')
          ..write('id: $id, ')
          ..write('startDate: $startDate, ')
          ..write('lastCheckinDate: $lastCheckinDate, ')
          ..write('currentStreakDays: $currentStreakDays, ')
          ..write('longestStreakDays: $longestStreakDays, ')
          ..write('relapseCount: $relapseCount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $CravingLogsTable extends CravingLogs
    with TableInfo<$CravingLogsTable, CravingLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CravingLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _intensityMeta =
      const VerificationMeta('intensity');
  @override
  late final GeneratedColumn<int> intensity = GeneratedColumn<int>(
      'intensity', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _triggerMeta =
      const VerificationMeta('trigger');
  @override
  late final GeneratedColumn<String> trigger = GeneratedColumn<String>(
      'trigger', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _copingUsedMeta =
      const VerificationMeta('copingUsed');
  @override
  late final GeneratedColumn<String> copingUsed = GeneratedColumn<String>(
      'coping_used', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _outcomeMeta =
      const VerificationMeta('outcome');
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
      'outcome', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _moodMeta = const VerificationMeta('mood');
  @override
  late final GeneratedColumn<int> mood = GeneratedColumn<int>(
      'mood', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, timestamp, intensity, trigger, copingUsed, outcome, mood];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'craving_logs';
  @override
  VerificationContext validateIntegrity(Insertable<CravingLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    }
    if (data.containsKey('intensity')) {
      context.handle(_intensityMeta,
          intensity.isAcceptableOrUnknown(data['intensity']!, _intensityMeta));
    } else if (isInserting) {
      context.missing(_intensityMeta);
    }
    if (data.containsKey('trigger')) {
      context.handle(_triggerMeta,
          trigger.isAcceptableOrUnknown(data['trigger']!, _triggerMeta));
    }
    if (data.containsKey('coping_used')) {
      context.handle(
          _copingUsedMeta,
          copingUsed.isAcceptableOrUnknown(
              data['coping_used']!, _copingUsedMeta));
    }
    if (data.containsKey('outcome')) {
      context.handle(_outcomeMeta,
          outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta));
    }
    if (data.containsKey('mood')) {
      context.handle(
          _moodMeta, mood.isAcceptableOrUnknown(data['mood']!, _moodMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CravingLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CravingLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
      intensity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}intensity'])!,
      trigger: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}trigger']),
      copingUsed: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}coping_used']),
      outcome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}outcome']),
      mood: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}mood']),
    );
  }

  @override
  $CravingLogsTable createAlias(String alias) {
    return $CravingLogsTable(attachedDatabase, alias);
  }
}

class CravingLog extends DataClass implements Insertable<CravingLog> {
  final int id;
  final DateTime timestamp;
  final int intensity;
  final String? trigger;
  final String? copingUsed;
  final String? outcome;
  final int? mood;
  const CravingLog(
      {required this.id,
      required this.timestamp,
      required this.intensity,
      this.trigger,
      this.copingUsed,
      this.outcome,
      this.mood});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['intensity'] = Variable<int>(intensity);
    if (!nullToAbsent || trigger != null) {
      map['trigger'] = Variable<String>(trigger);
    }
    if (!nullToAbsent || copingUsed != null) {
      map['coping_used'] = Variable<String>(copingUsed);
    }
    if (!nullToAbsent || outcome != null) {
      map['outcome'] = Variable<String>(outcome);
    }
    if (!nullToAbsent || mood != null) {
      map['mood'] = Variable<int>(mood);
    }
    return map;
  }

  CravingLogsCompanion toCompanion(bool nullToAbsent) {
    return CravingLogsCompanion(
      id: Value(id),
      timestamp: Value(timestamp),
      intensity: Value(intensity),
      trigger: trigger == null && nullToAbsent
          ? const Value.absent()
          : Value(trigger),
      copingUsed: copingUsed == null && nullToAbsent
          ? const Value.absent()
          : Value(copingUsed),
      outcome: outcome == null && nullToAbsent
          ? const Value.absent()
          : Value(outcome),
      mood: mood == null && nullToAbsent ? const Value.absent() : Value(mood),
    );
  }

  factory CravingLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CravingLog(
      id: serializer.fromJson<int>(json['id']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      intensity: serializer.fromJson<int>(json['intensity']),
      trigger: serializer.fromJson<String?>(json['trigger']),
      copingUsed: serializer.fromJson<String?>(json['copingUsed']),
      outcome: serializer.fromJson<String?>(json['outcome']),
      mood: serializer.fromJson<int?>(json['mood']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'intensity': serializer.toJson<int>(intensity),
      'trigger': serializer.toJson<String?>(trigger),
      'copingUsed': serializer.toJson<String?>(copingUsed),
      'outcome': serializer.toJson<String?>(outcome),
      'mood': serializer.toJson<int?>(mood),
    };
  }

  CravingLog copyWith(
          {int? id,
          DateTime? timestamp,
          int? intensity,
          Value<String?> trigger = const Value.absent(),
          Value<String?> copingUsed = const Value.absent(),
          Value<String?> outcome = const Value.absent(),
          Value<int?> mood = const Value.absent()}) =>
      CravingLog(
        id: id ?? this.id,
        timestamp: timestamp ?? this.timestamp,
        intensity: intensity ?? this.intensity,
        trigger: trigger.present ? trigger.value : this.trigger,
        copingUsed: copingUsed.present ? copingUsed.value : this.copingUsed,
        outcome: outcome.present ? outcome.value : this.outcome,
        mood: mood.present ? mood.value : this.mood,
      );
  CravingLog copyWithCompanion(CravingLogsCompanion data) {
    return CravingLog(
      id: data.id.present ? data.id.value : this.id,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      intensity: data.intensity.present ? data.intensity.value : this.intensity,
      trigger: data.trigger.present ? data.trigger.value : this.trigger,
      copingUsed:
          data.copingUsed.present ? data.copingUsed.value : this.copingUsed,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
      mood: data.mood.present ? data.mood.value : this.mood,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CravingLog(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('intensity: $intensity, ')
          ..write('trigger: $trigger, ')
          ..write('copingUsed: $copingUsed, ')
          ..write('outcome: $outcome, ')
          ..write('mood: $mood')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, timestamp, intensity, trigger, copingUsed, outcome, mood);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CravingLog &&
          other.id == this.id &&
          other.timestamp == this.timestamp &&
          other.intensity == this.intensity &&
          other.trigger == this.trigger &&
          other.copingUsed == this.copingUsed &&
          other.outcome == this.outcome &&
          other.mood == this.mood);
}

class CravingLogsCompanion extends UpdateCompanion<CravingLog> {
  final Value<int> id;
  final Value<DateTime> timestamp;
  final Value<int> intensity;
  final Value<String?> trigger;
  final Value<String?> copingUsed;
  final Value<String?> outcome;
  final Value<int?> mood;
  const CravingLogsCompanion({
    this.id = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.intensity = const Value.absent(),
    this.trigger = const Value.absent(),
    this.copingUsed = const Value.absent(),
    this.outcome = const Value.absent(),
    this.mood = const Value.absent(),
  });
  CravingLogsCompanion.insert({
    this.id = const Value.absent(),
    this.timestamp = const Value.absent(),
    required int intensity,
    this.trigger = const Value.absent(),
    this.copingUsed = const Value.absent(),
    this.outcome = const Value.absent(),
    this.mood = const Value.absent(),
  }) : intensity = Value(intensity);
  static Insertable<CravingLog> custom({
    Expression<int>? id,
    Expression<DateTime>? timestamp,
    Expression<int>? intensity,
    Expression<String>? trigger,
    Expression<String>? copingUsed,
    Expression<String>? outcome,
    Expression<int>? mood,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (timestamp != null) 'timestamp': timestamp,
      if (intensity != null) 'intensity': intensity,
      if (trigger != null) 'trigger': trigger,
      if (copingUsed != null) 'coping_used': copingUsed,
      if (outcome != null) 'outcome': outcome,
      if (mood != null) 'mood': mood,
    });
  }

  CravingLogsCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? timestamp,
      Value<int>? intensity,
      Value<String?>? trigger,
      Value<String?>? copingUsed,
      Value<String?>? outcome,
      Value<int?>? mood}) {
    return CravingLogsCompanion(
      id: id ?? this.id,
      timestamp: timestamp ?? this.timestamp,
      intensity: intensity ?? this.intensity,
      trigger: trigger ?? this.trigger,
      copingUsed: copingUsed ?? this.copingUsed,
      outcome: outcome ?? this.outcome,
      mood: mood ?? this.mood,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (intensity.present) {
      map['intensity'] = Variable<int>(intensity.value);
    }
    if (trigger.present) {
      map['trigger'] = Variable<String>(trigger.value);
    }
    if (copingUsed.present) {
      map['coping_used'] = Variable<String>(copingUsed.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (mood.present) {
      map['mood'] = Variable<int>(mood.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CravingLogsCompanion(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('intensity: $intensity, ')
          ..write('trigger: $trigger, ')
          ..write('copingUsed: $copingUsed, ')
          ..write('outcome: $outcome, ')
          ..write('mood: $mood')
          ..write(')'))
        .toString();
  }
}

class $NicotineLogsTable extends NicotineLogs
    with TableInfo<$NicotineLogsTable, NicotineLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NicotineLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _productTypeMeta =
      const VerificationMeta('productType');
  @override
  late final GeneratedColumn<String> productType = GeneratedColumn<String>(
      'product_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _unitsAvoidedMeta =
      const VerificationMeta('unitsAvoided');
  @override
  late final GeneratedColumn<int> unitsAvoided = GeneratedColumn<int>(
      'units_avoided', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _moneySavedMeta =
      const VerificationMeta('moneySaved');
  @override
  late final GeneratedColumn<double> moneySaved = GeneratedColumn<double>(
      'money_saved', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _milestoneReachedMeta =
      const VerificationMeta('milestoneReached');
  @override
  late final GeneratedColumn<String> milestoneReached = GeneratedColumn<String>(
      'milestone_reached', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, timestamp, productType, unitsAvoided, moneySaved, milestoneReached];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nicotine_logs';
  @override
  VerificationContext validateIntegrity(Insertable<NicotineLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    }
    if (data.containsKey('product_type')) {
      context.handle(
          _productTypeMeta,
          productType.isAcceptableOrUnknown(
              data['product_type']!, _productTypeMeta));
    }
    if (data.containsKey('units_avoided')) {
      context.handle(
          _unitsAvoidedMeta,
          unitsAvoided.isAcceptableOrUnknown(
              data['units_avoided']!, _unitsAvoidedMeta));
    }
    if (data.containsKey('money_saved')) {
      context.handle(
          _moneySavedMeta,
          moneySaved.isAcceptableOrUnknown(
              data['money_saved']!, _moneySavedMeta));
    }
    if (data.containsKey('milestone_reached')) {
      context.handle(
          _milestoneReachedMeta,
          milestoneReached.isAcceptableOrUnknown(
              data['milestone_reached']!, _milestoneReachedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NicotineLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NicotineLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
      productType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_type']),
      unitsAvoided: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}units_avoided'])!,
      moneySaved: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}money_saved'])!,
      milestoneReached: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}milestone_reached']),
    );
  }

  @override
  $NicotineLogsTable createAlias(String alias) {
    return $NicotineLogsTable(attachedDatabase, alias);
  }
}

class NicotineLog extends DataClass implements Insertable<NicotineLog> {
  final int id;
  final DateTime timestamp;
  final String? productType;
  final int unitsAvoided;
  final double moneySaved;
  final String? milestoneReached;
  const NicotineLog(
      {required this.id,
      required this.timestamp,
      this.productType,
      required this.unitsAvoided,
      required this.moneySaved,
      this.milestoneReached});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['timestamp'] = Variable<DateTime>(timestamp);
    if (!nullToAbsent || productType != null) {
      map['product_type'] = Variable<String>(productType);
    }
    map['units_avoided'] = Variable<int>(unitsAvoided);
    map['money_saved'] = Variable<double>(moneySaved);
    if (!nullToAbsent || milestoneReached != null) {
      map['milestone_reached'] = Variable<String>(milestoneReached);
    }
    return map;
  }

  NicotineLogsCompanion toCompanion(bool nullToAbsent) {
    return NicotineLogsCompanion(
      id: Value(id),
      timestamp: Value(timestamp),
      productType: productType == null && nullToAbsent
          ? const Value.absent()
          : Value(productType),
      unitsAvoided: Value(unitsAvoided),
      moneySaved: Value(moneySaved),
      milestoneReached: milestoneReached == null && nullToAbsent
          ? const Value.absent()
          : Value(milestoneReached),
    );
  }

  factory NicotineLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NicotineLog(
      id: serializer.fromJson<int>(json['id']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      productType: serializer.fromJson<String?>(json['productType']),
      unitsAvoided: serializer.fromJson<int>(json['unitsAvoided']),
      moneySaved: serializer.fromJson<double>(json['moneySaved']),
      milestoneReached: serializer.fromJson<String?>(json['milestoneReached']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'productType': serializer.toJson<String?>(productType),
      'unitsAvoided': serializer.toJson<int>(unitsAvoided),
      'moneySaved': serializer.toJson<double>(moneySaved),
      'milestoneReached': serializer.toJson<String?>(milestoneReached),
    };
  }

  NicotineLog copyWith(
          {int? id,
          DateTime? timestamp,
          Value<String?> productType = const Value.absent(),
          int? unitsAvoided,
          double? moneySaved,
          Value<String?> milestoneReached = const Value.absent()}) =>
      NicotineLog(
        id: id ?? this.id,
        timestamp: timestamp ?? this.timestamp,
        productType: productType.present ? productType.value : this.productType,
        unitsAvoided: unitsAvoided ?? this.unitsAvoided,
        moneySaved: moneySaved ?? this.moneySaved,
        milestoneReached: milestoneReached.present
            ? milestoneReached.value
            : this.milestoneReached,
      );
  NicotineLog copyWithCompanion(NicotineLogsCompanion data) {
    return NicotineLog(
      id: data.id.present ? data.id.value : this.id,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      productType:
          data.productType.present ? data.productType.value : this.productType,
      unitsAvoided: data.unitsAvoided.present
          ? data.unitsAvoided.value
          : this.unitsAvoided,
      moneySaved:
          data.moneySaved.present ? data.moneySaved.value : this.moneySaved,
      milestoneReached: data.milestoneReached.present
          ? data.milestoneReached.value
          : this.milestoneReached,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NicotineLog(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('productType: $productType, ')
          ..write('unitsAvoided: $unitsAvoided, ')
          ..write('moneySaved: $moneySaved, ')
          ..write('milestoneReached: $milestoneReached')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, timestamp, productType, unitsAvoided, moneySaved, milestoneReached);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NicotineLog &&
          other.id == this.id &&
          other.timestamp == this.timestamp &&
          other.productType == this.productType &&
          other.unitsAvoided == this.unitsAvoided &&
          other.moneySaved == this.moneySaved &&
          other.milestoneReached == this.milestoneReached);
}

class NicotineLogsCompanion extends UpdateCompanion<NicotineLog> {
  final Value<int> id;
  final Value<DateTime> timestamp;
  final Value<String?> productType;
  final Value<int> unitsAvoided;
  final Value<double> moneySaved;
  final Value<String?> milestoneReached;
  const NicotineLogsCompanion({
    this.id = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.productType = const Value.absent(),
    this.unitsAvoided = const Value.absent(),
    this.moneySaved = const Value.absent(),
    this.milestoneReached = const Value.absent(),
  });
  NicotineLogsCompanion.insert({
    this.id = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.productType = const Value.absent(),
    this.unitsAvoided = const Value.absent(),
    this.moneySaved = const Value.absent(),
    this.milestoneReached = const Value.absent(),
  });
  static Insertable<NicotineLog> custom({
    Expression<int>? id,
    Expression<DateTime>? timestamp,
    Expression<String>? productType,
    Expression<int>? unitsAvoided,
    Expression<double>? moneySaved,
    Expression<String>? milestoneReached,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (timestamp != null) 'timestamp': timestamp,
      if (productType != null) 'product_type': productType,
      if (unitsAvoided != null) 'units_avoided': unitsAvoided,
      if (moneySaved != null) 'money_saved': moneySaved,
      if (milestoneReached != null) 'milestone_reached': milestoneReached,
    });
  }

  NicotineLogsCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? timestamp,
      Value<String?>? productType,
      Value<int>? unitsAvoided,
      Value<double>? moneySaved,
      Value<String?>? milestoneReached}) {
    return NicotineLogsCompanion(
      id: id ?? this.id,
      timestamp: timestamp ?? this.timestamp,
      productType: productType ?? this.productType,
      unitsAvoided: unitsAvoided ?? this.unitsAvoided,
      moneySaved: moneySaved ?? this.moneySaved,
      milestoneReached: milestoneReached ?? this.milestoneReached,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (productType.present) {
      map['product_type'] = Variable<String>(productType.value);
    }
    if (unitsAvoided.present) {
      map['units_avoided'] = Variable<int>(unitsAvoided.value);
    }
    if (moneySaved.present) {
      map['money_saved'] = Variable<double>(moneySaved.value);
    }
    if (milestoneReached.present) {
      map['milestone_reached'] = Variable<String>(milestoneReached.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NicotineLogsCompanion(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('productType: $productType, ')
          ..write('unitsAvoided: $unitsAvoided, ')
          ..write('moneySaved: $moneySaved, ')
          ..write('milestoneReached: $milestoneReached')
          ..write(')'))
        .toString();
  }
}

class $DailyTasksTable extends DailyTasks
    with TableInfo<$DailyTasksTable, DailyTask> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyTasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isCompletedMeta =
      const VerificationMeta('isCompleted');
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
      'is_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _xpRewardMeta =
      const VerificationMeta('xpReward');
  @override
  late final GeneratedColumn<int> xpReward = GeneratedColumn<int>(
      'xp_reward', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(10));
  static const VerificationMeta _scheduledDateMeta =
      const VerificationMeta('scheduledDate');
  @override
  late final GeneratedColumn<DateTime> scheduledDate =
      GeneratedColumn<DateTime>('scheduled_date', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, title, description, isCompleted, xpReward, scheduledDate];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_tasks';
  @override
  VerificationContext validateIntegrity(Insertable<DailyTask> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('is_completed')) {
      context.handle(
          _isCompletedMeta,
          isCompleted.isAcceptableOrUnknown(
              data['is_completed']!, _isCompletedMeta));
    }
    if (data.containsKey('xp_reward')) {
      context.handle(_xpRewardMeta,
          xpReward.isAcceptableOrUnknown(data['xp_reward']!, _xpRewardMeta));
    }
    if (data.containsKey('scheduled_date')) {
      context.handle(
          _scheduledDateMeta,
          scheduledDate.isAcceptableOrUnknown(
              data['scheduled_date']!, _scheduledDateMeta));
    } else if (isInserting) {
      context.missing(_scheduledDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyTask map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyTask(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      isCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_completed'])!,
      xpReward: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}xp_reward'])!,
      scheduledDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}scheduled_date'])!,
    );
  }

  @override
  $DailyTasksTable createAlias(String alias) {
    return $DailyTasksTable(attachedDatabase, alias);
  }
}

class DailyTask extends DataClass implements Insertable<DailyTask> {
  final int id;
  final String title;
  final String? description;
  final bool isCompleted;
  final int xpReward;
  final DateTime scheduledDate;
  const DailyTask(
      {required this.id,
      required this.title,
      this.description,
      required this.isCompleted,
      required this.xpReward,
      required this.scheduledDate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['is_completed'] = Variable<bool>(isCompleted);
    map['xp_reward'] = Variable<int>(xpReward);
    map['scheduled_date'] = Variable<DateTime>(scheduledDate);
    return map;
  }

  DailyTasksCompanion toCompanion(bool nullToAbsent) {
    return DailyTasksCompanion(
      id: Value(id),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      isCompleted: Value(isCompleted),
      xpReward: Value(xpReward),
      scheduledDate: Value(scheduledDate),
    );
  }

  factory DailyTask.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyTask(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      xpReward: serializer.fromJson<int>(json['xpReward']),
      scheduledDate: serializer.fromJson<DateTime>(json['scheduledDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'xpReward': serializer.toJson<int>(xpReward),
      'scheduledDate': serializer.toJson<DateTime>(scheduledDate),
    };
  }

  DailyTask copyWith(
          {int? id,
          String? title,
          Value<String?> description = const Value.absent(),
          bool? isCompleted,
          int? xpReward,
          DateTime? scheduledDate}) =>
      DailyTask(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description.present ? description.value : this.description,
        isCompleted: isCompleted ?? this.isCompleted,
        xpReward: xpReward ?? this.xpReward,
        scheduledDate: scheduledDate ?? this.scheduledDate,
      );
  DailyTask copyWithCompanion(DailyTasksCompanion data) {
    return DailyTask(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description:
          data.description.present ? data.description.value : this.description,
      isCompleted:
          data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
      xpReward: data.xpReward.present ? data.xpReward.value : this.xpReward,
      scheduledDate: data.scheduledDate.present
          ? data.scheduledDate.value
          : this.scheduledDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyTask(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('xpReward: $xpReward, ')
          ..write('scheduledDate: $scheduledDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, description, isCompleted, xpReward, scheduledDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyTask &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.isCompleted == this.isCompleted &&
          other.xpReward == this.xpReward &&
          other.scheduledDate == this.scheduledDate);
}

class DailyTasksCompanion extends UpdateCompanion<DailyTask> {
  final Value<int> id;
  final Value<String> title;
  final Value<String?> description;
  final Value<bool> isCompleted;
  final Value<int> xpReward;
  final Value<DateTime> scheduledDate;
  const DailyTasksCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.xpReward = const Value.absent(),
    this.scheduledDate = const Value.absent(),
  });
  DailyTasksCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.xpReward = const Value.absent(),
    required DateTime scheduledDate,
  })  : title = Value(title),
        scheduledDate = Value(scheduledDate);
  static Insertable<DailyTask> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<bool>? isCompleted,
    Expression<int>? xpReward,
    Expression<DateTime>? scheduledDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (xpReward != null) 'xp_reward': xpReward,
      if (scheduledDate != null) 'scheduled_date': scheduledDate,
    });
  }

  DailyTasksCompanion copyWith(
      {Value<int>? id,
      Value<String>? title,
      Value<String?>? description,
      Value<bool>? isCompleted,
      Value<int>? xpReward,
      Value<DateTime>? scheduledDate}) {
    return DailyTasksCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      xpReward: xpReward ?? this.xpReward,
      scheduledDate: scheduledDate ?? this.scheduledDate,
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
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (xpReward.present) {
      map['xp_reward'] = Variable<int>(xpReward.value);
    }
    if (scheduledDate.present) {
      map['scheduled_date'] = Variable<DateTime>(scheduledDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyTasksCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('xpReward: $xpReward, ')
          ..write('scheduledDate: $scheduledDate')
          ..write(')'))
        .toString();
  }
}

class $AvatarStateTable extends AvatarState
    with TableInfo<$AvatarStateTable, AvatarStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AvatarStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
      'level', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _xpMeta = const VerificationMeta('xp');
  @override
  late final GeneratedColumn<int> xp = GeneratedColumn<int>(
      'xp', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _currentStageMeta =
      const VerificationMeta('currentStage');
  @override
  late final GeneratedColumn<String> currentStage = GeneratedColumn<String>(
      'current_stage', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('egg'));
  static const VerificationMeta _unlockedCosmeticsJsonMeta =
      const VerificationMeta('unlockedCosmeticsJson');
  @override
  late final GeneratedColumn<String> unlockedCosmeticsJson =
      GeneratedColumn<String>('unlocked_cosmetics_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, level, xp, currentStage, unlockedCosmeticsJson, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'avatar_state';
  @override
  VerificationContext validateIntegrity(Insertable<AvatarStateData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('level')) {
      context.handle(
          _levelMeta, level.isAcceptableOrUnknown(data['level']!, _levelMeta));
    }
    if (data.containsKey('xp')) {
      context.handle(_xpMeta, xp.isAcceptableOrUnknown(data['xp']!, _xpMeta));
    }
    if (data.containsKey('current_stage')) {
      context.handle(
          _currentStageMeta,
          currentStage.isAcceptableOrUnknown(
              data['current_stage']!, _currentStageMeta));
    }
    if (data.containsKey('unlocked_cosmetics_json')) {
      context.handle(
          _unlockedCosmeticsJsonMeta,
          unlockedCosmeticsJson.isAcceptableOrUnknown(
              data['unlocked_cosmetics_json']!, _unlockedCosmeticsJsonMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AvatarStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AvatarStateData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      level: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}level'])!,
      xp: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}xp'])!,
      currentStage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}current_stage'])!,
      unlockedCosmeticsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}unlocked_cosmetics_json'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $AvatarStateTable createAlias(String alias) {
    return $AvatarStateTable(attachedDatabase, alias);
  }
}

class AvatarStateData extends DataClass implements Insertable<AvatarStateData> {
  final int id;
  final int level;
  final int xp;
  final String currentStage;
  final String unlockedCosmeticsJson;
  final DateTime updatedAt;
  const AvatarStateData(
      {required this.id,
      required this.level,
      required this.xp,
      required this.currentStage,
      required this.unlockedCosmeticsJson,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['level'] = Variable<int>(level);
    map['xp'] = Variable<int>(xp);
    map['current_stage'] = Variable<String>(currentStage);
    map['unlocked_cosmetics_json'] = Variable<String>(unlockedCosmeticsJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AvatarStateCompanion toCompanion(bool nullToAbsent) {
    return AvatarStateCompanion(
      id: Value(id),
      level: Value(level),
      xp: Value(xp),
      currentStage: Value(currentStage),
      unlockedCosmeticsJson: Value(unlockedCosmeticsJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory AvatarStateData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AvatarStateData(
      id: serializer.fromJson<int>(json['id']),
      level: serializer.fromJson<int>(json['level']),
      xp: serializer.fromJson<int>(json['xp']),
      currentStage: serializer.fromJson<String>(json['currentStage']),
      unlockedCosmeticsJson:
          serializer.fromJson<String>(json['unlockedCosmeticsJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'level': serializer.toJson<int>(level),
      'xp': serializer.toJson<int>(xp),
      'currentStage': serializer.toJson<String>(currentStage),
      'unlockedCosmeticsJson': serializer.toJson<String>(unlockedCosmeticsJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AvatarStateData copyWith(
          {int? id,
          int? level,
          int? xp,
          String? currentStage,
          String? unlockedCosmeticsJson,
          DateTime? updatedAt}) =>
      AvatarStateData(
        id: id ?? this.id,
        level: level ?? this.level,
        xp: xp ?? this.xp,
        currentStage: currentStage ?? this.currentStage,
        unlockedCosmeticsJson:
            unlockedCosmeticsJson ?? this.unlockedCosmeticsJson,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AvatarStateData copyWithCompanion(AvatarStateCompanion data) {
    return AvatarStateData(
      id: data.id.present ? data.id.value : this.id,
      level: data.level.present ? data.level.value : this.level,
      xp: data.xp.present ? data.xp.value : this.xp,
      currentStage: data.currentStage.present
          ? data.currentStage.value
          : this.currentStage,
      unlockedCosmeticsJson: data.unlockedCosmeticsJson.present
          ? data.unlockedCosmeticsJson.value
          : this.unlockedCosmeticsJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AvatarStateData(')
          ..write('id: $id, ')
          ..write('level: $level, ')
          ..write('xp: $xp, ')
          ..write('currentStage: $currentStage, ')
          ..write('unlockedCosmeticsJson: $unlockedCosmeticsJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, level, xp, currentStage, unlockedCosmeticsJson, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AvatarStateData &&
          other.id == this.id &&
          other.level == this.level &&
          other.xp == this.xp &&
          other.currentStage == this.currentStage &&
          other.unlockedCosmeticsJson == this.unlockedCosmeticsJson &&
          other.updatedAt == this.updatedAt);
}

class AvatarStateCompanion extends UpdateCompanion<AvatarStateData> {
  final Value<int> id;
  final Value<int> level;
  final Value<int> xp;
  final Value<String> currentStage;
  final Value<String> unlockedCosmeticsJson;
  final Value<DateTime> updatedAt;
  const AvatarStateCompanion({
    this.id = const Value.absent(),
    this.level = const Value.absent(),
    this.xp = const Value.absent(),
    this.currentStage = const Value.absent(),
    this.unlockedCosmeticsJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AvatarStateCompanion.insert({
    this.id = const Value.absent(),
    this.level = const Value.absent(),
    this.xp = const Value.absent(),
    this.currentStage = const Value.absent(),
    this.unlockedCosmeticsJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<AvatarStateData> custom({
    Expression<int>? id,
    Expression<int>? level,
    Expression<int>? xp,
    Expression<String>? currentStage,
    Expression<String>? unlockedCosmeticsJson,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (level != null) 'level': level,
      if (xp != null) 'xp': xp,
      if (currentStage != null) 'current_stage': currentStage,
      if (unlockedCosmeticsJson != null)
        'unlocked_cosmetics_json': unlockedCosmeticsJson,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AvatarStateCompanion copyWith(
      {Value<int>? id,
      Value<int>? level,
      Value<int>? xp,
      Value<String>? currentStage,
      Value<String>? unlockedCosmeticsJson,
      Value<DateTime>? updatedAt}) {
    return AvatarStateCompanion(
      id: id ?? this.id,
      level: level ?? this.level,
      xp: xp ?? this.xp,
      currentStage: currentStage ?? this.currentStage,
      unlockedCosmeticsJson:
          unlockedCosmeticsJson ?? this.unlockedCosmeticsJson,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (xp.present) {
      map['xp'] = Variable<int>(xp.value);
    }
    if (currentStage.present) {
      map['current_stage'] = Variable<String>(currentStage.value);
    }
    if (unlockedCosmeticsJson.present) {
      map['unlocked_cosmetics_json'] =
          Variable<String>(unlockedCosmeticsJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AvatarStateCompanion(')
          ..write('id: $id, ')
          ..write('level: $level, ')
          ..write('xp: $xp, ')
          ..write('currentStage: $currentStage, ')
          ..write('unlockedCosmeticsJson: $unlockedCosmeticsJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ChatSessionsTable extends ChatSessions
    with TableInfo<$ChatSessionsTable, ChatSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
      'started_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _endedAtMeta =
      const VerificationMeta('endedAt');
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
      'ended_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _summaryMeta =
      const VerificationMeta('summary');
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
      'summary', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, startedAt, endedAt, summary];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chat_sessions';
  @override
  VerificationContext validateIntegrity(Insertable<ChatSession> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    }
    if (data.containsKey('ended_at')) {
      context.handle(_endedAtMeta,
          endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta));
    }
    if (data.containsKey('summary')) {
      context.handle(_summaryMeta,
          summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChatSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatSession(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}started_at'])!,
      endedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}ended_at']),
      summary: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}summary']),
    );
  }

  @override
  $ChatSessionsTable createAlias(String alias) {
    return $ChatSessionsTable(attachedDatabase, alias);
  }
}

class ChatSession extends DataClass implements Insertable<ChatSession> {
  final int id;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String? summary;
  const ChatSession(
      {required this.id, required this.startedAt, this.endedAt, this.summary});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || summary != null) {
      map['summary'] = Variable<String>(summary);
    }
    return map;
  }

  ChatSessionsCompanion toCompanion(bool nullToAbsent) {
    return ChatSessionsCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      summary: summary == null && nullToAbsent
          ? const Value.absent()
          : Value(summary),
    );
  }

  factory ChatSession.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatSession(
      id: serializer.fromJson<int>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      summary: serializer.fromJson<String?>(json['summary']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'summary': serializer.toJson<String?>(summary),
    };
  }

  ChatSession copyWith(
          {int? id,
          DateTime? startedAt,
          Value<DateTime?> endedAt = const Value.absent(),
          Value<String?> summary = const Value.absent()}) =>
      ChatSession(
        id: id ?? this.id,
        startedAt: startedAt ?? this.startedAt,
        endedAt: endedAt.present ? endedAt.value : this.endedAt,
        summary: summary.present ? summary.value : this.summary,
      );
  ChatSession copyWithCompanion(ChatSessionsCompanion data) {
    return ChatSession(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      summary: data.summary.present ? data.summary.value : this.summary,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatSession(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('summary: $summary')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, startedAt, endedAt, summary);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatSession &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.summary == this.summary);
}

class ChatSessionsCompanion extends UpdateCompanion<ChatSession> {
  final Value<int> id;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<String?> summary;
  const ChatSessionsCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.summary = const Value.absent(),
  });
  ChatSessionsCompanion.insert({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.summary = const Value.absent(),
  });
  static Insertable<ChatSession> custom({
    Expression<int>? id,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? summary,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (summary != null) 'summary': summary,
    });
  }

  ChatSessionsCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? startedAt,
      Value<DateTime?>? endedAt,
      Value<String?>? summary}) {
    return ChatSessionsCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      summary: summary ?? this.summary,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatSessionsCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('summary: $summary')
          ..write(')'))
        .toString();
  }
}

class $ChatHistoryTable extends ChatHistory
    with TableInfo<$ChatHistoryTable, ChatHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _sessionIdMeta =
      const VerificationMeta('sessionId');
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
      'session_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES chat_sessions (id) ON DELETE CASCADE'));
  static const VerificationMeta _senderMeta = const VerificationMeta('sender');
  @override
  late final GeneratedColumn<String> sender = GeneratedColumn<String>(
      'sender', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _messageMeta =
      const VerificationMeta('message');
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
      'message', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _detectedIntentMeta =
      const VerificationMeta('detectedIntent');
  @override
  late final GeneratedColumn<String> detectedIntent = GeneratedColumn<String>(
      'detected_intent', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isCrisisMeta =
      const VerificationMeta('isCrisis');
  @override
  late final GeneratedColumn<bool> isCrisis = GeneratedColumn<bool>(
      'is_crisis', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_crisis" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, sessionId, sender, message, detectedIntent, isCrisis, timestamp];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chat_history';
  @override
  VerificationContext validateIntegrity(Insertable<ChatHistoryData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(_sessionIdMeta,
          sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta));
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('sender')) {
      context.handle(_senderMeta,
          sender.isAcceptableOrUnknown(data['sender']!, _senderMeta));
    } else if (isInserting) {
      context.missing(_senderMeta);
    }
    if (data.containsKey('message')) {
      context.handle(_messageMeta,
          message.isAcceptableOrUnknown(data['message']!, _messageMeta));
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('detected_intent')) {
      context.handle(
          _detectedIntentMeta,
          detectedIntent.isAcceptableOrUnknown(
              data['detected_intent']!, _detectedIntentMeta));
    }
    if (data.containsKey('is_crisis')) {
      context.handle(_isCrisisMeta,
          isCrisis.isAcceptableOrUnknown(data['is_crisis']!, _isCrisisMeta));
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChatHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatHistoryData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      sessionId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}session_id'])!,
      sender: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sender'])!,
      message: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}message'])!,
      detectedIntent: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}detected_intent']),
      isCrisis: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_crisis'])!,
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
    );
  }

  @override
  $ChatHistoryTable createAlias(String alias) {
    return $ChatHistoryTable(attachedDatabase, alias);
  }
}

class ChatHistoryData extends DataClass implements Insertable<ChatHistoryData> {
  final int id;
  final int sessionId;
  final String sender;
  final String message;
  final String? detectedIntent;
  final bool isCrisis;
  final DateTime timestamp;
  const ChatHistoryData(
      {required this.id,
      required this.sessionId,
      required this.sender,
      required this.message,
      this.detectedIntent,
      required this.isCrisis,
      required this.timestamp});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<int>(sessionId);
    map['sender'] = Variable<String>(sender);
    map['message'] = Variable<String>(message);
    if (!nullToAbsent || detectedIntent != null) {
      map['detected_intent'] = Variable<String>(detectedIntent);
    }
    map['is_crisis'] = Variable<bool>(isCrisis);
    map['timestamp'] = Variable<DateTime>(timestamp);
    return map;
  }

  ChatHistoryCompanion toCompanion(bool nullToAbsent) {
    return ChatHistoryCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      sender: Value(sender),
      message: Value(message),
      detectedIntent: detectedIntent == null && nullToAbsent
          ? const Value.absent()
          : Value(detectedIntent),
      isCrisis: Value(isCrisis),
      timestamp: Value(timestamp),
    );
  }

  factory ChatHistoryData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatHistoryData(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<int>(json['sessionId']),
      sender: serializer.fromJson<String>(json['sender']),
      message: serializer.fromJson<String>(json['message']),
      detectedIntent: serializer.fromJson<String?>(json['detectedIntent']),
      isCrisis: serializer.fromJson<bool>(json['isCrisis']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<int>(sessionId),
      'sender': serializer.toJson<String>(sender),
      'message': serializer.toJson<String>(message),
      'detectedIntent': serializer.toJson<String?>(detectedIntent),
      'isCrisis': serializer.toJson<bool>(isCrisis),
      'timestamp': serializer.toJson<DateTime>(timestamp),
    };
  }

  ChatHistoryData copyWith(
          {int? id,
          int? sessionId,
          String? sender,
          String? message,
          Value<String?> detectedIntent = const Value.absent(),
          bool? isCrisis,
          DateTime? timestamp}) =>
      ChatHistoryData(
        id: id ?? this.id,
        sessionId: sessionId ?? this.sessionId,
        sender: sender ?? this.sender,
        message: message ?? this.message,
        detectedIntent:
            detectedIntent.present ? detectedIntent.value : this.detectedIntent,
        isCrisis: isCrisis ?? this.isCrisis,
        timestamp: timestamp ?? this.timestamp,
      );
  ChatHistoryData copyWithCompanion(ChatHistoryCompanion data) {
    return ChatHistoryData(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      sender: data.sender.present ? data.sender.value : this.sender,
      message: data.message.present ? data.message.value : this.message,
      detectedIntent: data.detectedIntent.present
          ? data.detectedIntent.value
          : this.detectedIntent,
      isCrisis: data.isCrisis.present ? data.isCrisis.value : this.isCrisis,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatHistoryData(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('sender: $sender, ')
          ..write('message: $message, ')
          ..write('detectedIntent: $detectedIntent, ')
          ..write('isCrisis: $isCrisis, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, sessionId, sender, message, detectedIntent, isCrisis, timestamp);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatHistoryData &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.sender == this.sender &&
          other.message == this.message &&
          other.detectedIntent == this.detectedIntent &&
          other.isCrisis == this.isCrisis &&
          other.timestamp == this.timestamp);
}

class ChatHistoryCompanion extends UpdateCompanion<ChatHistoryData> {
  final Value<int> id;
  final Value<int> sessionId;
  final Value<String> sender;
  final Value<String> message;
  final Value<String?> detectedIntent;
  final Value<bool> isCrisis;
  final Value<DateTime> timestamp;
  const ChatHistoryCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.sender = const Value.absent(),
    this.message = const Value.absent(),
    this.detectedIntent = const Value.absent(),
    this.isCrisis = const Value.absent(),
    this.timestamp = const Value.absent(),
  });
  ChatHistoryCompanion.insert({
    this.id = const Value.absent(),
    required int sessionId,
    required String sender,
    required String message,
    this.detectedIntent = const Value.absent(),
    this.isCrisis = const Value.absent(),
    this.timestamp = const Value.absent(),
  })  : sessionId = Value(sessionId),
        sender = Value(sender),
        message = Value(message);
  static Insertable<ChatHistoryData> custom({
    Expression<int>? id,
    Expression<int>? sessionId,
    Expression<String>? sender,
    Expression<String>? message,
    Expression<String>? detectedIntent,
    Expression<bool>? isCrisis,
    Expression<DateTime>? timestamp,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (sender != null) 'sender': sender,
      if (message != null) 'message': message,
      if (detectedIntent != null) 'detected_intent': detectedIntent,
      if (isCrisis != null) 'is_crisis': isCrisis,
      if (timestamp != null) 'timestamp': timestamp,
    });
  }

  ChatHistoryCompanion copyWith(
      {Value<int>? id,
      Value<int>? sessionId,
      Value<String>? sender,
      Value<String>? message,
      Value<String?>? detectedIntent,
      Value<bool>? isCrisis,
      Value<DateTime>? timestamp}) {
    return ChatHistoryCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      sender: sender ?? this.sender,
      message: message ?? this.message,
      detectedIntent: detectedIntent ?? this.detectedIntent,
      isCrisis: isCrisis ?? this.isCrisis,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (sender.present) {
      map['sender'] = Variable<String>(sender.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (detectedIntent.present) {
      map['detected_intent'] = Variable<String>(detectedIntent.value);
    }
    if (isCrisis.present) {
      map['is_crisis'] = Variable<bool>(isCrisis.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatHistoryCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('sender: $sender, ')
          ..write('message: $message, ')
          ..write('detectedIntent: $detectedIntent, ')
          ..write('isCrisis: $isCrisis, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }
}

class $PledgesTable extends Pledges with TableInfo<$PledgesTable, Pledge> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PledgesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _userAliasMeta =
      const VerificationMeta('userAlias');
  @override
  late final GeneratedColumn<String> userAlias = GeneratedColumn<String>(
      'user_alias', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _pledgeTextMeta =
      const VerificationMeta('pledgeText');
  @override
  late final GeneratedColumn<String> pledgeText = GeneratedColumn<String>(
      'pledge_text', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _milestoneIdMeta =
      const VerificationMeta('milestoneId');
  @override
  late final GeneratedColumn<int> milestoneId = GeneratedColumn<int>(
      'milestone_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, userAlias, pledgeText, createdAt, milestoneId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pledges';
  @override
  VerificationContext validateIntegrity(Insertable<Pledge> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_alias')) {
      context.handle(_userAliasMeta,
          userAlias.isAcceptableOrUnknown(data['user_alias']!, _userAliasMeta));
    }
    if (data.containsKey('pledge_text')) {
      context.handle(
          _pledgeTextMeta,
          pledgeText.isAcceptableOrUnknown(
              data['pledge_text']!, _pledgeTextMeta));
    } else if (isInserting) {
      context.missing(_pledgeTextMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('milestone_id')) {
      context.handle(
          _milestoneIdMeta,
          milestoneId.isAcceptableOrUnknown(
              data['milestone_id']!, _milestoneIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Pledge map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Pledge(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      userAlias: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_alias']),
      pledgeText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pledge_text'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      milestoneId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}milestone_id']),
    );
  }

  @override
  $PledgesTable createAlias(String alias) {
    return $PledgesTable(attachedDatabase, alias);
  }
}

class Pledge extends DataClass implements Insertable<Pledge> {
  final int id;
  final String? userAlias;
  final String pledgeText;
  final DateTime createdAt;

  /// Optional link to an action-plan milestone. Deliberately not a foreign key:
  /// deleting a plan item must never delete the user's pledge.
  final int? milestoneId;
  const Pledge(
      {required this.id,
      this.userAlias,
      required this.pledgeText,
      required this.createdAt,
      this.milestoneId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || userAlias != null) {
      map['user_alias'] = Variable<String>(userAlias);
    }
    map['pledge_text'] = Variable<String>(pledgeText);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || milestoneId != null) {
      map['milestone_id'] = Variable<int>(milestoneId);
    }
    return map;
  }

  PledgesCompanion toCompanion(bool nullToAbsent) {
    return PledgesCompanion(
      id: Value(id),
      userAlias: userAlias == null && nullToAbsent
          ? const Value.absent()
          : Value(userAlias),
      pledgeText: Value(pledgeText),
      createdAt: Value(createdAt),
      milestoneId: milestoneId == null && nullToAbsent
          ? const Value.absent()
          : Value(milestoneId),
    );
  }

  factory Pledge.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Pledge(
      id: serializer.fromJson<int>(json['id']),
      userAlias: serializer.fromJson<String?>(json['userAlias']),
      pledgeText: serializer.fromJson<String>(json['pledgeText']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      milestoneId: serializer.fromJson<int?>(json['milestoneId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'userAlias': serializer.toJson<String?>(userAlias),
      'pledgeText': serializer.toJson<String>(pledgeText),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'milestoneId': serializer.toJson<int?>(milestoneId),
    };
  }

  Pledge copyWith(
          {int? id,
          Value<String?> userAlias = const Value.absent(),
          String? pledgeText,
          DateTime? createdAt,
          Value<int?> milestoneId = const Value.absent()}) =>
      Pledge(
        id: id ?? this.id,
        userAlias: userAlias.present ? userAlias.value : this.userAlias,
        pledgeText: pledgeText ?? this.pledgeText,
        createdAt: createdAt ?? this.createdAt,
        milestoneId: milestoneId.present ? milestoneId.value : this.milestoneId,
      );
  Pledge copyWithCompanion(PledgesCompanion data) {
    return Pledge(
      id: data.id.present ? data.id.value : this.id,
      userAlias: data.userAlias.present ? data.userAlias.value : this.userAlias,
      pledgeText:
          data.pledgeText.present ? data.pledgeText.value : this.pledgeText,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      milestoneId:
          data.milestoneId.present ? data.milestoneId.value : this.milestoneId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Pledge(')
          ..write('id: $id, ')
          ..write('userAlias: $userAlias, ')
          ..write('pledgeText: $pledgeText, ')
          ..write('createdAt: $createdAt, ')
          ..write('milestoneId: $milestoneId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, userAlias, pledgeText, createdAt, milestoneId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Pledge &&
          other.id == this.id &&
          other.userAlias == this.userAlias &&
          other.pledgeText == this.pledgeText &&
          other.createdAt == this.createdAt &&
          other.milestoneId == this.milestoneId);
}

class PledgesCompanion extends UpdateCompanion<Pledge> {
  final Value<int> id;
  final Value<String?> userAlias;
  final Value<String> pledgeText;
  final Value<DateTime> createdAt;
  final Value<int?> milestoneId;
  const PledgesCompanion({
    this.id = const Value.absent(),
    this.userAlias = const Value.absent(),
    this.pledgeText = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.milestoneId = const Value.absent(),
  });
  PledgesCompanion.insert({
    this.id = const Value.absent(),
    this.userAlias = const Value.absent(),
    required String pledgeText,
    this.createdAt = const Value.absent(),
    this.milestoneId = const Value.absent(),
  }) : pledgeText = Value(pledgeText);
  static Insertable<Pledge> custom({
    Expression<int>? id,
    Expression<String>? userAlias,
    Expression<String>? pledgeText,
    Expression<DateTime>? createdAt,
    Expression<int>? milestoneId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userAlias != null) 'user_alias': userAlias,
      if (pledgeText != null) 'pledge_text': pledgeText,
      if (createdAt != null) 'created_at': createdAt,
      if (milestoneId != null) 'milestone_id': milestoneId,
    });
  }

  PledgesCompanion copyWith(
      {Value<int>? id,
      Value<String?>? userAlias,
      Value<String>? pledgeText,
      Value<DateTime>? createdAt,
      Value<int?>? milestoneId}) {
    return PledgesCompanion(
      id: id ?? this.id,
      userAlias: userAlias ?? this.userAlias,
      pledgeText: pledgeText ?? this.pledgeText,
      createdAt: createdAt ?? this.createdAt,
      milestoneId: milestoneId ?? this.milestoneId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userAlias.present) {
      map['user_alias'] = Variable<String>(userAlias.value);
    }
    if (pledgeText.present) {
      map['pledge_text'] = Variable<String>(pledgeText.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (milestoneId.present) {
      map['milestone_id'] = Variable<int>(milestoneId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PledgesCompanion(')
          ..write('id: $id, ')
          ..write('userAlias: $userAlias, ')
          ..write('pledgeText: $pledgeText, ')
          ..write('createdAt: $createdAt, ')
          ..write('milestoneId: $milestoneId')
          ..write(')'))
        .toString();
  }
}

class $ContentItemsTable extends ContentItems
    with TableInfo<$ContentItemsTable, ContentItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContentItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
      'slug', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleHiMeta =
      const VerificationMeta('titleHi');
  @override
  late final GeneratedColumn<String> titleHi = GeneratedColumn<String>(
      'title_hi', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleEnMeta =
      const VerificationMeta('titleEn');
  @override
  late final GeneratedColumn<String> titleEn = GeneratedColumn<String>(
      'title_en', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
      'lang', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sizeBytesMeta =
      const VerificationMeta('sizeBytes');
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
      'size_bytes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _localPathMeta =
      const VerificationMeta('localPath');
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
      'local_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _downloadedMeta =
      const VerificationMeta('downloaded');
  @override
  late final GeneratedColumn<bool> downloaded = GeneratedColumn<bool>(
      'downloaded', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("downloaded" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _descriptionHiMeta =
      const VerificationMeta('descriptionHi');
  @override
  late final GeneratedColumn<String> descriptionHi = GeneratedColumn<String>(
      'description_hi', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _descriptionEnMeta =
      const VerificationMeta('descriptionEn');
  @override
  late final GeneratedColumn<String> descriptionEn = GeneratedColumn<String>(
      'description_en', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _durationSecondsMeta =
      const VerificationMeta('durationSeconds');
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
      'duration_seconds', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _thumbnailAssetMeta =
      const VerificationMeta('thumbnailAsset');
  @override
  late final GeneratedColumn<String> thumbnailAsset = GeneratedColumn<String>(
      'thumbnail_asset', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _tagsJsonMeta =
      const VerificationMeta('tagsJson');
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
      'tags_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        slug,
        titleHi,
        titleEn,
        type,
        lang,
        sizeBytes,
        localPath,
        downloaded,
        descriptionHi,
        descriptionEn,
        durationSeconds,
        thumbnailAsset,
        tagsJson,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'content_items';
  @override
  VerificationContext validateIntegrity(Insertable<ContentItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
          _slugMeta, slug.isAcceptableOrUnknown(data['slug']!, _slugMeta));
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('title_hi')) {
      context.handle(_titleHiMeta,
          titleHi.isAcceptableOrUnknown(data['title_hi']!, _titleHiMeta));
    } else if (isInserting) {
      context.missing(_titleHiMeta);
    }
    if (data.containsKey('title_en')) {
      context.handle(_titleEnMeta,
          titleEn.isAcceptableOrUnknown(data['title_en']!, _titleEnMeta));
    } else if (isInserting) {
      context.missing(_titleEnMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
          _langMeta, lang.isAcceptableOrUnknown(data['lang']!, _langMeta));
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(_sizeBytesMeta,
          sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta));
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(_localPathMeta,
          localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta));
    }
    if (data.containsKey('downloaded')) {
      context.handle(
          _downloadedMeta,
          downloaded.isAcceptableOrUnknown(
              data['downloaded']!, _downloadedMeta));
    }
    if (data.containsKey('description_hi')) {
      context.handle(
          _descriptionHiMeta,
          descriptionHi.isAcceptableOrUnknown(
              data['description_hi']!, _descriptionHiMeta));
    }
    if (data.containsKey('description_en')) {
      context.handle(
          _descriptionEnMeta,
          descriptionEn.isAcceptableOrUnknown(
              data['description_en']!, _descriptionEnMeta));
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
          _durationSecondsMeta,
          durationSeconds.isAcceptableOrUnknown(
              data['duration_seconds']!, _durationSecondsMeta));
    }
    if (data.containsKey('thumbnail_asset')) {
      context.handle(
          _thumbnailAssetMeta,
          thumbnailAsset.isAcceptableOrUnknown(
              data['thumbnail_asset']!, _thumbnailAssetMeta));
    }
    if (data.containsKey('tags_json')) {
      context.handle(_tagsJsonMeta,
          tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  ContentItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContentItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      slug: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}slug'])!,
      titleHi: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title_hi'])!,
      titleEn: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title_en'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      lang: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lang'])!,
      sizeBytes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}size_bytes'])!,
      localPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_path']),
      downloaded: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}downloaded'])!,
      descriptionHi: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description_hi']),
      descriptionEn: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description_en']),
      durationSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_seconds']),
      thumbnailAsset: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}thumbnail_asset']),
      tagsJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tags_json']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  $ContentItemsTable createAlias(String alias) {
    return $ContentItemsTable(attachedDatabase, alias);
  }
}

class ContentItem extends DataClass implements Insertable<ContentItem> {
  final String id;
  final String slug;
  final String titleHi;
  final String titleEn;
  final String type;
  final String lang;
  final int sizeBytes;
  final String? localPath;
  final bool downloaded;
  final String? descriptionHi;
  final String? descriptionEn;
  final int? durationSeconds;
  final String? thumbnailAsset;
  final String? tagsJson;
  final DateTime createdAt;
  final DateTime? updatedAt;
  const ContentItem(
      {required this.id,
      required this.slug,
      required this.titleHi,
      required this.titleEn,
      required this.type,
      required this.lang,
      required this.sizeBytes,
      this.localPath,
      required this.downloaded,
      this.descriptionHi,
      this.descriptionEn,
      this.durationSeconds,
      this.thumbnailAsset,
      this.tagsJson,
      required this.createdAt,
      this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['slug'] = Variable<String>(slug);
    map['title_hi'] = Variable<String>(titleHi);
    map['title_en'] = Variable<String>(titleEn);
    map['type'] = Variable<String>(type);
    map['lang'] = Variable<String>(lang);
    map['size_bytes'] = Variable<int>(sizeBytes);
    if (!nullToAbsent || localPath != null) {
      map['local_path'] = Variable<String>(localPath);
    }
    map['downloaded'] = Variable<bool>(downloaded);
    if (!nullToAbsent || descriptionHi != null) {
      map['description_hi'] = Variable<String>(descriptionHi);
    }
    if (!nullToAbsent || descriptionEn != null) {
      map['description_en'] = Variable<String>(descriptionEn);
    }
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<int>(durationSeconds);
    }
    if (!nullToAbsent || thumbnailAsset != null) {
      map['thumbnail_asset'] = Variable<String>(thumbnailAsset);
    }
    if (!nullToAbsent || tagsJson != null) {
      map['tags_json'] = Variable<String>(tagsJson);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  ContentItemsCompanion toCompanion(bool nullToAbsent) {
    return ContentItemsCompanion(
      id: Value(id),
      slug: Value(slug),
      titleHi: Value(titleHi),
      titleEn: Value(titleEn),
      type: Value(type),
      lang: Value(lang),
      sizeBytes: Value(sizeBytes),
      localPath: localPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localPath),
      downloaded: Value(downloaded),
      descriptionHi: descriptionHi == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionHi),
      descriptionEn: descriptionEn == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionEn),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
      thumbnailAsset: thumbnailAsset == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbnailAsset),
      tagsJson: tagsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(tagsJson),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory ContentItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContentItem(
      id: serializer.fromJson<String>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      titleHi: serializer.fromJson<String>(json['titleHi']),
      titleEn: serializer.fromJson<String>(json['titleEn']),
      type: serializer.fromJson<String>(json['type']),
      lang: serializer.fromJson<String>(json['lang']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      localPath: serializer.fromJson<String?>(json['localPath']),
      downloaded: serializer.fromJson<bool>(json['downloaded']),
      descriptionHi: serializer.fromJson<String?>(json['descriptionHi']),
      descriptionEn: serializer.fromJson<String?>(json['descriptionEn']),
      durationSeconds: serializer.fromJson<int?>(json['durationSeconds']),
      thumbnailAsset: serializer.fromJson<String?>(json['thumbnailAsset']),
      tagsJson: serializer.fromJson<String?>(json['tagsJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'slug': serializer.toJson<String>(slug),
      'titleHi': serializer.toJson<String>(titleHi),
      'titleEn': serializer.toJson<String>(titleEn),
      'type': serializer.toJson<String>(type),
      'lang': serializer.toJson<String>(lang),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'localPath': serializer.toJson<String?>(localPath),
      'downloaded': serializer.toJson<bool>(downloaded),
      'descriptionHi': serializer.toJson<String?>(descriptionHi),
      'descriptionEn': serializer.toJson<String?>(descriptionEn),
      'durationSeconds': serializer.toJson<int?>(durationSeconds),
      'thumbnailAsset': serializer.toJson<String?>(thumbnailAsset),
      'tagsJson': serializer.toJson<String?>(tagsJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  ContentItem copyWith(
          {String? id,
          String? slug,
          String? titleHi,
          String? titleEn,
          String? type,
          String? lang,
          int? sizeBytes,
          Value<String?> localPath = const Value.absent(),
          bool? downloaded,
          Value<String?> descriptionHi = const Value.absent(),
          Value<String?> descriptionEn = const Value.absent(),
          Value<int?> durationSeconds = const Value.absent(),
          Value<String?> thumbnailAsset = const Value.absent(),
          Value<String?> tagsJson = const Value.absent(),
          DateTime? createdAt,
          Value<DateTime?> updatedAt = const Value.absent()}) =>
      ContentItem(
        id: id ?? this.id,
        slug: slug ?? this.slug,
        titleHi: titleHi ?? this.titleHi,
        titleEn: titleEn ?? this.titleEn,
        type: type ?? this.type,
        lang: lang ?? this.lang,
        sizeBytes: sizeBytes ?? this.sizeBytes,
        localPath: localPath.present ? localPath.value : this.localPath,
        downloaded: downloaded ?? this.downloaded,
        descriptionHi:
            descriptionHi.present ? descriptionHi.value : this.descriptionHi,
        descriptionEn:
            descriptionEn.present ? descriptionEn.value : this.descriptionEn,
        durationSeconds: durationSeconds.present
            ? durationSeconds.value
            : this.durationSeconds,
        thumbnailAsset:
            thumbnailAsset.present ? thumbnailAsset.value : this.thumbnailAsset,
        tagsJson: tagsJson.present ? tagsJson.value : this.tagsJson,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
      );
  ContentItem copyWithCompanion(ContentItemsCompanion data) {
    return ContentItem(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      titleHi: data.titleHi.present ? data.titleHi.value : this.titleHi,
      titleEn: data.titleEn.present ? data.titleEn.value : this.titleEn,
      type: data.type.present ? data.type.value : this.type,
      lang: data.lang.present ? data.lang.value : this.lang,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      downloaded:
          data.downloaded.present ? data.downloaded.value : this.downloaded,
      descriptionHi: data.descriptionHi.present
          ? data.descriptionHi.value
          : this.descriptionHi,
      descriptionEn: data.descriptionEn.present
          ? data.descriptionEn.value
          : this.descriptionEn,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      thumbnailAsset: data.thumbnailAsset.present
          ? data.thumbnailAsset.value
          : this.thumbnailAsset,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContentItem(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('titleHi: $titleHi, ')
          ..write('titleEn: $titleEn, ')
          ..write('type: $type, ')
          ..write('lang: $lang, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('localPath: $localPath, ')
          ..write('downloaded: $downloaded, ')
          ..write('descriptionHi: $descriptionHi, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('thumbnailAsset: $thumbnailAsset, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      slug,
      titleHi,
      titleEn,
      type,
      lang,
      sizeBytes,
      localPath,
      downloaded,
      descriptionHi,
      descriptionEn,
      durationSeconds,
      thumbnailAsset,
      tagsJson,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentItem &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.titleHi == this.titleHi &&
          other.titleEn == this.titleEn &&
          other.type == this.type &&
          other.lang == this.lang &&
          other.sizeBytes == this.sizeBytes &&
          other.localPath == this.localPath &&
          other.downloaded == this.downloaded &&
          other.descriptionHi == this.descriptionHi &&
          other.descriptionEn == this.descriptionEn &&
          other.durationSeconds == this.durationSeconds &&
          other.thumbnailAsset == this.thumbnailAsset &&
          other.tagsJson == this.tagsJson &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ContentItemsCompanion extends UpdateCompanion<ContentItem> {
  final Value<String> id;
  final Value<String> slug;
  final Value<String> titleHi;
  final Value<String> titleEn;
  final Value<String> type;
  final Value<String> lang;
  final Value<int> sizeBytes;
  final Value<String?> localPath;
  final Value<bool> downloaded;
  final Value<String?> descriptionHi;
  final Value<String?> descriptionEn;
  final Value<int?> durationSeconds;
  final Value<String?> thumbnailAsset;
  final Value<String?> tagsJson;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> rowid;
  const ContentItemsCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.titleHi = const Value.absent(),
    this.titleEn = const Value.absent(),
    this.type = const Value.absent(),
    this.lang = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.localPath = const Value.absent(),
    this.downloaded = const Value.absent(),
    this.descriptionHi = const Value.absent(),
    this.descriptionEn = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.thumbnailAsset = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContentItemsCompanion.insert({
    required String id,
    required String slug,
    required String titleHi,
    required String titleEn,
    required String type,
    required String lang,
    required int sizeBytes,
    this.localPath = const Value.absent(),
    this.downloaded = const Value.absent(),
    this.descriptionHi = const Value.absent(),
    this.descriptionEn = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.thumbnailAsset = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        slug = Value(slug),
        titleHi = Value(titleHi),
        titleEn = Value(titleEn),
        type = Value(type),
        lang = Value(lang),
        sizeBytes = Value(sizeBytes);
  static Insertable<ContentItem> custom({
    Expression<String>? id,
    Expression<String>? slug,
    Expression<String>? titleHi,
    Expression<String>? titleEn,
    Expression<String>? type,
    Expression<String>? lang,
    Expression<int>? sizeBytes,
    Expression<String>? localPath,
    Expression<bool>? downloaded,
    Expression<String>? descriptionHi,
    Expression<String>? descriptionEn,
    Expression<int>? durationSeconds,
    Expression<String>? thumbnailAsset,
    Expression<String>? tagsJson,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (titleHi != null) 'title_hi': titleHi,
      if (titleEn != null) 'title_en': titleEn,
      if (type != null) 'type': type,
      if (lang != null) 'lang': lang,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (localPath != null) 'local_path': localPath,
      if (downloaded != null) 'downloaded': downloaded,
      if (descriptionHi != null) 'description_hi': descriptionHi,
      if (descriptionEn != null) 'description_en': descriptionEn,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (thumbnailAsset != null) 'thumbnail_asset': thumbnailAsset,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContentItemsCompanion copyWith(
      {Value<String>? id,
      Value<String>? slug,
      Value<String>? titleHi,
      Value<String>? titleEn,
      Value<String>? type,
      Value<String>? lang,
      Value<int>? sizeBytes,
      Value<String?>? localPath,
      Value<bool>? downloaded,
      Value<String?>? descriptionHi,
      Value<String?>? descriptionEn,
      Value<int?>? durationSeconds,
      Value<String?>? thumbnailAsset,
      Value<String?>? tagsJson,
      Value<DateTime>? createdAt,
      Value<DateTime?>? updatedAt,
      Value<int>? rowid}) {
    return ContentItemsCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      titleHi: titleHi ?? this.titleHi,
      titleEn: titleEn ?? this.titleEn,
      type: type ?? this.type,
      lang: lang ?? this.lang,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      localPath: localPath ?? this.localPath,
      downloaded: downloaded ?? this.downloaded,
      descriptionHi: descriptionHi ?? this.descriptionHi,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      thumbnailAsset: thumbnailAsset ?? this.thumbnailAsset,
      tagsJson: tagsJson ?? this.tagsJson,
      createdAt: createdAt ?? this.createdAt,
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
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (titleHi.present) {
      map['title_hi'] = Variable<String>(titleHi.value);
    }
    if (titleEn.present) {
      map['title_en'] = Variable<String>(titleEn.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (downloaded.present) {
      map['downloaded'] = Variable<bool>(downloaded.value);
    }
    if (descriptionHi.present) {
      map['description_hi'] = Variable<String>(descriptionHi.value);
    }
    if (descriptionEn.present) {
      map['description_en'] = Variable<String>(descriptionEn.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (thumbnailAsset.present) {
      map['thumbnail_asset'] = Variable<String>(thumbnailAsset.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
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
    return (StringBuffer('ContentItemsCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('titleHi: $titleHi, ')
          ..write('titleEn: $titleEn, ')
          ..write('type: $type, ')
          ..write('lang: $lang, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('localPath: $localPath, ')
          ..write('downloaded: $downloaded, ')
          ..write('descriptionHi: $descriptionHi, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('thumbnailAsset: $thumbnailAsset, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $JournalEntriesTable extends JournalEntries
    with TableInfo<$JournalEntriesTable, JournalEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _moodMeta = const VerificationMeta('mood');
  @override
  late final GeneratedColumn<int> mood = GeneratedColumn<int>(
      'mood', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(3));
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
      'body', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _tagsJsonMeta =
      const VerificationMeta('tagsJson');
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
      'tags_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  @override
  List<GeneratedColumn> get $columns =>
      [id, createdAt, mood, title, body, tagsJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_entries';
  @override
  VerificationContext validateIntegrity(Insertable<JournalEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('mood')) {
      context.handle(
          _moodMeta, mood.isAcceptableOrUnknown(data['mood']!, _moodMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('body')) {
      context.handle(
          _bodyMeta, body.isAcceptableOrUnknown(data['body']!, _bodyMeta));
    }
    if (data.containsKey('tags_json')) {
      context.handle(_tagsJsonMeta,
          tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      mood: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}mood'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      body: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body'])!,
      tagsJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tags_json'])!,
    );
  }

  @override
  $JournalEntriesTable createAlias(String alias) {
    return $JournalEntriesTable(attachedDatabase, alias);
  }
}

class JournalEntry extends DataClass implements Insertable<JournalEntry> {
  final int id;
  final DateTime createdAt;
  final int mood;
  final String title;
  final String body;
  final String tagsJson;
  const JournalEntry(
      {required this.id,
      required this.createdAt,
      required this.mood,
      required this.title,
      required this.body,
      required this.tagsJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['mood'] = Variable<int>(mood);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['tags_json'] = Variable<String>(tagsJson);
    return map;
  }

  JournalEntriesCompanion toCompanion(bool nullToAbsent) {
    return JournalEntriesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      mood: Value(mood),
      title: Value(title),
      body: Value(body),
      tagsJson: Value(tagsJson),
    );
  }

  factory JournalEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalEntry(
      id: serializer.fromJson<int>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      mood: serializer.fromJson<int>(json['mood']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'mood': serializer.toJson<int>(mood),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'tagsJson': serializer.toJson<String>(tagsJson),
    };
  }

  JournalEntry copyWith(
          {int? id,
          DateTime? createdAt,
          int? mood,
          String? title,
          String? body,
          String? tagsJson}) =>
      JournalEntry(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        mood: mood ?? this.mood,
        title: title ?? this.title,
        body: body ?? this.body,
        tagsJson: tagsJson ?? this.tagsJson,
      );
  JournalEntry copyWithCompanion(JournalEntriesCompanion data) {
    return JournalEntry(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      mood: data.mood.present ? data.mood.value : this.mood,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntry(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('mood: $mood, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('tagsJson: $tagsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, mood, title, body, tagsJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalEntry &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.mood == this.mood &&
          other.title == this.title &&
          other.body == this.body &&
          other.tagsJson == this.tagsJson);
}

class JournalEntriesCompanion extends UpdateCompanion<JournalEntry> {
  final Value<int> id;
  final Value<DateTime> createdAt;
  final Value<int> mood;
  final Value<String> title;
  final Value<String> body;
  final Value<String> tagsJson;
  const JournalEntriesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.mood = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.tagsJson = const Value.absent(),
  });
  JournalEntriesCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.mood = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.tagsJson = const Value.absent(),
  });
  static Insertable<JournalEntry> custom({
    Expression<int>? id,
    Expression<DateTime>? createdAt,
    Expression<int>? mood,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? tagsJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (mood != null) 'mood': mood,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (tagsJson != null) 'tags_json': tagsJson,
    });
  }

  JournalEntriesCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? createdAt,
      Value<int>? mood,
      Value<String>? title,
      Value<String>? body,
      Value<String>? tagsJson}) {
    return JournalEntriesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      mood: mood ?? this.mood,
      title: title ?? this.title,
      body: body ?? this.body,
      tagsJson: tagsJson ?? this.tagsJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (mood.present) {
      map['mood'] = Variable<int>(mood.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntriesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('mood: $mood, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('tagsJson: $tagsJson')
          ..write(')'))
        .toString();
  }
}

class $ActionPlanItemsTable extends ActionPlanItems
    with TableInfo<$ActionPlanItemsTable, ActionPlanItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActionPlanItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _detailMeta = const VerificationMeta('detail');
  @override
  late final GeneratedColumn<String> detail = GeneratedColumn<String>(
      'detail', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('goal'));
  static const VerificationMeta _triggerTextMeta =
      const VerificationMeta('triggerText');
  @override
  late final GeneratedColumn<String> triggerText = GeneratedColumn<String>(
      'trigger_text', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _responseTextMeta =
      const VerificationMeta('responseText');
  @override
  late final GeneratedColumn<String> responseText = GeneratedColumn<String>(
      'response_text', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dueDateMeta =
      const VerificationMeta('dueDate');
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
      'due_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _isDoneMeta = const VerificationMeta('isDone');
  @override
  late final GeneratedColumn<bool> isDone = GeneratedColumn<bool>(
      'is_done', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_done" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _fromClinicianMeta =
      const VerificationMeta('fromClinician');
  @override
  late final GeneratedColumn<bool> fromClinician = GeneratedColumn<bool>(
      'from_clinician', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("from_clinician" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _clinicianNameMeta =
      const VerificationMeta('clinicianName');
  @override
  late final GeneratedColumn<String> clinicianName = GeneratedColumn<String>(
      'clinician_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        title,
        detail,
        kind,
        triggerText,
        responseText,
        dueDate,
        isDone,
        fromClinician,
        clinicianName
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'action_plan_items';
  @override
  VerificationContext validateIntegrity(Insertable<ActionPlanItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('detail')) {
      context.handle(_detailMeta,
          detail.isAcceptableOrUnknown(data['detail']!, _detailMeta));
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    }
    if (data.containsKey('trigger_text')) {
      context.handle(
          _triggerTextMeta,
          triggerText.isAcceptableOrUnknown(
              data['trigger_text']!, _triggerTextMeta));
    }
    if (data.containsKey('response_text')) {
      context.handle(
          _responseTextMeta,
          responseText.isAcceptableOrUnknown(
              data['response_text']!, _responseTextMeta));
    }
    if (data.containsKey('due_date')) {
      context.handle(_dueDateMeta,
          dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta));
    }
    if (data.containsKey('is_done')) {
      context.handle(_isDoneMeta,
          isDone.isAcceptableOrUnknown(data['is_done']!, _isDoneMeta));
    }
    if (data.containsKey('from_clinician')) {
      context.handle(
          _fromClinicianMeta,
          fromClinician.isAcceptableOrUnknown(
              data['from_clinician']!, _fromClinicianMeta));
    }
    if (data.containsKey('clinician_name')) {
      context.handle(
          _clinicianNameMeta,
          clinicianName.isAcceptableOrUnknown(
              data['clinician_name']!, _clinicianNameMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActionPlanItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActionPlanItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      detail: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}detail']),
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      triggerText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}trigger_text']),
      responseText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}response_text']),
      dueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_date']),
      isDone: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_done'])!,
      fromClinician: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}from_clinician'])!,
      clinicianName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}clinician_name']),
    );
  }

  @override
  $ActionPlanItemsTable createAlias(String alias) {
    return $ActionPlanItemsTable(attachedDatabase, alias);
  }
}

class ActionPlanItem extends DataClass implements Insertable<ActionPlanItem> {
  final int id;
  final DateTime createdAt;
  final String title;
  final String? detail;
  final String kind;
  final String? triggerText;
  final String? responseText;
  final DateTime? dueDate;
  final bool isDone;
  final bool fromClinician;
  final String? clinicianName;
  const ActionPlanItem(
      {required this.id,
      required this.createdAt,
      required this.title,
      this.detail,
      required this.kind,
      this.triggerText,
      this.responseText,
      this.dueDate,
      required this.isDone,
      required this.fromClinician,
      this.clinicianName});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || detail != null) {
      map['detail'] = Variable<String>(detail);
    }
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || triggerText != null) {
      map['trigger_text'] = Variable<String>(triggerText);
    }
    if (!nullToAbsent || responseText != null) {
      map['response_text'] = Variable<String>(responseText);
    }
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<DateTime>(dueDate);
    }
    map['is_done'] = Variable<bool>(isDone);
    map['from_clinician'] = Variable<bool>(fromClinician);
    if (!nullToAbsent || clinicianName != null) {
      map['clinician_name'] = Variable<String>(clinicianName);
    }
    return map;
  }

  ActionPlanItemsCompanion toCompanion(bool nullToAbsent) {
    return ActionPlanItemsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      title: Value(title),
      detail:
          detail == null && nullToAbsent ? const Value.absent() : Value(detail),
      kind: Value(kind),
      triggerText: triggerText == null && nullToAbsent
          ? const Value.absent()
          : Value(triggerText),
      responseText: responseText == null && nullToAbsent
          ? const Value.absent()
          : Value(responseText),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      isDone: Value(isDone),
      fromClinician: Value(fromClinician),
      clinicianName: clinicianName == null && nullToAbsent
          ? const Value.absent()
          : Value(clinicianName),
    );
  }

  factory ActionPlanItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActionPlanItem(
      id: serializer.fromJson<int>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      title: serializer.fromJson<String>(json['title']),
      detail: serializer.fromJson<String?>(json['detail']),
      kind: serializer.fromJson<String>(json['kind']),
      triggerText: serializer.fromJson<String?>(json['triggerText']),
      responseText: serializer.fromJson<String?>(json['responseText']),
      dueDate: serializer.fromJson<DateTime?>(json['dueDate']),
      isDone: serializer.fromJson<bool>(json['isDone']),
      fromClinician: serializer.fromJson<bool>(json['fromClinician']),
      clinicianName: serializer.fromJson<String?>(json['clinicianName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'title': serializer.toJson<String>(title),
      'detail': serializer.toJson<String?>(detail),
      'kind': serializer.toJson<String>(kind),
      'triggerText': serializer.toJson<String?>(triggerText),
      'responseText': serializer.toJson<String?>(responseText),
      'dueDate': serializer.toJson<DateTime?>(dueDate),
      'isDone': serializer.toJson<bool>(isDone),
      'fromClinician': serializer.toJson<bool>(fromClinician),
      'clinicianName': serializer.toJson<String?>(clinicianName),
    };
  }

  ActionPlanItem copyWith(
          {int? id,
          DateTime? createdAt,
          String? title,
          Value<String?> detail = const Value.absent(),
          String? kind,
          Value<String?> triggerText = const Value.absent(),
          Value<String?> responseText = const Value.absent(),
          Value<DateTime?> dueDate = const Value.absent(),
          bool? isDone,
          bool? fromClinician,
          Value<String?> clinicianName = const Value.absent()}) =>
      ActionPlanItem(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        title: title ?? this.title,
        detail: detail.present ? detail.value : this.detail,
        kind: kind ?? this.kind,
        triggerText: triggerText.present ? triggerText.value : this.triggerText,
        responseText:
            responseText.present ? responseText.value : this.responseText,
        dueDate: dueDate.present ? dueDate.value : this.dueDate,
        isDone: isDone ?? this.isDone,
        fromClinician: fromClinician ?? this.fromClinician,
        clinicianName:
            clinicianName.present ? clinicianName.value : this.clinicianName,
      );
  ActionPlanItem copyWithCompanion(ActionPlanItemsCompanion data) {
    return ActionPlanItem(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      title: data.title.present ? data.title.value : this.title,
      detail: data.detail.present ? data.detail.value : this.detail,
      kind: data.kind.present ? data.kind.value : this.kind,
      triggerText:
          data.triggerText.present ? data.triggerText.value : this.triggerText,
      responseText: data.responseText.present
          ? data.responseText.value
          : this.responseText,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      isDone: data.isDone.present ? data.isDone.value : this.isDone,
      fromClinician: data.fromClinician.present
          ? data.fromClinician.value
          : this.fromClinician,
      clinicianName: data.clinicianName.present
          ? data.clinicianName.value
          : this.clinicianName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActionPlanItem(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('title: $title, ')
          ..write('detail: $detail, ')
          ..write('kind: $kind, ')
          ..write('triggerText: $triggerText, ')
          ..write('responseText: $responseText, ')
          ..write('dueDate: $dueDate, ')
          ..write('isDone: $isDone, ')
          ..write('fromClinician: $fromClinician, ')
          ..write('clinicianName: $clinicianName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, title, detail, kind,
      triggerText, responseText, dueDate, isDone, fromClinician, clinicianName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActionPlanItem &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.title == this.title &&
          other.detail == this.detail &&
          other.kind == this.kind &&
          other.triggerText == this.triggerText &&
          other.responseText == this.responseText &&
          other.dueDate == this.dueDate &&
          other.isDone == this.isDone &&
          other.fromClinician == this.fromClinician &&
          other.clinicianName == this.clinicianName);
}

class ActionPlanItemsCompanion extends UpdateCompanion<ActionPlanItem> {
  final Value<int> id;
  final Value<DateTime> createdAt;
  final Value<String> title;
  final Value<String?> detail;
  final Value<String> kind;
  final Value<String?> triggerText;
  final Value<String?> responseText;
  final Value<DateTime?> dueDate;
  final Value<bool> isDone;
  final Value<bool> fromClinician;
  final Value<String?> clinicianName;
  const ActionPlanItemsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.title = const Value.absent(),
    this.detail = const Value.absent(),
    this.kind = const Value.absent(),
    this.triggerText = const Value.absent(),
    this.responseText = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.isDone = const Value.absent(),
    this.fromClinician = const Value.absent(),
    this.clinicianName = const Value.absent(),
  });
  ActionPlanItemsCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.title = const Value.absent(),
    this.detail = const Value.absent(),
    this.kind = const Value.absent(),
    this.triggerText = const Value.absent(),
    this.responseText = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.isDone = const Value.absent(),
    this.fromClinician = const Value.absent(),
    this.clinicianName = const Value.absent(),
  });
  static Insertable<ActionPlanItem> custom({
    Expression<int>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? title,
    Expression<String>? detail,
    Expression<String>? kind,
    Expression<String>? triggerText,
    Expression<String>? responseText,
    Expression<DateTime>? dueDate,
    Expression<bool>? isDone,
    Expression<bool>? fromClinician,
    Expression<String>? clinicianName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (title != null) 'title': title,
      if (detail != null) 'detail': detail,
      if (kind != null) 'kind': kind,
      if (triggerText != null) 'trigger_text': triggerText,
      if (responseText != null) 'response_text': responseText,
      if (dueDate != null) 'due_date': dueDate,
      if (isDone != null) 'is_done': isDone,
      if (fromClinician != null) 'from_clinician': fromClinician,
      if (clinicianName != null) 'clinician_name': clinicianName,
    });
  }

  ActionPlanItemsCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? createdAt,
      Value<String>? title,
      Value<String?>? detail,
      Value<String>? kind,
      Value<String?>? triggerText,
      Value<String?>? responseText,
      Value<DateTime?>? dueDate,
      Value<bool>? isDone,
      Value<bool>? fromClinician,
      Value<String?>? clinicianName}) {
    return ActionPlanItemsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      title: title ?? this.title,
      detail: detail ?? this.detail,
      kind: kind ?? this.kind,
      triggerText: triggerText ?? this.triggerText,
      responseText: responseText ?? this.responseText,
      dueDate: dueDate ?? this.dueDate,
      isDone: isDone ?? this.isDone,
      fromClinician: fromClinician ?? this.fromClinician,
      clinicianName: clinicianName ?? this.clinicianName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (detail.present) {
      map['detail'] = Variable<String>(detail.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (triggerText.present) {
      map['trigger_text'] = Variable<String>(triggerText.value);
    }
    if (responseText.present) {
      map['response_text'] = Variable<String>(responseText.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (isDone.present) {
      map['is_done'] = Variable<bool>(isDone.value);
    }
    if (fromClinician.present) {
      map['from_clinician'] = Variable<bool>(fromClinician.value);
    }
    if (clinicianName.present) {
      map['clinician_name'] = Variable<String>(clinicianName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActionPlanItemsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('title: $title, ')
          ..write('detail: $detail, ')
          ..write('kind: $kind, ')
          ..write('triggerText: $triggerText, ')
          ..write('responseText: $responseText, ')
          ..write('dueDate: $dueDate, ')
          ..write('isDone: $isDone, ')
          ..write('fromClinician: $fromClinician, ')
          ..write('clinicianName: $clinicianName')
          ..write(')'))
        .toString();
  }
}

class $CopingCompletionsTable extends CopingCompletions
    with TableInfo<$CopingCompletionsTable, CopingCompletion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CopingCompletionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _completedAtMeta =
      const VerificationMeta('completedAt');
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
      'completed_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _exerciseMeta =
      const VerificationMeta('exercise');
  @override
  late final GeneratedColumn<String> exercise = GeneratedColumn<String>(
      'exercise', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _durationSecondsMeta =
      const VerificationMeta('durationSeconds');
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
      'duration_seconds', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, completedAt, exercise, durationSeconds];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'coping_completions';
  @override
  VerificationContext validateIntegrity(Insertable<CopingCompletion> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('completed_at')) {
      context.handle(
          _completedAtMeta,
          completedAt.isAcceptableOrUnknown(
              data['completed_at']!, _completedAtMeta));
    }
    if (data.containsKey('exercise')) {
      context.handle(_exerciseMeta,
          exercise.isAcceptableOrUnknown(data['exercise']!, _exerciseMeta));
    } else if (isInserting) {
      context.missing(_exerciseMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
          _durationSecondsMeta,
          durationSeconds.isAcceptableOrUnknown(
              data['duration_seconds']!, _durationSecondsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CopingCompletion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CopingCompletion(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      completedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}completed_at'])!,
      exercise: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}exercise'])!,
      durationSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_seconds'])!,
    );
  }

  @override
  $CopingCompletionsTable createAlias(String alias) {
    return $CopingCompletionsTable(attachedDatabase, alias);
  }
}

class CopingCompletion extends DataClass
    implements Insertable<CopingCompletion> {
  final int id;
  final DateTime completedAt;
  final String exercise;
  final int durationSeconds;
  const CopingCompletion(
      {required this.id,
      required this.completedAt,
      required this.exercise,
      required this.durationSeconds});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['completed_at'] = Variable<DateTime>(completedAt);
    map['exercise'] = Variable<String>(exercise);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    return map;
  }

  CopingCompletionsCompanion toCompanion(bool nullToAbsent) {
    return CopingCompletionsCompanion(
      id: Value(id),
      completedAt: Value(completedAt),
      exercise: Value(exercise),
      durationSeconds: Value(durationSeconds),
    );
  }

  factory CopingCompletion.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CopingCompletion(
      id: serializer.fromJson<int>(json['id']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
      exercise: serializer.fromJson<String>(json['exercise']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'completedAt': serializer.toJson<DateTime>(completedAt),
      'exercise': serializer.toJson<String>(exercise),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
    };
  }

  CopingCompletion copyWith(
          {int? id,
          DateTime? completedAt,
          String? exercise,
          int? durationSeconds}) =>
      CopingCompletion(
        id: id ?? this.id,
        completedAt: completedAt ?? this.completedAt,
        exercise: exercise ?? this.exercise,
        durationSeconds: durationSeconds ?? this.durationSeconds,
      );
  CopingCompletion copyWithCompanion(CopingCompletionsCompanion data) {
    return CopingCompletion(
      id: data.id.present ? data.id.value : this.id,
      completedAt:
          data.completedAt.present ? data.completedAt.value : this.completedAt,
      exercise: data.exercise.present ? data.exercise.value : this.exercise,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CopingCompletion(')
          ..write('id: $id, ')
          ..write('completedAt: $completedAt, ')
          ..write('exercise: $exercise, ')
          ..write('durationSeconds: $durationSeconds')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, completedAt, exercise, durationSeconds);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CopingCompletion &&
          other.id == this.id &&
          other.completedAt == this.completedAt &&
          other.exercise == this.exercise &&
          other.durationSeconds == this.durationSeconds);
}

class CopingCompletionsCompanion extends UpdateCompanion<CopingCompletion> {
  final Value<int> id;
  final Value<DateTime> completedAt;
  final Value<String> exercise;
  final Value<int> durationSeconds;
  const CopingCompletionsCompanion({
    this.id = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.exercise = const Value.absent(),
    this.durationSeconds = const Value.absent(),
  });
  CopingCompletionsCompanion.insert({
    this.id = const Value.absent(),
    this.completedAt = const Value.absent(),
    required String exercise,
    this.durationSeconds = const Value.absent(),
  }) : exercise = Value(exercise);
  static Insertable<CopingCompletion> custom({
    Expression<int>? id,
    Expression<DateTime>? completedAt,
    Expression<String>? exercise,
    Expression<int>? durationSeconds,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (completedAt != null) 'completed_at': completedAt,
      if (exercise != null) 'exercise': exercise,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
    });
  }

  CopingCompletionsCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? completedAt,
      Value<String>? exercise,
      Value<int>? durationSeconds}) {
    return CopingCompletionsCompanion(
      id: id ?? this.id,
      completedAt: completedAt ?? this.completedAt,
      exercise: exercise ?? this.exercise,
      durationSeconds: durationSeconds ?? this.durationSeconds,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (exercise.present) {
      map['exercise'] = Variable<String>(exercise.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CopingCompletionsCompanion(')
          ..write('id: $id, ')
          ..write('completedAt: $completedAt, ')
          ..write('exercise: $exercise, ')
          ..write('durationSeconds: $durationSeconds')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserProfileTable userProfile = $UserProfileTable(this);
  late final $StreaksTable streaks = $StreaksTable(this);
  late final $CravingLogsTable cravingLogs = $CravingLogsTable(this);
  late final $NicotineLogsTable nicotineLogs = $NicotineLogsTable(this);
  late final $DailyTasksTable dailyTasks = $DailyTasksTable(this);
  late final $AvatarStateTable avatarState = $AvatarStateTable(this);
  late final $ChatSessionsTable chatSessions = $ChatSessionsTable(this);
  late final $ChatHistoryTable chatHistory = $ChatHistoryTable(this);
  late final $PledgesTable pledges = $PledgesTable(this);
  late final $ContentItemsTable contentItems = $ContentItemsTable(this);
  late final $JournalEntriesTable journalEntries = $JournalEntriesTable(this);
  late final $ActionPlanItemsTable actionPlanItems =
      $ActionPlanItemsTable(this);
  late final $CopingCompletionsTable copingCompletions =
      $CopingCompletionsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        userProfile,
        streaks,
        cravingLogs,
        nicotineLogs,
        dailyTasks,
        avatarState,
        chatSessions,
        chatHistory,
        pledges,
        contentItems,
        journalEntries,
        actionPlanItems,
        copingCompletions
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('chat_sessions',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('chat_history', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$UserProfileTableCreateCompanionBuilder = UserProfileCompanion
    Function({
  Value<int> id,
  Value<int?> age,
  Value<double?> weight,
  Value<double?> height,
  Value<String?> sex,
  Value<String?> addictionType,
  Value<String?> rootCause,
  Value<int?> durationMonths,
  Value<String?> goal,
  Value<int?> assistAuditScore,
  Value<String> preferredLanguage,
  Value<DateTime> createdAt,
  Value<DateTime?> updatedAt,
});
typedef $$UserProfileTableUpdateCompanionBuilder = UserProfileCompanion
    Function({
  Value<int> id,
  Value<int?> age,
  Value<double?> weight,
  Value<double?> height,
  Value<String?> sex,
  Value<String?> addictionType,
  Value<String?> rootCause,
  Value<int?> durationMonths,
  Value<String?> goal,
  Value<int?> assistAuditScore,
  Value<String> preferredLanguage,
  Value<DateTime> createdAt,
  Value<DateTime?> updatedAt,
});

class $$UserProfileTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfileTable> {
  $$UserProfileTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get age => $composableBuilder(
      column: $table.age, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get weight => $composableBuilder(
      column: $table.weight, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get height => $composableBuilder(
      column: $table.height, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sex => $composableBuilder(
      column: $table.sex, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get addictionType => $composableBuilder(
      column: $table.addictionType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rootCause => $composableBuilder(
      column: $table.rootCause, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationMonths => $composableBuilder(
      column: $table.durationMonths,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get goal => $composableBuilder(
      column: $table.goal, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get assistAuditScore => $composableBuilder(
      column: $table.assistAuditScore,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get preferredLanguage => $composableBuilder(
      column: $table.preferredLanguage,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$UserProfileTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfileTable> {
  $$UserProfileTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get age => $composableBuilder(
      column: $table.age, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get weight => $composableBuilder(
      column: $table.weight, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get height => $composableBuilder(
      column: $table.height, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sex => $composableBuilder(
      column: $table.sex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get addictionType => $composableBuilder(
      column: $table.addictionType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rootCause => $composableBuilder(
      column: $table.rootCause, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationMonths => $composableBuilder(
      column: $table.durationMonths,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get goal => $composableBuilder(
      column: $table.goal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get assistAuditScore => $composableBuilder(
      column: $table.assistAuditScore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get preferredLanguage => $composableBuilder(
      column: $table.preferredLanguage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$UserProfileTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfileTable> {
  $$UserProfileTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  GeneratedColumn<double> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<String> get sex =>
      $composableBuilder(column: $table.sex, builder: (column) => column);

  GeneratedColumn<String> get addictionType => $composableBuilder(
      column: $table.addictionType, builder: (column) => column);

  GeneratedColumn<String> get rootCause =>
      $composableBuilder(column: $table.rootCause, builder: (column) => column);

  GeneratedColumn<int> get durationMonths => $composableBuilder(
      column: $table.durationMonths, builder: (column) => column);

  GeneratedColumn<String> get goal =>
      $composableBuilder(column: $table.goal, builder: (column) => column);

  GeneratedColumn<int> get assistAuditScore => $composableBuilder(
      column: $table.assistAuditScore, builder: (column) => column);

  GeneratedColumn<String> get preferredLanguage => $composableBuilder(
      column: $table.preferredLanguage, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserProfileTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserProfileTable,
    UserProfileData,
    $$UserProfileTableFilterComposer,
    $$UserProfileTableOrderingComposer,
    $$UserProfileTableAnnotationComposer,
    $$UserProfileTableCreateCompanionBuilder,
    $$UserProfileTableUpdateCompanionBuilder,
    (
      UserProfileData,
      BaseReferences<_$AppDatabase, $UserProfileTable, UserProfileData>
    ),
    UserProfileData,
    PrefetchHooks Function()> {
  $$UserProfileTableTableManager(_$AppDatabase db, $UserProfileTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfileTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfileTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfileTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> age = const Value.absent(),
            Value<double?> weight = const Value.absent(),
            Value<double?> height = const Value.absent(),
            Value<String?> sex = const Value.absent(),
            Value<String?> addictionType = const Value.absent(),
            Value<String?> rootCause = const Value.absent(),
            Value<int?> durationMonths = const Value.absent(),
            Value<String?> goal = const Value.absent(),
            Value<int?> assistAuditScore = const Value.absent(),
            Value<String> preferredLanguage = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> updatedAt = const Value.absent(),
          }) =>
              UserProfileCompanion(
            id: id,
            age: age,
            weight: weight,
            height: height,
            sex: sex,
            addictionType: addictionType,
            rootCause: rootCause,
            durationMonths: durationMonths,
            goal: goal,
            assistAuditScore: assistAuditScore,
            preferredLanguage: preferredLanguage,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> age = const Value.absent(),
            Value<double?> weight = const Value.absent(),
            Value<double?> height = const Value.absent(),
            Value<String?> sex = const Value.absent(),
            Value<String?> addictionType = const Value.absent(),
            Value<String?> rootCause = const Value.absent(),
            Value<int?> durationMonths = const Value.absent(),
            Value<String?> goal = const Value.absent(),
            Value<int?> assistAuditScore = const Value.absent(),
            Value<String> preferredLanguage = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> updatedAt = const Value.absent(),
          }) =>
              UserProfileCompanion.insert(
            id: id,
            age: age,
            weight: weight,
            height: height,
            sex: sex,
            addictionType: addictionType,
            rootCause: rootCause,
            durationMonths: durationMonths,
            goal: goal,
            assistAuditScore: assistAuditScore,
            preferredLanguage: preferredLanguage,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$UserProfileTable, UserProfileData>(table),
                    BaseReferences<_$AppDatabase, $UserProfileTable,
                        UserProfileData>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UserProfileTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserProfileTable,
    UserProfileData,
    $$UserProfileTableFilterComposer,
    $$UserProfileTableOrderingComposer,
    $$UserProfileTableAnnotationComposer,
    $$UserProfileTableCreateCompanionBuilder,
    $$UserProfileTableUpdateCompanionBuilder,
    (
      UserProfileData,
      BaseReferences<_$AppDatabase, $UserProfileTable, UserProfileData>
    ),
    UserProfileData,
    PrefetchHooks Function()>;
typedef $$StreaksTableCreateCompanionBuilder = StreaksCompanion Function({
  Value<int> id,
  required DateTime startDate,
  Value<DateTime?> lastCheckinDate,
  Value<int> currentStreakDays,
  Value<int> longestStreakDays,
  Value<int> relapseCount,
  Value<DateTime> createdAt,
});
typedef $$StreaksTableUpdateCompanionBuilder = StreaksCompanion Function({
  Value<int> id,
  Value<DateTime> startDate,
  Value<DateTime?> lastCheckinDate,
  Value<int> currentStreakDays,
  Value<int> longestStreakDays,
  Value<int> relapseCount,
  Value<DateTime> createdAt,
});

class $$StreaksTableFilterComposer
    extends Composer<_$AppDatabase, $StreaksTable> {
  $$StreaksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastCheckinDate => $composableBuilder(
      column: $table.lastCheckinDate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get currentStreakDays => $composableBuilder(
      column: $table.currentStreakDays,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get longestStreakDays => $composableBuilder(
      column: $table.longestStreakDays,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get relapseCount => $composableBuilder(
      column: $table.relapseCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$StreaksTableOrderingComposer
    extends Composer<_$AppDatabase, $StreaksTable> {
  $$StreaksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastCheckinDate => $composableBuilder(
      column: $table.lastCheckinDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get currentStreakDays => $composableBuilder(
      column: $table.currentStreakDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get longestStreakDays => $composableBuilder(
      column: $table.longestStreakDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get relapseCount => $composableBuilder(
      column: $table.relapseCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$StreaksTableAnnotationComposer
    extends Composer<_$AppDatabase, $StreaksTable> {
  $$StreaksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get lastCheckinDate => $composableBuilder(
      column: $table.lastCheckinDate, builder: (column) => column);

  GeneratedColumn<int> get currentStreakDays => $composableBuilder(
      column: $table.currentStreakDays, builder: (column) => column);

  GeneratedColumn<int> get longestStreakDays => $composableBuilder(
      column: $table.longestStreakDays, builder: (column) => column);

  GeneratedColumn<int> get relapseCount => $composableBuilder(
      column: $table.relapseCount, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$StreaksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StreaksTable,
    Streak,
    $$StreaksTableFilterComposer,
    $$StreaksTableOrderingComposer,
    $$StreaksTableAnnotationComposer,
    $$StreaksTableCreateCompanionBuilder,
    $$StreaksTableUpdateCompanionBuilder,
    (Streak, BaseReferences<_$AppDatabase, $StreaksTable, Streak>),
    Streak,
    PrefetchHooks Function()> {
  $$StreaksTableTableManager(_$AppDatabase db, $StreaksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StreaksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StreaksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StreaksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> startDate = const Value.absent(),
            Value<DateTime?> lastCheckinDate = const Value.absent(),
            Value<int> currentStreakDays = const Value.absent(),
            Value<int> longestStreakDays = const Value.absent(),
            Value<int> relapseCount = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              StreaksCompanion(
            id: id,
            startDate: startDate,
            lastCheckinDate: lastCheckinDate,
            currentStreakDays: currentStreakDays,
            longestStreakDays: longestStreakDays,
            relapseCount: relapseCount,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime startDate,
            Value<DateTime?> lastCheckinDate = const Value.absent(),
            Value<int> currentStreakDays = const Value.absent(),
            Value<int> longestStreakDays = const Value.absent(),
            Value<int> relapseCount = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              StreaksCompanion.insert(
            id: id,
            startDate: startDate,
            lastCheckinDate: lastCheckinDate,
            currentStreakDays: currentStreakDays,
            longestStreakDays: longestStreakDays,
            relapseCount: relapseCount,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$StreaksTable, Streak>(table),
                    BaseReferences<_$AppDatabase, $StreaksTable, Streak>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$StreaksTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $StreaksTable,
    Streak,
    $$StreaksTableFilterComposer,
    $$StreaksTableOrderingComposer,
    $$StreaksTableAnnotationComposer,
    $$StreaksTableCreateCompanionBuilder,
    $$StreaksTableUpdateCompanionBuilder,
    (Streak, BaseReferences<_$AppDatabase, $StreaksTable, Streak>),
    Streak,
    PrefetchHooks Function()>;
typedef $$CravingLogsTableCreateCompanionBuilder = CravingLogsCompanion
    Function({
  Value<int> id,
  Value<DateTime> timestamp,
  required int intensity,
  Value<String?> trigger,
  Value<String?> copingUsed,
  Value<String?> outcome,
  Value<int?> mood,
});
typedef $$CravingLogsTableUpdateCompanionBuilder = CravingLogsCompanion
    Function({
  Value<int> id,
  Value<DateTime> timestamp,
  Value<int> intensity,
  Value<String?> trigger,
  Value<String?> copingUsed,
  Value<String?> outcome,
  Value<int?> mood,
});

class $$CravingLogsTableFilterComposer
    extends Composer<_$AppDatabase, $CravingLogsTable> {
  $$CravingLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get intensity => $composableBuilder(
      column: $table.intensity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get trigger => $composableBuilder(
      column: $table.trigger, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get copingUsed => $composableBuilder(
      column: $table.copingUsed, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get outcome => $composableBuilder(
      column: $table.outcome, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get mood => $composableBuilder(
      column: $table.mood, builder: (column) => ColumnFilters(column));
}

class $$CravingLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $CravingLogsTable> {
  $$CravingLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get intensity => $composableBuilder(
      column: $table.intensity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get trigger => $composableBuilder(
      column: $table.trigger, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get copingUsed => $composableBuilder(
      column: $table.copingUsed, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get outcome => $composableBuilder(
      column: $table.outcome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get mood => $composableBuilder(
      column: $table.mood, builder: (column) => ColumnOrderings(column));
}

class $$CravingLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CravingLogsTable> {
  $$CravingLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<int> get intensity =>
      $composableBuilder(column: $table.intensity, builder: (column) => column);

  GeneratedColumn<String> get trigger =>
      $composableBuilder(column: $table.trigger, builder: (column) => column);

  GeneratedColumn<String> get copingUsed => $composableBuilder(
      column: $table.copingUsed, builder: (column) => column);

  GeneratedColumn<String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  GeneratedColumn<int> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);
}

class $$CravingLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CravingLogsTable,
    CravingLog,
    $$CravingLogsTableFilterComposer,
    $$CravingLogsTableOrderingComposer,
    $$CravingLogsTableAnnotationComposer,
    $$CravingLogsTableCreateCompanionBuilder,
    $$CravingLogsTableUpdateCompanionBuilder,
    (CravingLog, BaseReferences<_$AppDatabase, $CravingLogsTable, CravingLog>),
    CravingLog,
    PrefetchHooks Function()> {
  $$CravingLogsTableTableManager(_$AppDatabase db, $CravingLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CravingLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CravingLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CravingLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<int> intensity = const Value.absent(),
            Value<String?> trigger = const Value.absent(),
            Value<String?> copingUsed = const Value.absent(),
            Value<String?> outcome = const Value.absent(),
            Value<int?> mood = const Value.absent(),
          }) =>
              CravingLogsCompanion(
            id: id,
            timestamp: timestamp,
            intensity: intensity,
            trigger: trigger,
            copingUsed: copingUsed,
            outcome: outcome,
            mood: mood,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            required int intensity,
            Value<String?> trigger = const Value.absent(),
            Value<String?> copingUsed = const Value.absent(),
            Value<String?> outcome = const Value.absent(),
            Value<int?> mood = const Value.absent(),
          }) =>
              CravingLogsCompanion.insert(
            id: id,
            timestamp: timestamp,
            intensity: intensity,
            trigger: trigger,
            copingUsed: copingUsed,
            outcome: outcome,
            mood: mood,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CravingLogsTable, CravingLog>(table),
                    BaseReferences<_$AppDatabase, $CravingLogsTable,
                        CravingLog>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CravingLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CravingLogsTable,
    CravingLog,
    $$CravingLogsTableFilterComposer,
    $$CravingLogsTableOrderingComposer,
    $$CravingLogsTableAnnotationComposer,
    $$CravingLogsTableCreateCompanionBuilder,
    $$CravingLogsTableUpdateCompanionBuilder,
    (CravingLog, BaseReferences<_$AppDatabase, $CravingLogsTable, CravingLog>),
    CravingLog,
    PrefetchHooks Function()>;
typedef $$NicotineLogsTableCreateCompanionBuilder = NicotineLogsCompanion
    Function({
  Value<int> id,
  Value<DateTime> timestamp,
  Value<String?> productType,
  Value<int> unitsAvoided,
  Value<double> moneySaved,
  Value<String?> milestoneReached,
});
typedef $$NicotineLogsTableUpdateCompanionBuilder = NicotineLogsCompanion
    Function({
  Value<int> id,
  Value<DateTime> timestamp,
  Value<String?> productType,
  Value<int> unitsAvoided,
  Value<double> moneySaved,
  Value<String?> milestoneReached,
});

class $$NicotineLogsTableFilterComposer
    extends Composer<_$AppDatabase, $NicotineLogsTable> {
  $$NicotineLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get productType => $composableBuilder(
      column: $table.productType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get unitsAvoided => $composableBuilder(
      column: $table.unitsAvoided, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get moneySaved => $composableBuilder(
      column: $table.moneySaved, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get milestoneReached => $composableBuilder(
      column: $table.milestoneReached,
      builder: (column) => ColumnFilters(column));
}

class $$NicotineLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $NicotineLogsTable> {
  $$NicotineLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get productType => $composableBuilder(
      column: $table.productType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get unitsAvoided => $composableBuilder(
      column: $table.unitsAvoided,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get moneySaved => $composableBuilder(
      column: $table.moneySaved, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get milestoneReached => $composableBuilder(
      column: $table.milestoneReached,
      builder: (column) => ColumnOrderings(column));
}

class $$NicotineLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NicotineLogsTable> {
  $$NicotineLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get productType => $composableBuilder(
      column: $table.productType, builder: (column) => column);

  GeneratedColumn<int> get unitsAvoided => $composableBuilder(
      column: $table.unitsAvoided, builder: (column) => column);

  GeneratedColumn<double> get moneySaved => $composableBuilder(
      column: $table.moneySaved, builder: (column) => column);

  GeneratedColumn<String> get milestoneReached => $composableBuilder(
      column: $table.milestoneReached, builder: (column) => column);
}

class $$NicotineLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NicotineLogsTable,
    NicotineLog,
    $$NicotineLogsTableFilterComposer,
    $$NicotineLogsTableOrderingComposer,
    $$NicotineLogsTableAnnotationComposer,
    $$NicotineLogsTableCreateCompanionBuilder,
    $$NicotineLogsTableUpdateCompanionBuilder,
    (
      NicotineLog,
      BaseReferences<_$AppDatabase, $NicotineLogsTable, NicotineLog>
    ),
    NicotineLog,
    PrefetchHooks Function()> {
  $$NicotineLogsTableTableManager(_$AppDatabase db, $NicotineLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NicotineLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NicotineLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NicotineLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<String?> productType = const Value.absent(),
            Value<int> unitsAvoided = const Value.absent(),
            Value<double> moneySaved = const Value.absent(),
            Value<String?> milestoneReached = const Value.absent(),
          }) =>
              NicotineLogsCompanion(
            id: id,
            timestamp: timestamp,
            productType: productType,
            unitsAvoided: unitsAvoided,
            moneySaved: moneySaved,
            milestoneReached: milestoneReached,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<String?> productType = const Value.absent(),
            Value<int> unitsAvoided = const Value.absent(),
            Value<double> moneySaved = const Value.absent(),
            Value<String?> milestoneReached = const Value.absent(),
          }) =>
              NicotineLogsCompanion.insert(
            id: id,
            timestamp: timestamp,
            productType: productType,
            unitsAvoided: unitsAvoided,
            moneySaved: moneySaved,
            milestoneReached: milestoneReached,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$NicotineLogsTable, NicotineLog>(table),
                    BaseReferences<_$AppDatabase, $NicotineLogsTable,
                        NicotineLog>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$NicotineLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NicotineLogsTable,
    NicotineLog,
    $$NicotineLogsTableFilterComposer,
    $$NicotineLogsTableOrderingComposer,
    $$NicotineLogsTableAnnotationComposer,
    $$NicotineLogsTableCreateCompanionBuilder,
    $$NicotineLogsTableUpdateCompanionBuilder,
    (
      NicotineLog,
      BaseReferences<_$AppDatabase, $NicotineLogsTable, NicotineLog>
    ),
    NicotineLog,
    PrefetchHooks Function()>;
typedef $$DailyTasksTableCreateCompanionBuilder = DailyTasksCompanion Function({
  Value<int> id,
  required String title,
  Value<String?> description,
  Value<bool> isCompleted,
  Value<int> xpReward,
  required DateTime scheduledDate,
});
typedef $$DailyTasksTableUpdateCompanionBuilder = DailyTasksCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String?> description,
  Value<bool> isCompleted,
  Value<int> xpReward,
  Value<DateTime> scheduledDate,
});

class $$DailyTasksTableFilterComposer
    extends Composer<_$AppDatabase, $DailyTasksTable> {
  $$DailyTasksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get xpReward => $composableBuilder(
      column: $table.xpReward, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get scheduledDate => $composableBuilder(
      column: $table.scheduledDate, builder: (column) => ColumnFilters(column));
}

class $$DailyTasksTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyTasksTable> {
  $$DailyTasksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get xpReward => $composableBuilder(
      column: $table.xpReward, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get scheduledDate => $composableBuilder(
      column: $table.scheduledDate,
      builder: (column) => ColumnOrderings(column));
}

class $$DailyTasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyTasksTable> {
  $$DailyTasksTableAnnotationComposer({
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

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => column);

  GeneratedColumn<int> get xpReward =>
      $composableBuilder(column: $table.xpReward, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledDate => $composableBuilder(
      column: $table.scheduledDate, builder: (column) => column);
}

class $$DailyTasksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DailyTasksTable,
    DailyTask,
    $$DailyTasksTableFilterComposer,
    $$DailyTasksTableOrderingComposer,
    $$DailyTasksTableAnnotationComposer,
    $$DailyTasksTableCreateCompanionBuilder,
    $$DailyTasksTableUpdateCompanionBuilder,
    (DailyTask, BaseReferences<_$AppDatabase, $DailyTasksTable, DailyTask>),
    DailyTask,
    PrefetchHooks Function()> {
  $$DailyTasksTableTableManager(_$AppDatabase db, $DailyTasksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<int> xpReward = const Value.absent(),
            Value<DateTime> scheduledDate = const Value.absent(),
          }) =>
              DailyTasksCompanion(
            id: id,
            title: title,
            description: description,
            isCompleted: isCompleted,
            xpReward: xpReward,
            scheduledDate: scheduledDate,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String title,
            Value<String?> description = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<int> xpReward = const Value.absent(),
            required DateTime scheduledDate,
          }) =>
              DailyTasksCompanion.insert(
            id: id,
            title: title,
            description: description,
            isCompleted: isCompleted,
            xpReward: xpReward,
            scheduledDate: scheduledDate,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$DailyTasksTable, DailyTask>(table),
                    BaseReferences<_$AppDatabase, $DailyTasksTable, DailyTask>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DailyTasksTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DailyTasksTable,
    DailyTask,
    $$DailyTasksTableFilterComposer,
    $$DailyTasksTableOrderingComposer,
    $$DailyTasksTableAnnotationComposer,
    $$DailyTasksTableCreateCompanionBuilder,
    $$DailyTasksTableUpdateCompanionBuilder,
    (DailyTask, BaseReferences<_$AppDatabase, $DailyTasksTable, DailyTask>),
    DailyTask,
    PrefetchHooks Function()>;
typedef $$AvatarStateTableCreateCompanionBuilder = AvatarStateCompanion
    Function({
  Value<int> id,
  Value<int> level,
  Value<int> xp,
  Value<String> currentStage,
  Value<String> unlockedCosmeticsJson,
  Value<DateTime> updatedAt,
});
typedef $$AvatarStateTableUpdateCompanionBuilder = AvatarStateCompanion
    Function({
  Value<int> id,
  Value<int> level,
  Value<int> xp,
  Value<String> currentStage,
  Value<String> unlockedCosmeticsJson,
  Value<DateTime> updatedAt,
});

class $$AvatarStateTableFilterComposer
    extends Composer<_$AppDatabase, $AvatarStateTable> {
  $$AvatarStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get level => $composableBuilder(
      column: $table.level, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get xp => $composableBuilder(
      column: $table.xp, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currentStage => $composableBuilder(
      column: $table.currentStage, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get unlockedCosmeticsJson => $composableBuilder(
      column: $table.unlockedCosmeticsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$AvatarStateTableOrderingComposer
    extends Composer<_$AppDatabase, $AvatarStateTable> {
  $$AvatarStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get level => $composableBuilder(
      column: $table.level, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get xp => $composableBuilder(
      column: $table.xp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currentStage => $composableBuilder(
      column: $table.currentStage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get unlockedCosmeticsJson => $composableBuilder(
      column: $table.unlockedCosmeticsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$AvatarStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $AvatarStateTable> {
  $$AvatarStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<int> get xp =>
      $composableBuilder(column: $table.xp, builder: (column) => column);

  GeneratedColumn<String> get currentStage => $composableBuilder(
      column: $table.currentStage, builder: (column) => column);

  GeneratedColumn<String> get unlockedCosmeticsJson => $composableBuilder(
      column: $table.unlockedCosmeticsJson, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AvatarStateTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AvatarStateTable,
    AvatarStateData,
    $$AvatarStateTableFilterComposer,
    $$AvatarStateTableOrderingComposer,
    $$AvatarStateTableAnnotationComposer,
    $$AvatarStateTableCreateCompanionBuilder,
    $$AvatarStateTableUpdateCompanionBuilder,
    (
      AvatarStateData,
      BaseReferences<_$AppDatabase, $AvatarStateTable, AvatarStateData>
    ),
    AvatarStateData,
    PrefetchHooks Function()> {
  $$AvatarStateTableTableManager(_$AppDatabase db, $AvatarStateTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AvatarStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AvatarStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AvatarStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> level = const Value.absent(),
            Value<int> xp = const Value.absent(),
            Value<String> currentStage = const Value.absent(),
            Value<String> unlockedCosmeticsJson = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              AvatarStateCompanion(
            id: id,
            level: level,
            xp: xp,
            currentStage: currentStage,
            unlockedCosmeticsJson: unlockedCosmeticsJson,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> level = const Value.absent(),
            Value<int> xp = const Value.absent(),
            Value<String> currentStage = const Value.absent(),
            Value<String> unlockedCosmeticsJson = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              AvatarStateCompanion.insert(
            id: id,
            level: level,
            xp: xp,
            currentStage: currentStage,
            unlockedCosmeticsJson: unlockedCosmeticsJson,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$AvatarStateTable, AvatarStateData>(table),
                    BaseReferences<_$AppDatabase, $AvatarStateTable,
                        AvatarStateData>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AvatarStateTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AvatarStateTable,
    AvatarStateData,
    $$AvatarStateTableFilterComposer,
    $$AvatarStateTableOrderingComposer,
    $$AvatarStateTableAnnotationComposer,
    $$AvatarStateTableCreateCompanionBuilder,
    $$AvatarStateTableUpdateCompanionBuilder,
    (
      AvatarStateData,
      BaseReferences<_$AppDatabase, $AvatarStateTable, AvatarStateData>
    ),
    AvatarStateData,
    PrefetchHooks Function()>;
typedef $$ChatSessionsTableCreateCompanionBuilder = ChatSessionsCompanion
    Function({
  Value<int> id,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
  Value<String?> summary,
});
typedef $$ChatSessionsTableUpdateCompanionBuilder = ChatSessionsCompanion
    Function({
  Value<int> id,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
  Value<String?> summary,
});

final class $$ChatSessionsTableReferences
    extends BaseReferences<_$AppDatabase, $ChatSessionsTable, ChatSession> {
  $$ChatSessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ChatHistoryTable, List<ChatHistoryData>>
      _chatHistoryRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.chatHistory,
              aliasName: 'chat_sessions__id__chat_history__session_id');

  $$ChatHistoryTableProcessedTableManager get chatHistoryRefs {
    final manager = $$ChatHistoryTableTableManager($_db, $_db.chatHistory)
        .filter((f) => f.sessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_chatHistoryRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ChatSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $ChatSessionsTable> {
  $$ChatSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
      column: $table.endedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get summary => $composableBuilder(
      column: $table.summary, builder: (column) => ColumnFilters(column));

  Expression<bool> chatHistoryRefs(
      Expression<bool> Function($$ChatHistoryTableFilterComposer f) f) {
    final $$ChatHistoryTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.chatHistory,
        getReferencedColumn: (t) => t.sessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatHistoryTableFilterComposer(
              $db: $db,
              $table: $db.chatHistory,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ChatSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatSessionsTable> {
  $$ChatSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
      column: $table.endedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get summary => $composableBuilder(
      column: $table.summary, builder: (column) => ColumnOrderings(column));
}

class $$ChatSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatSessionsTable> {
  $$ChatSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  Expression<T> chatHistoryRefs<T extends Object>(
      Expression<T> Function($$ChatHistoryTableAnnotationComposer a) f) {
    final $$ChatHistoryTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.chatHistory,
        getReferencedColumn: (t) => t.sessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatHistoryTableAnnotationComposer(
              $db: $db,
              $table: $db.chatHistory,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ChatSessionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ChatSessionsTable,
    ChatSession,
    $$ChatSessionsTableFilterComposer,
    $$ChatSessionsTableOrderingComposer,
    $$ChatSessionsTableAnnotationComposer,
    $$ChatSessionsTableCreateCompanionBuilder,
    $$ChatSessionsTableUpdateCompanionBuilder,
    (ChatSession, $$ChatSessionsTableReferences),
    ChatSession,
    PrefetchHooks Function({bool chatHistoryRefs})> {
  $$ChatSessionsTableTableManager(_$AppDatabase db, $ChatSessionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> startedAt = const Value.absent(),
            Value<DateTime?> endedAt = const Value.absent(),
            Value<String?> summary = const Value.absent(),
          }) =>
              ChatSessionsCompanion(
            id: id,
            startedAt: startedAt,
            endedAt: endedAt,
            summary: summary,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> startedAt = const Value.absent(),
            Value<DateTime?> endedAt = const Value.absent(),
            Value<String?> summary = const Value.absent(),
          }) =>
              ChatSessionsCompanion.insert(
            id: id,
            startedAt: startedAt,
            endedAt: endedAt,
            summary: summary,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ChatSessionsTable, ChatSession>(table),
                    $$ChatSessionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({chatHistoryRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (chatHistoryRefs) db.chatHistory],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (chatHistoryRefs)
                    await $_getPrefetchedDataByColumns<
                            ChatSession,
                            $ChatSessionsTable,
                            ChatHistoryData,
                            $ChatHistoryTable>(
                        currentTable: table,
                        referencedTable: $$ChatSessionsTableReferences
                            ._chatHistoryRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ChatSessionsTableReferences(db, table, p0)
                                .chatHistoryRefs,
                        currentColumn: 'id',
                        referencedColumn: 'session_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ChatSessionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ChatSessionsTable,
    ChatSession,
    $$ChatSessionsTableFilterComposer,
    $$ChatSessionsTableOrderingComposer,
    $$ChatSessionsTableAnnotationComposer,
    $$ChatSessionsTableCreateCompanionBuilder,
    $$ChatSessionsTableUpdateCompanionBuilder,
    (ChatSession, $$ChatSessionsTableReferences),
    ChatSession,
    PrefetchHooks Function({bool chatHistoryRefs})>;
typedef $$ChatHistoryTableCreateCompanionBuilder = ChatHistoryCompanion
    Function({
  Value<int> id,
  required int sessionId,
  required String sender,
  required String message,
  Value<String?> detectedIntent,
  Value<bool> isCrisis,
  Value<DateTime> timestamp,
});
typedef $$ChatHistoryTableUpdateCompanionBuilder = ChatHistoryCompanion
    Function({
  Value<int> id,
  Value<int> sessionId,
  Value<String> sender,
  Value<String> message,
  Value<String?> detectedIntent,
  Value<bool> isCrisis,
  Value<DateTime> timestamp,
});

final class $$ChatHistoryTableReferences
    extends BaseReferences<_$AppDatabase, $ChatHistoryTable, ChatHistoryData> {
  $$ChatHistoryTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChatSessionsTable _sessionIdTable(_$AppDatabase db) => db.chatSessions
      .createAlias('chat_history__session_id__chat_sessions__id');

  $$ChatSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<int>('session_id')!;

    final manager = $$ChatSessionsTableTableManager($_db, $_db.chatSessions)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ChatHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $ChatHistoryTable> {
  $$ChatHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sender => $composableBuilder(
      column: $table.sender, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get message => $composableBuilder(
      column: $table.message, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get detectedIntent => $composableBuilder(
      column: $table.detectedIntent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCrisis => $composableBuilder(
      column: $table.isCrisis, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  $$ChatSessionsTableFilterComposer get sessionId {
    final $$ChatSessionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.chatSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatSessionsTableFilterComposer(
              $db: $db,
              $table: $db.chatSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ChatHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatHistoryTable> {
  $$ChatHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sender => $composableBuilder(
      column: $table.sender, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get message => $composableBuilder(
      column: $table.message, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get detectedIntent => $composableBuilder(
      column: $table.detectedIntent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCrisis => $composableBuilder(
      column: $table.isCrisis, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  $$ChatSessionsTableOrderingComposer get sessionId {
    final $$ChatSessionsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.chatSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatSessionsTableOrderingComposer(
              $db: $db,
              $table: $db.chatSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ChatHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatHistoryTable> {
  $$ChatHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sender =>
      $composableBuilder(column: $table.sender, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<String> get detectedIntent => $composableBuilder(
      column: $table.detectedIntent, builder: (column) => column);

  GeneratedColumn<bool> get isCrisis =>
      $composableBuilder(column: $table.isCrisis, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  $$ChatSessionsTableAnnotationComposer get sessionId {
    final $$ChatSessionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.chatSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatSessionsTableAnnotationComposer(
              $db: $db,
              $table: $db.chatSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ChatHistoryTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ChatHistoryTable,
    ChatHistoryData,
    $$ChatHistoryTableFilterComposer,
    $$ChatHistoryTableOrderingComposer,
    $$ChatHistoryTableAnnotationComposer,
    $$ChatHistoryTableCreateCompanionBuilder,
    $$ChatHistoryTableUpdateCompanionBuilder,
    (ChatHistoryData, $$ChatHistoryTableReferences),
    ChatHistoryData,
    PrefetchHooks Function({bool sessionId})> {
  $$ChatHistoryTableTableManager(_$AppDatabase db, $ChatHistoryTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> sessionId = const Value.absent(),
            Value<String> sender = const Value.absent(),
            Value<String> message = const Value.absent(),
            Value<String?> detectedIntent = const Value.absent(),
            Value<bool> isCrisis = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
          }) =>
              ChatHistoryCompanion(
            id: id,
            sessionId: sessionId,
            sender: sender,
            message: message,
            detectedIntent: detectedIntent,
            isCrisis: isCrisis,
            timestamp: timestamp,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int sessionId,
            required String sender,
            required String message,
            Value<String?> detectedIntent = const Value.absent(),
            Value<bool> isCrisis = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
          }) =>
              ChatHistoryCompanion.insert(
            id: id,
            sessionId: sessionId,
            sender: sender,
            message: message,
            detectedIntent: detectedIntent,
            isCrisis: isCrisis,
            timestamp: timestamp,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ChatHistoryTable, ChatHistoryData>(table),
                    $$ChatHistoryTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (sessionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sessionId,
                    referencedTable:
                        $$ChatHistoryTableReferences._sessionIdTable(db),
                    referencedColumn:
                        $$ChatHistoryTableReferences._sessionIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ChatHistoryTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ChatHistoryTable,
    ChatHistoryData,
    $$ChatHistoryTableFilterComposer,
    $$ChatHistoryTableOrderingComposer,
    $$ChatHistoryTableAnnotationComposer,
    $$ChatHistoryTableCreateCompanionBuilder,
    $$ChatHistoryTableUpdateCompanionBuilder,
    (ChatHistoryData, $$ChatHistoryTableReferences),
    ChatHistoryData,
    PrefetchHooks Function({bool sessionId})>;
typedef $$PledgesTableCreateCompanionBuilder = PledgesCompanion Function({
  Value<int> id,
  Value<String?> userAlias,
  required String pledgeText,
  Value<DateTime> createdAt,
  Value<int?> milestoneId,
});
typedef $$PledgesTableUpdateCompanionBuilder = PledgesCompanion Function({
  Value<int> id,
  Value<String?> userAlias,
  Value<String> pledgeText,
  Value<DateTime> createdAt,
  Value<int?> milestoneId,
});

class $$PledgesTableFilterComposer
    extends Composer<_$AppDatabase, $PledgesTable> {
  $$PledgesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userAlias => $composableBuilder(
      column: $table.userAlias, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pledgeText => $composableBuilder(
      column: $table.pledgeText, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get milestoneId => $composableBuilder(
      column: $table.milestoneId, builder: (column) => ColumnFilters(column));
}

class $$PledgesTableOrderingComposer
    extends Composer<_$AppDatabase, $PledgesTable> {
  $$PledgesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userAlias => $composableBuilder(
      column: $table.userAlias, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pledgeText => $composableBuilder(
      column: $table.pledgeText, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get milestoneId => $composableBuilder(
      column: $table.milestoneId, builder: (column) => ColumnOrderings(column));
}

class $$PledgesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PledgesTable> {
  $$PledgesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userAlias =>
      $composableBuilder(column: $table.userAlias, builder: (column) => column);

  GeneratedColumn<String> get pledgeText => $composableBuilder(
      column: $table.pledgeText, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get milestoneId => $composableBuilder(
      column: $table.milestoneId, builder: (column) => column);
}

class $$PledgesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PledgesTable,
    Pledge,
    $$PledgesTableFilterComposer,
    $$PledgesTableOrderingComposer,
    $$PledgesTableAnnotationComposer,
    $$PledgesTableCreateCompanionBuilder,
    $$PledgesTableUpdateCompanionBuilder,
    (Pledge, BaseReferences<_$AppDatabase, $PledgesTable, Pledge>),
    Pledge,
    PrefetchHooks Function()> {
  $$PledgesTableTableManager(_$AppDatabase db, $PledgesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PledgesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PledgesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PledgesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> userAlias = const Value.absent(),
            Value<String> pledgeText = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int?> milestoneId = const Value.absent(),
          }) =>
              PledgesCompanion(
            id: id,
            userAlias: userAlias,
            pledgeText: pledgeText,
            createdAt: createdAt,
            milestoneId: milestoneId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> userAlias = const Value.absent(),
            required String pledgeText,
            Value<DateTime> createdAt = const Value.absent(),
            Value<int?> milestoneId = const Value.absent(),
          }) =>
              PledgesCompanion.insert(
            id: id,
            userAlias: userAlias,
            pledgeText: pledgeText,
            createdAt: createdAt,
            milestoneId: milestoneId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$PledgesTable, Pledge>(table),
                    BaseReferences<_$AppDatabase, $PledgesTable, Pledge>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PledgesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PledgesTable,
    Pledge,
    $$PledgesTableFilterComposer,
    $$PledgesTableOrderingComposer,
    $$PledgesTableAnnotationComposer,
    $$PledgesTableCreateCompanionBuilder,
    $$PledgesTableUpdateCompanionBuilder,
    (Pledge, BaseReferences<_$AppDatabase, $PledgesTable, Pledge>),
    Pledge,
    PrefetchHooks Function()>;
typedef $$ContentItemsTableCreateCompanionBuilder = ContentItemsCompanion
    Function({
  required String id,
  required String slug,
  required String titleHi,
  required String titleEn,
  required String type,
  required String lang,
  required int sizeBytes,
  Value<String?> localPath,
  Value<bool> downloaded,
  Value<String?> descriptionHi,
  Value<String?> descriptionEn,
  Value<int?> durationSeconds,
  Value<String?> thumbnailAsset,
  Value<String?> tagsJson,
  Value<DateTime> createdAt,
  Value<DateTime?> updatedAt,
  Value<int> rowid,
});
typedef $$ContentItemsTableUpdateCompanionBuilder = ContentItemsCompanion
    Function({
  Value<String> id,
  Value<String> slug,
  Value<String> titleHi,
  Value<String> titleEn,
  Value<String> type,
  Value<String> lang,
  Value<int> sizeBytes,
  Value<String?> localPath,
  Value<bool> downloaded,
  Value<String?> descriptionHi,
  Value<String?> descriptionEn,
  Value<int?> durationSeconds,
  Value<String?> thumbnailAsset,
  Value<String?> tagsJson,
  Value<DateTime> createdAt,
  Value<DateTime?> updatedAt,
  Value<int> rowid,
});

class $$ContentItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ContentItemsTable> {
  $$ContentItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get slug => $composableBuilder(
      column: $table.slug, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get titleHi => $composableBuilder(
      column: $table.titleHi, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get titleEn => $composableBuilder(
      column: $table.titleEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lang => $composableBuilder(
      column: $table.lang, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sizeBytes => $composableBuilder(
      column: $table.sizeBytes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get downloaded => $composableBuilder(
      column: $table.downloaded, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descriptionHi => $composableBuilder(
      column: $table.descriptionHi, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descriptionEn => $composableBuilder(
      column: $table.descriptionEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get thumbnailAsset => $composableBuilder(
      column: $table.thumbnailAsset,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tagsJson => $composableBuilder(
      column: $table.tagsJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$ContentItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ContentItemsTable> {
  $$ContentItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get slug => $composableBuilder(
      column: $table.slug, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get titleHi => $composableBuilder(
      column: $table.titleHi, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get titleEn => $composableBuilder(
      column: $table.titleEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lang => $composableBuilder(
      column: $table.lang, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
      column: $table.sizeBytes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get downloaded => $composableBuilder(
      column: $table.downloaded, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descriptionHi => $composableBuilder(
      column: $table.descriptionHi,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descriptionEn => $composableBuilder(
      column: $table.descriptionEn,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get thumbnailAsset => $composableBuilder(
      column: $table.thumbnailAsset,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tagsJson => $composableBuilder(
      column: $table.tagsJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$ContentItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContentItemsTable> {
  $$ContentItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get titleHi =>
      $composableBuilder(column: $table.titleHi, builder: (column) => column);

  GeneratedColumn<String> get titleEn =>
      $composableBuilder(column: $table.titleEn, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<bool> get downloaded => $composableBuilder(
      column: $table.downloaded, builder: (column) => column);

  GeneratedColumn<String> get descriptionHi => $composableBuilder(
      column: $table.descriptionHi, builder: (column) => column);

  GeneratedColumn<String> get descriptionEn => $composableBuilder(
      column: $table.descriptionEn, builder: (column) => column);

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds, builder: (column) => column);

  GeneratedColumn<String> get thumbnailAsset => $composableBuilder(
      column: $table.thumbnailAsset, builder: (column) => column);

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ContentItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ContentItemsTable,
    ContentItem,
    $$ContentItemsTableFilterComposer,
    $$ContentItemsTableOrderingComposer,
    $$ContentItemsTableAnnotationComposer,
    $$ContentItemsTableCreateCompanionBuilder,
    $$ContentItemsTableUpdateCompanionBuilder,
    (
      ContentItem,
      BaseReferences<_$AppDatabase, $ContentItemsTable, ContentItem>
    ),
    ContentItem,
    PrefetchHooks Function()> {
  $$ContentItemsTableTableManager(_$AppDatabase db, $ContentItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContentItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContentItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContentItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> slug = const Value.absent(),
            Value<String> titleHi = const Value.absent(),
            Value<String> titleEn = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String> lang = const Value.absent(),
            Value<int> sizeBytes = const Value.absent(),
            Value<String?> localPath = const Value.absent(),
            Value<bool> downloaded = const Value.absent(),
            Value<String?> descriptionHi = const Value.absent(),
            Value<String?> descriptionEn = const Value.absent(),
            Value<int?> durationSeconds = const Value.absent(),
            Value<String?> thumbnailAsset = const Value.absent(),
            Value<String?> tagsJson = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ContentItemsCompanion(
            id: id,
            slug: slug,
            titleHi: titleHi,
            titleEn: titleEn,
            type: type,
            lang: lang,
            sizeBytes: sizeBytes,
            localPath: localPath,
            downloaded: downloaded,
            descriptionHi: descriptionHi,
            descriptionEn: descriptionEn,
            durationSeconds: durationSeconds,
            thumbnailAsset: thumbnailAsset,
            tagsJson: tagsJson,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String slug,
            required String titleHi,
            required String titleEn,
            required String type,
            required String lang,
            required int sizeBytes,
            Value<String?> localPath = const Value.absent(),
            Value<bool> downloaded = const Value.absent(),
            Value<String?> descriptionHi = const Value.absent(),
            Value<String?> descriptionEn = const Value.absent(),
            Value<int?> durationSeconds = const Value.absent(),
            Value<String?> thumbnailAsset = const Value.absent(),
            Value<String?> tagsJson = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ContentItemsCompanion.insert(
            id: id,
            slug: slug,
            titleHi: titleHi,
            titleEn: titleEn,
            type: type,
            lang: lang,
            sizeBytes: sizeBytes,
            localPath: localPath,
            downloaded: downloaded,
            descriptionHi: descriptionHi,
            descriptionEn: descriptionEn,
            durationSeconds: durationSeconds,
            thumbnailAsset: thumbnailAsset,
            tagsJson: tagsJson,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ContentItemsTable, ContentItem>(table),
                    BaseReferences<_$AppDatabase, $ContentItemsTable,
                        ContentItem>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ContentItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ContentItemsTable,
    ContentItem,
    $$ContentItemsTableFilterComposer,
    $$ContentItemsTableOrderingComposer,
    $$ContentItemsTableAnnotationComposer,
    $$ContentItemsTableCreateCompanionBuilder,
    $$ContentItemsTableUpdateCompanionBuilder,
    (
      ContentItem,
      BaseReferences<_$AppDatabase, $ContentItemsTable, ContentItem>
    ),
    ContentItem,
    PrefetchHooks Function()>;
typedef $$JournalEntriesTableCreateCompanionBuilder = JournalEntriesCompanion
    Function({
  Value<int> id,
  Value<DateTime> createdAt,
  Value<int> mood,
  Value<String> title,
  Value<String> body,
  Value<String> tagsJson,
});
typedef $$JournalEntriesTableUpdateCompanionBuilder = JournalEntriesCompanion
    Function({
  Value<int> id,
  Value<DateTime> createdAt,
  Value<int> mood,
  Value<String> title,
  Value<String> body,
  Value<String> tagsJson,
});

class $$JournalEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get mood => $composableBuilder(
      column: $table.mood, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tagsJson => $composableBuilder(
      column: $table.tagsJson, builder: (column) => ColumnFilters(column));
}

class $$JournalEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get mood => $composableBuilder(
      column: $table.mood, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tagsJson => $composableBuilder(
      column: $table.tagsJson, builder: (column) => ColumnOrderings(column));
}

class $$JournalEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);
}

class $$JournalEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $JournalEntriesTable,
    JournalEntry,
    $$JournalEntriesTableFilterComposer,
    $$JournalEntriesTableOrderingComposer,
    $$JournalEntriesTableAnnotationComposer,
    $$JournalEntriesTableCreateCompanionBuilder,
    $$JournalEntriesTableUpdateCompanionBuilder,
    (
      JournalEntry,
      BaseReferences<_$AppDatabase, $JournalEntriesTable, JournalEntry>
    ),
    JournalEntry,
    PrefetchHooks Function()> {
  $$JournalEntriesTableTableManager(
      _$AppDatabase db, $JournalEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> mood = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> body = const Value.absent(),
            Value<String> tagsJson = const Value.absent(),
          }) =>
              JournalEntriesCompanion(
            id: id,
            createdAt: createdAt,
            mood: mood,
            title: title,
            body: body,
            tagsJson: tagsJson,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> mood = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> body = const Value.absent(),
            Value<String> tagsJson = const Value.absent(),
          }) =>
              JournalEntriesCompanion.insert(
            id: id,
            createdAt: createdAt,
            mood: mood,
            title: title,
            body: body,
            tagsJson: tagsJson,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$JournalEntriesTable, JournalEntry>(table),
                    BaseReferences<_$AppDatabase, $JournalEntriesTable,
                        JournalEntry>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$JournalEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $JournalEntriesTable,
    JournalEntry,
    $$JournalEntriesTableFilterComposer,
    $$JournalEntriesTableOrderingComposer,
    $$JournalEntriesTableAnnotationComposer,
    $$JournalEntriesTableCreateCompanionBuilder,
    $$JournalEntriesTableUpdateCompanionBuilder,
    (
      JournalEntry,
      BaseReferences<_$AppDatabase, $JournalEntriesTable, JournalEntry>
    ),
    JournalEntry,
    PrefetchHooks Function()>;
typedef $$ActionPlanItemsTableCreateCompanionBuilder = ActionPlanItemsCompanion
    Function({
  Value<int> id,
  Value<DateTime> createdAt,
  Value<String> title,
  Value<String?> detail,
  Value<String> kind,
  Value<String?> triggerText,
  Value<String?> responseText,
  Value<DateTime?> dueDate,
  Value<bool> isDone,
  Value<bool> fromClinician,
  Value<String?> clinicianName,
});
typedef $$ActionPlanItemsTableUpdateCompanionBuilder = ActionPlanItemsCompanion
    Function({
  Value<int> id,
  Value<DateTime> createdAt,
  Value<String> title,
  Value<String?> detail,
  Value<String> kind,
  Value<String?> triggerText,
  Value<String?> responseText,
  Value<DateTime?> dueDate,
  Value<bool> isDone,
  Value<bool> fromClinician,
  Value<String?> clinicianName,
});

class $$ActionPlanItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ActionPlanItemsTable> {
  $$ActionPlanItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get detail => $composableBuilder(
      column: $table.detail, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get triggerText => $composableBuilder(
      column: $table.triggerText, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get responseText => $composableBuilder(
      column: $table.responseText, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDone => $composableBuilder(
      column: $table.isDone, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get fromClinician => $composableBuilder(
      column: $table.fromClinician, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clinicianName => $composableBuilder(
      column: $table.clinicianName, builder: (column) => ColumnFilters(column));
}

class $$ActionPlanItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ActionPlanItemsTable> {
  $$ActionPlanItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get detail => $composableBuilder(
      column: $table.detail, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get triggerText => $composableBuilder(
      column: $table.triggerText, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get responseText => $composableBuilder(
      column: $table.responseText,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDone => $composableBuilder(
      column: $table.isDone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get fromClinician => $composableBuilder(
      column: $table.fromClinician,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clinicianName => $composableBuilder(
      column: $table.clinicianName,
      builder: (column) => ColumnOrderings(column));
}

class $$ActionPlanItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActionPlanItemsTable> {
  $$ActionPlanItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get detail =>
      $composableBuilder(column: $table.detail, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get triggerText => $composableBuilder(
      column: $table.triggerText, builder: (column) => column);

  GeneratedColumn<String> get responseText => $composableBuilder(
      column: $table.responseText, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<bool> get isDone =>
      $composableBuilder(column: $table.isDone, builder: (column) => column);

  GeneratedColumn<bool> get fromClinician => $composableBuilder(
      column: $table.fromClinician, builder: (column) => column);

  GeneratedColumn<String> get clinicianName => $composableBuilder(
      column: $table.clinicianName, builder: (column) => column);
}

class $$ActionPlanItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ActionPlanItemsTable,
    ActionPlanItem,
    $$ActionPlanItemsTableFilterComposer,
    $$ActionPlanItemsTableOrderingComposer,
    $$ActionPlanItemsTableAnnotationComposer,
    $$ActionPlanItemsTableCreateCompanionBuilder,
    $$ActionPlanItemsTableUpdateCompanionBuilder,
    (
      ActionPlanItem,
      BaseReferences<_$AppDatabase, $ActionPlanItemsTable, ActionPlanItem>
    ),
    ActionPlanItem,
    PrefetchHooks Function()> {
  $$ActionPlanItemsTableTableManager(
      _$AppDatabase db, $ActionPlanItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActionPlanItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActionPlanItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActionPlanItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> detail = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<String?> triggerText = const Value.absent(),
            Value<String?> responseText = const Value.absent(),
            Value<DateTime?> dueDate = const Value.absent(),
            Value<bool> isDone = const Value.absent(),
            Value<bool> fromClinician = const Value.absent(),
            Value<String?> clinicianName = const Value.absent(),
          }) =>
              ActionPlanItemsCompanion(
            id: id,
            createdAt: createdAt,
            title: title,
            detail: detail,
            kind: kind,
            triggerText: triggerText,
            responseText: responseText,
            dueDate: dueDate,
            isDone: isDone,
            fromClinician: fromClinician,
            clinicianName: clinicianName,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> detail = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<String?> triggerText = const Value.absent(),
            Value<String?> responseText = const Value.absent(),
            Value<DateTime?> dueDate = const Value.absent(),
            Value<bool> isDone = const Value.absent(),
            Value<bool> fromClinician = const Value.absent(),
            Value<String?> clinicianName = const Value.absent(),
          }) =>
              ActionPlanItemsCompanion.insert(
            id: id,
            createdAt: createdAt,
            title: title,
            detail: detail,
            kind: kind,
            triggerText: triggerText,
            responseText: responseText,
            dueDate: dueDate,
            isDone: isDone,
            fromClinician: fromClinician,
            clinicianName: clinicianName,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ActionPlanItemsTable, ActionPlanItem>(table),
                    BaseReferences<_$AppDatabase, $ActionPlanItemsTable,
                        ActionPlanItem>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ActionPlanItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ActionPlanItemsTable,
    ActionPlanItem,
    $$ActionPlanItemsTableFilterComposer,
    $$ActionPlanItemsTableOrderingComposer,
    $$ActionPlanItemsTableAnnotationComposer,
    $$ActionPlanItemsTableCreateCompanionBuilder,
    $$ActionPlanItemsTableUpdateCompanionBuilder,
    (
      ActionPlanItem,
      BaseReferences<_$AppDatabase, $ActionPlanItemsTable, ActionPlanItem>
    ),
    ActionPlanItem,
    PrefetchHooks Function()>;
typedef $$CopingCompletionsTableCreateCompanionBuilder
    = CopingCompletionsCompanion Function({
  Value<int> id,
  Value<DateTime> completedAt,
  required String exercise,
  Value<int> durationSeconds,
});
typedef $$CopingCompletionsTableUpdateCompanionBuilder
    = CopingCompletionsCompanion Function({
  Value<int> id,
  Value<DateTime> completedAt,
  Value<String> exercise,
  Value<int> durationSeconds,
});

class $$CopingCompletionsTableFilterComposer
    extends Composer<_$AppDatabase, $CopingCompletionsTable> {
  $$CopingCompletionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exercise => $composableBuilder(
      column: $table.exercise, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds,
      builder: (column) => ColumnFilters(column));
}

class $$CopingCompletionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CopingCompletionsTable> {
  $$CopingCompletionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exercise => $composableBuilder(
      column: $table.exercise, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds,
      builder: (column) => ColumnOrderings(column));
}

class $$CopingCompletionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CopingCompletionsTable> {
  $$CopingCompletionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => column);

  GeneratedColumn<String> get exercise =>
      $composableBuilder(column: $table.exercise, builder: (column) => column);

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds, builder: (column) => column);
}

class $$CopingCompletionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CopingCompletionsTable,
    CopingCompletion,
    $$CopingCompletionsTableFilterComposer,
    $$CopingCompletionsTableOrderingComposer,
    $$CopingCompletionsTableAnnotationComposer,
    $$CopingCompletionsTableCreateCompanionBuilder,
    $$CopingCompletionsTableUpdateCompanionBuilder,
    (
      CopingCompletion,
      BaseReferences<_$AppDatabase, $CopingCompletionsTable, CopingCompletion>
    ),
    CopingCompletion,
    PrefetchHooks Function()> {
  $$CopingCompletionsTableTableManager(
      _$AppDatabase db, $CopingCompletionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CopingCompletionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CopingCompletionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CopingCompletionsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> completedAt = const Value.absent(),
            Value<String> exercise = const Value.absent(),
            Value<int> durationSeconds = const Value.absent(),
          }) =>
              CopingCompletionsCompanion(
            id: id,
            completedAt: completedAt,
            exercise: exercise,
            durationSeconds: durationSeconds,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> completedAt = const Value.absent(),
            required String exercise,
            Value<int> durationSeconds = const Value.absent(),
          }) =>
              CopingCompletionsCompanion.insert(
            id: id,
            completedAt: completedAt,
            exercise: exercise,
            durationSeconds: durationSeconds,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CopingCompletionsTable, CopingCompletion>(
                        table),
                    BaseReferences<_$AppDatabase, $CopingCompletionsTable,
                        CopingCompletion>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CopingCompletionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CopingCompletionsTable,
    CopingCompletion,
    $$CopingCompletionsTableFilterComposer,
    $$CopingCompletionsTableOrderingComposer,
    $$CopingCompletionsTableAnnotationComposer,
    $$CopingCompletionsTableCreateCompanionBuilder,
    $$CopingCompletionsTableUpdateCompanionBuilder,
    (
      CopingCompletion,
      BaseReferences<_$AppDatabase, $CopingCompletionsTable, CopingCompletion>
    ),
    CopingCompletion,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserProfileTableTableManager get userProfile =>
      $$UserProfileTableTableManager(_db, _db.userProfile);
  $$StreaksTableTableManager get streaks =>
      $$StreaksTableTableManager(_db, _db.streaks);
  $$CravingLogsTableTableManager get cravingLogs =>
      $$CravingLogsTableTableManager(_db, _db.cravingLogs);
  $$NicotineLogsTableTableManager get nicotineLogs =>
      $$NicotineLogsTableTableManager(_db, _db.nicotineLogs);
  $$DailyTasksTableTableManager get dailyTasks =>
      $$DailyTasksTableTableManager(_db, _db.dailyTasks);
  $$AvatarStateTableTableManager get avatarState =>
      $$AvatarStateTableTableManager(_db, _db.avatarState);
  $$ChatSessionsTableTableManager get chatSessions =>
      $$ChatSessionsTableTableManager(_db, _db.chatSessions);
  $$ChatHistoryTableTableManager get chatHistory =>
      $$ChatHistoryTableTableManager(_db, _db.chatHistory);
  $$PledgesTableTableManager get pledges =>
      $$PledgesTableTableManager(_db, _db.pledges);
  $$ContentItemsTableTableManager get contentItems =>
      $$ContentItemsTableTableManager(_db, _db.contentItems);
  $$JournalEntriesTableTableManager get journalEntries =>
      $$JournalEntriesTableTableManager(_db, _db.journalEntries);
  $$ActionPlanItemsTableTableManager get actionPlanItems =>
      $$ActionPlanItemsTableTableManager(_db, _db.actionPlanItems);
  $$CopingCompletionsTableTableManager get copingCompletions =>
      $$CopingCompletionsTableTableManager(_db, _db.copingCompletions);
}
