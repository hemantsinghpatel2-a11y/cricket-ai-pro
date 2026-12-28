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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _battingHandMeta = const VerificationMeta(
    'battingHand',
  );
  @override
  late final GeneratedColumn<String> battingHand = GeneratedColumn<String>(
    'batting_hand',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bowlingArmMeta = const VerificationMeta(
    'bowlingArm',
  );
  @override
  late final GeneratedColumn<String> bowlingArm = GeneratedColumn<String>(
    'bowling_arm',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bowlingStyleMeta = const VerificationMeta(
    'bowlingStyle',
  );
  @override
  late final GeneratedColumn<String> bowlingStyle = GeneratedColumn<String>(
    'bowling_style',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _preferredBallTypeMeta = const VerificationMeta(
    'preferredBallType',
  );
  @override
  late final GeneratedColumn<String> preferredBallType =
      GeneratedColumn<String>(
        'preferred_ball_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _bodyMassKgMeta = const VerificationMeta(
    'bodyMassKg',
  );
  @override
  late final GeneratedColumn<double> bodyMassKg = GeneratedColumn<double>(
    'body_mass_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(72.0),
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('en'),
  );
  static const VerificationMeta _privacyModeMeta = const VerificationMeta(
    'privacyMode',
  );
  @override
  late final GeneratedColumn<String> privacyMode = GeneratedColumn<String>(
    'privacy_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ephemeral'),
  );
  static const VerificationMeta _subscriptionTierMeta = const VerificationMeta(
    'subscriptionTier',
  );
  @override
  late final GeneratedColumn<String> subscriptionTier = GeneratedColumn<String>(
    'subscription_tier',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('proSolo'),
  );
  static const VerificationMeta _streakCountMeta = const VerificationMeta(
    'streakCount',
  );
  @override
  late final GeneratedColumn<int> streakCount = GeneratedColumn<int>(
    'streak_count',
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
    role,
    battingHand,
    bowlingArm,
    bowlingStyle,
    preferredBallType,
    bodyMassKg,
    language,
    privacyMode,
    subscriptionTier,
    streakCount,
    createdAt,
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
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('batting_hand')) {
      context.handle(
        _battingHandMeta,
        battingHand.isAcceptableOrUnknown(
          data['batting_hand']!,
          _battingHandMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_battingHandMeta);
    }
    if (data.containsKey('bowling_arm')) {
      context.handle(
        _bowlingArmMeta,
        bowlingArm.isAcceptableOrUnknown(data['bowling_arm']!, _bowlingArmMeta),
      );
    } else if (isInserting) {
      context.missing(_bowlingArmMeta);
    }
    if (data.containsKey('bowling_style')) {
      context.handle(
        _bowlingStyleMeta,
        bowlingStyle.isAcceptableOrUnknown(
          data['bowling_style']!,
          _bowlingStyleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bowlingStyleMeta);
    }
    if (data.containsKey('preferred_ball_type')) {
      context.handle(
        _preferredBallTypeMeta,
        preferredBallType.isAcceptableOrUnknown(
          data['preferred_ball_type']!,
          _preferredBallTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_preferredBallTypeMeta);
    }
    if (data.containsKey('body_mass_kg')) {
      context.handle(
        _bodyMassKgMeta,
        bodyMassKg.isAcceptableOrUnknown(
          data['body_mass_kg']!,
          _bodyMassKgMeta,
        ),
      );
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    }
    if (data.containsKey('privacy_mode')) {
      context.handle(
        _privacyModeMeta,
        privacyMode.isAcceptableOrUnknown(
          data['privacy_mode']!,
          _privacyModeMeta,
        ),
      );
    }
    if (data.containsKey('subscription_tier')) {
      context.handle(
        _subscriptionTierMeta,
        subscriptionTier.isAcceptableOrUnknown(
          data['subscription_tier']!,
          _subscriptionTierMeta,
        ),
      );
    }
    if (data.containsKey('streak_count')) {
      context.handle(
        _streakCountMeta,
        streakCount.isAcceptableOrUnknown(
          data['streak_count']!,
          _streakCountMeta,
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
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      battingHand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batting_hand'],
      )!,
      bowlingArm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bowling_arm'],
      )!,
      bowlingStyle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bowling_style'],
      )!,
      preferredBallType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_ball_type'],
      )!,
      bodyMassKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}body_mass_kg'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      privacyMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}privacy_mode'],
      )!,
      subscriptionTier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subscription_tier'],
      )!,
      streakCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}streak_count'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final String id;
  final String name;
  final String role;
  final String battingHand;
  final String bowlingArm;
  final String bowlingStyle;
  final String preferredBallType;
  final double bodyMassKg;
  final String language;
  final String privacyMode;
  final String subscriptionTier;
  final int streakCount;
  final DateTime createdAt;
  const User({
    required this.id,
    required this.name,
    required this.role,
    required this.battingHand,
    required this.bowlingArm,
    required this.bowlingStyle,
    required this.preferredBallType,
    required this.bodyMassKg,
    required this.language,
    required this.privacyMode,
    required this.subscriptionTier,
    required this.streakCount,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['role'] = Variable<String>(role);
    map['batting_hand'] = Variable<String>(battingHand);
    map['bowling_arm'] = Variable<String>(bowlingArm);
    map['bowling_style'] = Variable<String>(bowlingStyle);
    map['preferred_ball_type'] = Variable<String>(preferredBallType);
    map['body_mass_kg'] = Variable<double>(bodyMassKg);
    map['language'] = Variable<String>(language);
    map['privacy_mode'] = Variable<String>(privacyMode);
    map['subscription_tier'] = Variable<String>(subscriptionTier);
    map['streak_count'] = Variable<int>(streakCount);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      name: Value(name),
      role: Value(role),
      battingHand: Value(battingHand),
      bowlingArm: Value(bowlingArm),
      bowlingStyle: Value(bowlingStyle),
      preferredBallType: Value(preferredBallType),
      bodyMassKg: Value(bodyMassKg),
      language: Value(language),
      privacyMode: Value(privacyMode),
      subscriptionTier: Value(subscriptionTier),
      streakCount: Value(streakCount),
      createdAt: Value(createdAt),
    );
  }

  factory User.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      role: serializer.fromJson<String>(json['role']),
      battingHand: serializer.fromJson<String>(json['battingHand']),
      bowlingArm: serializer.fromJson<String>(json['bowlingArm']),
      bowlingStyle: serializer.fromJson<String>(json['bowlingStyle']),
      preferredBallType: serializer.fromJson<String>(json['preferredBallType']),
      bodyMassKg: serializer.fromJson<double>(json['bodyMassKg']),
      language: serializer.fromJson<String>(json['language']),
      privacyMode: serializer.fromJson<String>(json['privacyMode']),
      subscriptionTier: serializer.fromJson<String>(json['subscriptionTier']),
      streakCount: serializer.fromJson<int>(json['streakCount']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'role': serializer.toJson<String>(role),
      'battingHand': serializer.toJson<String>(battingHand),
      'bowlingArm': serializer.toJson<String>(bowlingArm),
      'bowlingStyle': serializer.toJson<String>(bowlingStyle),
      'preferredBallType': serializer.toJson<String>(preferredBallType),
      'bodyMassKg': serializer.toJson<double>(bodyMassKg),
      'language': serializer.toJson<String>(language),
      'privacyMode': serializer.toJson<String>(privacyMode),
      'subscriptionTier': serializer.toJson<String>(subscriptionTier),
      'streakCount': serializer.toJson<int>(streakCount),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? role,
    String? battingHand,
    String? bowlingArm,
    String? bowlingStyle,
    String? preferredBallType,
    double? bodyMassKg,
    String? language,
    String? privacyMode,
    String? subscriptionTier,
    int? streakCount,
    DateTime? createdAt,
  }) => User(
    id: id ?? this.id,
    name: name ?? this.name,
    role: role ?? this.role,
    battingHand: battingHand ?? this.battingHand,
    bowlingArm: bowlingArm ?? this.bowlingArm,
    bowlingStyle: bowlingStyle ?? this.bowlingStyle,
    preferredBallType: preferredBallType ?? this.preferredBallType,
    bodyMassKg: bodyMassKg ?? this.bodyMassKg,
    language: language ?? this.language,
    privacyMode: privacyMode ?? this.privacyMode,
    subscriptionTier: subscriptionTier ?? this.subscriptionTier,
    streakCount: streakCount ?? this.streakCount,
    createdAt: createdAt ?? this.createdAt,
  );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      role: data.role.present ? data.role.value : this.role,
      battingHand: data.battingHand.present
          ? data.battingHand.value
          : this.battingHand,
      bowlingArm: data.bowlingArm.present
          ? data.bowlingArm.value
          : this.bowlingArm,
      bowlingStyle: data.bowlingStyle.present
          ? data.bowlingStyle.value
          : this.bowlingStyle,
      preferredBallType: data.preferredBallType.present
          ? data.preferredBallType.value
          : this.preferredBallType,
      bodyMassKg: data.bodyMassKg.present
          ? data.bodyMassKg.value
          : this.bodyMassKg,
      language: data.language.present ? data.language.value : this.language,
      privacyMode: data.privacyMode.present
          ? data.privacyMode.value
          : this.privacyMode,
      subscriptionTier: data.subscriptionTier.present
          ? data.subscriptionTier.value
          : this.subscriptionTier,
      streakCount: data.streakCount.present
          ? data.streakCount.value
          : this.streakCount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('battingHand: $battingHand, ')
          ..write('bowlingArm: $bowlingArm, ')
          ..write('bowlingStyle: $bowlingStyle, ')
          ..write('preferredBallType: $preferredBallType, ')
          ..write('bodyMassKg: $bodyMassKg, ')
          ..write('language: $language, ')
          ..write('privacyMode: $privacyMode, ')
          ..write('subscriptionTier: $subscriptionTier, ')
          ..write('streakCount: $streakCount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    role,
    battingHand,
    bowlingArm,
    bowlingStyle,
    preferredBallType,
    bodyMassKg,
    language,
    privacyMode,
    subscriptionTier,
    streakCount,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.name == this.name &&
          other.role == this.role &&
          other.battingHand == this.battingHand &&
          other.bowlingArm == this.bowlingArm &&
          other.bowlingStyle == this.bowlingStyle &&
          other.preferredBallType == this.preferredBallType &&
          other.bodyMassKg == this.bodyMassKg &&
          other.language == this.language &&
          other.privacyMode == this.privacyMode &&
          other.subscriptionTier == this.subscriptionTier &&
          other.streakCount == this.streakCount &&
          other.createdAt == this.createdAt);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> role;
  final Value<String> battingHand;
  final Value<String> bowlingArm;
  final Value<String> bowlingStyle;
  final Value<String> preferredBallType;
  final Value<double> bodyMassKg;
  final Value<String> language;
  final Value<String> privacyMode;
  final Value<String> subscriptionTier;
  final Value<int> streakCount;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.role = const Value.absent(),
    this.battingHand = const Value.absent(),
    this.bowlingArm = const Value.absent(),
    this.bowlingStyle = const Value.absent(),
    this.preferredBallType = const Value.absent(),
    this.bodyMassKg = const Value.absent(),
    this.language = const Value.absent(),
    this.privacyMode = const Value.absent(),
    this.subscriptionTier = const Value.absent(),
    this.streakCount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersCompanion.insert({
    required String id,
    required String name,
    required String role,
    required String battingHand,
    required String bowlingArm,
    required String bowlingStyle,
    required String preferredBallType,
    this.bodyMassKg = const Value.absent(),
    this.language = const Value.absent(),
    this.privacyMode = const Value.absent(),
    this.subscriptionTier = const Value.absent(),
    this.streakCount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       role = Value(role),
       battingHand = Value(battingHand),
       bowlingArm = Value(bowlingArm),
       bowlingStyle = Value(bowlingStyle),
       preferredBallType = Value(preferredBallType);
  static Insertable<User> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? role,
    Expression<String>? battingHand,
    Expression<String>? bowlingArm,
    Expression<String>? bowlingStyle,
    Expression<String>? preferredBallType,
    Expression<double>? bodyMassKg,
    Expression<String>? language,
    Expression<String>? privacyMode,
    Expression<String>? subscriptionTier,
    Expression<int>? streakCount,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (role != null) 'role': role,
      if (battingHand != null) 'batting_hand': battingHand,
      if (bowlingArm != null) 'bowling_arm': bowlingArm,
      if (bowlingStyle != null) 'bowling_style': bowlingStyle,
      if (preferredBallType != null) 'preferred_ball_type': preferredBallType,
      if (bodyMassKg != null) 'body_mass_kg': bodyMassKg,
      if (language != null) 'language': language,
      if (privacyMode != null) 'privacy_mode': privacyMode,
      if (subscriptionTier != null) 'subscription_tier': subscriptionTier,
      if (streakCount != null) 'streak_count': streakCount,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? role,
    Value<String>? battingHand,
    Value<String>? bowlingArm,
    Value<String>? bowlingStyle,
    Value<String>? preferredBallType,
    Value<double>? bodyMassKg,
    Value<String>? language,
    Value<String>? privacyMode,
    Value<String>? subscriptionTier,
    Value<int>? streakCount,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      battingHand: battingHand ?? this.battingHand,
      bowlingArm: bowlingArm ?? this.bowlingArm,
      bowlingStyle: bowlingStyle ?? this.bowlingStyle,
      preferredBallType: preferredBallType ?? this.preferredBallType,
      bodyMassKg: bodyMassKg ?? this.bodyMassKg,
      language: language ?? this.language,
      privacyMode: privacyMode ?? this.privacyMode,
      subscriptionTier: subscriptionTier ?? this.subscriptionTier,
      streakCount: streakCount ?? this.streakCount,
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
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (battingHand.present) {
      map['batting_hand'] = Variable<String>(battingHand.value);
    }
    if (bowlingArm.present) {
      map['bowling_arm'] = Variable<String>(bowlingArm.value);
    }
    if (bowlingStyle.present) {
      map['bowling_style'] = Variable<String>(bowlingStyle.value);
    }
    if (preferredBallType.present) {
      map['preferred_ball_type'] = Variable<String>(preferredBallType.value);
    }
    if (bodyMassKg.present) {
      map['body_mass_kg'] = Variable<double>(bodyMassKg.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (privacyMode.present) {
      map['privacy_mode'] = Variable<String>(privacyMode.value);
    }
    if (subscriptionTier.present) {
      map['subscription_tier'] = Variable<String>(subscriptionTier.value);
    }
    if (streakCount.present) {
      map['streak_count'] = Variable<int>(streakCount.value);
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
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('battingHand: $battingHand, ')
          ..write('bowlingArm: $bowlingArm, ')
          ..write('bowlingStyle: $bowlingStyle, ')
          ..write('preferredBallType: $preferredBallType, ')
          ..write('bodyMassKg: $bodyMassKg, ')
          ..write('language: $language, ')
          ..write('privacyMode: $privacyMode, ')
          ..write('subscriptionTier: $subscriptionTier, ')
          ..write('streakCount: $streakCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionsTable extends Sessions with TableInfo<$SessionsTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _academyIdMeta = const VerificationMeta(
    'academyId',
  );
  @override
  late final GeneratedColumn<String> academyId = GeneratedColumn<String>(
    'academy_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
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
  static const VerificationMeta _feedTypeMeta = const VerificationMeta(
    'feedType',
  );
  @override
  late final GeneratedColumn<String> feedType = GeneratedColumn<String>(
    'feed_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ballTypeMeta = const VerificationMeta(
    'ballType',
  );
  @override
  late final GeneratedColumn<String> ballType = GeneratedColumn<String>(
    'ball_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fpsMeta = const VerificationMeta('fps');
  @override
  late final GeneratedColumn<int> fps = GeneratedColumn<int>(
    'fps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(120),
  );
  static const VerificationMeta _tripodHeightMMeta = const VerificationMeta(
    'tripodHeightM',
  );
  @override
  late final GeneratedColumn<double> tripodHeightM = GeneratedColumn<double>(
    'tripod_height_m',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.5),
  );
  static const VerificationMeta _tripodDistMMeta = const VerificationMeta(
    'tripodDistM',
  );
  @override
  late final GeneratedColumn<double> tripodDistM = GeneratedColumn<double>(
    'tripod_dist_m',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(5.0),
  );
  static const VerificationMeta _homographyMatrixJsonMeta =
      const VerificationMeta('homographyMatrixJson');
  @override
  late final GeneratedColumn<String> homographyMatrixJson =
      GeneratedColumn<String>(
        'homography_matrix_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    academyId,
    mode,
    feedType,
    ballType,
    fps,
    tripodHeightM,
    tripodDistM,
    homographyMatrixJson,
    startedAt,
    endedAt,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Session> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('academy_id')) {
      context.handle(
        _academyIdMeta,
        academyId.isAcceptableOrUnknown(data['academy_id']!, _academyIdMeta),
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
    if (data.containsKey('feed_type')) {
      context.handle(
        _feedTypeMeta,
        feedType.isAcceptableOrUnknown(data['feed_type']!, _feedTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_feedTypeMeta);
    }
    if (data.containsKey('ball_type')) {
      context.handle(
        _ballTypeMeta,
        ballType.isAcceptableOrUnknown(data['ball_type']!, _ballTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_ballTypeMeta);
    }
    if (data.containsKey('fps')) {
      context.handle(
        _fpsMeta,
        fps.isAcceptableOrUnknown(data['fps']!, _fpsMeta),
      );
    }
    if (data.containsKey('tripod_height_m')) {
      context.handle(
        _tripodHeightMMeta,
        tripodHeightM.isAcceptableOrUnknown(
          data['tripod_height_m']!,
          _tripodHeightMMeta,
        ),
      );
    }
    if (data.containsKey('tripod_dist_m')) {
      context.handle(
        _tripodDistMMeta,
        tripodDistM.isAcceptableOrUnknown(
          data['tripod_dist_m']!,
          _tripodDistMMeta,
        ),
      );
    }
    if (data.containsKey('homography_matrix_json')) {
      context.handle(
        _homographyMatrixJsonMeta,
        homographyMatrixJson.isAcceptableOrUnknown(
          data['homography_matrix_json']!,
          _homographyMatrixJsonMeta,
        ),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      academyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}academy_id'],
      ),
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      feedType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feed_type'],
      )!,
      ballType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ball_type'],
      )!,
      fps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fps'],
      )!,
      tripodHeightM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tripod_height_m'],
      )!,
      tripodDistM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tripod_dist_m'],
      )!,
      homographyMatrixJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}homography_matrix_json'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class Session extends DataClass implements Insertable<Session> {
  final String id;
  final String userId;
  final String? academyId;
  final String mode;
  final String feedType;
  final String ballType;
  final int fps;
  final double tripodHeightM;
  final double tripodDistM;
  final String homographyMatrixJson;
  final DateTime startedAt;
  final DateTime? endedAt;
  final DateTime? syncedAt;
  const Session({
    required this.id,
    required this.userId,
    this.academyId,
    required this.mode,
    required this.feedType,
    required this.ballType,
    required this.fps,
    required this.tripodHeightM,
    required this.tripodDistM,
    required this.homographyMatrixJson,
    required this.startedAt,
    this.endedAt,
    this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || academyId != null) {
      map['academy_id'] = Variable<String>(academyId);
    }
    map['mode'] = Variable<String>(mode);
    map['feed_type'] = Variable<String>(feedType);
    map['ball_type'] = Variable<String>(ballType);
    map['fps'] = Variable<int>(fps);
    map['tripod_height_m'] = Variable<double>(tripodHeightM);
    map['tripod_dist_m'] = Variable<double>(tripodDistM);
    map['homography_matrix_json'] = Variable<String>(homographyMatrixJson);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      id: Value(id),
      userId: Value(userId),
      academyId: academyId == null && nullToAbsent
          ? const Value.absent()
          : Value(academyId),
      mode: Value(mode),
      feedType: Value(feedType),
      ballType: Value(ballType),
      fps: Value(fps),
      tripodHeightM: Value(tripodHeightM),
      tripodDistM: Value(tripodDistM),
      homographyMatrixJson: Value(homographyMatrixJson),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
    );
  }

  factory Session.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      academyId: serializer.fromJson<String?>(json['academyId']),
      mode: serializer.fromJson<String>(json['mode']),
      feedType: serializer.fromJson<String>(json['feedType']),
      ballType: serializer.fromJson<String>(json['ballType']),
      fps: serializer.fromJson<int>(json['fps']),
      tripodHeightM: serializer.fromJson<double>(json['tripodHeightM']),
      tripodDistM: serializer.fromJson<double>(json['tripodDistM']),
      homographyMatrixJson: serializer.fromJson<String>(
        json['homographyMatrixJson'],
      ),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'academyId': serializer.toJson<String?>(academyId),
      'mode': serializer.toJson<String>(mode),
      'feedType': serializer.toJson<String>(feedType),
      'ballType': serializer.toJson<String>(ballType),
      'fps': serializer.toJson<int>(fps),
      'tripodHeightM': serializer.toJson<double>(tripodHeightM),
      'tripodDistM': serializer.toJson<double>(tripodDistM),
      'homographyMatrixJson': serializer.toJson<String>(homographyMatrixJson),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
    };
  }

  Session copyWith({
    String? id,
    String? userId,
    Value<String?> academyId = const Value.absent(),
    String? mode,
    String? feedType,
    String? ballType,
    int? fps,
    double? tripodHeightM,
    double? tripodDistM,
    String? homographyMatrixJson,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    Value<DateTime?> syncedAt = const Value.absent(),
  }) => Session(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    academyId: academyId.present ? academyId.value : this.academyId,
    mode: mode ?? this.mode,
    feedType: feedType ?? this.feedType,
    ballType: ballType ?? this.ballType,
    fps: fps ?? this.fps,
    tripodHeightM: tripodHeightM ?? this.tripodHeightM,
    tripodDistM: tripodDistM ?? this.tripodDistM,
    homographyMatrixJson: homographyMatrixJson ?? this.homographyMatrixJson,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
  );
  Session copyWithCompanion(SessionsCompanion data) {
    return Session(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      academyId: data.academyId.present ? data.academyId.value : this.academyId,
      mode: data.mode.present ? data.mode.value : this.mode,
      feedType: data.feedType.present ? data.feedType.value : this.feedType,
      ballType: data.ballType.present ? data.ballType.value : this.ballType,
      fps: data.fps.present ? data.fps.value : this.fps,
      tripodHeightM: data.tripodHeightM.present
          ? data.tripodHeightM.value
          : this.tripodHeightM,
      tripodDistM: data.tripodDistM.present
          ? data.tripodDistM.value
          : this.tripodDistM,
      homographyMatrixJson: data.homographyMatrixJson.present
          ? data.homographyMatrixJson.value
          : this.homographyMatrixJson,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('academyId: $academyId, ')
          ..write('mode: $mode, ')
          ..write('feedType: $feedType, ')
          ..write('ballType: $ballType, ')
          ..write('fps: $fps, ')
          ..write('tripodHeightM: $tripodHeightM, ')
          ..write('tripodDistM: $tripodDistM, ')
          ..write('homographyMatrixJson: $homographyMatrixJson, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    academyId,
    mode,
    feedType,
    ballType,
    fps,
    tripodHeightM,
    tripodDistM,
    homographyMatrixJson,
    startedAt,
    endedAt,
    syncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.academyId == this.academyId &&
          other.mode == this.mode &&
          other.feedType == this.feedType &&
          other.ballType == this.ballType &&
          other.fps == this.fps &&
          other.tripodHeightM == this.tripodHeightM &&
          other.tripodDistM == this.tripodDistM &&
          other.homographyMatrixJson == this.homographyMatrixJson &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.syncedAt == this.syncedAt);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String?> academyId;
  final Value<String> mode;
  final Value<String> feedType;
  final Value<String> ballType;
  final Value<int> fps;
  final Value<double> tripodHeightM;
  final Value<double> tripodDistM;
  final Value<String> homographyMatrixJson;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<DateTime?> syncedAt;
  final Value<int> rowid;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.academyId = const Value.absent(),
    this.mode = const Value.absent(),
    this.feedType = const Value.absent(),
    this.ballType = const Value.absent(),
    this.fps = const Value.absent(),
    this.tripodHeightM = const Value.absent(),
    this.tripodDistM = const Value.absent(),
    this.homographyMatrixJson = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionsCompanion.insert({
    required String id,
    required String userId,
    this.academyId = const Value.absent(),
    required String mode,
    required String feedType,
    required String ballType,
    this.fps = const Value.absent(),
    this.tripodHeightM = const Value.absent(),
    this.tripodDistM = const Value.absent(),
    this.homographyMatrixJson = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       mode = Value(mode),
       feedType = Value(feedType),
       ballType = Value(ballType);
  static Insertable<Session> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? academyId,
    Expression<String>? mode,
    Expression<String>? feedType,
    Expression<String>? ballType,
    Expression<int>? fps,
    Expression<double>? tripodHeightM,
    Expression<double>? tripodDistM,
    Expression<String>? homographyMatrixJson,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (academyId != null) 'academy_id': academyId,
      if (mode != null) 'mode': mode,
      if (feedType != null) 'feed_type': feedType,
      if (ballType != null) 'ball_type': ballType,
      if (fps != null) 'fps': fps,
      if (tripodHeightM != null) 'tripod_height_m': tripodHeightM,
      if (tripodDistM != null) 'tripod_dist_m': tripodDistM,
      if (homographyMatrixJson != null)
        'homography_matrix_json': homographyMatrixJson,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String?>? academyId,
    Value<String>? mode,
    Value<String>? feedType,
    Value<String>? ballType,
    Value<int>? fps,
    Value<double>? tripodHeightM,
    Value<double>? tripodDistM,
    Value<String>? homographyMatrixJson,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<DateTime?>? syncedAt,
    Value<int>? rowid,
  }) {
    return SessionsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      academyId: academyId ?? this.academyId,
      mode: mode ?? this.mode,
      feedType: feedType ?? this.feedType,
      ballType: ballType ?? this.ballType,
      fps: fps ?? this.fps,
      tripodHeightM: tripodHeightM ?? this.tripodHeightM,
      tripodDistM: tripodDistM ?? this.tripodDistM,
      homographyMatrixJson: homographyMatrixJson ?? this.homographyMatrixJson,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (academyId.present) {
      map['academy_id'] = Variable<String>(academyId.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (feedType.present) {
      map['feed_type'] = Variable<String>(feedType.value);
    }
    if (ballType.present) {
      map['ball_type'] = Variable<String>(ballType.value);
    }
    if (fps.present) {
      map['fps'] = Variable<int>(fps.value);
    }
    if (tripodHeightM.present) {
      map['tripod_height_m'] = Variable<double>(tripodHeightM.value);
    }
    if (tripodDistM.present) {
      map['tripod_dist_m'] = Variable<double>(tripodDistM.value);
    }
    if (homographyMatrixJson.present) {
      map['homography_matrix_json'] = Variable<String>(
        homographyMatrixJson.value,
      );
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('academyId: $academyId, ')
          ..write('mode: $mode, ')
          ..write('feedType: $feedType, ')
          ..write('ballType: $ballType, ')
          ..write('fps: $fps, ')
          ..write('tripodHeightM: $tripodHeightM, ')
          ..write('tripodDistM: $tripodDistM, ')
          ..write('homographyMatrixJson: $homographyMatrixJson, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DeliveriesTable extends Deliveries
    with TableInfo<$DeliveriesTable, Delivery> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeliveriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id)',
    ),
  );
  static const VerificationMeta _bowlerIdMeta = const VerificationMeta(
    'bowlerId',
  );
  @override
  late final GeneratedColumn<String> bowlerId = GeneratedColumn<String>(
    'bowler_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batterIdMeta = const VerificationMeta(
    'batterId',
  );
  @override
  late final GeneratedColumn<String> batterId = GeneratedColumn<String>(
    'batter_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clipPathMeta = const VerificationMeta(
    'clipPath',
  );
  @override
  late final GeneratedColumn<String> clipPath = GeneratedColumn<String>(
    'clip_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3000),
  );
  static const VerificationMeta _speedKphMeta = const VerificationMeta(
    'speedKph',
  );
  @override
  late final GeneratedColumn<double> speedKph = GeneratedColumn<double>(
    'speed_kph',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _swingDegMeta = const VerificationMeta(
    'swingDeg',
  );
  @override
  late final GeneratedColumn<double> swingDeg = GeneratedColumn<double>(
    'swing_deg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _spinDegMeta = const VerificationMeta(
    'spinDeg',
  );
  @override
  late final GeneratedColumn<double> spinDeg = GeneratedColumn<double>(
    'spin_deg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _spinRpmMeta = const VerificationMeta(
    'spinRpm',
  );
  @override
  late final GeneratedColumn<double> spinRpm = GeneratedColumn<double>(
    'spin_rpm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _releaseXMeta = const VerificationMeta(
    'releaseX',
  );
  @override
  late final GeneratedColumn<double> releaseX = GeneratedColumn<double>(
    'release_x',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _releaseYMeta = const VerificationMeta(
    'releaseY',
  );
  @override
  late final GeneratedColumn<double> releaseY = GeneratedColumn<double>(
    'release_y',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _releaseZMeta = const VerificationMeta(
    'releaseZ',
  );
  @override
  late final GeneratedColumn<double> releaseZ = GeneratedColumn<double>(
    'release_z',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bounceXMeta = const VerificationMeta(
    'bounceX',
  );
  @override
  late final GeneratedColumn<double> bounceX = GeneratedColumn<double>(
    'bounce_x',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bounceYMeta = const VerificationMeta(
    'bounceY',
  );
  @override
  late final GeneratedColumn<double> bounceY = GeneratedColumn<double>(
    'bounce_y',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stumpXMeta = const VerificationMeta('stumpX');
  @override
  late final GeneratedColumn<double> stumpX = GeneratedColumn<double>(
    'stump_x',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stumpYMeta = const VerificationMeta('stumpY');
  @override
  late final GeneratedColumn<double> stumpY = GeneratedColumn<double>(
    'stump_y',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trajectory3dJsonMeta = const VerificationMeta(
    'trajectory3dJson',
  );
  @override
  late final GeneratedColumn<String> trajectory3dJson = GeneratedColumn<String>(
    'trajectory3d_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _drsPitchingMeta = const VerificationMeta(
    'drsPitching',
  );
  @override
  late final GeneratedColumn<String> drsPitching = GeneratedColumn<String>(
    'drs_pitching',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('IN LINE'),
  );
  static const VerificationMeta _drsImpactMeta = const VerificationMeta(
    'drsImpact',
  );
  @override
  late final GeneratedColumn<String> drsImpact = GeneratedColumn<String>(
    'drs_impact',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('IN LINE'),
  );
  static const VerificationMeta _drsWicketsMeta = const VerificationMeta(
    'drsWickets',
  );
  @override
  late final GeneratedColumn<String> drsWickets = GeneratedColumn<String>(
    'drs_wickets',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('HITTING'),
  );
  static const VerificationMeta _shotTypeMeta = const VerificationMeta(
    'shotType',
  );
  @override
  late final GeneratedColumn<String> shotType = GeneratedColumn<String>(
    'shot_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Cover Drive'),
  );
  static const VerificationMeta _shotOutcomeMeta = const VerificationMeta(
    'shotOutcome',
  );
  @override
  late final GeneratedColumn<String> shotOutcome = GeneratedColumn<String>(
    'shot_outcome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('4'),
  );
  static const VerificationMeta _wagonAngleDegMeta = const VerificationMeta(
    'wagonAngleDeg',
  );
  @override
  late final GeneratedColumn<double> wagonAngleDeg = GeneratedColumn<double>(
    'wagon_angle_deg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(40.0),
  );
  static const VerificationMeta _wagonDistPctMeta = const VerificationMeta(
    'wagonDistPct',
  );
  @override
  late final GeneratedColumn<double> wagonDistPct = GeneratedColumn<double>(
    'wagon_dist_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.75),
  );
  static const VerificationMeta _loftTypeMeta = const VerificationMeta(
    'loftType',
  );
  @override
  late final GeneratedColumn<String> loftType = GeneratedColumn<String>(
    'loft_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ground'),
  );
  static const VerificationMeta _footworkTypeMeta = const VerificationMeta(
    'footworkType',
  );
  @override
  late final GeneratedColumn<String> footworkType = GeneratedColumn<String>(
    'footwork_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('frontFoot'),
  );
  static const VerificationMeta _shotIntentMeta = const VerificationMeta(
    'shotIntent',
  );
  @override
  late final GeneratedColumn<String> shotIntent = GeneratedColumn<String>(
    'shot_intent',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('attacking'),
  );
  static const VerificationMeta _contactQualityMeta = const VerificationMeta(
    'contactQuality',
  );
  @override
  late final GeneratedColumn<String> contactQuality = GeneratedColumn<String>(
    'contact_quality',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('middled'),
  );
  static const VerificationMeta _confidenceScoreMeta = const VerificationMeta(
    'confidenceScore',
  );
  @override
  late final GeneratedColumn<double> confidenceScore = GeneratedColumn<double>(
    'confidence_score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.92),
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
    sessionId,
    bowlerId,
    batterId,
    clipPath,
    durationMs,
    speedKph,
    swingDeg,
    spinDeg,
    spinRpm,
    releaseX,
    releaseY,
    releaseZ,
    bounceX,
    bounceY,
    stumpX,
    stumpY,
    trajectory3dJson,
    drsPitching,
    drsImpact,
    drsWickets,
    shotType,
    shotOutcome,
    wagonAngleDeg,
    wagonDistPct,
    loftType,
    footworkType,
    shotIntent,
    contactQuality,
    confidenceScore,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'deliveries';
  @override
  VerificationContext validateIntegrity(
    Insertable<Delivery> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('bowler_id')) {
      context.handle(
        _bowlerIdMeta,
        bowlerId.isAcceptableOrUnknown(data['bowler_id']!, _bowlerIdMeta),
      );
    }
    if (data.containsKey('batter_id')) {
      context.handle(
        _batterIdMeta,
        batterId.isAcceptableOrUnknown(data['batter_id']!, _batterIdMeta),
      );
    }
    if (data.containsKey('clip_path')) {
      context.handle(
        _clipPathMeta,
        clipPath.isAcceptableOrUnknown(data['clip_path']!, _clipPathMeta),
      );
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('speed_kph')) {
      context.handle(
        _speedKphMeta,
        speedKph.isAcceptableOrUnknown(data['speed_kph']!, _speedKphMeta),
      );
    } else if (isInserting) {
      context.missing(_speedKphMeta);
    }
    if (data.containsKey('swing_deg')) {
      context.handle(
        _swingDegMeta,
        swingDeg.isAcceptableOrUnknown(data['swing_deg']!, _swingDegMeta),
      );
    }
    if (data.containsKey('spin_deg')) {
      context.handle(
        _spinDegMeta,
        spinDeg.isAcceptableOrUnknown(data['spin_deg']!, _spinDegMeta),
      );
    }
    if (data.containsKey('spin_rpm')) {
      context.handle(
        _spinRpmMeta,
        spinRpm.isAcceptableOrUnknown(data['spin_rpm']!, _spinRpmMeta),
      );
    }
    if (data.containsKey('release_x')) {
      context.handle(
        _releaseXMeta,
        releaseX.isAcceptableOrUnknown(data['release_x']!, _releaseXMeta),
      );
    } else if (isInserting) {
      context.missing(_releaseXMeta);
    }
    if (data.containsKey('release_y')) {
      context.handle(
        _releaseYMeta,
        releaseY.isAcceptableOrUnknown(data['release_y']!, _releaseYMeta),
      );
    } else if (isInserting) {
      context.missing(_releaseYMeta);
    }
    if (data.containsKey('release_z')) {
      context.handle(
        _releaseZMeta,
        releaseZ.isAcceptableOrUnknown(data['release_z']!, _releaseZMeta),
      );
    } else if (isInserting) {
      context.missing(_releaseZMeta);
    }
    if (data.containsKey('bounce_x')) {
      context.handle(
        _bounceXMeta,
        bounceX.isAcceptableOrUnknown(data['bounce_x']!, _bounceXMeta),
      );
    } else if (isInserting) {
      context.missing(_bounceXMeta);
    }
    if (data.containsKey('bounce_y')) {
      context.handle(
        _bounceYMeta,
        bounceY.isAcceptableOrUnknown(data['bounce_y']!, _bounceYMeta),
      );
    } else if (isInserting) {
      context.missing(_bounceYMeta);
    }
    if (data.containsKey('stump_x')) {
      context.handle(
        _stumpXMeta,
        stumpX.isAcceptableOrUnknown(data['stump_x']!, _stumpXMeta),
      );
    } else if (isInserting) {
      context.missing(_stumpXMeta);
    }
    if (data.containsKey('stump_y')) {
      context.handle(
        _stumpYMeta,
        stumpY.isAcceptableOrUnknown(data['stump_y']!, _stumpYMeta),
      );
    } else if (isInserting) {
      context.missing(_stumpYMeta);
    }
    if (data.containsKey('trajectory3d_json')) {
      context.handle(
        _trajectory3dJsonMeta,
        trajectory3dJson.isAcceptableOrUnknown(
          data['trajectory3d_json']!,
          _trajectory3dJsonMeta,
        ),
      );
    }
    if (data.containsKey('drs_pitching')) {
      context.handle(
        _drsPitchingMeta,
        drsPitching.isAcceptableOrUnknown(
          data['drs_pitching']!,
          _drsPitchingMeta,
        ),
      );
    }
    if (data.containsKey('drs_impact')) {
      context.handle(
        _drsImpactMeta,
        drsImpact.isAcceptableOrUnknown(data['drs_impact']!, _drsImpactMeta),
      );
    }
    if (data.containsKey('drs_wickets')) {
      context.handle(
        _drsWicketsMeta,
        drsWickets.isAcceptableOrUnknown(data['drs_wickets']!, _drsWicketsMeta),
      );
    }
    if (data.containsKey('shot_type')) {
      context.handle(
        _shotTypeMeta,
        shotType.isAcceptableOrUnknown(data['shot_type']!, _shotTypeMeta),
      );
    }
    if (data.containsKey('shot_outcome')) {
      context.handle(
        _shotOutcomeMeta,
        shotOutcome.isAcceptableOrUnknown(
          data['shot_outcome']!,
          _shotOutcomeMeta,
        ),
      );
    }
    if (data.containsKey('wagon_angle_deg')) {
      context.handle(
        _wagonAngleDegMeta,
        wagonAngleDeg.isAcceptableOrUnknown(
          data['wagon_angle_deg']!,
          _wagonAngleDegMeta,
        ),
      );
    }
    if (data.containsKey('wagon_dist_pct')) {
      context.handle(
        _wagonDistPctMeta,
        wagonDistPct.isAcceptableOrUnknown(
          data['wagon_dist_pct']!,
          _wagonDistPctMeta,
        ),
      );
    }
    if (data.containsKey('loft_type')) {
      context.handle(
        _loftTypeMeta,
        loftType.isAcceptableOrUnknown(data['loft_type']!, _loftTypeMeta),
      );
    }
    if (data.containsKey('footwork_type')) {
      context.handle(
        _footworkTypeMeta,
        footworkType.isAcceptableOrUnknown(
          data['footwork_type']!,
          _footworkTypeMeta,
        ),
      );
    }
    if (data.containsKey('shot_intent')) {
      context.handle(
        _shotIntentMeta,
        shotIntent.isAcceptableOrUnknown(data['shot_intent']!, _shotIntentMeta),
      );
    }
    if (data.containsKey('contact_quality')) {
      context.handle(
        _contactQualityMeta,
        contactQuality.isAcceptableOrUnknown(
          data['contact_quality']!,
          _contactQualityMeta,
        ),
      );
    }
    if (data.containsKey('confidence_score')) {
      context.handle(
        _confidenceScoreMeta,
        confidenceScore.isAcceptableOrUnknown(
          data['confidence_score']!,
          _confidenceScoreMeta,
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
  Delivery map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Delivery(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      bowlerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bowler_id'],
      ),
      batterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batter_id'],
      ),
      clipPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clip_path'],
      ),
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      )!,
      speedKph: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}speed_kph'],
      )!,
      swingDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}swing_deg'],
      )!,
      spinDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}spin_deg'],
      )!,
      spinRpm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}spin_rpm'],
      )!,
      releaseX: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}release_x'],
      )!,
      releaseY: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}release_y'],
      )!,
      releaseZ: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}release_z'],
      )!,
      bounceX: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bounce_x'],
      )!,
      bounceY: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bounce_y'],
      )!,
      stumpX: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stump_x'],
      )!,
      stumpY: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stump_y'],
      )!,
      trajectory3dJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trajectory3d_json'],
      )!,
      drsPitching: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drs_pitching'],
      )!,
      drsImpact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drs_impact'],
      )!,
      drsWickets: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drs_wickets'],
      )!,
      shotType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shot_type'],
      )!,
      shotOutcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shot_outcome'],
      )!,
      wagonAngleDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}wagon_angle_deg'],
      )!,
      wagonDistPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}wagon_dist_pct'],
      )!,
      loftType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}loft_type'],
      )!,
      footworkType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}footwork_type'],
      )!,
      shotIntent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shot_intent'],
      )!,
      contactQuality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_quality'],
      )!,
      confidenceScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence_score'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DeliveriesTable createAlias(String alias) {
    return $DeliveriesTable(attachedDatabase, alias);
  }
}

class Delivery extends DataClass implements Insertable<Delivery> {
  final String id;
  final String sessionId;
  final String? bowlerId;
  final String? batterId;
  final String? clipPath;
  final int durationMs;
  final double speedKph;
  final double swingDeg;
  final double spinDeg;
  final double spinRpm;
  final double releaseX;
  final double releaseY;
  final double releaseZ;
  final double bounceX;
  final double bounceY;
  final double stumpX;
  final double stumpY;
  final String trajectory3dJson;
  final String drsPitching;
  final String drsImpact;
  final String drsWickets;
  final String shotType;
  final String shotOutcome;
  final double wagonAngleDeg;
  final double wagonDistPct;
  final String loftType;
  final String footworkType;
  final String shotIntent;
  final String contactQuality;
  final double confidenceScore;
  final DateTime createdAt;
  const Delivery({
    required this.id,
    required this.sessionId,
    this.bowlerId,
    this.batterId,
    this.clipPath,
    required this.durationMs,
    required this.speedKph,
    required this.swingDeg,
    required this.spinDeg,
    required this.spinRpm,
    required this.releaseX,
    required this.releaseY,
    required this.releaseZ,
    required this.bounceX,
    required this.bounceY,
    required this.stumpX,
    required this.stumpY,
    required this.trajectory3dJson,
    required this.drsPitching,
    required this.drsImpact,
    required this.drsWickets,
    required this.shotType,
    required this.shotOutcome,
    required this.wagonAngleDeg,
    required this.wagonDistPct,
    required this.loftType,
    required this.footworkType,
    required this.shotIntent,
    required this.contactQuality,
    required this.confidenceScore,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    if (!nullToAbsent || bowlerId != null) {
      map['bowler_id'] = Variable<String>(bowlerId);
    }
    if (!nullToAbsent || batterId != null) {
      map['batter_id'] = Variable<String>(batterId);
    }
    if (!nullToAbsent || clipPath != null) {
      map['clip_path'] = Variable<String>(clipPath);
    }
    map['duration_ms'] = Variable<int>(durationMs);
    map['speed_kph'] = Variable<double>(speedKph);
    map['swing_deg'] = Variable<double>(swingDeg);
    map['spin_deg'] = Variable<double>(spinDeg);
    map['spin_rpm'] = Variable<double>(spinRpm);
    map['release_x'] = Variable<double>(releaseX);
    map['release_y'] = Variable<double>(releaseY);
    map['release_z'] = Variable<double>(releaseZ);
    map['bounce_x'] = Variable<double>(bounceX);
    map['bounce_y'] = Variable<double>(bounceY);
    map['stump_x'] = Variable<double>(stumpX);
    map['stump_y'] = Variable<double>(stumpY);
    map['trajectory3d_json'] = Variable<String>(trajectory3dJson);
    map['drs_pitching'] = Variable<String>(drsPitching);
    map['drs_impact'] = Variable<String>(drsImpact);
    map['drs_wickets'] = Variable<String>(drsWickets);
    map['shot_type'] = Variable<String>(shotType);
    map['shot_outcome'] = Variable<String>(shotOutcome);
    map['wagon_angle_deg'] = Variable<double>(wagonAngleDeg);
    map['wagon_dist_pct'] = Variable<double>(wagonDistPct);
    map['loft_type'] = Variable<String>(loftType);
    map['footwork_type'] = Variable<String>(footworkType);
    map['shot_intent'] = Variable<String>(shotIntent);
    map['contact_quality'] = Variable<String>(contactQuality);
    map['confidence_score'] = Variable<double>(confidenceScore);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DeliveriesCompanion toCompanion(bool nullToAbsent) {
    return DeliveriesCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      bowlerId: bowlerId == null && nullToAbsent
          ? const Value.absent()
          : Value(bowlerId),
      batterId: batterId == null && nullToAbsent
          ? const Value.absent()
          : Value(batterId),
      clipPath: clipPath == null && nullToAbsent
          ? const Value.absent()
          : Value(clipPath),
      durationMs: Value(durationMs),
      speedKph: Value(speedKph),
      swingDeg: Value(swingDeg),
      spinDeg: Value(spinDeg),
      spinRpm: Value(spinRpm),
      releaseX: Value(releaseX),
      releaseY: Value(releaseY),
      releaseZ: Value(releaseZ),
      bounceX: Value(bounceX),
      bounceY: Value(bounceY),
      stumpX: Value(stumpX),
      stumpY: Value(stumpY),
      trajectory3dJson: Value(trajectory3dJson),
      drsPitching: Value(drsPitching),
      drsImpact: Value(drsImpact),
      drsWickets: Value(drsWickets),
      shotType: Value(shotType),
      shotOutcome: Value(shotOutcome),
      wagonAngleDeg: Value(wagonAngleDeg),
      wagonDistPct: Value(wagonDistPct),
      loftType: Value(loftType),
      footworkType: Value(footworkType),
      shotIntent: Value(shotIntent),
      contactQuality: Value(contactQuality),
      confidenceScore: Value(confidenceScore),
      createdAt: Value(createdAt),
    );
  }

  factory Delivery.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Delivery(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      bowlerId: serializer.fromJson<String?>(json['bowlerId']),
      batterId: serializer.fromJson<String?>(json['batterId']),
      clipPath: serializer.fromJson<String?>(json['clipPath']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      speedKph: serializer.fromJson<double>(json['speedKph']),
      swingDeg: serializer.fromJson<double>(json['swingDeg']),
      spinDeg: serializer.fromJson<double>(json['spinDeg']),
      spinRpm: serializer.fromJson<double>(json['spinRpm']),
      releaseX: serializer.fromJson<double>(json['releaseX']),
      releaseY: serializer.fromJson<double>(json['releaseY']),
      releaseZ: serializer.fromJson<double>(json['releaseZ']),
      bounceX: serializer.fromJson<double>(json['bounceX']),
      bounceY: serializer.fromJson<double>(json['bounceY']),
      stumpX: serializer.fromJson<double>(json['stumpX']),
      stumpY: serializer.fromJson<double>(json['stumpY']),
      trajectory3dJson: serializer.fromJson<String>(json['trajectory3dJson']),
      drsPitching: serializer.fromJson<String>(json['drsPitching']),
      drsImpact: serializer.fromJson<String>(json['drsImpact']),
      drsWickets: serializer.fromJson<String>(json['drsWickets']),
      shotType: serializer.fromJson<String>(json['shotType']),
      shotOutcome: serializer.fromJson<String>(json['shotOutcome']),
      wagonAngleDeg: serializer.fromJson<double>(json['wagonAngleDeg']),
      wagonDistPct: serializer.fromJson<double>(json['wagonDistPct']),
      loftType: serializer.fromJson<String>(json['loftType']),
      footworkType: serializer.fromJson<String>(json['footworkType']),
      shotIntent: serializer.fromJson<String>(json['shotIntent']),
      contactQuality: serializer.fromJson<String>(json['contactQuality']),
      confidenceScore: serializer.fromJson<double>(json['confidenceScore']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'bowlerId': serializer.toJson<String?>(bowlerId),
      'batterId': serializer.toJson<String?>(batterId),
      'clipPath': serializer.toJson<String?>(clipPath),
      'durationMs': serializer.toJson<int>(durationMs),
      'speedKph': serializer.toJson<double>(speedKph),
      'swingDeg': serializer.toJson<double>(swingDeg),
      'spinDeg': serializer.toJson<double>(spinDeg),
      'spinRpm': serializer.toJson<double>(spinRpm),
      'releaseX': serializer.toJson<double>(releaseX),
      'releaseY': serializer.toJson<double>(releaseY),
      'releaseZ': serializer.toJson<double>(releaseZ),
      'bounceX': serializer.toJson<double>(bounceX),
      'bounceY': serializer.toJson<double>(bounceY),
      'stumpX': serializer.toJson<double>(stumpX),
      'stumpY': serializer.toJson<double>(stumpY),
      'trajectory3dJson': serializer.toJson<String>(trajectory3dJson),
      'drsPitching': serializer.toJson<String>(drsPitching),
      'drsImpact': serializer.toJson<String>(drsImpact),
      'drsWickets': serializer.toJson<String>(drsWickets),
      'shotType': serializer.toJson<String>(shotType),
      'shotOutcome': serializer.toJson<String>(shotOutcome),
      'wagonAngleDeg': serializer.toJson<double>(wagonAngleDeg),
      'wagonDistPct': serializer.toJson<double>(wagonDistPct),
      'loftType': serializer.toJson<String>(loftType),
      'footworkType': serializer.toJson<String>(footworkType),
      'shotIntent': serializer.toJson<String>(shotIntent),
      'contactQuality': serializer.toJson<String>(contactQuality),
      'confidenceScore': serializer.toJson<double>(confidenceScore),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Delivery copyWith({
    String? id,
    String? sessionId,
    Value<String?> bowlerId = const Value.absent(),
    Value<String?> batterId = const Value.absent(),
    Value<String?> clipPath = const Value.absent(),
    int? durationMs,
    double? speedKph,
    double? swingDeg,
    double? spinDeg,
    double? spinRpm,
    double? releaseX,
    double? releaseY,
    double? releaseZ,
    double? bounceX,
    double? bounceY,
    double? stumpX,
    double? stumpY,
    String? trajectory3dJson,
    String? drsPitching,
    String? drsImpact,
    String? drsWickets,
    String? shotType,
    String? shotOutcome,
    double? wagonAngleDeg,
    double? wagonDistPct,
    String? loftType,
    String? footworkType,
    String? shotIntent,
    String? contactQuality,
    double? confidenceScore,
    DateTime? createdAt,
  }) => Delivery(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    bowlerId: bowlerId.present ? bowlerId.value : this.bowlerId,
    batterId: batterId.present ? batterId.value : this.batterId,
    clipPath: clipPath.present ? clipPath.value : this.clipPath,
    durationMs: durationMs ?? this.durationMs,
    speedKph: speedKph ?? this.speedKph,
    swingDeg: swingDeg ?? this.swingDeg,
    spinDeg: spinDeg ?? this.spinDeg,
    spinRpm: spinRpm ?? this.spinRpm,
    releaseX: releaseX ?? this.releaseX,
    releaseY: releaseY ?? this.releaseY,
    releaseZ: releaseZ ?? this.releaseZ,
    bounceX: bounceX ?? this.bounceX,
    bounceY: bounceY ?? this.bounceY,
    stumpX: stumpX ?? this.stumpX,
    stumpY: stumpY ?? this.stumpY,
    trajectory3dJson: trajectory3dJson ?? this.trajectory3dJson,
    drsPitching: drsPitching ?? this.drsPitching,
    drsImpact: drsImpact ?? this.drsImpact,
    drsWickets: drsWickets ?? this.drsWickets,
    shotType: shotType ?? this.shotType,
    shotOutcome: shotOutcome ?? this.shotOutcome,
    wagonAngleDeg: wagonAngleDeg ?? this.wagonAngleDeg,
    wagonDistPct: wagonDistPct ?? this.wagonDistPct,
    loftType: loftType ?? this.loftType,
    footworkType: footworkType ?? this.footworkType,
    shotIntent: shotIntent ?? this.shotIntent,
    contactQuality: contactQuality ?? this.contactQuality,
    confidenceScore: confidenceScore ?? this.confidenceScore,
    createdAt: createdAt ?? this.createdAt,
  );
  Delivery copyWithCompanion(DeliveriesCompanion data) {
    return Delivery(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      bowlerId: data.bowlerId.present ? data.bowlerId.value : this.bowlerId,
      batterId: data.batterId.present ? data.batterId.value : this.batterId,
      clipPath: data.clipPath.present ? data.clipPath.value : this.clipPath,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      speedKph: data.speedKph.present ? data.speedKph.value : this.speedKph,
      swingDeg: data.swingDeg.present ? data.swingDeg.value : this.swingDeg,
      spinDeg: data.spinDeg.present ? data.spinDeg.value : this.spinDeg,
      spinRpm: data.spinRpm.present ? data.spinRpm.value : this.spinRpm,
      releaseX: data.releaseX.present ? data.releaseX.value : this.releaseX,
      releaseY: data.releaseY.present ? data.releaseY.value : this.releaseY,
      releaseZ: data.releaseZ.present ? data.releaseZ.value : this.releaseZ,
      bounceX: data.bounceX.present ? data.bounceX.value : this.bounceX,
      bounceY: data.bounceY.present ? data.bounceY.value : this.bounceY,
      stumpX: data.stumpX.present ? data.stumpX.value : this.stumpX,
      stumpY: data.stumpY.present ? data.stumpY.value : this.stumpY,
      trajectory3dJson: data.trajectory3dJson.present
          ? data.trajectory3dJson.value
          : this.trajectory3dJson,
      drsPitching: data.drsPitching.present
          ? data.drsPitching.value
          : this.drsPitching,
      drsImpact: data.drsImpact.present ? data.drsImpact.value : this.drsImpact,
      drsWickets: data.drsWickets.present
          ? data.drsWickets.value
          : this.drsWickets,
      shotType: data.shotType.present ? data.shotType.value : this.shotType,
      shotOutcome: data.shotOutcome.present
          ? data.shotOutcome.value
          : this.shotOutcome,
      wagonAngleDeg: data.wagonAngleDeg.present
          ? data.wagonAngleDeg.value
          : this.wagonAngleDeg,
      wagonDistPct: data.wagonDistPct.present
          ? data.wagonDistPct.value
          : this.wagonDistPct,
      loftType: data.loftType.present ? data.loftType.value : this.loftType,
      footworkType: data.footworkType.present
          ? data.footworkType.value
          : this.footworkType,
      shotIntent: data.shotIntent.present
          ? data.shotIntent.value
          : this.shotIntent,
      contactQuality: data.contactQuality.present
          ? data.contactQuality.value
          : this.contactQuality,
      confidenceScore: data.confidenceScore.present
          ? data.confidenceScore.value
          : this.confidenceScore,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Delivery(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('bowlerId: $bowlerId, ')
          ..write('batterId: $batterId, ')
          ..write('clipPath: $clipPath, ')
          ..write('durationMs: $durationMs, ')
          ..write('speedKph: $speedKph, ')
          ..write('swingDeg: $swingDeg, ')
          ..write('spinDeg: $spinDeg, ')
          ..write('spinRpm: $spinRpm, ')
          ..write('releaseX: $releaseX, ')
          ..write('releaseY: $releaseY, ')
          ..write('releaseZ: $releaseZ, ')
          ..write('bounceX: $bounceX, ')
          ..write('bounceY: $bounceY, ')
          ..write('stumpX: $stumpX, ')
          ..write('stumpY: $stumpY, ')
          ..write('trajectory3dJson: $trajectory3dJson, ')
          ..write('drsPitching: $drsPitching, ')
          ..write('drsImpact: $drsImpact, ')
          ..write('drsWickets: $drsWickets, ')
          ..write('shotType: $shotType, ')
          ..write('shotOutcome: $shotOutcome, ')
          ..write('wagonAngleDeg: $wagonAngleDeg, ')
          ..write('wagonDistPct: $wagonDistPct, ')
          ..write('loftType: $loftType, ')
          ..write('footworkType: $footworkType, ')
          ..write('shotIntent: $shotIntent, ')
          ..write('contactQuality: $contactQuality, ')
          ..write('confidenceScore: $confidenceScore, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    sessionId,
    bowlerId,
    batterId,
    clipPath,
    durationMs,
    speedKph,
    swingDeg,
    spinDeg,
    spinRpm,
    releaseX,
    releaseY,
    releaseZ,
    bounceX,
    bounceY,
    stumpX,
    stumpY,
    trajectory3dJson,
    drsPitching,
    drsImpact,
    drsWickets,
    shotType,
    shotOutcome,
    wagonAngleDeg,
    wagonDistPct,
    loftType,
    footworkType,
    shotIntent,
    contactQuality,
    confidenceScore,
    createdAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Delivery &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.bowlerId == this.bowlerId &&
          other.batterId == this.batterId &&
          other.clipPath == this.clipPath &&
          other.durationMs == this.durationMs &&
          other.speedKph == this.speedKph &&
          other.swingDeg == this.swingDeg &&
          other.spinDeg == this.spinDeg &&
          other.spinRpm == this.spinRpm &&
          other.releaseX == this.releaseX &&
          other.releaseY == this.releaseY &&
          other.releaseZ == this.releaseZ &&
          other.bounceX == this.bounceX &&
          other.bounceY == this.bounceY &&
          other.stumpX == this.stumpX &&
          other.stumpY == this.stumpY &&
          other.trajectory3dJson == this.trajectory3dJson &&
          other.drsPitching == this.drsPitching &&
          other.drsImpact == this.drsImpact &&
          other.drsWickets == this.drsWickets &&
          other.shotType == this.shotType &&
          other.shotOutcome == this.shotOutcome &&
          other.wagonAngleDeg == this.wagonAngleDeg &&
          other.wagonDistPct == this.wagonDistPct &&
          other.loftType == this.loftType &&
          other.footworkType == this.footworkType &&
          other.shotIntent == this.shotIntent &&
          other.contactQuality == this.contactQuality &&
          other.confidenceScore == this.confidenceScore &&
          other.createdAt == this.createdAt);
}

class DeliveriesCompanion extends UpdateCompanion<Delivery> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String?> bowlerId;
  final Value<String?> batterId;
  final Value<String?> clipPath;
  final Value<int> durationMs;
  final Value<double> speedKph;
  final Value<double> swingDeg;
  final Value<double> spinDeg;
  final Value<double> spinRpm;
  final Value<double> releaseX;
  final Value<double> releaseY;
  final Value<double> releaseZ;
  final Value<double> bounceX;
  final Value<double> bounceY;
  final Value<double> stumpX;
  final Value<double> stumpY;
  final Value<String> trajectory3dJson;
  final Value<String> drsPitching;
  final Value<String> drsImpact;
  final Value<String> drsWickets;
  final Value<String> shotType;
  final Value<String> shotOutcome;
  final Value<double> wagonAngleDeg;
  final Value<double> wagonDistPct;
  final Value<String> loftType;
  final Value<String> footworkType;
  final Value<String> shotIntent;
  final Value<String> contactQuality;
  final Value<double> confidenceScore;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const DeliveriesCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.bowlerId = const Value.absent(),
    this.batterId = const Value.absent(),
    this.clipPath = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.speedKph = const Value.absent(),
    this.swingDeg = const Value.absent(),
    this.spinDeg = const Value.absent(),
    this.spinRpm = const Value.absent(),
    this.releaseX = const Value.absent(),
    this.releaseY = const Value.absent(),
    this.releaseZ = const Value.absent(),
    this.bounceX = const Value.absent(),
    this.bounceY = const Value.absent(),
    this.stumpX = const Value.absent(),
    this.stumpY = const Value.absent(),
    this.trajectory3dJson = const Value.absent(),
    this.drsPitching = const Value.absent(),
    this.drsImpact = const Value.absent(),
    this.drsWickets = const Value.absent(),
    this.shotType = const Value.absent(),
    this.shotOutcome = const Value.absent(),
    this.wagonAngleDeg = const Value.absent(),
    this.wagonDistPct = const Value.absent(),
    this.loftType = const Value.absent(),
    this.footworkType = const Value.absent(),
    this.shotIntent = const Value.absent(),
    this.contactQuality = const Value.absent(),
    this.confidenceScore = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeliveriesCompanion.insert({
    required String id,
    required String sessionId,
    this.bowlerId = const Value.absent(),
    this.batterId = const Value.absent(),
    this.clipPath = const Value.absent(),
    this.durationMs = const Value.absent(),
    required double speedKph,
    this.swingDeg = const Value.absent(),
    this.spinDeg = const Value.absent(),
    this.spinRpm = const Value.absent(),
    required double releaseX,
    required double releaseY,
    required double releaseZ,
    required double bounceX,
    required double bounceY,
    required double stumpX,
    required double stumpY,
    this.trajectory3dJson = const Value.absent(),
    this.drsPitching = const Value.absent(),
    this.drsImpact = const Value.absent(),
    this.drsWickets = const Value.absent(),
    this.shotType = const Value.absent(),
    this.shotOutcome = const Value.absent(),
    this.wagonAngleDeg = const Value.absent(),
    this.wagonDistPct = const Value.absent(),
    this.loftType = const Value.absent(),
    this.footworkType = const Value.absent(),
    this.shotIntent = const Value.absent(),
    this.contactQuality = const Value.absent(),
    this.confidenceScore = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       speedKph = Value(speedKph),
       releaseX = Value(releaseX),
       releaseY = Value(releaseY),
       releaseZ = Value(releaseZ),
       bounceX = Value(bounceX),
       bounceY = Value(bounceY),
       stumpX = Value(stumpX),
       stumpY = Value(stumpY);
  static Insertable<Delivery> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? bowlerId,
    Expression<String>? batterId,
    Expression<String>? clipPath,
    Expression<int>? durationMs,
    Expression<double>? speedKph,
    Expression<double>? swingDeg,
    Expression<double>? spinDeg,
    Expression<double>? spinRpm,
    Expression<double>? releaseX,
    Expression<double>? releaseY,
    Expression<double>? releaseZ,
    Expression<double>? bounceX,
    Expression<double>? bounceY,
    Expression<double>? stumpX,
    Expression<double>? stumpY,
    Expression<String>? trajectory3dJson,
    Expression<String>? drsPitching,
    Expression<String>? drsImpact,
    Expression<String>? drsWickets,
    Expression<String>? shotType,
    Expression<String>? shotOutcome,
    Expression<double>? wagonAngleDeg,
    Expression<double>? wagonDistPct,
    Expression<String>? loftType,
    Expression<String>? footworkType,
    Expression<String>? shotIntent,
    Expression<String>? contactQuality,
    Expression<double>? confidenceScore,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (bowlerId != null) 'bowler_id': bowlerId,
      if (batterId != null) 'batter_id': batterId,
      if (clipPath != null) 'clip_path': clipPath,
      if (durationMs != null) 'duration_ms': durationMs,
      if (speedKph != null) 'speed_kph': speedKph,
      if (swingDeg != null) 'swing_deg': swingDeg,
      if (spinDeg != null) 'spin_deg': spinDeg,
      if (spinRpm != null) 'spin_rpm': spinRpm,
      if (releaseX != null) 'release_x': releaseX,
      if (releaseY != null) 'release_y': releaseY,
      if (releaseZ != null) 'release_z': releaseZ,
      if (bounceX != null) 'bounce_x': bounceX,
      if (bounceY != null) 'bounce_y': bounceY,
      if (stumpX != null) 'stump_x': stumpX,
      if (stumpY != null) 'stump_y': stumpY,
      if (trajectory3dJson != null) 'trajectory3d_json': trajectory3dJson,
      if (drsPitching != null) 'drs_pitching': drsPitching,
      if (drsImpact != null) 'drs_impact': drsImpact,
      if (drsWickets != null) 'drs_wickets': drsWickets,
      if (shotType != null) 'shot_type': shotType,
      if (shotOutcome != null) 'shot_outcome': shotOutcome,
      if (wagonAngleDeg != null) 'wagon_angle_deg': wagonAngleDeg,
      if (wagonDistPct != null) 'wagon_dist_pct': wagonDistPct,
      if (loftType != null) 'loft_type': loftType,
      if (footworkType != null) 'footwork_type': footworkType,
      if (shotIntent != null) 'shot_intent': shotIntent,
      if (contactQuality != null) 'contact_quality': contactQuality,
      if (confidenceScore != null) 'confidence_score': confidenceScore,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeliveriesCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<String?>? bowlerId,
    Value<String?>? batterId,
    Value<String?>? clipPath,
    Value<int>? durationMs,
    Value<double>? speedKph,
    Value<double>? swingDeg,
    Value<double>? spinDeg,
    Value<double>? spinRpm,
    Value<double>? releaseX,
    Value<double>? releaseY,
    Value<double>? releaseZ,
    Value<double>? bounceX,
    Value<double>? bounceY,
    Value<double>? stumpX,
    Value<double>? stumpY,
    Value<String>? trajectory3dJson,
    Value<String>? drsPitching,
    Value<String>? drsImpact,
    Value<String>? drsWickets,
    Value<String>? shotType,
    Value<String>? shotOutcome,
    Value<double>? wagonAngleDeg,
    Value<double>? wagonDistPct,
    Value<String>? loftType,
    Value<String>? footworkType,
    Value<String>? shotIntent,
    Value<String>? contactQuality,
    Value<double>? confidenceScore,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return DeliveriesCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      bowlerId: bowlerId ?? this.bowlerId,
      batterId: batterId ?? this.batterId,
      clipPath: clipPath ?? this.clipPath,
      durationMs: durationMs ?? this.durationMs,
      speedKph: speedKph ?? this.speedKph,
      swingDeg: swingDeg ?? this.swingDeg,
      spinDeg: spinDeg ?? this.spinDeg,
      spinRpm: spinRpm ?? this.spinRpm,
      releaseX: releaseX ?? this.releaseX,
      releaseY: releaseY ?? this.releaseY,
      releaseZ: releaseZ ?? this.releaseZ,
      bounceX: bounceX ?? this.bounceX,
      bounceY: bounceY ?? this.bounceY,
      stumpX: stumpX ?? this.stumpX,
      stumpY: stumpY ?? this.stumpY,
      trajectory3dJson: trajectory3dJson ?? this.trajectory3dJson,
      drsPitching: drsPitching ?? this.drsPitching,
      drsImpact: drsImpact ?? this.drsImpact,
      drsWickets: drsWickets ?? this.drsWickets,
      shotType: shotType ?? this.shotType,
      shotOutcome: shotOutcome ?? this.shotOutcome,
      wagonAngleDeg: wagonAngleDeg ?? this.wagonAngleDeg,
      wagonDistPct: wagonDistPct ?? this.wagonDistPct,
      loftType: loftType ?? this.loftType,
      footworkType: footworkType ?? this.footworkType,
      shotIntent: shotIntent ?? this.shotIntent,
      contactQuality: contactQuality ?? this.contactQuality,
      confidenceScore: confidenceScore ?? this.confidenceScore,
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
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (bowlerId.present) {
      map['bowler_id'] = Variable<String>(bowlerId.value);
    }
    if (batterId.present) {
      map['batter_id'] = Variable<String>(batterId.value);
    }
    if (clipPath.present) {
      map['clip_path'] = Variable<String>(clipPath.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (speedKph.present) {
      map['speed_kph'] = Variable<double>(speedKph.value);
    }
    if (swingDeg.present) {
      map['swing_deg'] = Variable<double>(swingDeg.value);
    }
    if (spinDeg.present) {
      map['spin_deg'] = Variable<double>(spinDeg.value);
    }
    if (spinRpm.present) {
      map['spin_rpm'] = Variable<double>(spinRpm.value);
    }
    if (releaseX.present) {
      map['release_x'] = Variable<double>(releaseX.value);
    }
    if (releaseY.present) {
      map['release_y'] = Variable<double>(releaseY.value);
    }
    if (releaseZ.present) {
      map['release_z'] = Variable<double>(releaseZ.value);
    }
    if (bounceX.present) {
      map['bounce_x'] = Variable<double>(bounceX.value);
    }
    if (bounceY.present) {
      map['bounce_y'] = Variable<double>(bounceY.value);
    }
    if (stumpX.present) {
      map['stump_x'] = Variable<double>(stumpX.value);
    }
    if (stumpY.present) {
      map['stump_y'] = Variable<double>(stumpY.value);
    }
    if (trajectory3dJson.present) {
      map['trajectory3d_json'] = Variable<String>(trajectory3dJson.value);
    }
    if (drsPitching.present) {
      map['drs_pitching'] = Variable<String>(drsPitching.value);
    }
    if (drsImpact.present) {
      map['drs_impact'] = Variable<String>(drsImpact.value);
    }
    if (drsWickets.present) {
      map['drs_wickets'] = Variable<String>(drsWickets.value);
    }
    if (shotType.present) {
      map['shot_type'] = Variable<String>(shotType.value);
    }
    if (shotOutcome.present) {
      map['shot_outcome'] = Variable<String>(shotOutcome.value);
    }
    if (wagonAngleDeg.present) {
      map['wagon_angle_deg'] = Variable<double>(wagonAngleDeg.value);
    }
    if (wagonDistPct.present) {
      map['wagon_dist_pct'] = Variable<double>(wagonDistPct.value);
    }
    if (loftType.present) {
      map['loft_type'] = Variable<String>(loftType.value);
    }
    if (footworkType.present) {
      map['footwork_type'] = Variable<String>(footworkType.value);
    }
    if (shotIntent.present) {
      map['shot_intent'] = Variable<String>(shotIntent.value);
    }
    if (contactQuality.present) {
      map['contact_quality'] = Variable<String>(contactQuality.value);
    }
    if (confidenceScore.present) {
      map['confidence_score'] = Variable<double>(confidenceScore.value);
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
    return (StringBuffer('DeliveriesCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('bowlerId: $bowlerId, ')
          ..write('batterId: $batterId, ')
          ..write('clipPath: $clipPath, ')
          ..write('durationMs: $durationMs, ')
          ..write('speedKph: $speedKph, ')
          ..write('swingDeg: $swingDeg, ')
          ..write('spinDeg: $spinDeg, ')
          ..write('spinRpm: $spinRpm, ')
          ..write('releaseX: $releaseX, ')
          ..write('releaseY: $releaseY, ')
          ..write('releaseZ: $releaseZ, ')
          ..write('bounceX: $bounceX, ')
          ..write('bounceY: $bounceY, ')
          ..write('stumpX: $stumpX, ')
          ..write('stumpY: $stumpY, ')
          ..write('trajectory3dJson: $trajectory3dJson, ')
          ..write('drsPitching: $drsPitching, ')
          ..write('drsImpact: $drsImpact, ')
          ..write('drsWickets: $drsWickets, ')
          ..write('shotType: $shotType, ')
          ..write('shotOutcome: $shotOutcome, ')
          ..write('wagonAngleDeg: $wagonAngleDeg, ')
          ..write('wagonDistPct: $wagonDistPct, ')
          ..write('loftType: $loftType, ')
          ..write('footworkType: $footworkType, ')
          ..write('shotIntent: $shotIntent, ')
          ..write('contactQuality: $contactQuality, ')
          ..write('confidenceScore: $confidenceScore, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PoseTelemetryTableTable extends PoseTelemetryTable
    with TableInfo<$PoseTelemetryTableTable, PoseTelemetryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PoseTelemetryTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deliveryIdMeta = const VerificationMeta(
    'deliveryId',
  );
  @override
  late final GeneratedColumn<String> deliveryId = GeneratedColumn<String>(
    'delivery_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES deliveries (id)',
    ),
  );
  static const VerificationMeta _keypoints3dJsonMeta = const VerificationMeta(
    'keypoints3dJson',
  );
  @override
  late final GeneratedColumn<String> keypoints3dJson = GeneratedColumn<String>(
    'keypoints3d_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _stanceScoreMeta = const VerificationMeta(
    'stanceScore',
  );
  @override
  late final GeneratedColumn<double> stanceScore = GeneratedColumn<double>(
    'stance_score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _headTiltDegMeta = const VerificationMeta(
    'headTiltDeg',
  );
  @override
  late final GeneratedColumn<double> headTiltDeg = GeneratedColumn<double>(
    'head_tilt_deg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eyeSteadinessScoreMeta =
      const VerificationMeta('eyeSteadinessScore');
  @override
  late final GeneratedColumn<double> eyeSteadinessScore =
      GeneratedColumn<double>(
        'eye_steadiness_score',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _backliftPlaneDegMeta = const VerificationMeta(
    'backliftPlaneDeg',
  );
  @override
  late final GeneratedColumn<double> backliftPlaneDeg = GeneratedColumn<double>(
    'backlift_plane_deg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frontKneeFlexionDegMeta =
      const VerificationMeta('frontKneeFlexionDeg');
  @override
  late final GeneratedColumn<double> frontKneeFlexionDeg =
      GeneratedColumn<double>(
        'front_knee_flexion_deg',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _contactPadOffsetCmMeta =
      const VerificationMeta('contactPadOffsetCm');
  @override
  late final GeneratedColumn<double> contactPadOffsetCm =
      GeneratedColumn<double>(
        'contact_pad_offset_cm',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _runupStrideMMeta = const VerificationMeta(
    'runupStrideM',
  );
  @override
  late final GeneratedColumn<double> runupStrideM = GeneratedColumn<double>(
    'runup_stride_m',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _approachSpeedKphMeta = const VerificationMeta(
    'approachSpeedKph',
  );
  @override
  late final GeneratedColumn<double> approachSpeedKph = GeneratedColumn<double>(
    'approach_speed_kph',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frontKneeCollapseDegMeta =
      const VerificationMeta('frontKneeCollapseDeg');
  @override
  late final GeneratedColumn<double> frontKneeCollapseDeg =
      GeneratedColumn<double>(
        'front_knee_collapse_deg',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _landingLoadNEstMeta = const VerificationMeta(
    'landingLoadNEst',
  );
  @override
  late final GeneratedColumn<double> landingLoadNEst = GeneratedColumn<double>(
    'landing_load_n_est',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _releaseHeightMMeta = const VerificationMeta(
    'releaseHeightM',
  );
  @override
  late final GeneratedColumn<double> releaseHeightM = GeneratedColumn<double>(
    'release_height_m',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lateralTrunkFlexionDegMeta =
      const VerificationMeta('lateralTrunkFlexionDeg');
  @override
  late final GeneratedColumn<double> lateralTrunkFlexionDeg =
      GeneratedColumn<double>(
        'lateral_trunk_flexion_deg',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _hipShoulderSepDegMeta = const VerificationMeta(
    'hipShoulderSepDeg',
  );
  @override
  late final GeneratedColumn<double> hipShoulderSepDeg =
      GeneratedColumn<double>(
        'hip_shoulder_sep_deg',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _bat5AxisJsonMeta = const VerificationMeta(
    'bat5AxisJson',
  );
  @override
  late final GeneratedColumn<String> bat5AxisJson = GeneratedColumn<String>(
    'bat5_axis_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _bowl4AxisJsonMeta = const VerificationMeta(
    'bowl4AxisJson',
  );
  @override
  late final GeneratedColumn<String> bowl4AxisJson = GeneratedColumn<String>(
    'bowl4_axis_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    deliveryId,
    keypoints3dJson,
    stanceScore,
    headTiltDeg,
    eyeSteadinessScore,
    backliftPlaneDeg,
    frontKneeFlexionDeg,
    contactPadOffsetCm,
    runupStrideM,
    approachSpeedKph,
    frontKneeCollapseDeg,
    landingLoadNEst,
    releaseHeightM,
    lateralTrunkFlexionDeg,
    hipShoulderSepDeg,
    bat5AxisJson,
    bowl4AxisJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pose_telemetry_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PoseTelemetryTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('delivery_id')) {
      context.handle(
        _deliveryIdMeta,
        deliveryId.isAcceptableOrUnknown(data['delivery_id']!, _deliveryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deliveryIdMeta);
    }
    if (data.containsKey('keypoints3d_json')) {
      context.handle(
        _keypoints3dJsonMeta,
        keypoints3dJson.isAcceptableOrUnknown(
          data['keypoints3d_json']!,
          _keypoints3dJsonMeta,
        ),
      );
    }
    if (data.containsKey('stance_score')) {
      context.handle(
        _stanceScoreMeta,
        stanceScore.isAcceptableOrUnknown(
          data['stance_score']!,
          _stanceScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stanceScoreMeta);
    }
    if (data.containsKey('head_tilt_deg')) {
      context.handle(
        _headTiltDegMeta,
        headTiltDeg.isAcceptableOrUnknown(
          data['head_tilt_deg']!,
          _headTiltDegMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_headTiltDegMeta);
    }
    if (data.containsKey('eye_steadiness_score')) {
      context.handle(
        _eyeSteadinessScoreMeta,
        eyeSteadinessScore.isAcceptableOrUnknown(
          data['eye_steadiness_score']!,
          _eyeSteadinessScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_eyeSteadinessScoreMeta);
    }
    if (data.containsKey('backlift_plane_deg')) {
      context.handle(
        _backliftPlaneDegMeta,
        backliftPlaneDeg.isAcceptableOrUnknown(
          data['backlift_plane_deg']!,
          _backliftPlaneDegMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_backliftPlaneDegMeta);
    }
    if (data.containsKey('front_knee_flexion_deg')) {
      context.handle(
        _frontKneeFlexionDegMeta,
        frontKneeFlexionDeg.isAcceptableOrUnknown(
          data['front_knee_flexion_deg']!,
          _frontKneeFlexionDegMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_frontKneeFlexionDegMeta);
    }
    if (data.containsKey('contact_pad_offset_cm')) {
      context.handle(
        _contactPadOffsetCmMeta,
        contactPadOffsetCm.isAcceptableOrUnknown(
          data['contact_pad_offset_cm']!,
          _contactPadOffsetCmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contactPadOffsetCmMeta);
    }
    if (data.containsKey('runup_stride_m')) {
      context.handle(
        _runupStrideMMeta,
        runupStrideM.isAcceptableOrUnknown(
          data['runup_stride_m']!,
          _runupStrideMMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_runupStrideMMeta);
    }
    if (data.containsKey('approach_speed_kph')) {
      context.handle(
        _approachSpeedKphMeta,
        approachSpeedKph.isAcceptableOrUnknown(
          data['approach_speed_kph']!,
          _approachSpeedKphMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_approachSpeedKphMeta);
    }
    if (data.containsKey('front_knee_collapse_deg')) {
      context.handle(
        _frontKneeCollapseDegMeta,
        frontKneeCollapseDeg.isAcceptableOrUnknown(
          data['front_knee_collapse_deg']!,
          _frontKneeCollapseDegMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_frontKneeCollapseDegMeta);
    }
    if (data.containsKey('landing_load_n_est')) {
      context.handle(
        _landingLoadNEstMeta,
        landingLoadNEst.isAcceptableOrUnknown(
          data['landing_load_n_est']!,
          _landingLoadNEstMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_landingLoadNEstMeta);
    }
    if (data.containsKey('release_height_m')) {
      context.handle(
        _releaseHeightMMeta,
        releaseHeightM.isAcceptableOrUnknown(
          data['release_height_m']!,
          _releaseHeightMMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_releaseHeightMMeta);
    }
    if (data.containsKey('lateral_trunk_flexion_deg')) {
      context.handle(
        _lateralTrunkFlexionDegMeta,
        lateralTrunkFlexionDeg.isAcceptableOrUnknown(
          data['lateral_trunk_flexion_deg']!,
          _lateralTrunkFlexionDegMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lateralTrunkFlexionDegMeta);
    }
    if (data.containsKey('hip_shoulder_sep_deg')) {
      context.handle(
        _hipShoulderSepDegMeta,
        hipShoulderSepDeg.isAcceptableOrUnknown(
          data['hip_shoulder_sep_deg']!,
          _hipShoulderSepDegMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hipShoulderSepDegMeta);
    }
    if (data.containsKey('bat5_axis_json')) {
      context.handle(
        _bat5AxisJsonMeta,
        bat5AxisJson.isAcceptableOrUnknown(
          data['bat5_axis_json']!,
          _bat5AxisJsonMeta,
        ),
      );
    }
    if (data.containsKey('bowl4_axis_json')) {
      context.handle(
        _bowl4AxisJsonMeta,
        bowl4AxisJson.isAcceptableOrUnknown(
          data['bowl4_axis_json']!,
          _bowl4AxisJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PoseTelemetryTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PoseTelemetryTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      deliveryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_id'],
      )!,
      keypoints3dJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keypoints3d_json'],
      )!,
      stanceScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stance_score'],
      )!,
      headTiltDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}head_tilt_deg'],
      )!,
      eyeSteadinessScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}eye_steadiness_score'],
      )!,
      backliftPlaneDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}backlift_plane_deg'],
      )!,
      frontKneeFlexionDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}front_knee_flexion_deg'],
      )!,
      contactPadOffsetCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}contact_pad_offset_cm'],
      )!,
      runupStrideM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}runup_stride_m'],
      )!,
      approachSpeedKph: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}approach_speed_kph'],
      )!,
      frontKneeCollapseDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}front_knee_collapse_deg'],
      )!,
      landingLoadNEst: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}landing_load_n_est'],
      )!,
      releaseHeightM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}release_height_m'],
      )!,
      lateralTrunkFlexionDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lateral_trunk_flexion_deg'],
      )!,
      hipShoulderSepDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}hip_shoulder_sep_deg'],
      )!,
      bat5AxisJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bat5_axis_json'],
      )!,
      bowl4AxisJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bowl4_axis_json'],
      )!,
    );
  }

  @override
  $PoseTelemetryTableTable createAlias(String alias) {
    return $PoseTelemetryTableTable(attachedDatabase, alias);
  }
}

class PoseTelemetryTableData extends DataClass
    implements Insertable<PoseTelemetryTableData> {
  final String id;
  final String deliveryId;
  final String keypoints3dJson;
  final double stanceScore;
  final double headTiltDeg;
  final double eyeSteadinessScore;
  final double backliftPlaneDeg;
  final double frontKneeFlexionDeg;
  final double contactPadOffsetCm;
  final double runupStrideM;
  final double approachSpeedKph;
  final double frontKneeCollapseDeg;
  final double landingLoadNEst;
  final double releaseHeightM;
  final double lateralTrunkFlexionDeg;
  final double hipShoulderSepDeg;
  final String bat5AxisJson;
  final String bowl4AxisJson;
  const PoseTelemetryTableData({
    required this.id,
    required this.deliveryId,
    required this.keypoints3dJson,
    required this.stanceScore,
    required this.headTiltDeg,
    required this.eyeSteadinessScore,
    required this.backliftPlaneDeg,
    required this.frontKneeFlexionDeg,
    required this.contactPadOffsetCm,
    required this.runupStrideM,
    required this.approachSpeedKph,
    required this.frontKneeCollapseDeg,
    required this.landingLoadNEst,
    required this.releaseHeightM,
    required this.lateralTrunkFlexionDeg,
    required this.hipShoulderSepDeg,
    required this.bat5AxisJson,
    required this.bowl4AxisJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['delivery_id'] = Variable<String>(deliveryId);
    map['keypoints3d_json'] = Variable<String>(keypoints3dJson);
    map['stance_score'] = Variable<double>(stanceScore);
    map['head_tilt_deg'] = Variable<double>(headTiltDeg);
    map['eye_steadiness_score'] = Variable<double>(eyeSteadinessScore);
    map['backlift_plane_deg'] = Variable<double>(backliftPlaneDeg);
    map['front_knee_flexion_deg'] = Variable<double>(frontKneeFlexionDeg);
    map['contact_pad_offset_cm'] = Variable<double>(contactPadOffsetCm);
    map['runup_stride_m'] = Variable<double>(runupStrideM);
    map['approach_speed_kph'] = Variable<double>(approachSpeedKph);
    map['front_knee_collapse_deg'] = Variable<double>(frontKneeCollapseDeg);
    map['landing_load_n_est'] = Variable<double>(landingLoadNEst);
    map['release_height_m'] = Variable<double>(releaseHeightM);
    map['lateral_trunk_flexion_deg'] = Variable<double>(lateralTrunkFlexionDeg);
    map['hip_shoulder_sep_deg'] = Variable<double>(hipShoulderSepDeg);
    map['bat5_axis_json'] = Variable<String>(bat5AxisJson);
    map['bowl4_axis_json'] = Variable<String>(bowl4AxisJson);
    return map;
  }

  PoseTelemetryTableCompanion toCompanion(bool nullToAbsent) {
    return PoseTelemetryTableCompanion(
      id: Value(id),
      deliveryId: Value(deliveryId),
      keypoints3dJson: Value(keypoints3dJson),
      stanceScore: Value(stanceScore),
      headTiltDeg: Value(headTiltDeg),
      eyeSteadinessScore: Value(eyeSteadinessScore),
      backliftPlaneDeg: Value(backliftPlaneDeg),
      frontKneeFlexionDeg: Value(frontKneeFlexionDeg),
      contactPadOffsetCm: Value(contactPadOffsetCm),
      runupStrideM: Value(runupStrideM),
      approachSpeedKph: Value(approachSpeedKph),
      frontKneeCollapseDeg: Value(frontKneeCollapseDeg),
      landingLoadNEst: Value(landingLoadNEst),
      releaseHeightM: Value(releaseHeightM),
      lateralTrunkFlexionDeg: Value(lateralTrunkFlexionDeg),
      hipShoulderSepDeg: Value(hipShoulderSepDeg),
      bat5AxisJson: Value(bat5AxisJson),
      bowl4AxisJson: Value(bowl4AxisJson),
    );
  }

  factory PoseTelemetryTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PoseTelemetryTableData(
      id: serializer.fromJson<String>(json['id']),
      deliveryId: serializer.fromJson<String>(json['deliveryId']),
      keypoints3dJson: serializer.fromJson<String>(json['keypoints3dJson']),
      stanceScore: serializer.fromJson<double>(json['stanceScore']),
      headTiltDeg: serializer.fromJson<double>(json['headTiltDeg']),
      eyeSteadinessScore: serializer.fromJson<double>(
        json['eyeSteadinessScore'],
      ),
      backliftPlaneDeg: serializer.fromJson<double>(json['backliftPlaneDeg']),
      frontKneeFlexionDeg: serializer.fromJson<double>(
        json['frontKneeFlexionDeg'],
      ),
      contactPadOffsetCm: serializer.fromJson<double>(
        json['contactPadOffsetCm'],
      ),
      runupStrideM: serializer.fromJson<double>(json['runupStrideM']),
      approachSpeedKph: serializer.fromJson<double>(json['approachSpeedKph']),
      frontKneeCollapseDeg: serializer.fromJson<double>(
        json['frontKneeCollapseDeg'],
      ),
      landingLoadNEst: serializer.fromJson<double>(json['landingLoadNEst']),
      releaseHeightM: serializer.fromJson<double>(json['releaseHeightM']),
      lateralTrunkFlexionDeg: serializer.fromJson<double>(
        json['lateralTrunkFlexionDeg'],
      ),
      hipShoulderSepDeg: serializer.fromJson<double>(json['hipShoulderSepDeg']),
      bat5AxisJson: serializer.fromJson<String>(json['bat5AxisJson']),
      bowl4AxisJson: serializer.fromJson<String>(json['bowl4AxisJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deliveryId': serializer.toJson<String>(deliveryId),
      'keypoints3dJson': serializer.toJson<String>(keypoints3dJson),
      'stanceScore': serializer.toJson<double>(stanceScore),
      'headTiltDeg': serializer.toJson<double>(headTiltDeg),
      'eyeSteadinessScore': serializer.toJson<double>(eyeSteadinessScore),
      'backliftPlaneDeg': serializer.toJson<double>(backliftPlaneDeg),
      'frontKneeFlexionDeg': serializer.toJson<double>(frontKneeFlexionDeg),
      'contactPadOffsetCm': serializer.toJson<double>(contactPadOffsetCm),
      'runupStrideM': serializer.toJson<double>(runupStrideM),
      'approachSpeedKph': serializer.toJson<double>(approachSpeedKph),
      'frontKneeCollapseDeg': serializer.toJson<double>(frontKneeCollapseDeg),
      'landingLoadNEst': serializer.toJson<double>(landingLoadNEst),
      'releaseHeightM': serializer.toJson<double>(releaseHeightM),
      'lateralTrunkFlexionDeg': serializer.toJson<double>(
        lateralTrunkFlexionDeg,
      ),
      'hipShoulderSepDeg': serializer.toJson<double>(hipShoulderSepDeg),
      'bat5AxisJson': serializer.toJson<String>(bat5AxisJson),
      'bowl4AxisJson': serializer.toJson<String>(bowl4AxisJson),
    };
  }

  PoseTelemetryTableData copyWith({
    String? id,
    String? deliveryId,
    String? keypoints3dJson,
    double? stanceScore,
    double? headTiltDeg,
    double? eyeSteadinessScore,
    double? backliftPlaneDeg,
    double? frontKneeFlexionDeg,
    double? contactPadOffsetCm,
    double? runupStrideM,
    double? approachSpeedKph,
    double? frontKneeCollapseDeg,
    double? landingLoadNEst,
    double? releaseHeightM,
    double? lateralTrunkFlexionDeg,
    double? hipShoulderSepDeg,
    String? bat5AxisJson,
    String? bowl4AxisJson,
  }) => PoseTelemetryTableData(
    id: id ?? this.id,
    deliveryId: deliveryId ?? this.deliveryId,
    keypoints3dJson: keypoints3dJson ?? this.keypoints3dJson,
    stanceScore: stanceScore ?? this.stanceScore,
    headTiltDeg: headTiltDeg ?? this.headTiltDeg,
    eyeSteadinessScore: eyeSteadinessScore ?? this.eyeSteadinessScore,
    backliftPlaneDeg: backliftPlaneDeg ?? this.backliftPlaneDeg,
    frontKneeFlexionDeg: frontKneeFlexionDeg ?? this.frontKneeFlexionDeg,
    contactPadOffsetCm: contactPadOffsetCm ?? this.contactPadOffsetCm,
    runupStrideM: runupStrideM ?? this.runupStrideM,
    approachSpeedKph: approachSpeedKph ?? this.approachSpeedKph,
    frontKneeCollapseDeg: frontKneeCollapseDeg ?? this.frontKneeCollapseDeg,
    landingLoadNEst: landingLoadNEst ?? this.landingLoadNEst,
    releaseHeightM: releaseHeightM ?? this.releaseHeightM,
    lateralTrunkFlexionDeg:
        lateralTrunkFlexionDeg ?? this.lateralTrunkFlexionDeg,
    hipShoulderSepDeg: hipShoulderSepDeg ?? this.hipShoulderSepDeg,
    bat5AxisJson: bat5AxisJson ?? this.bat5AxisJson,
    bowl4AxisJson: bowl4AxisJson ?? this.bowl4AxisJson,
  );
  PoseTelemetryTableData copyWithCompanion(PoseTelemetryTableCompanion data) {
    return PoseTelemetryTableData(
      id: data.id.present ? data.id.value : this.id,
      deliveryId: data.deliveryId.present
          ? data.deliveryId.value
          : this.deliveryId,
      keypoints3dJson: data.keypoints3dJson.present
          ? data.keypoints3dJson.value
          : this.keypoints3dJson,
      stanceScore: data.stanceScore.present
          ? data.stanceScore.value
          : this.stanceScore,
      headTiltDeg: data.headTiltDeg.present
          ? data.headTiltDeg.value
          : this.headTiltDeg,
      eyeSteadinessScore: data.eyeSteadinessScore.present
          ? data.eyeSteadinessScore.value
          : this.eyeSteadinessScore,
      backliftPlaneDeg: data.backliftPlaneDeg.present
          ? data.backliftPlaneDeg.value
          : this.backliftPlaneDeg,
      frontKneeFlexionDeg: data.frontKneeFlexionDeg.present
          ? data.frontKneeFlexionDeg.value
          : this.frontKneeFlexionDeg,
      contactPadOffsetCm: data.contactPadOffsetCm.present
          ? data.contactPadOffsetCm.value
          : this.contactPadOffsetCm,
      runupStrideM: data.runupStrideM.present
          ? data.runupStrideM.value
          : this.runupStrideM,
      approachSpeedKph: data.approachSpeedKph.present
          ? data.approachSpeedKph.value
          : this.approachSpeedKph,
      frontKneeCollapseDeg: data.frontKneeCollapseDeg.present
          ? data.frontKneeCollapseDeg.value
          : this.frontKneeCollapseDeg,
      landingLoadNEst: data.landingLoadNEst.present
          ? data.landingLoadNEst.value
          : this.landingLoadNEst,
      releaseHeightM: data.releaseHeightM.present
          ? data.releaseHeightM.value
          : this.releaseHeightM,
      lateralTrunkFlexionDeg: data.lateralTrunkFlexionDeg.present
          ? data.lateralTrunkFlexionDeg.value
          : this.lateralTrunkFlexionDeg,
      hipShoulderSepDeg: data.hipShoulderSepDeg.present
          ? data.hipShoulderSepDeg.value
          : this.hipShoulderSepDeg,
      bat5AxisJson: data.bat5AxisJson.present
          ? data.bat5AxisJson.value
          : this.bat5AxisJson,
      bowl4AxisJson: data.bowl4AxisJson.present
          ? data.bowl4AxisJson.value
          : this.bowl4AxisJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PoseTelemetryTableData(')
          ..write('id: $id, ')
          ..write('deliveryId: $deliveryId, ')
          ..write('keypoints3dJson: $keypoints3dJson, ')
          ..write('stanceScore: $stanceScore, ')
          ..write('headTiltDeg: $headTiltDeg, ')
          ..write('eyeSteadinessScore: $eyeSteadinessScore, ')
          ..write('backliftPlaneDeg: $backliftPlaneDeg, ')
          ..write('frontKneeFlexionDeg: $frontKneeFlexionDeg, ')
          ..write('contactPadOffsetCm: $contactPadOffsetCm, ')
          ..write('runupStrideM: $runupStrideM, ')
          ..write('approachSpeedKph: $approachSpeedKph, ')
          ..write('frontKneeCollapseDeg: $frontKneeCollapseDeg, ')
          ..write('landingLoadNEst: $landingLoadNEst, ')
          ..write('releaseHeightM: $releaseHeightM, ')
          ..write('lateralTrunkFlexionDeg: $lateralTrunkFlexionDeg, ')
          ..write('hipShoulderSepDeg: $hipShoulderSepDeg, ')
          ..write('bat5AxisJson: $bat5AxisJson, ')
          ..write('bowl4AxisJson: $bowl4AxisJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    deliveryId,
    keypoints3dJson,
    stanceScore,
    headTiltDeg,
    eyeSteadinessScore,
    backliftPlaneDeg,
    frontKneeFlexionDeg,
    contactPadOffsetCm,
    runupStrideM,
    approachSpeedKph,
    frontKneeCollapseDeg,
    landingLoadNEst,
    releaseHeightM,
    lateralTrunkFlexionDeg,
    hipShoulderSepDeg,
    bat5AxisJson,
    bowl4AxisJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PoseTelemetryTableData &&
          other.id == this.id &&
          other.deliveryId == this.deliveryId &&
          other.keypoints3dJson == this.keypoints3dJson &&
          other.stanceScore == this.stanceScore &&
          other.headTiltDeg == this.headTiltDeg &&
          other.eyeSteadinessScore == this.eyeSteadinessScore &&
          other.backliftPlaneDeg == this.backliftPlaneDeg &&
          other.frontKneeFlexionDeg == this.frontKneeFlexionDeg &&
          other.contactPadOffsetCm == this.contactPadOffsetCm &&
          other.runupStrideM == this.runupStrideM &&
          other.approachSpeedKph == this.approachSpeedKph &&
          other.frontKneeCollapseDeg == this.frontKneeCollapseDeg &&
          other.landingLoadNEst == this.landingLoadNEst &&
          other.releaseHeightM == this.releaseHeightM &&
          other.lateralTrunkFlexionDeg == this.lateralTrunkFlexionDeg &&
          other.hipShoulderSepDeg == this.hipShoulderSepDeg &&
          other.bat5AxisJson == this.bat5AxisJson &&
          other.bowl4AxisJson == this.bowl4AxisJson);
}

class PoseTelemetryTableCompanion
    extends UpdateCompanion<PoseTelemetryTableData> {
  final Value<String> id;
  final Value<String> deliveryId;
  final Value<String> keypoints3dJson;
  final Value<double> stanceScore;
  final Value<double> headTiltDeg;
  final Value<double> eyeSteadinessScore;
  final Value<double> backliftPlaneDeg;
  final Value<double> frontKneeFlexionDeg;
  final Value<double> contactPadOffsetCm;
  final Value<double> runupStrideM;
  final Value<double> approachSpeedKph;
  final Value<double> frontKneeCollapseDeg;
  final Value<double> landingLoadNEst;
  final Value<double> releaseHeightM;
  final Value<double> lateralTrunkFlexionDeg;
  final Value<double> hipShoulderSepDeg;
  final Value<String> bat5AxisJson;
  final Value<String> bowl4AxisJson;
  final Value<int> rowid;
  const PoseTelemetryTableCompanion({
    this.id = const Value.absent(),
    this.deliveryId = const Value.absent(),
    this.keypoints3dJson = const Value.absent(),
    this.stanceScore = const Value.absent(),
    this.headTiltDeg = const Value.absent(),
    this.eyeSteadinessScore = const Value.absent(),
    this.backliftPlaneDeg = const Value.absent(),
    this.frontKneeFlexionDeg = const Value.absent(),
    this.contactPadOffsetCm = const Value.absent(),
    this.runupStrideM = const Value.absent(),
    this.approachSpeedKph = const Value.absent(),
    this.frontKneeCollapseDeg = const Value.absent(),
    this.landingLoadNEst = const Value.absent(),
    this.releaseHeightM = const Value.absent(),
    this.lateralTrunkFlexionDeg = const Value.absent(),
    this.hipShoulderSepDeg = const Value.absent(),
    this.bat5AxisJson = const Value.absent(),
    this.bowl4AxisJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PoseTelemetryTableCompanion.insert({
    required String id,
    required String deliveryId,
    this.keypoints3dJson = const Value.absent(),
    required double stanceScore,
    required double headTiltDeg,
    required double eyeSteadinessScore,
    required double backliftPlaneDeg,
    required double frontKneeFlexionDeg,
    required double contactPadOffsetCm,
    required double runupStrideM,
    required double approachSpeedKph,
    required double frontKneeCollapseDeg,
    required double landingLoadNEst,
    required double releaseHeightM,
    required double lateralTrunkFlexionDeg,
    required double hipShoulderSepDeg,
    this.bat5AxisJson = const Value.absent(),
    this.bowl4AxisJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       deliveryId = Value(deliveryId),
       stanceScore = Value(stanceScore),
       headTiltDeg = Value(headTiltDeg),
       eyeSteadinessScore = Value(eyeSteadinessScore),
       backliftPlaneDeg = Value(backliftPlaneDeg),
       frontKneeFlexionDeg = Value(frontKneeFlexionDeg),
       contactPadOffsetCm = Value(contactPadOffsetCm),
       runupStrideM = Value(runupStrideM),
       approachSpeedKph = Value(approachSpeedKph),
       frontKneeCollapseDeg = Value(frontKneeCollapseDeg),
       landingLoadNEst = Value(landingLoadNEst),
       releaseHeightM = Value(releaseHeightM),
       lateralTrunkFlexionDeg = Value(lateralTrunkFlexionDeg),
       hipShoulderSepDeg = Value(hipShoulderSepDeg);
  static Insertable<PoseTelemetryTableData> custom({
    Expression<String>? id,
    Expression<String>? deliveryId,
    Expression<String>? keypoints3dJson,
    Expression<double>? stanceScore,
    Expression<double>? headTiltDeg,
    Expression<double>? eyeSteadinessScore,
    Expression<double>? backliftPlaneDeg,
    Expression<double>? frontKneeFlexionDeg,
    Expression<double>? contactPadOffsetCm,
    Expression<double>? runupStrideM,
    Expression<double>? approachSpeedKph,
    Expression<double>? frontKneeCollapseDeg,
    Expression<double>? landingLoadNEst,
    Expression<double>? releaseHeightM,
    Expression<double>? lateralTrunkFlexionDeg,
    Expression<double>? hipShoulderSepDeg,
    Expression<String>? bat5AxisJson,
    Expression<String>? bowl4AxisJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deliveryId != null) 'delivery_id': deliveryId,
      if (keypoints3dJson != null) 'keypoints3d_json': keypoints3dJson,
      if (stanceScore != null) 'stance_score': stanceScore,
      if (headTiltDeg != null) 'head_tilt_deg': headTiltDeg,
      if (eyeSteadinessScore != null)
        'eye_steadiness_score': eyeSteadinessScore,
      if (backliftPlaneDeg != null) 'backlift_plane_deg': backliftPlaneDeg,
      if (frontKneeFlexionDeg != null)
        'front_knee_flexion_deg': frontKneeFlexionDeg,
      if (contactPadOffsetCm != null)
        'contact_pad_offset_cm': contactPadOffsetCm,
      if (runupStrideM != null) 'runup_stride_m': runupStrideM,
      if (approachSpeedKph != null) 'approach_speed_kph': approachSpeedKph,
      if (frontKneeCollapseDeg != null)
        'front_knee_collapse_deg': frontKneeCollapseDeg,
      if (landingLoadNEst != null) 'landing_load_n_est': landingLoadNEst,
      if (releaseHeightM != null) 'release_height_m': releaseHeightM,
      if (lateralTrunkFlexionDeg != null)
        'lateral_trunk_flexion_deg': lateralTrunkFlexionDeg,
      if (hipShoulderSepDeg != null) 'hip_shoulder_sep_deg': hipShoulderSepDeg,
      if (bat5AxisJson != null) 'bat5_axis_json': bat5AxisJson,
      if (bowl4AxisJson != null) 'bowl4_axis_json': bowl4AxisJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PoseTelemetryTableCompanion copyWith({
    Value<String>? id,
    Value<String>? deliveryId,
    Value<String>? keypoints3dJson,
    Value<double>? stanceScore,
    Value<double>? headTiltDeg,
    Value<double>? eyeSteadinessScore,
    Value<double>? backliftPlaneDeg,
    Value<double>? frontKneeFlexionDeg,
    Value<double>? contactPadOffsetCm,
    Value<double>? runupStrideM,
    Value<double>? approachSpeedKph,
    Value<double>? frontKneeCollapseDeg,
    Value<double>? landingLoadNEst,
    Value<double>? releaseHeightM,
    Value<double>? lateralTrunkFlexionDeg,
    Value<double>? hipShoulderSepDeg,
    Value<String>? bat5AxisJson,
    Value<String>? bowl4AxisJson,
    Value<int>? rowid,
  }) {
    return PoseTelemetryTableCompanion(
      id: id ?? this.id,
      deliveryId: deliveryId ?? this.deliveryId,
      keypoints3dJson: keypoints3dJson ?? this.keypoints3dJson,
      stanceScore: stanceScore ?? this.stanceScore,
      headTiltDeg: headTiltDeg ?? this.headTiltDeg,
      eyeSteadinessScore: eyeSteadinessScore ?? this.eyeSteadinessScore,
      backliftPlaneDeg: backliftPlaneDeg ?? this.backliftPlaneDeg,
      frontKneeFlexionDeg: frontKneeFlexionDeg ?? this.frontKneeFlexionDeg,
      contactPadOffsetCm: contactPadOffsetCm ?? this.contactPadOffsetCm,
      runupStrideM: runupStrideM ?? this.runupStrideM,
      approachSpeedKph: approachSpeedKph ?? this.approachSpeedKph,
      frontKneeCollapseDeg: frontKneeCollapseDeg ?? this.frontKneeCollapseDeg,
      landingLoadNEst: landingLoadNEst ?? this.landingLoadNEst,
      releaseHeightM: releaseHeightM ?? this.releaseHeightM,
      lateralTrunkFlexionDeg:
          lateralTrunkFlexionDeg ?? this.lateralTrunkFlexionDeg,
      hipShoulderSepDeg: hipShoulderSepDeg ?? this.hipShoulderSepDeg,
      bat5AxisJson: bat5AxisJson ?? this.bat5AxisJson,
      bowl4AxisJson: bowl4AxisJson ?? this.bowl4AxisJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (deliveryId.present) {
      map['delivery_id'] = Variable<String>(deliveryId.value);
    }
    if (keypoints3dJson.present) {
      map['keypoints3d_json'] = Variable<String>(keypoints3dJson.value);
    }
    if (stanceScore.present) {
      map['stance_score'] = Variable<double>(stanceScore.value);
    }
    if (headTiltDeg.present) {
      map['head_tilt_deg'] = Variable<double>(headTiltDeg.value);
    }
    if (eyeSteadinessScore.present) {
      map['eye_steadiness_score'] = Variable<double>(eyeSteadinessScore.value);
    }
    if (backliftPlaneDeg.present) {
      map['backlift_plane_deg'] = Variable<double>(backliftPlaneDeg.value);
    }
    if (frontKneeFlexionDeg.present) {
      map['front_knee_flexion_deg'] = Variable<double>(
        frontKneeFlexionDeg.value,
      );
    }
    if (contactPadOffsetCm.present) {
      map['contact_pad_offset_cm'] = Variable<double>(contactPadOffsetCm.value);
    }
    if (runupStrideM.present) {
      map['runup_stride_m'] = Variable<double>(runupStrideM.value);
    }
    if (approachSpeedKph.present) {
      map['approach_speed_kph'] = Variable<double>(approachSpeedKph.value);
    }
    if (frontKneeCollapseDeg.present) {
      map['front_knee_collapse_deg'] = Variable<double>(
        frontKneeCollapseDeg.value,
      );
    }
    if (landingLoadNEst.present) {
      map['landing_load_n_est'] = Variable<double>(landingLoadNEst.value);
    }
    if (releaseHeightM.present) {
      map['release_height_m'] = Variable<double>(releaseHeightM.value);
    }
    if (lateralTrunkFlexionDeg.present) {
      map['lateral_trunk_flexion_deg'] = Variable<double>(
        lateralTrunkFlexionDeg.value,
      );
    }
    if (hipShoulderSepDeg.present) {
      map['hip_shoulder_sep_deg'] = Variable<double>(hipShoulderSepDeg.value);
    }
    if (bat5AxisJson.present) {
      map['bat5_axis_json'] = Variable<String>(bat5AxisJson.value);
    }
    if (bowl4AxisJson.present) {
      map['bowl4_axis_json'] = Variable<String>(bowl4AxisJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PoseTelemetryTableCompanion(')
          ..write('id: $id, ')
          ..write('deliveryId: $deliveryId, ')
          ..write('keypoints3dJson: $keypoints3dJson, ')
          ..write('stanceScore: $stanceScore, ')
          ..write('headTiltDeg: $headTiltDeg, ')
          ..write('eyeSteadinessScore: $eyeSteadinessScore, ')
          ..write('backliftPlaneDeg: $backliftPlaneDeg, ')
          ..write('frontKneeFlexionDeg: $frontKneeFlexionDeg, ')
          ..write('contactPadOffsetCm: $contactPadOffsetCm, ')
          ..write('runupStrideM: $runupStrideM, ')
          ..write('approachSpeedKph: $approachSpeedKph, ')
          ..write('frontKneeCollapseDeg: $frontKneeCollapseDeg, ')
          ..write('landingLoadNEst: $landingLoadNEst, ')
          ..write('releaseHeightM: $releaseHeightM, ')
          ..write('lateralTrunkFlexionDeg: $lateralTrunkFlexionDeg, ')
          ..write('hipShoulderSepDeg: $hipShoulderSepDeg, ')
          ..write('bat5AxisJson: $bat5AxisJson, ')
          ..write('bowl4AxisJson: $bowl4AxisJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BatKinematicsTableTable extends BatKinematicsTable
    with TableInfo<$BatKinematicsTableTable, BatKinematicsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BatKinematicsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deliveryIdMeta = const VerificationMeta(
    'deliveryId',
  );
  @override
  late final GeneratedColumn<String> deliveryId = GeneratedColumn<String>(
    'delivery_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES deliveries (id)',
    ),
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('phone_cv'),
  );
  static const VerificationMeta _maxBatSpeedKphMeta = const VerificationMeta(
    'maxBatSpeedKph',
  );
  @override
  late final GeneratedColumn<double> maxBatSpeedKph = GeneratedColumn<double>(
    'max_bat_speed_kph',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _impactBatSpeedKphMeta = const VerificationMeta(
    'impactBatSpeedKph',
  );
  @override
  late final GeneratedColumn<double> impactBatSpeedKph =
      GeneratedColumn<double>(
        'impact_bat_speed_kph',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _powerWattsMeta = const VerificationMeta(
    'powerWatts',
  );
  @override
  late final GeneratedColumn<double> powerWatts = GeneratedColumn<double>(
    'power_watts',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _efficiencyPctMeta = const VerificationMeta(
    'efficiencyPct',
  );
  @override
  late final GeneratedColumn<double> efficiencyPct = GeneratedColumn<double>(
    'efficiency_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timeToImpactMsMeta = const VerificationMeta(
    'timeToImpactMs',
  );
  @override
  late final GeneratedColumn<double> timeToImpactMs = GeneratedColumn<double>(
    'time_to_impact_ms',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backliftAngleDegMeta = const VerificationMeta(
    'backliftAngleDeg',
  );
  @override
  late final GeneratedColumn<double> backliftAngleDeg = GeneratedColumn<double>(
    'backlift_angle_deg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backliftDirDegMeta = const VerificationMeta(
    'backliftDirDeg',
  );
  @override
  late final GeneratedColumn<double> backliftDirDeg = GeneratedColumn<double>(
    'backlift_dir_deg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _downswingAngleDegMeta = const VerificationMeta(
    'downswingAngleDeg',
  );
  @override
  late final GeneratedColumn<double> downswingAngleDeg =
      GeneratedColumn<double>(
        'downswing_angle_deg',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _downswingDirDegMeta = const VerificationMeta(
    'downswingDirDeg',
  );
  @override
  late final GeneratedColumn<double> downswingDirDeg = GeneratedColumn<double>(
    'downswing_dir_deg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _batFaceAngleDegMeta = const VerificationMeta(
    'batFaceAngleDeg',
  );
  @override
  late final GeneratedColumn<double> batFaceAngleDeg = GeneratedColumn<double>(
    'bat_face_angle_deg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _followThroughAngleDegMeta =
      const VerificationMeta('followThroughAngleDeg');
  @override
  late final GeneratedColumn<double> followThroughAngleDeg =
      GeneratedColumn<double>(
        'follow_through_angle_deg',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _swing3dPointsJsonMeta = const VerificationMeta(
    'swing3dPointsJson',
  );
  @override
  late final GeneratedColumn<String> swing3dPointsJson =
      GeneratedColumn<String>(
        'swing3d_points_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    deliveryId,
    source,
    maxBatSpeedKph,
    impactBatSpeedKph,
    powerWatts,
    efficiencyPct,
    timeToImpactMs,
    backliftAngleDeg,
    backliftDirDeg,
    downswingAngleDeg,
    downswingDirDeg,
    batFaceAngleDeg,
    followThroughAngleDeg,
    swing3dPointsJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bat_kinematics_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<BatKinematicsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('delivery_id')) {
      context.handle(
        _deliveryIdMeta,
        deliveryId.isAcceptableOrUnknown(data['delivery_id']!, _deliveryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deliveryIdMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('max_bat_speed_kph')) {
      context.handle(
        _maxBatSpeedKphMeta,
        maxBatSpeedKph.isAcceptableOrUnknown(
          data['max_bat_speed_kph']!,
          _maxBatSpeedKphMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maxBatSpeedKphMeta);
    }
    if (data.containsKey('impact_bat_speed_kph')) {
      context.handle(
        _impactBatSpeedKphMeta,
        impactBatSpeedKph.isAcceptableOrUnknown(
          data['impact_bat_speed_kph']!,
          _impactBatSpeedKphMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_impactBatSpeedKphMeta);
    }
    if (data.containsKey('power_watts')) {
      context.handle(
        _powerWattsMeta,
        powerWatts.isAcceptableOrUnknown(data['power_watts']!, _powerWattsMeta),
      );
    } else if (isInserting) {
      context.missing(_powerWattsMeta);
    }
    if (data.containsKey('efficiency_pct')) {
      context.handle(
        _efficiencyPctMeta,
        efficiencyPct.isAcceptableOrUnknown(
          data['efficiency_pct']!,
          _efficiencyPctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_efficiencyPctMeta);
    }
    if (data.containsKey('time_to_impact_ms')) {
      context.handle(
        _timeToImpactMsMeta,
        timeToImpactMs.isAcceptableOrUnknown(
          data['time_to_impact_ms']!,
          _timeToImpactMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timeToImpactMsMeta);
    }
    if (data.containsKey('backlift_angle_deg')) {
      context.handle(
        _backliftAngleDegMeta,
        backliftAngleDeg.isAcceptableOrUnknown(
          data['backlift_angle_deg']!,
          _backliftAngleDegMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_backliftAngleDegMeta);
    }
    if (data.containsKey('backlift_dir_deg')) {
      context.handle(
        _backliftDirDegMeta,
        backliftDirDeg.isAcceptableOrUnknown(
          data['backlift_dir_deg']!,
          _backliftDirDegMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_backliftDirDegMeta);
    }
    if (data.containsKey('downswing_angle_deg')) {
      context.handle(
        _downswingAngleDegMeta,
        downswingAngleDeg.isAcceptableOrUnknown(
          data['downswing_angle_deg']!,
          _downswingAngleDegMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_downswingAngleDegMeta);
    }
    if (data.containsKey('downswing_dir_deg')) {
      context.handle(
        _downswingDirDegMeta,
        downswingDirDeg.isAcceptableOrUnknown(
          data['downswing_dir_deg']!,
          _downswingDirDegMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_downswingDirDegMeta);
    }
    if (data.containsKey('bat_face_angle_deg')) {
      context.handle(
        _batFaceAngleDegMeta,
        batFaceAngleDeg.isAcceptableOrUnknown(
          data['bat_face_angle_deg']!,
          _batFaceAngleDegMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_batFaceAngleDegMeta);
    }
    if (data.containsKey('follow_through_angle_deg')) {
      context.handle(
        _followThroughAngleDegMeta,
        followThroughAngleDeg.isAcceptableOrUnknown(
          data['follow_through_angle_deg']!,
          _followThroughAngleDegMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_followThroughAngleDegMeta);
    }
    if (data.containsKey('swing3d_points_json')) {
      context.handle(
        _swing3dPointsJsonMeta,
        swing3dPointsJson.isAcceptableOrUnknown(
          data['swing3d_points_json']!,
          _swing3dPointsJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BatKinematicsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BatKinematicsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      deliveryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_id'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      maxBatSpeedKph: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_bat_speed_kph'],
      )!,
      impactBatSpeedKph: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}impact_bat_speed_kph'],
      )!,
      powerWatts: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}power_watts'],
      )!,
      efficiencyPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}efficiency_pct'],
      )!,
      timeToImpactMs: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}time_to_impact_ms'],
      )!,
      backliftAngleDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}backlift_angle_deg'],
      )!,
      backliftDirDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}backlift_dir_deg'],
      )!,
      downswingAngleDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}downswing_angle_deg'],
      )!,
      downswingDirDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}downswing_dir_deg'],
      )!,
      batFaceAngleDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bat_face_angle_deg'],
      )!,
      followThroughAngleDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}follow_through_angle_deg'],
      )!,
      swing3dPointsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}swing3d_points_json'],
      )!,
    );
  }

  @override
  $BatKinematicsTableTable createAlias(String alias) {
    return $BatKinematicsTableTable(attachedDatabase, alias);
  }
}

class BatKinematicsTableData extends DataClass
    implements Insertable<BatKinematicsTableData> {
  final String id;
  final String deliveryId;
  final String source;
  final double maxBatSpeedKph;
  final double impactBatSpeedKph;
  final double powerWatts;
  final double efficiencyPct;
  final double timeToImpactMs;
  final double backliftAngleDeg;
  final double backliftDirDeg;
  final double downswingAngleDeg;
  final double downswingDirDeg;
  final double batFaceAngleDeg;
  final double followThroughAngleDeg;
  final String swing3dPointsJson;
  const BatKinematicsTableData({
    required this.id,
    required this.deliveryId,
    required this.source,
    required this.maxBatSpeedKph,
    required this.impactBatSpeedKph,
    required this.powerWatts,
    required this.efficiencyPct,
    required this.timeToImpactMs,
    required this.backliftAngleDeg,
    required this.backliftDirDeg,
    required this.downswingAngleDeg,
    required this.downswingDirDeg,
    required this.batFaceAngleDeg,
    required this.followThroughAngleDeg,
    required this.swing3dPointsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['delivery_id'] = Variable<String>(deliveryId);
    map['source'] = Variable<String>(source);
    map['max_bat_speed_kph'] = Variable<double>(maxBatSpeedKph);
    map['impact_bat_speed_kph'] = Variable<double>(impactBatSpeedKph);
    map['power_watts'] = Variable<double>(powerWatts);
    map['efficiency_pct'] = Variable<double>(efficiencyPct);
    map['time_to_impact_ms'] = Variable<double>(timeToImpactMs);
    map['backlift_angle_deg'] = Variable<double>(backliftAngleDeg);
    map['backlift_dir_deg'] = Variable<double>(backliftDirDeg);
    map['downswing_angle_deg'] = Variable<double>(downswingAngleDeg);
    map['downswing_dir_deg'] = Variable<double>(downswingDirDeg);
    map['bat_face_angle_deg'] = Variable<double>(batFaceAngleDeg);
    map['follow_through_angle_deg'] = Variable<double>(followThroughAngleDeg);
    map['swing3d_points_json'] = Variable<String>(swing3dPointsJson);
    return map;
  }

  BatKinematicsTableCompanion toCompanion(bool nullToAbsent) {
    return BatKinematicsTableCompanion(
      id: Value(id),
      deliveryId: Value(deliveryId),
      source: Value(source),
      maxBatSpeedKph: Value(maxBatSpeedKph),
      impactBatSpeedKph: Value(impactBatSpeedKph),
      powerWatts: Value(powerWatts),
      efficiencyPct: Value(efficiencyPct),
      timeToImpactMs: Value(timeToImpactMs),
      backliftAngleDeg: Value(backliftAngleDeg),
      backliftDirDeg: Value(backliftDirDeg),
      downswingAngleDeg: Value(downswingAngleDeg),
      downswingDirDeg: Value(downswingDirDeg),
      batFaceAngleDeg: Value(batFaceAngleDeg),
      followThroughAngleDeg: Value(followThroughAngleDeg),
      swing3dPointsJson: Value(swing3dPointsJson),
    );
  }

  factory BatKinematicsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BatKinematicsTableData(
      id: serializer.fromJson<String>(json['id']),
      deliveryId: serializer.fromJson<String>(json['deliveryId']),
      source: serializer.fromJson<String>(json['source']),
      maxBatSpeedKph: serializer.fromJson<double>(json['maxBatSpeedKph']),
      impactBatSpeedKph: serializer.fromJson<double>(json['impactBatSpeedKph']),
      powerWatts: serializer.fromJson<double>(json['powerWatts']),
      efficiencyPct: serializer.fromJson<double>(json['efficiencyPct']),
      timeToImpactMs: serializer.fromJson<double>(json['timeToImpactMs']),
      backliftAngleDeg: serializer.fromJson<double>(json['backliftAngleDeg']),
      backliftDirDeg: serializer.fromJson<double>(json['backliftDirDeg']),
      downswingAngleDeg: serializer.fromJson<double>(json['downswingAngleDeg']),
      downswingDirDeg: serializer.fromJson<double>(json['downswingDirDeg']),
      batFaceAngleDeg: serializer.fromJson<double>(json['batFaceAngleDeg']),
      followThroughAngleDeg: serializer.fromJson<double>(
        json['followThroughAngleDeg'],
      ),
      swing3dPointsJson: serializer.fromJson<String>(json['swing3dPointsJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deliveryId': serializer.toJson<String>(deliveryId),
      'source': serializer.toJson<String>(source),
      'maxBatSpeedKph': serializer.toJson<double>(maxBatSpeedKph),
      'impactBatSpeedKph': serializer.toJson<double>(impactBatSpeedKph),
      'powerWatts': serializer.toJson<double>(powerWatts),
      'efficiencyPct': serializer.toJson<double>(efficiencyPct),
      'timeToImpactMs': serializer.toJson<double>(timeToImpactMs),
      'backliftAngleDeg': serializer.toJson<double>(backliftAngleDeg),
      'backliftDirDeg': serializer.toJson<double>(backliftDirDeg),
      'downswingAngleDeg': serializer.toJson<double>(downswingAngleDeg),
      'downswingDirDeg': serializer.toJson<double>(downswingDirDeg),
      'batFaceAngleDeg': serializer.toJson<double>(batFaceAngleDeg),
      'followThroughAngleDeg': serializer.toJson<double>(followThroughAngleDeg),
      'swing3dPointsJson': serializer.toJson<String>(swing3dPointsJson),
    };
  }

  BatKinematicsTableData copyWith({
    String? id,
    String? deliveryId,
    String? source,
    double? maxBatSpeedKph,
    double? impactBatSpeedKph,
    double? powerWatts,
    double? efficiencyPct,
    double? timeToImpactMs,
    double? backliftAngleDeg,
    double? backliftDirDeg,
    double? downswingAngleDeg,
    double? downswingDirDeg,
    double? batFaceAngleDeg,
    double? followThroughAngleDeg,
    String? swing3dPointsJson,
  }) => BatKinematicsTableData(
    id: id ?? this.id,
    deliveryId: deliveryId ?? this.deliveryId,
    source: source ?? this.source,
    maxBatSpeedKph: maxBatSpeedKph ?? this.maxBatSpeedKph,
    impactBatSpeedKph: impactBatSpeedKph ?? this.impactBatSpeedKph,
    powerWatts: powerWatts ?? this.powerWatts,
    efficiencyPct: efficiencyPct ?? this.efficiencyPct,
    timeToImpactMs: timeToImpactMs ?? this.timeToImpactMs,
    backliftAngleDeg: backliftAngleDeg ?? this.backliftAngleDeg,
    backliftDirDeg: backliftDirDeg ?? this.backliftDirDeg,
    downswingAngleDeg: downswingAngleDeg ?? this.downswingAngleDeg,
    downswingDirDeg: downswingDirDeg ?? this.downswingDirDeg,
    batFaceAngleDeg: batFaceAngleDeg ?? this.batFaceAngleDeg,
    followThroughAngleDeg: followThroughAngleDeg ?? this.followThroughAngleDeg,
    swing3dPointsJson: swing3dPointsJson ?? this.swing3dPointsJson,
  );
  BatKinematicsTableData copyWithCompanion(BatKinematicsTableCompanion data) {
    return BatKinematicsTableData(
      id: data.id.present ? data.id.value : this.id,
      deliveryId: data.deliveryId.present
          ? data.deliveryId.value
          : this.deliveryId,
      source: data.source.present ? data.source.value : this.source,
      maxBatSpeedKph: data.maxBatSpeedKph.present
          ? data.maxBatSpeedKph.value
          : this.maxBatSpeedKph,
      impactBatSpeedKph: data.impactBatSpeedKph.present
          ? data.impactBatSpeedKph.value
          : this.impactBatSpeedKph,
      powerWatts: data.powerWatts.present
          ? data.powerWatts.value
          : this.powerWatts,
      efficiencyPct: data.efficiencyPct.present
          ? data.efficiencyPct.value
          : this.efficiencyPct,
      timeToImpactMs: data.timeToImpactMs.present
          ? data.timeToImpactMs.value
          : this.timeToImpactMs,
      backliftAngleDeg: data.backliftAngleDeg.present
          ? data.backliftAngleDeg.value
          : this.backliftAngleDeg,
      backliftDirDeg: data.backliftDirDeg.present
          ? data.backliftDirDeg.value
          : this.backliftDirDeg,
      downswingAngleDeg: data.downswingAngleDeg.present
          ? data.downswingAngleDeg.value
          : this.downswingAngleDeg,
      downswingDirDeg: data.downswingDirDeg.present
          ? data.downswingDirDeg.value
          : this.downswingDirDeg,
      batFaceAngleDeg: data.batFaceAngleDeg.present
          ? data.batFaceAngleDeg.value
          : this.batFaceAngleDeg,
      followThroughAngleDeg: data.followThroughAngleDeg.present
          ? data.followThroughAngleDeg.value
          : this.followThroughAngleDeg,
      swing3dPointsJson: data.swing3dPointsJson.present
          ? data.swing3dPointsJson.value
          : this.swing3dPointsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BatKinematicsTableData(')
          ..write('id: $id, ')
          ..write('deliveryId: $deliveryId, ')
          ..write('source: $source, ')
          ..write('maxBatSpeedKph: $maxBatSpeedKph, ')
          ..write('impactBatSpeedKph: $impactBatSpeedKph, ')
          ..write('powerWatts: $powerWatts, ')
          ..write('efficiencyPct: $efficiencyPct, ')
          ..write('timeToImpactMs: $timeToImpactMs, ')
          ..write('backliftAngleDeg: $backliftAngleDeg, ')
          ..write('backliftDirDeg: $backliftDirDeg, ')
          ..write('downswingAngleDeg: $downswingAngleDeg, ')
          ..write('downswingDirDeg: $downswingDirDeg, ')
          ..write('batFaceAngleDeg: $batFaceAngleDeg, ')
          ..write('followThroughAngleDeg: $followThroughAngleDeg, ')
          ..write('swing3dPointsJson: $swing3dPointsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    deliveryId,
    source,
    maxBatSpeedKph,
    impactBatSpeedKph,
    powerWatts,
    efficiencyPct,
    timeToImpactMs,
    backliftAngleDeg,
    backliftDirDeg,
    downswingAngleDeg,
    downswingDirDeg,
    batFaceAngleDeg,
    followThroughAngleDeg,
    swing3dPointsJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BatKinematicsTableData &&
          other.id == this.id &&
          other.deliveryId == this.deliveryId &&
          other.source == this.source &&
          other.maxBatSpeedKph == this.maxBatSpeedKph &&
          other.impactBatSpeedKph == this.impactBatSpeedKph &&
          other.powerWatts == this.powerWatts &&
          other.efficiencyPct == this.efficiencyPct &&
          other.timeToImpactMs == this.timeToImpactMs &&
          other.backliftAngleDeg == this.backliftAngleDeg &&
          other.backliftDirDeg == this.backliftDirDeg &&
          other.downswingAngleDeg == this.downswingAngleDeg &&
          other.downswingDirDeg == this.downswingDirDeg &&
          other.batFaceAngleDeg == this.batFaceAngleDeg &&
          other.followThroughAngleDeg == this.followThroughAngleDeg &&
          other.swing3dPointsJson == this.swing3dPointsJson);
}

class BatKinematicsTableCompanion
    extends UpdateCompanion<BatKinematicsTableData> {
  final Value<String> id;
  final Value<String> deliveryId;
  final Value<String> source;
  final Value<double> maxBatSpeedKph;
  final Value<double> impactBatSpeedKph;
  final Value<double> powerWatts;
  final Value<double> efficiencyPct;
  final Value<double> timeToImpactMs;
  final Value<double> backliftAngleDeg;
  final Value<double> backliftDirDeg;
  final Value<double> downswingAngleDeg;
  final Value<double> downswingDirDeg;
  final Value<double> batFaceAngleDeg;
  final Value<double> followThroughAngleDeg;
  final Value<String> swing3dPointsJson;
  final Value<int> rowid;
  const BatKinematicsTableCompanion({
    this.id = const Value.absent(),
    this.deliveryId = const Value.absent(),
    this.source = const Value.absent(),
    this.maxBatSpeedKph = const Value.absent(),
    this.impactBatSpeedKph = const Value.absent(),
    this.powerWatts = const Value.absent(),
    this.efficiencyPct = const Value.absent(),
    this.timeToImpactMs = const Value.absent(),
    this.backliftAngleDeg = const Value.absent(),
    this.backliftDirDeg = const Value.absent(),
    this.downswingAngleDeg = const Value.absent(),
    this.downswingDirDeg = const Value.absent(),
    this.batFaceAngleDeg = const Value.absent(),
    this.followThroughAngleDeg = const Value.absent(),
    this.swing3dPointsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BatKinematicsTableCompanion.insert({
    required String id,
    required String deliveryId,
    this.source = const Value.absent(),
    required double maxBatSpeedKph,
    required double impactBatSpeedKph,
    required double powerWatts,
    required double efficiencyPct,
    required double timeToImpactMs,
    required double backliftAngleDeg,
    required double backliftDirDeg,
    required double downswingAngleDeg,
    required double downswingDirDeg,
    required double batFaceAngleDeg,
    required double followThroughAngleDeg,
    this.swing3dPointsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       deliveryId = Value(deliveryId),
       maxBatSpeedKph = Value(maxBatSpeedKph),
       impactBatSpeedKph = Value(impactBatSpeedKph),
       powerWatts = Value(powerWatts),
       efficiencyPct = Value(efficiencyPct),
       timeToImpactMs = Value(timeToImpactMs),
       backliftAngleDeg = Value(backliftAngleDeg),
       backliftDirDeg = Value(backliftDirDeg),
       downswingAngleDeg = Value(downswingAngleDeg),
       downswingDirDeg = Value(downswingDirDeg),
       batFaceAngleDeg = Value(batFaceAngleDeg),
       followThroughAngleDeg = Value(followThroughAngleDeg);
  static Insertable<BatKinematicsTableData> custom({
    Expression<String>? id,
    Expression<String>? deliveryId,
    Expression<String>? source,
    Expression<double>? maxBatSpeedKph,
    Expression<double>? impactBatSpeedKph,
    Expression<double>? powerWatts,
    Expression<double>? efficiencyPct,
    Expression<double>? timeToImpactMs,
    Expression<double>? backliftAngleDeg,
    Expression<double>? backliftDirDeg,
    Expression<double>? downswingAngleDeg,
    Expression<double>? downswingDirDeg,
    Expression<double>? batFaceAngleDeg,
    Expression<double>? followThroughAngleDeg,
    Expression<String>? swing3dPointsJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deliveryId != null) 'delivery_id': deliveryId,
      if (source != null) 'source': source,
      if (maxBatSpeedKph != null) 'max_bat_speed_kph': maxBatSpeedKph,
      if (impactBatSpeedKph != null) 'impact_bat_speed_kph': impactBatSpeedKph,
      if (powerWatts != null) 'power_watts': powerWatts,
      if (efficiencyPct != null) 'efficiency_pct': efficiencyPct,
      if (timeToImpactMs != null) 'time_to_impact_ms': timeToImpactMs,
      if (backliftAngleDeg != null) 'backlift_angle_deg': backliftAngleDeg,
      if (backliftDirDeg != null) 'backlift_dir_deg': backliftDirDeg,
      if (downswingAngleDeg != null) 'downswing_angle_deg': downswingAngleDeg,
      if (downswingDirDeg != null) 'downswing_dir_deg': downswingDirDeg,
      if (batFaceAngleDeg != null) 'bat_face_angle_deg': batFaceAngleDeg,
      if (followThroughAngleDeg != null)
        'follow_through_angle_deg': followThroughAngleDeg,
      if (swing3dPointsJson != null) 'swing3d_points_json': swing3dPointsJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BatKinematicsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? deliveryId,
    Value<String>? source,
    Value<double>? maxBatSpeedKph,
    Value<double>? impactBatSpeedKph,
    Value<double>? powerWatts,
    Value<double>? efficiencyPct,
    Value<double>? timeToImpactMs,
    Value<double>? backliftAngleDeg,
    Value<double>? backliftDirDeg,
    Value<double>? downswingAngleDeg,
    Value<double>? downswingDirDeg,
    Value<double>? batFaceAngleDeg,
    Value<double>? followThroughAngleDeg,
    Value<String>? swing3dPointsJson,
    Value<int>? rowid,
  }) {
    return BatKinematicsTableCompanion(
      id: id ?? this.id,
      deliveryId: deliveryId ?? this.deliveryId,
      source: source ?? this.source,
      maxBatSpeedKph: maxBatSpeedKph ?? this.maxBatSpeedKph,
      impactBatSpeedKph: impactBatSpeedKph ?? this.impactBatSpeedKph,
      powerWatts: powerWatts ?? this.powerWatts,
      efficiencyPct: efficiencyPct ?? this.efficiencyPct,
      timeToImpactMs: timeToImpactMs ?? this.timeToImpactMs,
      backliftAngleDeg: backliftAngleDeg ?? this.backliftAngleDeg,
      backliftDirDeg: backliftDirDeg ?? this.backliftDirDeg,
      downswingAngleDeg: downswingAngleDeg ?? this.downswingAngleDeg,
      downswingDirDeg: downswingDirDeg ?? this.downswingDirDeg,
      batFaceAngleDeg: batFaceAngleDeg ?? this.batFaceAngleDeg,
      followThroughAngleDeg:
          followThroughAngleDeg ?? this.followThroughAngleDeg,
      swing3dPointsJson: swing3dPointsJson ?? this.swing3dPointsJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (deliveryId.present) {
      map['delivery_id'] = Variable<String>(deliveryId.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (maxBatSpeedKph.present) {
      map['max_bat_speed_kph'] = Variable<double>(maxBatSpeedKph.value);
    }
    if (impactBatSpeedKph.present) {
      map['impact_bat_speed_kph'] = Variable<double>(impactBatSpeedKph.value);
    }
    if (powerWatts.present) {
      map['power_watts'] = Variable<double>(powerWatts.value);
    }
    if (efficiencyPct.present) {
      map['efficiency_pct'] = Variable<double>(efficiencyPct.value);
    }
    if (timeToImpactMs.present) {
      map['time_to_impact_ms'] = Variable<double>(timeToImpactMs.value);
    }
    if (backliftAngleDeg.present) {
      map['backlift_angle_deg'] = Variable<double>(backliftAngleDeg.value);
    }
    if (backliftDirDeg.present) {
      map['backlift_dir_deg'] = Variable<double>(backliftDirDeg.value);
    }
    if (downswingAngleDeg.present) {
      map['downswing_angle_deg'] = Variable<double>(downswingAngleDeg.value);
    }
    if (downswingDirDeg.present) {
      map['downswing_dir_deg'] = Variable<double>(downswingDirDeg.value);
    }
    if (batFaceAngleDeg.present) {
      map['bat_face_angle_deg'] = Variable<double>(batFaceAngleDeg.value);
    }
    if (followThroughAngleDeg.present) {
      map['follow_through_angle_deg'] = Variable<double>(
        followThroughAngleDeg.value,
      );
    }
    if (swing3dPointsJson.present) {
      map['swing3d_points_json'] = Variable<String>(swing3dPointsJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BatKinematicsTableCompanion(')
          ..write('id: $id, ')
          ..write('deliveryId: $deliveryId, ')
          ..write('source: $source, ')
          ..write('maxBatSpeedKph: $maxBatSpeedKph, ')
          ..write('impactBatSpeedKph: $impactBatSpeedKph, ')
          ..write('powerWatts: $powerWatts, ')
          ..write('efficiencyPct: $efficiencyPct, ')
          ..write('timeToImpactMs: $timeToImpactMs, ')
          ..write('backliftAngleDeg: $backliftAngleDeg, ')
          ..write('backliftDirDeg: $backliftDirDeg, ')
          ..write('downswingAngleDeg: $downswingAngleDeg, ')
          ..write('downswingDirDeg: $downswingDirDeg, ')
          ..write('batFaceAngleDeg: $batFaceAngleDeg, ')
          ..write('followThroughAngleDeg: $followThroughAngleDeg, ')
          ..write('swing3dPointsJson: $swing3dPointsJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InjuryAlertsTable extends InjuryAlerts
    with TableInfo<$InjuryAlertsTable, InjuryAlert> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InjuryAlertsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deliveryIdMeta = const VerificationMeta(
    'deliveryId',
  );
  @override
  late final GeneratedColumn<String> deliveryId = GeneratedColumn<String>(
    'delivery_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES deliveries (id)',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _alertTypeMeta = const VerificationMeta(
    'alertType',
  );
  @override
  late final GeneratedColumn<String> alertType = GeneratedColumn<String>(
    'alert_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _severityMeta = const VerificationMeta(
    'severity',
  );
  @override
  late final GeneratedColumn<String> severity = GeneratedColumn<String>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measuredValueMeta = const VerificationMeta(
    'measuredValue',
  );
  @override
  late final GeneratedColumn<double> measuredValue = GeneratedColumn<double>(
    'measured_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _thresholdValueMeta = const VerificationMeta(
    'thresholdValue',
  );
  @override
  late final GeneratedColumn<double> thresholdValue = GeneratedColumn<double>(
    'threshold_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acknowledgedMeta = const VerificationMeta(
    'acknowledged',
  );
  @override
  late final GeneratedColumn<bool> acknowledged = GeneratedColumn<bool>(
    'acknowledged',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("acknowledged" IN (0, 1))',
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
    deliveryId,
    userId,
    alertType,
    severity,
    measuredValue,
    thresholdValue,
    message,
    acknowledged,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'injury_alerts';
  @override
  VerificationContext validateIntegrity(
    Insertable<InjuryAlert> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('delivery_id')) {
      context.handle(
        _deliveryIdMeta,
        deliveryId.isAcceptableOrUnknown(data['delivery_id']!, _deliveryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deliveryIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('alert_type')) {
      context.handle(
        _alertTypeMeta,
        alertType.isAcceptableOrUnknown(data['alert_type']!, _alertTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_alertTypeMeta);
    }
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    } else if (isInserting) {
      context.missing(_severityMeta);
    }
    if (data.containsKey('measured_value')) {
      context.handle(
        _measuredValueMeta,
        measuredValue.isAcceptableOrUnknown(
          data['measured_value']!,
          _measuredValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measuredValueMeta);
    }
    if (data.containsKey('threshold_value')) {
      context.handle(
        _thresholdValueMeta,
        thresholdValue.isAcceptableOrUnknown(
          data['threshold_value']!,
          _thresholdValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_thresholdValueMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('acknowledged')) {
      context.handle(
        _acknowledgedMeta,
        acknowledged.isAcceptableOrUnknown(
          data['acknowledged']!,
          _acknowledgedMeta,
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
  InjuryAlert map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InjuryAlert(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      deliveryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      alertType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alert_type'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}severity'],
      )!,
      measuredValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}measured_value'],
      )!,
      thresholdValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}threshold_value'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
      acknowledged: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}acknowledged'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $InjuryAlertsTable createAlias(String alias) {
    return $InjuryAlertsTable(attachedDatabase, alias);
  }
}

class InjuryAlert extends DataClass implements Insertable<InjuryAlert> {
  final String id;
  final String deliveryId;
  final String userId;
  final String alertType;
  final String severity;
  final double measuredValue;
  final double thresholdValue;
  final String message;
  final bool acknowledged;
  final DateTime createdAt;
  const InjuryAlert({
    required this.id,
    required this.deliveryId,
    required this.userId,
    required this.alertType,
    required this.severity,
    required this.measuredValue,
    required this.thresholdValue,
    required this.message,
    required this.acknowledged,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['delivery_id'] = Variable<String>(deliveryId);
    map['user_id'] = Variable<String>(userId);
    map['alert_type'] = Variable<String>(alertType);
    map['severity'] = Variable<String>(severity);
    map['measured_value'] = Variable<double>(measuredValue);
    map['threshold_value'] = Variable<double>(thresholdValue);
    map['message'] = Variable<String>(message);
    map['acknowledged'] = Variable<bool>(acknowledged);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  InjuryAlertsCompanion toCompanion(bool nullToAbsent) {
    return InjuryAlertsCompanion(
      id: Value(id),
      deliveryId: Value(deliveryId),
      userId: Value(userId),
      alertType: Value(alertType),
      severity: Value(severity),
      measuredValue: Value(measuredValue),
      thresholdValue: Value(thresholdValue),
      message: Value(message),
      acknowledged: Value(acknowledged),
      createdAt: Value(createdAt),
    );
  }

  factory InjuryAlert.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InjuryAlert(
      id: serializer.fromJson<String>(json['id']),
      deliveryId: serializer.fromJson<String>(json['deliveryId']),
      userId: serializer.fromJson<String>(json['userId']),
      alertType: serializer.fromJson<String>(json['alertType']),
      severity: serializer.fromJson<String>(json['severity']),
      measuredValue: serializer.fromJson<double>(json['measuredValue']),
      thresholdValue: serializer.fromJson<double>(json['thresholdValue']),
      message: serializer.fromJson<String>(json['message']),
      acknowledged: serializer.fromJson<bool>(json['acknowledged']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deliveryId': serializer.toJson<String>(deliveryId),
      'userId': serializer.toJson<String>(userId),
      'alertType': serializer.toJson<String>(alertType),
      'severity': serializer.toJson<String>(severity),
      'measuredValue': serializer.toJson<double>(measuredValue),
      'thresholdValue': serializer.toJson<double>(thresholdValue),
      'message': serializer.toJson<String>(message),
      'acknowledged': serializer.toJson<bool>(acknowledged),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  InjuryAlert copyWith({
    String? id,
    String? deliveryId,
    String? userId,
    String? alertType,
    String? severity,
    double? measuredValue,
    double? thresholdValue,
    String? message,
    bool? acknowledged,
    DateTime? createdAt,
  }) => InjuryAlert(
    id: id ?? this.id,
    deliveryId: deliveryId ?? this.deliveryId,
    userId: userId ?? this.userId,
    alertType: alertType ?? this.alertType,
    severity: severity ?? this.severity,
    measuredValue: measuredValue ?? this.measuredValue,
    thresholdValue: thresholdValue ?? this.thresholdValue,
    message: message ?? this.message,
    acknowledged: acknowledged ?? this.acknowledged,
    createdAt: createdAt ?? this.createdAt,
  );
  InjuryAlert copyWithCompanion(InjuryAlertsCompanion data) {
    return InjuryAlert(
      id: data.id.present ? data.id.value : this.id,
      deliveryId: data.deliveryId.present
          ? data.deliveryId.value
          : this.deliveryId,
      userId: data.userId.present ? data.userId.value : this.userId,
      alertType: data.alertType.present ? data.alertType.value : this.alertType,
      severity: data.severity.present ? data.severity.value : this.severity,
      measuredValue: data.measuredValue.present
          ? data.measuredValue.value
          : this.measuredValue,
      thresholdValue: data.thresholdValue.present
          ? data.thresholdValue.value
          : this.thresholdValue,
      message: data.message.present ? data.message.value : this.message,
      acknowledged: data.acknowledged.present
          ? data.acknowledged.value
          : this.acknowledged,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InjuryAlert(')
          ..write('id: $id, ')
          ..write('deliveryId: $deliveryId, ')
          ..write('userId: $userId, ')
          ..write('alertType: $alertType, ')
          ..write('severity: $severity, ')
          ..write('measuredValue: $measuredValue, ')
          ..write('thresholdValue: $thresholdValue, ')
          ..write('message: $message, ')
          ..write('acknowledged: $acknowledged, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    deliveryId,
    userId,
    alertType,
    severity,
    measuredValue,
    thresholdValue,
    message,
    acknowledged,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InjuryAlert &&
          other.id == this.id &&
          other.deliveryId == this.deliveryId &&
          other.userId == this.userId &&
          other.alertType == this.alertType &&
          other.severity == this.severity &&
          other.measuredValue == this.measuredValue &&
          other.thresholdValue == this.thresholdValue &&
          other.message == this.message &&
          other.acknowledged == this.acknowledged &&
          other.createdAt == this.createdAt);
}

class InjuryAlertsCompanion extends UpdateCompanion<InjuryAlert> {
  final Value<String> id;
  final Value<String> deliveryId;
  final Value<String> userId;
  final Value<String> alertType;
  final Value<String> severity;
  final Value<double> measuredValue;
  final Value<double> thresholdValue;
  final Value<String> message;
  final Value<bool> acknowledged;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const InjuryAlertsCompanion({
    this.id = const Value.absent(),
    this.deliveryId = const Value.absent(),
    this.userId = const Value.absent(),
    this.alertType = const Value.absent(),
    this.severity = const Value.absent(),
    this.measuredValue = const Value.absent(),
    this.thresholdValue = const Value.absent(),
    this.message = const Value.absent(),
    this.acknowledged = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InjuryAlertsCompanion.insert({
    required String id,
    required String deliveryId,
    required String userId,
    required String alertType,
    required String severity,
    required double measuredValue,
    required double thresholdValue,
    required String message,
    this.acknowledged = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       deliveryId = Value(deliveryId),
       userId = Value(userId),
       alertType = Value(alertType),
       severity = Value(severity),
       measuredValue = Value(measuredValue),
       thresholdValue = Value(thresholdValue),
       message = Value(message);
  static Insertable<InjuryAlert> custom({
    Expression<String>? id,
    Expression<String>? deliveryId,
    Expression<String>? userId,
    Expression<String>? alertType,
    Expression<String>? severity,
    Expression<double>? measuredValue,
    Expression<double>? thresholdValue,
    Expression<String>? message,
    Expression<bool>? acknowledged,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deliveryId != null) 'delivery_id': deliveryId,
      if (userId != null) 'user_id': userId,
      if (alertType != null) 'alert_type': alertType,
      if (severity != null) 'severity': severity,
      if (measuredValue != null) 'measured_value': measuredValue,
      if (thresholdValue != null) 'threshold_value': thresholdValue,
      if (message != null) 'message': message,
      if (acknowledged != null) 'acknowledged': acknowledged,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InjuryAlertsCompanion copyWith({
    Value<String>? id,
    Value<String>? deliveryId,
    Value<String>? userId,
    Value<String>? alertType,
    Value<String>? severity,
    Value<double>? measuredValue,
    Value<double>? thresholdValue,
    Value<String>? message,
    Value<bool>? acknowledged,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return InjuryAlertsCompanion(
      id: id ?? this.id,
      deliveryId: deliveryId ?? this.deliveryId,
      userId: userId ?? this.userId,
      alertType: alertType ?? this.alertType,
      severity: severity ?? this.severity,
      measuredValue: measuredValue ?? this.measuredValue,
      thresholdValue: thresholdValue ?? this.thresholdValue,
      message: message ?? this.message,
      acknowledged: acknowledged ?? this.acknowledged,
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
    if (deliveryId.present) {
      map['delivery_id'] = Variable<String>(deliveryId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (alertType.present) {
      map['alert_type'] = Variable<String>(alertType.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
    }
    if (measuredValue.present) {
      map['measured_value'] = Variable<double>(measuredValue.value);
    }
    if (thresholdValue.present) {
      map['threshold_value'] = Variable<double>(thresholdValue.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (acknowledged.present) {
      map['acknowledged'] = Variable<bool>(acknowledged.value);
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
    return (StringBuffer('InjuryAlertsCompanion(')
          ..write('id: $id, ')
          ..write('deliveryId: $deliveryId, ')
          ..write('userId: $userId, ')
          ..write('alertType: $alertType, ')
          ..write('severity: $severity, ')
          ..write('measuredValue: $measuredValue, ')
          ..write('thresholdValue: $thresholdValue, ')
          ..write('message: $message, ')
          ..write('acknowledged: $acknowledged, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DrillPrescriptionsTable extends DrillPrescriptions
    with TableInfo<$DrillPrescriptionsTable, DrillPrescription> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DrillPrescriptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deliveryIdMeta = const VerificationMeta(
    'deliveryId',
  );
  @override
  late final GeneratedColumn<String> deliveryId = GeneratedColumn<String>(
    'delivery_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES deliveries (id)',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _rootCauseMeta = const VerificationMeta(
    'rootCause',
  );
  @override
  late final GeneratedColumn<String> rootCause = GeneratedColumn<String>(
    'root_cause',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _consequenceMeta = const VerificationMeta(
    'consequence',
  );
  @override
  late final GeneratedColumn<String> consequence = GeneratedColumn<String>(
    'consequence',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _drillNameMeta = const VerificationMeta(
    'drillName',
  );
  @override
  late final GeneratedColumn<String> drillName = GeneratedColumn<String>(
    'drill_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _setsMeta = const VerificationMeta('sets');
  @override
  late final GeneratedColumn<int> sets = GeneratedColumn<int>(
    'sets',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _videoUrlMeta = const VerificationMeta(
    'videoUrl',
  );
  @override
  late final GeneratedColumn<String> videoUrl = GeneratedColumn<String>(
    'video_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completed" IN (0, 1))',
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
    deliveryId,
    userId,
    rootCause,
    consequence,
    drillName,
    sets,
    reps,
    category,
    videoUrl,
    completed,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drill_prescriptions';
  @override
  VerificationContext validateIntegrity(
    Insertable<DrillPrescription> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('delivery_id')) {
      context.handle(
        _deliveryIdMeta,
        deliveryId.isAcceptableOrUnknown(data['delivery_id']!, _deliveryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deliveryIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('root_cause')) {
      context.handle(
        _rootCauseMeta,
        rootCause.isAcceptableOrUnknown(data['root_cause']!, _rootCauseMeta),
      );
    } else if (isInserting) {
      context.missing(_rootCauseMeta);
    }
    if (data.containsKey('consequence')) {
      context.handle(
        _consequenceMeta,
        consequence.isAcceptableOrUnknown(
          data['consequence']!,
          _consequenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_consequenceMeta);
    }
    if (data.containsKey('drill_name')) {
      context.handle(
        _drillNameMeta,
        drillName.isAcceptableOrUnknown(data['drill_name']!, _drillNameMeta),
      );
    } else if (isInserting) {
      context.missing(_drillNameMeta);
    }
    if (data.containsKey('sets')) {
      context.handle(
        _setsMeta,
        sets.isAcceptableOrUnknown(data['sets']!, _setsMeta),
      );
    } else if (isInserting) {
      context.missing(_setsMeta);
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    } else if (isInserting) {
      context.missing(_repsMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('video_url')) {
      context.handle(
        _videoUrlMeta,
        videoUrl.isAcceptableOrUnknown(data['video_url']!, _videoUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_videoUrlMeta);
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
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
  DrillPrescription map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DrillPrescription(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      deliveryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      rootCause: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}root_cause'],
      )!,
      consequence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consequence'],
      )!,
      drillName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drill_name'],
      )!,
      sets: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sets'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      videoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}video_url'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DrillPrescriptionsTable createAlias(String alias) {
    return $DrillPrescriptionsTable(attachedDatabase, alias);
  }
}

class DrillPrescription extends DataClass
    implements Insertable<DrillPrescription> {
  final String id;
  final String deliveryId;
  final String userId;
  final String rootCause;
  final String consequence;
  final String drillName;
  final int sets;
  final int reps;
  final String category;
  final String videoUrl;
  final bool completed;
  final DateTime createdAt;
  const DrillPrescription({
    required this.id,
    required this.deliveryId,
    required this.userId,
    required this.rootCause,
    required this.consequence,
    required this.drillName,
    required this.sets,
    required this.reps,
    required this.category,
    required this.videoUrl,
    required this.completed,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['delivery_id'] = Variable<String>(deliveryId);
    map['user_id'] = Variable<String>(userId);
    map['root_cause'] = Variable<String>(rootCause);
    map['consequence'] = Variable<String>(consequence);
    map['drill_name'] = Variable<String>(drillName);
    map['sets'] = Variable<int>(sets);
    map['reps'] = Variable<int>(reps);
    map['category'] = Variable<String>(category);
    map['video_url'] = Variable<String>(videoUrl);
    map['completed'] = Variable<bool>(completed);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DrillPrescriptionsCompanion toCompanion(bool nullToAbsent) {
    return DrillPrescriptionsCompanion(
      id: Value(id),
      deliveryId: Value(deliveryId),
      userId: Value(userId),
      rootCause: Value(rootCause),
      consequence: Value(consequence),
      drillName: Value(drillName),
      sets: Value(sets),
      reps: Value(reps),
      category: Value(category),
      videoUrl: Value(videoUrl),
      completed: Value(completed),
      createdAt: Value(createdAt),
    );
  }

  factory DrillPrescription.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DrillPrescription(
      id: serializer.fromJson<String>(json['id']),
      deliveryId: serializer.fromJson<String>(json['deliveryId']),
      userId: serializer.fromJson<String>(json['userId']),
      rootCause: serializer.fromJson<String>(json['rootCause']),
      consequence: serializer.fromJson<String>(json['consequence']),
      drillName: serializer.fromJson<String>(json['drillName']),
      sets: serializer.fromJson<int>(json['sets']),
      reps: serializer.fromJson<int>(json['reps']),
      category: serializer.fromJson<String>(json['category']),
      videoUrl: serializer.fromJson<String>(json['videoUrl']),
      completed: serializer.fromJson<bool>(json['completed']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deliveryId': serializer.toJson<String>(deliveryId),
      'userId': serializer.toJson<String>(userId),
      'rootCause': serializer.toJson<String>(rootCause),
      'consequence': serializer.toJson<String>(consequence),
      'drillName': serializer.toJson<String>(drillName),
      'sets': serializer.toJson<int>(sets),
      'reps': serializer.toJson<int>(reps),
      'category': serializer.toJson<String>(category),
      'videoUrl': serializer.toJson<String>(videoUrl),
      'completed': serializer.toJson<bool>(completed),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  DrillPrescription copyWith({
    String? id,
    String? deliveryId,
    String? userId,
    String? rootCause,
    String? consequence,
    String? drillName,
    int? sets,
    int? reps,
    String? category,
    String? videoUrl,
    bool? completed,
    DateTime? createdAt,
  }) => DrillPrescription(
    id: id ?? this.id,
    deliveryId: deliveryId ?? this.deliveryId,
    userId: userId ?? this.userId,
    rootCause: rootCause ?? this.rootCause,
    consequence: consequence ?? this.consequence,
    drillName: drillName ?? this.drillName,
    sets: sets ?? this.sets,
    reps: reps ?? this.reps,
    category: category ?? this.category,
    videoUrl: videoUrl ?? this.videoUrl,
    completed: completed ?? this.completed,
    createdAt: createdAt ?? this.createdAt,
  );
  DrillPrescription copyWithCompanion(DrillPrescriptionsCompanion data) {
    return DrillPrescription(
      id: data.id.present ? data.id.value : this.id,
      deliveryId: data.deliveryId.present
          ? data.deliveryId.value
          : this.deliveryId,
      userId: data.userId.present ? data.userId.value : this.userId,
      rootCause: data.rootCause.present ? data.rootCause.value : this.rootCause,
      consequence: data.consequence.present
          ? data.consequence.value
          : this.consequence,
      drillName: data.drillName.present ? data.drillName.value : this.drillName,
      sets: data.sets.present ? data.sets.value : this.sets,
      reps: data.reps.present ? data.reps.value : this.reps,
      category: data.category.present ? data.category.value : this.category,
      videoUrl: data.videoUrl.present ? data.videoUrl.value : this.videoUrl,
      completed: data.completed.present ? data.completed.value : this.completed,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DrillPrescription(')
          ..write('id: $id, ')
          ..write('deliveryId: $deliveryId, ')
          ..write('userId: $userId, ')
          ..write('rootCause: $rootCause, ')
          ..write('consequence: $consequence, ')
          ..write('drillName: $drillName, ')
          ..write('sets: $sets, ')
          ..write('reps: $reps, ')
          ..write('category: $category, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('completed: $completed, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    deliveryId,
    userId,
    rootCause,
    consequence,
    drillName,
    sets,
    reps,
    category,
    videoUrl,
    completed,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DrillPrescription &&
          other.id == this.id &&
          other.deliveryId == this.deliveryId &&
          other.userId == this.userId &&
          other.rootCause == this.rootCause &&
          other.consequence == this.consequence &&
          other.drillName == this.drillName &&
          other.sets == this.sets &&
          other.reps == this.reps &&
          other.category == this.category &&
          other.videoUrl == this.videoUrl &&
          other.completed == this.completed &&
          other.createdAt == this.createdAt);
}

class DrillPrescriptionsCompanion extends UpdateCompanion<DrillPrescription> {
  final Value<String> id;
  final Value<String> deliveryId;
  final Value<String> userId;
  final Value<String> rootCause;
  final Value<String> consequence;
  final Value<String> drillName;
  final Value<int> sets;
  final Value<int> reps;
  final Value<String> category;
  final Value<String> videoUrl;
  final Value<bool> completed;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const DrillPrescriptionsCompanion({
    this.id = const Value.absent(),
    this.deliveryId = const Value.absent(),
    this.userId = const Value.absent(),
    this.rootCause = const Value.absent(),
    this.consequence = const Value.absent(),
    this.drillName = const Value.absent(),
    this.sets = const Value.absent(),
    this.reps = const Value.absent(),
    this.category = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.completed = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DrillPrescriptionsCompanion.insert({
    required String id,
    required String deliveryId,
    required String userId,
    required String rootCause,
    required String consequence,
    required String drillName,
    required int sets,
    required int reps,
    required String category,
    required String videoUrl,
    this.completed = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       deliveryId = Value(deliveryId),
       userId = Value(userId),
       rootCause = Value(rootCause),
       consequence = Value(consequence),
       drillName = Value(drillName),
       sets = Value(sets),
       reps = Value(reps),
       category = Value(category),
       videoUrl = Value(videoUrl);
  static Insertable<DrillPrescription> custom({
    Expression<String>? id,
    Expression<String>? deliveryId,
    Expression<String>? userId,
    Expression<String>? rootCause,
    Expression<String>? consequence,
    Expression<String>? drillName,
    Expression<int>? sets,
    Expression<int>? reps,
    Expression<String>? category,
    Expression<String>? videoUrl,
    Expression<bool>? completed,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deliveryId != null) 'delivery_id': deliveryId,
      if (userId != null) 'user_id': userId,
      if (rootCause != null) 'root_cause': rootCause,
      if (consequence != null) 'consequence': consequence,
      if (drillName != null) 'drill_name': drillName,
      if (sets != null) 'sets': sets,
      if (reps != null) 'reps': reps,
      if (category != null) 'category': category,
      if (videoUrl != null) 'video_url': videoUrl,
      if (completed != null) 'completed': completed,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DrillPrescriptionsCompanion copyWith({
    Value<String>? id,
    Value<String>? deliveryId,
    Value<String>? userId,
    Value<String>? rootCause,
    Value<String>? consequence,
    Value<String>? drillName,
    Value<int>? sets,
    Value<int>? reps,
    Value<String>? category,
    Value<String>? videoUrl,
    Value<bool>? completed,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return DrillPrescriptionsCompanion(
      id: id ?? this.id,
      deliveryId: deliveryId ?? this.deliveryId,
      userId: userId ?? this.userId,
      rootCause: rootCause ?? this.rootCause,
      consequence: consequence ?? this.consequence,
      drillName: drillName ?? this.drillName,
      sets: sets ?? this.sets,
      reps: reps ?? this.reps,
      category: category ?? this.category,
      videoUrl: videoUrl ?? this.videoUrl,
      completed: completed ?? this.completed,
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
    if (deliveryId.present) {
      map['delivery_id'] = Variable<String>(deliveryId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (rootCause.present) {
      map['root_cause'] = Variable<String>(rootCause.value);
    }
    if (consequence.present) {
      map['consequence'] = Variable<String>(consequence.value);
    }
    if (drillName.present) {
      map['drill_name'] = Variable<String>(drillName.value);
    }
    if (sets.present) {
      map['sets'] = Variable<int>(sets.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (videoUrl.present) {
      map['video_url'] = Variable<String>(videoUrl.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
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
    return (StringBuffer('DrillPrescriptionsCompanion(')
          ..write('id: $id, ')
          ..write('deliveryId: $deliveryId, ')
          ..write('userId: $userId, ')
          ..write('rootCause: $rootCause, ')
          ..write('consequence: $consequence, ')
          ..write('drillName: $drillName, ')
          ..write('sets: $sets, ')
          ..write('reps: $reps, ')
          ..write('category: $category, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('completed: $completed, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WearableEventsTable extends WearableEvents
    with TableInfo<$WearableEventsTable, WearableEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WearableEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id)',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _deviceTypeMeta = const VerificationMeta(
    'deviceType',
  );
  @override
  late final GeneratedColumn<String> deviceType = GeneratedColumn<String>(
    'device_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMsMeta = const VerificationMeta(
    'timestampMs',
  );
  @override
  late final GeneratedColumn<int> timestampMs = GeneratedColumn<int>(
    'timestamp_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wristSpeedDpsMeta = const VerificationMeta(
    'wristSpeedDps',
  );
  @override
  late final GeneratedColumn<double> wristSpeedDps = GeneratedColumn<double>(
    'wrist_speed_dps',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _peakGForceMeta = const VerificationMeta(
    'peakGForce',
  );
  @override
  late final GeneratedColumn<double> peakGForce = GeneratedColumn<double>(
    'peak_g_force',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _contactLabelMeta = const VerificationMeta(
    'contactLabel',
  );
  @override
  late final GeneratedColumn<String> contactLabel = GeneratedColumn<String>(
    'contact_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('middled'),
  );
  static const VerificationMeta _gymLoadRpeMeta = const VerificationMeta(
    'gymLoadRpe',
  );
  @override
  late final GeneratedColumn<double> gymLoadRpe = GeneratedColumn<double>(
    'gym_load_rpe',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    userId,
    deviceType,
    eventType,
    timestampMs,
    wristSpeedDps,
    peakGForce,
    contactLabel,
    gymLoadRpe,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wearable_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<WearableEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('device_type')) {
      context.handle(
        _deviceTypeMeta,
        deviceType.isAcceptableOrUnknown(data['device_type']!, _deviceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceTypeMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('timestamp_ms')) {
      context.handle(
        _timestampMsMeta,
        timestampMs.isAcceptableOrUnknown(
          data['timestamp_ms']!,
          _timestampMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampMsMeta);
    }
    if (data.containsKey('wrist_speed_dps')) {
      context.handle(
        _wristSpeedDpsMeta,
        wristSpeedDps.isAcceptableOrUnknown(
          data['wrist_speed_dps']!,
          _wristSpeedDpsMeta,
        ),
      );
    }
    if (data.containsKey('peak_g_force')) {
      context.handle(
        _peakGForceMeta,
        peakGForce.isAcceptableOrUnknown(
          data['peak_g_force']!,
          _peakGForceMeta,
        ),
      );
    }
    if (data.containsKey('contact_label')) {
      context.handle(
        _contactLabelMeta,
        contactLabel.isAcceptableOrUnknown(
          data['contact_label']!,
          _contactLabelMeta,
        ),
      );
    }
    if (data.containsKey('gym_load_rpe')) {
      context.handle(
        _gymLoadRpeMeta,
        gymLoadRpe.isAcceptableOrUnknown(
          data['gym_load_rpe']!,
          _gymLoadRpeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WearableEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WearableEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      deviceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_type'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      timestampMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp_ms'],
      )!,
      wristSpeedDps: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}wrist_speed_dps'],
      )!,
      peakGForce: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peak_g_force'],
      )!,
      contactLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_label'],
      )!,
      gymLoadRpe: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gym_load_rpe'],
      )!,
    );
  }

  @override
  $WearableEventsTable createAlias(String alias) {
    return $WearableEventsTable(attachedDatabase, alias);
  }
}

class WearableEvent extends DataClass implements Insertable<WearableEvent> {
  final String id;
  final String sessionId;
  final String userId;
  final String deviceType;
  final String eventType;
  final int timestampMs;
  final double wristSpeedDps;
  final double peakGForce;
  final String contactLabel;
  final double gymLoadRpe;
  const WearableEvent({
    required this.id,
    required this.sessionId,
    required this.userId,
    required this.deviceType,
    required this.eventType,
    required this.timestampMs,
    required this.wristSpeedDps,
    required this.peakGForce,
    required this.contactLabel,
    required this.gymLoadRpe,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['user_id'] = Variable<String>(userId);
    map['device_type'] = Variable<String>(deviceType);
    map['event_type'] = Variable<String>(eventType);
    map['timestamp_ms'] = Variable<int>(timestampMs);
    map['wrist_speed_dps'] = Variable<double>(wristSpeedDps);
    map['peak_g_force'] = Variable<double>(peakGForce);
    map['contact_label'] = Variable<String>(contactLabel);
    map['gym_load_rpe'] = Variable<double>(gymLoadRpe);
    return map;
  }

  WearableEventsCompanion toCompanion(bool nullToAbsent) {
    return WearableEventsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      userId: Value(userId),
      deviceType: Value(deviceType),
      eventType: Value(eventType),
      timestampMs: Value(timestampMs),
      wristSpeedDps: Value(wristSpeedDps),
      peakGForce: Value(peakGForce),
      contactLabel: Value(contactLabel),
      gymLoadRpe: Value(gymLoadRpe),
    );
  }

  factory WearableEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WearableEvent(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      userId: serializer.fromJson<String>(json['userId']),
      deviceType: serializer.fromJson<String>(json['deviceType']),
      eventType: serializer.fromJson<String>(json['eventType']),
      timestampMs: serializer.fromJson<int>(json['timestampMs']),
      wristSpeedDps: serializer.fromJson<double>(json['wristSpeedDps']),
      peakGForce: serializer.fromJson<double>(json['peakGForce']),
      contactLabel: serializer.fromJson<String>(json['contactLabel']),
      gymLoadRpe: serializer.fromJson<double>(json['gymLoadRpe']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'userId': serializer.toJson<String>(userId),
      'deviceType': serializer.toJson<String>(deviceType),
      'eventType': serializer.toJson<String>(eventType),
      'timestampMs': serializer.toJson<int>(timestampMs),
      'wristSpeedDps': serializer.toJson<double>(wristSpeedDps),
      'peakGForce': serializer.toJson<double>(peakGForce),
      'contactLabel': serializer.toJson<String>(contactLabel),
      'gymLoadRpe': serializer.toJson<double>(gymLoadRpe),
    };
  }

  WearableEvent copyWith({
    String? id,
    String? sessionId,
    String? userId,
    String? deviceType,
    String? eventType,
    int? timestampMs,
    double? wristSpeedDps,
    double? peakGForce,
    String? contactLabel,
    double? gymLoadRpe,
  }) => WearableEvent(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    userId: userId ?? this.userId,
    deviceType: deviceType ?? this.deviceType,
    eventType: eventType ?? this.eventType,
    timestampMs: timestampMs ?? this.timestampMs,
    wristSpeedDps: wristSpeedDps ?? this.wristSpeedDps,
    peakGForce: peakGForce ?? this.peakGForce,
    contactLabel: contactLabel ?? this.contactLabel,
    gymLoadRpe: gymLoadRpe ?? this.gymLoadRpe,
  );
  WearableEvent copyWithCompanion(WearableEventsCompanion data) {
    return WearableEvent(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      userId: data.userId.present ? data.userId.value : this.userId,
      deviceType: data.deviceType.present
          ? data.deviceType.value
          : this.deviceType,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      timestampMs: data.timestampMs.present
          ? data.timestampMs.value
          : this.timestampMs,
      wristSpeedDps: data.wristSpeedDps.present
          ? data.wristSpeedDps.value
          : this.wristSpeedDps,
      peakGForce: data.peakGForce.present
          ? data.peakGForce.value
          : this.peakGForce,
      contactLabel: data.contactLabel.present
          ? data.contactLabel.value
          : this.contactLabel,
      gymLoadRpe: data.gymLoadRpe.present
          ? data.gymLoadRpe.value
          : this.gymLoadRpe,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WearableEvent(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('userId: $userId, ')
          ..write('deviceType: $deviceType, ')
          ..write('eventType: $eventType, ')
          ..write('timestampMs: $timestampMs, ')
          ..write('wristSpeedDps: $wristSpeedDps, ')
          ..write('peakGForce: $peakGForce, ')
          ..write('contactLabel: $contactLabel, ')
          ..write('gymLoadRpe: $gymLoadRpe')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    userId,
    deviceType,
    eventType,
    timestampMs,
    wristSpeedDps,
    peakGForce,
    contactLabel,
    gymLoadRpe,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WearableEvent &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.userId == this.userId &&
          other.deviceType == this.deviceType &&
          other.eventType == this.eventType &&
          other.timestampMs == this.timestampMs &&
          other.wristSpeedDps == this.wristSpeedDps &&
          other.peakGForce == this.peakGForce &&
          other.contactLabel == this.contactLabel &&
          other.gymLoadRpe == this.gymLoadRpe);
}

class WearableEventsCompanion extends UpdateCompanion<WearableEvent> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String> userId;
  final Value<String> deviceType;
  final Value<String> eventType;
  final Value<int> timestampMs;
  final Value<double> wristSpeedDps;
  final Value<double> peakGForce;
  final Value<String> contactLabel;
  final Value<double> gymLoadRpe;
  final Value<int> rowid;
  const WearableEventsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.userId = const Value.absent(),
    this.deviceType = const Value.absent(),
    this.eventType = const Value.absent(),
    this.timestampMs = const Value.absent(),
    this.wristSpeedDps = const Value.absent(),
    this.peakGForce = const Value.absent(),
    this.contactLabel = const Value.absent(),
    this.gymLoadRpe = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WearableEventsCompanion.insert({
    required String id,
    required String sessionId,
    required String userId,
    required String deviceType,
    required String eventType,
    required int timestampMs,
    this.wristSpeedDps = const Value.absent(),
    this.peakGForce = const Value.absent(),
    this.contactLabel = const Value.absent(),
    this.gymLoadRpe = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       userId = Value(userId),
       deviceType = Value(deviceType),
       eventType = Value(eventType),
       timestampMs = Value(timestampMs);
  static Insertable<WearableEvent> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? userId,
    Expression<String>? deviceType,
    Expression<String>? eventType,
    Expression<int>? timestampMs,
    Expression<double>? wristSpeedDps,
    Expression<double>? peakGForce,
    Expression<String>? contactLabel,
    Expression<double>? gymLoadRpe,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (userId != null) 'user_id': userId,
      if (deviceType != null) 'device_type': deviceType,
      if (eventType != null) 'event_type': eventType,
      if (timestampMs != null) 'timestamp_ms': timestampMs,
      if (wristSpeedDps != null) 'wrist_speed_dps': wristSpeedDps,
      if (peakGForce != null) 'peak_g_force': peakGForce,
      if (contactLabel != null) 'contact_label': contactLabel,
      if (gymLoadRpe != null) 'gym_load_rpe': gymLoadRpe,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WearableEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<String>? userId,
    Value<String>? deviceType,
    Value<String>? eventType,
    Value<int>? timestampMs,
    Value<double>? wristSpeedDps,
    Value<double>? peakGForce,
    Value<String>? contactLabel,
    Value<double>? gymLoadRpe,
    Value<int>? rowid,
  }) {
    return WearableEventsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      userId: userId ?? this.userId,
      deviceType: deviceType ?? this.deviceType,
      eventType: eventType ?? this.eventType,
      timestampMs: timestampMs ?? this.timestampMs,
      wristSpeedDps: wristSpeedDps ?? this.wristSpeedDps,
      peakGForce: peakGForce ?? this.peakGForce,
      contactLabel: contactLabel ?? this.contactLabel,
      gymLoadRpe: gymLoadRpe ?? this.gymLoadRpe,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (deviceType.present) {
      map['device_type'] = Variable<String>(deviceType.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (timestampMs.present) {
      map['timestamp_ms'] = Variable<int>(timestampMs.value);
    }
    if (wristSpeedDps.present) {
      map['wrist_speed_dps'] = Variable<double>(wristSpeedDps.value);
    }
    if (peakGForce.present) {
      map['peak_g_force'] = Variable<double>(peakGForce.value);
    }
    if (contactLabel.present) {
      map['contact_label'] = Variable<String>(contactLabel.value);
    }
    if (gymLoadRpe.present) {
      map['gym_load_rpe'] = Variable<double>(gymLoadRpe.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WearableEventsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('userId: $userId, ')
          ..write('deviceType: $deviceType, ')
          ..write('eventType: $eventType, ')
          ..write('timestampMs: $timestampMs, ')
          ..write('wristSpeedDps: $wristSpeedDps, ')
          ..write('peakGForce: $peakGForce, ')
          ..write('contactLabel: $contactLabel, ')
          ..write('gymLoadRpe: $gymLoadRpe, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CoachNotesTable extends CoachNotes
    with TableInfo<$CoachNotesTable, CoachNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CoachNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deliveryIdMeta = const VerificationMeta(
    'deliveryId',
  );
  @override
  late final GeneratedColumn<String> deliveryId = GeneratedColumn<String>(
    'delivery_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES deliveries (id)',
    ),
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frameMsMeta = const VerificationMeta(
    'frameMs',
  );
  @override
  late final GeneratedColumn<int> frameMs = GeneratedColumn<int>(
    'frame_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _drawingsJsonMeta = const VerificationMeta(
    'drawingsJson',
  );
  @override
  late final GeneratedColumn<String> drawingsJson = GeneratedColumn<String>(
    'drawings_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _voiceNotePathMeta = const VerificationMeta(
    'voiceNotePath',
  );
  @override
  late final GeneratedColumn<String> voiceNotePath = GeneratedColumn<String>(
    'voice_note_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _textNoteMeta = const VerificationMeta(
    'textNote',
  );
  @override
  late final GeneratedColumn<String> textNote = GeneratedColumn<String>(
    'text_note',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    deliveryId,
    authorId,
    frameMs,
    drawingsJson,
    voiceNotePath,
    textNote,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'coach_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<CoachNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('delivery_id')) {
      context.handle(
        _deliveryIdMeta,
        deliveryId.isAcceptableOrUnknown(data['delivery_id']!, _deliveryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deliveryIdMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('frame_ms')) {
      context.handle(
        _frameMsMeta,
        frameMs.isAcceptableOrUnknown(data['frame_ms']!, _frameMsMeta),
      );
    }
    if (data.containsKey('drawings_json')) {
      context.handle(
        _drawingsJsonMeta,
        drawingsJson.isAcceptableOrUnknown(
          data['drawings_json']!,
          _drawingsJsonMeta,
        ),
      );
    }
    if (data.containsKey('voice_note_path')) {
      context.handle(
        _voiceNotePathMeta,
        voiceNotePath.isAcceptableOrUnknown(
          data['voice_note_path']!,
          _voiceNotePathMeta,
        ),
      );
    }
    if (data.containsKey('text_note')) {
      context.handle(
        _textNoteMeta,
        textNote.isAcceptableOrUnknown(data['text_note']!, _textNoteMeta),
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
  CoachNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CoachNote(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      deliveryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_id'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      )!,
      frameMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}frame_ms'],
      )!,
      drawingsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drawings_json'],
      )!,
      voiceNotePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}voice_note_path'],
      ),
      textNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text_note'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CoachNotesTable createAlias(String alias) {
    return $CoachNotesTable(attachedDatabase, alias);
  }
}

class CoachNote extends DataClass implements Insertable<CoachNote> {
  final String id;
  final String deliveryId;
  final String authorId;
  final int frameMs;
  final String drawingsJson;
  final String? voiceNotePath;
  final String textNote;
  final DateTime createdAt;
  const CoachNote({
    required this.id,
    required this.deliveryId,
    required this.authorId,
    required this.frameMs,
    required this.drawingsJson,
    this.voiceNotePath,
    required this.textNote,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['delivery_id'] = Variable<String>(deliveryId);
    map['author_id'] = Variable<String>(authorId);
    map['frame_ms'] = Variable<int>(frameMs);
    map['drawings_json'] = Variable<String>(drawingsJson);
    if (!nullToAbsent || voiceNotePath != null) {
      map['voice_note_path'] = Variable<String>(voiceNotePath);
    }
    map['text_note'] = Variable<String>(textNote);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CoachNotesCompanion toCompanion(bool nullToAbsent) {
    return CoachNotesCompanion(
      id: Value(id),
      deliveryId: Value(deliveryId),
      authorId: Value(authorId),
      frameMs: Value(frameMs),
      drawingsJson: Value(drawingsJson),
      voiceNotePath: voiceNotePath == null && nullToAbsent
          ? const Value.absent()
          : Value(voiceNotePath),
      textNote: Value(textNote),
      createdAt: Value(createdAt),
    );
  }

  factory CoachNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CoachNote(
      id: serializer.fromJson<String>(json['id']),
      deliveryId: serializer.fromJson<String>(json['deliveryId']),
      authorId: serializer.fromJson<String>(json['authorId']),
      frameMs: serializer.fromJson<int>(json['frameMs']),
      drawingsJson: serializer.fromJson<String>(json['drawingsJson']),
      voiceNotePath: serializer.fromJson<String?>(json['voiceNotePath']),
      textNote: serializer.fromJson<String>(json['textNote']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deliveryId': serializer.toJson<String>(deliveryId),
      'authorId': serializer.toJson<String>(authorId),
      'frameMs': serializer.toJson<int>(frameMs),
      'drawingsJson': serializer.toJson<String>(drawingsJson),
      'voiceNotePath': serializer.toJson<String?>(voiceNotePath),
      'textNote': serializer.toJson<String>(textNote),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CoachNote copyWith({
    String? id,
    String? deliveryId,
    String? authorId,
    int? frameMs,
    String? drawingsJson,
    Value<String?> voiceNotePath = const Value.absent(),
    String? textNote,
    DateTime? createdAt,
  }) => CoachNote(
    id: id ?? this.id,
    deliveryId: deliveryId ?? this.deliveryId,
    authorId: authorId ?? this.authorId,
    frameMs: frameMs ?? this.frameMs,
    drawingsJson: drawingsJson ?? this.drawingsJson,
    voiceNotePath: voiceNotePath.present
        ? voiceNotePath.value
        : this.voiceNotePath,
    textNote: textNote ?? this.textNote,
    createdAt: createdAt ?? this.createdAt,
  );
  CoachNote copyWithCompanion(CoachNotesCompanion data) {
    return CoachNote(
      id: data.id.present ? data.id.value : this.id,
      deliveryId: data.deliveryId.present
          ? data.deliveryId.value
          : this.deliveryId,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      frameMs: data.frameMs.present ? data.frameMs.value : this.frameMs,
      drawingsJson: data.drawingsJson.present
          ? data.drawingsJson.value
          : this.drawingsJson,
      voiceNotePath: data.voiceNotePath.present
          ? data.voiceNotePath.value
          : this.voiceNotePath,
      textNote: data.textNote.present ? data.textNote.value : this.textNote,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CoachNote(')
          ..write('id: $id, ')
          ..write('deliveryId: $deliveryId, ')
          ..write('authorId: $authorId, ')
          ..write('frameMs: $frameMs, ')
          ..write('drawingsJson: $drawingsJson, ')
          ..write('voiceNotePath: $voiceNotePath, ')
          ..write('textNote: $textNote, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    deliveryId,
    authorId,
    frameMs,
    drawingsJson,
    voiceNotePath,
    textNote,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CoachNote &&
          other.id == this.id &&
          other.deliveryId == this.deliveryId &&
          other.authorId == this.authorId &&
          other.frameMs == this.frameMs &&
          other.drawingsJson == this.drawingsJson &&
          other.voiceNotePath == this.voiceNotePath &&
          other.textNote == this.textNote &&
          other.createdAt == this.createdAt);
}

class CoachNotesCompanion extends UpdateCompanion<CoachNote> {
  final Value<String> id;
  final Value<String> deliveryId;
  final Value<String> authorId;
  final Value<int> frameMs;
  final Value<String> drawingsJson;
  final Value<String?> voiceNotePath;
  final Value<String> textNote;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const CoachNotesCompanion({
    this.id = const Value.absent(),
    this.deliveryId = const Value.absent(),
    this.authorId = const Value.absent(),
    this.frameMs = const Value.absent(),
    this.drawingsJson = const Value.absent(),
    this.voiceNotePath = const Value.absent(),
    this.textNote = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CoachNotesCompanion.insert({
    required String id,
    required String deliveryId,
    required String authorId,
    this.frameMs = const Value.absent(),
    this.drawingsJson = const Value.absent(),
    this.voiceNotePath = const Value.absent(),
    this.textNote = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       deliveryId = Value(deliveryId),
       authorId = Value(authorId);
  static Insertable<CoachNote> custom({
    Expression<String>? id,
    Expression<String>? deliveryId,
    Expression<String>? authorId,
    Expression<int>? frameMs,
    Expression<String>? drawingsJson,
    Expression<String>? voiceNotePath,
    Expression<String>? textNote,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deliveryId != null) 'delivery_id': deliveryId,
      if (authorId != null) 'author_id': authorId,
      if (frameMs != null) 'frame_ms': frameMs,
      if (drawingsJson != null) 'drawings_json': drawingsJson,
      if (voiceNotePath != null) 'voice_note_path': voiceNotePath,
      if (textNote != null) 'text_note': textNote,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CoachNotesCompanion copyWith({
    Value<String>? id,
    Value<String>? deliveryId,
    Value<String>? authorId,
    Value<int>? frameMs,
    Value<String>? drawingsJson,
    Value<String?>? voiceNotePath,
    Value<String>? textNote,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return CoachNotesCompanion(
      id: id ?? this.id,
      deliveryId: deliveryId ?? this.deliveryId,
      authorId: authorId ?? this.authorId,
      frameMs: frameMs ?? this.frameMs,
      drawingsJson: drawingsJson ?? this.drawingsJson,
      voiceNotePath: voiceNotePath ?? this.voiceNotePath,
      textNote: textNote ?? this.textNote,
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
    if (deliveryId.present) {
      map['delivery_id'] = Variable<String>(deliveryId.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (frameMs.present) {
      map['frame_ms'] = Variable<int>(frameMs.value);
    }
    if (drawingsJson.present) {
      map['drawings_json'] = Variable<String>(drawingsJson.value);
    }
    if (voiceNotePath.present) {
      map['voice_note_path'] = Variable<String>(voiceNotePath.value);
    }
    if (textNote.present) {
      map['text_note'] = Variable<String>(textNote.value);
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
    return (StringBuffer('CoachNotesCompanion(')
          ..write('id: $id, ')
          ..write('deliveryId: $deliveryId, ')
          ..write('authorId: $authorId, ')
          ..write('frameMs: $frameMs, ')
          ..write('drawingsJson: $drawingsJson, ')
          ..write('voiceNotePath: $voiceNotePath, ')
          ..write('textNote: $textNote, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SkillAttemptsTable extends SkillAttempts
    with TableInfo<$SkillAttemptsTable, SkillAttempt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SkillAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _skillIdMeta = const VerificationMeta(
    'skillId',
  );
  @override
  late final GeneratedColumn<String> skillId = GeneratedColumn<String>(
    'skill_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _consecutiveHitsMeta = const VerificationMeta(
    'consecutiveHits',
  );
  @override
  late final GeneratedColumn<int> consecutiveHits = GeneratedColumn<int>(
    'consecutive_hits',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetHitsMeta = const VerificationMeta(
    'targetHits',
  );
  @override
  late final GeneratedColumn<int> targetHits = GeneratedColumn<int>(
    'target_hits',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(6),
  );
  static const VerificationMeta _passedMeta = const VerificationMeta('passed');
  @override
  late final GeneratedColumn<bool> passed = GeneratedColumn<bool>(
    'passed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("passed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _bestAccuracyCmMeta = const VerificationMeta(
    'bestAccuracyCm',
  );
  @override
  late final GeneratedColumn<double> bestAccuracyCm = GeneratedColumn<double>(
    'best_accuracy_cm',
    aliasedName,
    false,
    type: DriftSqlType.double,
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
    userId,
    skillId,
    consecutiveHits,
    targetHits,
    passed,
    bestAccuracyCm,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'skill_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<SkillAttempt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('skill_id')) {
      context.handle(
        _skillIdMeta,
        skillId.isAcceptableOrUnknown(data['skill_id']!, _skillIdMeta),
      );
    } else if (isInserting) {
      context.missing(_skillIdMeta);
    }
    if (data.containsKey('consecutive_hits')) {
      context.handle(
        _consecutiveHitsMeta,
        consecutiveHits.isAcceptableOrUnknown(
          data['consecutive_hits']!,
          _consecutiveHitsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_consecutiveHitsMeta);
    }
    if (data.containsKey('target_hits')) {
      context.handle(
        _targetHitsMeta,
        targetHits.isAcceptableOrUnknown(data['target_hits']!, _targetHitsMeta),
      );
    }
    if (data.containsKey('passed')) {
      context.handle(
        _passedMeta,
        passed.isAcceptableOrUnknown(data['passed']!, _passedMeta),
      );
    }
    if (data.containsKey('best_accuracy_cm')) {
      context.handle(
        _bestAccuracyCmMeta,
        bestAccuracyCm.isAcceptableOrUnknown(
          data['best_accuracy_cm']!,
          _bestAccuracyCmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bestAccuracyCmMeta);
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
  SkillAttempt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SkillAttempt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      skillId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill_id'],
      )!,
      consecutiveHits: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}consecutive_hits'],
      )!,
      targetHits: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_hits'],
      )!,
      passed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}passed'],
      )!,
      bestAccuracyCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}best_accuracy_cm'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SkillAttemptsTable createAlias(String alias) {
    return $SkillAttemptsTable(attachedDatabase, alias);
  }
}

class SkillAttempt extends DataClass implements Insertable<SkillAttempt> {
  final String id;
  final String userId;
  final String skillId;
  final int consecutiveHits;
  final int targetHits;
  final bool passed;
  final double bestAccuracyCm;
  final DateTime createdAt;
  const SkillAttempt({
    required this.id,
    required this.userId,
    required this.skillId,
    required this.consecutiveHits,
    required this.targetHits,
    required this.passed,
    required this.bestAccuracyCm,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['skill_id'] = Variable<String>(skillId);
    map['consecutive_hits'] = Variable<int>(consecutiveHits);
    map['target_hits'] = Variable<int>(targetHits);
    map['passed'] = Variable<bool>(passed);
    map['best_accuracy_cm'] = Variable<double>(bestAccuracyCm);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SkillAttemptsCompanion toCompanion(bool nullToAbsent) {
    return SkillAttemptsCompanion(
      id: Value(id),
      userId: Value(userId),
      skillId: Value(skillId),
      consecutiveHits: Value(consecutiveHits),
      targetHits: Value(targetHits),
      passed: Value(passed),
      bestAccuracyCm: Value(bestAccuracyCm),
      createdAt: Value(createdAt),
    );
  }

  factory SkillAttempt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SkillAttempt(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      skillId: serializer.fromJson<String>(json['skillId']),
      consecutiveHits: serializer.fromJson<int>(json['consecutiveHits']),
      targetHits: serializer.fromJson<int>(json['targetHits']),
      passed: serializer.fromJson<bool>(json['passed']),
      bestAccuracyCm: serializer.fromJson<double>(json['bestAccuracyCm']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'skillId': serializer.toJson<String>(skillId),
      'consecutiveHits': serializer.toJson<int>(consecutiveHits),
      'targetHits': serializer.toJson<int>(targetHits),
      'passed': serializer.toJson<bool>(passed),
      'bestAccuracyCm': serializer.toJson<double>(bestAccuracyCm),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SkillAttempt copyWith({
    String? id,
    String? userId,
    String? skillId,
    int? consecutiveHits,
    int? targetHits,
    bool? passed,
    double? bestAccuracyCm,
    DateTime? createdAt,
  }) => SkillAttempt(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    skillId: skillId ?? this.skillId,
    consecutiveHits: consecutiveHits ?? this.consecutiveHits,
    targetHits: targetHits ?? this.targetHits,
    passed: passed ?? this.passed,
    bestAccuracyCm: bestAccuracyCm ?? this.bestAccuracyCm,
    createdAt: createdAt ?? this.createdAt,
  );
  SkillAttempt copyWithCompanion(SkillAttemptsCompanion data) {
    return SkillAttempt(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      skillId: data.skillId.present ? data.skillId.value : this.skillId,
      consecutiveHits: data.consecutiveHits.present
          ? data.consecutiveHits.value
          : this.consecutiveHits,
      targetHits: data.targetHits.present
          ? data.targetHits.value
          : this.targetHits,
      passed: data.passed.present ? data.passed.value : this.passed,
      bestAccuracyCm: data.bestAccuracyCm.present
          ? data.bestAccuracyCm.value
          : this.bestAccuracyCm,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SkillAttempt(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('skillId: $skillId, ')
          ..write('consecutiveHits: $consecutiveHits, ')
          ..write('targetHits: $targetHits, ')
          ..write('passed: $passed, ')
          ..write('bestAccuracyCm: $bestAccuracyCm, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    skillId,
    consecutiveHits,
    targetHits,
    passed,
    bestAccuracyCm,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SkillAttempt &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.skillId == this.skillId &&
          other.consecutiveHits == this.consecutiveHits &&
          other.targetHits == this.targetHits &&
          other.passed == this.passed &&
          other.bestAccuracyCm == this.bestAccuracyCm &&
          other.createdAt == this.createdAt);
}

class SkillAttemptsCompanion extends UpdateCompanion<SkillAttempt> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> skillId;
  final Value<int> consecutiveHits;
  final Value<int> targetHits;
  final Value<bool> passed;
  final Value<double> bestAccuracyCm;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const SkillAttemptsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.skillId = const Value.absent(),
    this.consecutiveHits = const Value.absent(),
    this.targetHits = const Value.absent(),
    this.passed = const Value.absent(),
    this.bestAccuracyCm = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SkillAttemptsCompanion.insert({
    required String id,
    required String userId,
    required String skillId,
    required int consecutiveHits,
    this.targetHits = const Value.absent(),
    this.passed = const Value.absent(),
    required double bestAccuracyCm,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       skillId = Value(skillId),
       consecutiveHits = Value(consecutiveHits),
       bestAccuracyCm = Value(bestAccuracyCm);
  static Insertable<SkillAttempt> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? skillId,
    Expression<int>? consecutiveHits,
    Expression<int>? targetHits,
    Expression<bool>? passed,
    Expression<double>? bestAccuracyCm,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (skillId != null) 'skill_id': skillId,
      if (consecutiveHits != null) 'consecutive_hits': consecutiveHits,
      if (targetHits != null) 'target_hits': targetHits,
      if (passed != null) 'passed': passed,
      if (bestAccuracyCm != null) 'best_accuracy_cm': bestAccuracyCm,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SkillAttemptsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? skillId,
    Value<int>? consecutiveHits,
    Value<int>? targetHits,
    Value<bool>? passed,
    Value<double>? bestAccuracyCm,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return SkillAttemptsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      skillId: skillId ?? this.skillId,
      consecutiveHits: consecutiveHits ?? this.consecutiveHits,
      targetHits: targetHits ?? this.targetHits,
      passed: passed ?? this.passed,
      bestAccuracyCm: bestAccuracyCm ?? this.bestAccuracyCm,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (skillId.present) {
      map['skill_id'] = Variable<String>(skillId.value);
    }
    if (consecutiveHits.present) {
      map['consecutive_hits'] = Variable<int>(consecutiveHits.value);
    }
    if (targetHits.present) {
      map['target_hits'] = Variable<int>(targetHits.value);
    }
    if (passed.present) {
      map['passed'] = Variable<bool>(passed.value);
    }
    if (bestAccuracyCm.present) {
      map['best_accuracy_cm'] = Variable<double>(bestAccuracyCm.value);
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
    return (StringBuffer('SkillAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('skillId: $skillId, ')
          ..write('consecutiveHits: $consecutiveHits, ')
          ..write('targetHits: $targetHits, ')
          ..write('passed: $passed, ')
          ..write('bestAccuracyCm: $bestAccuracyCm, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AiCoachMessagesTable extends AiCoachMessages
    with TableInfo<$AiCoachMessagesTable, AiCoachMessage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AiCoachMessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('en'),
  );
  static const VerificationMeta _audioPathMeta = const VerificationMeta(
    'audioPath',
  );
  @override
  late final GeneratedColumn<String> audioPath = GeneratedColumn<String>(
    'audio_path',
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
    userId,
    sessionId,
    role,
    content,
    language,
    audioPath,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ai_coach_messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<AiCoachMessage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    }
    if (data.containsKey('audio_path')) {
      context.handle(
        _audioPathMeta,
        audioPath.isAcceptableOrUnknown(data['audio_path']!, _audioPathMeta),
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
  AiCoachMessage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AiCoachMessage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      ),
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      audioPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}audio_path'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AiCoachMessagesTable createAlias(String alias) {
    return $AiCoachMessagesTable(attachedDatabase, alias);
  }
}

class AiCoachMessage extends DataClass implements Insertable<AiCoachMessage> {
  final String id;
  final String userId;
  final String? sessionId;
  final String role;
  final String content;
  final String language;
  final String? audioPath;
  final DateTime createdAt;
  const AiCoachMessage({
    required this.id,
    required this.userId,
    this.sessionId,
    required this.role,
    required this.content,
    required this.language,
    this.audioPath,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || sessionId != null) {
      map['session_id'] = Variable<String>(sessionId);
    }
    map['role'] = Variable<String>(role);
    map['content'] = Variable<String>(content);
    map['language'] = Variable<String>(language);
    if (!nullToAbsent || audioPath != null) {
      map['audio_path'] = Variable<String>(audioPath);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AiCoachMessagesCompanion toCompanion(bool nullToAbsent) {
    return AiCoachMessagesCompanion(
      id: Value(id),
      userId: Value(userId),
      sessionId: sessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(sessionId),
      role: Value(role),
      content: Value(content),
      language: Value(language),
      audioPath: audioPath == null && nullToAbsent
          ? const Value.absent()
          : Value(audioPath),
      createdAt: Value(createdAt),
    );
  }

  factory AiCoachMessage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AiCoachMessage(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      sessionId: serializer.fromJson<String?>(json['sessionId']),
      role: serializer.fromJson<String>(json['role']),
      content: serializer.fromJson<String>(json['content']),
      language: serializer.fromJson<String>(json['language']),
      audioPath: serializer.fromJson<String?>(json['audioPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'sessionId': serializer.toJson<String?>(sessionId),
      'role': serializer.toJson<String>(role),
      'content': serializer.toJson<String>(content),
      'language': serializer.toJson<String>(language),
      'audioPath': serializer.toJson<String?>(audioPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AiCoachMessage copyWith({
    String? id,
    String? userId,
    Value<String?> sessionId = const Value.absent(),
    String? role,
    String? content,
    String? language,
    Value<String?> audioPath = const Value.absent(),
    DateTime? createdAt,
  }) => AiCoachMessage(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    sessionId: sessionId.present ? sessionId.value : this.sessionId,
    role: role ?? this.role,
    content: content ?? this.content,
    language: language ?? this.language,
    audioPath: audioPath.present ? audioPath.value : this.audioPath,
    createdAt: createdAt ?? this.createdAt,
  );
  AiCoachMessage copyWithCompanion(AiCoachMessagesCompanion data) {
    return AiCoachMessage(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      role: data.role.present ? data.role.value : this.role,
      content: data.content.present ? data.content.value : this.content,
      language: data.language.present ? data.language.value : this.language,
      audioPath: data.audioPath.present ? data.audioPath.value : this.audioPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AiCoachMessage(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('sessionId: $sessionId, ')
          ..write('role: $role, ')
          ..write('content: $content, ')
          ..write('language: $language, ')
          ..write('audioPath: $audioPath, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    sessionId,
    role,
    content,
    language,
    audioPath,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AiCoachMessage &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.sessionId == this.sessionId &&
          other.role == this.role &&
          other.content == this.content &&
          other.language == this.language &&
          other.audioPath == this.audioPath &&
          other.createdAt == this.createdAt);
}

class AiCoachMessagesCompanion extends UpdateCompanion<AiCoachMessage> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String?> sessionId;
  final Value<String> role;
  final Value<String> content;
  final Value<String> language;
  final Value<String?> audioPath;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AiCoachMessagesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.role = const Value.absent(),
    this.content = const Value.absent(),
    this.language = const Value.absent(),
    this.audioPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AiCoachMessagesCompanion.insert({
    required String id,
    required String userId,
    this.sessionId = const Value.absent(),
    required String role,
    required String content,
    this.language = const Value.absent(),
    this.audioPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       role = Value(role),
       content = Value(content);
  static Insertable<AiCoachMessage> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? sessionId,
    Expression<String>? role,
    Expression<String>? content,
    Expression<String>? language,
    Expression<String>? audioPath,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (sessionId != null) 'session_id': sessionId,
      if (role != null) 'role': role,
      if (content != null) 'content': content,
      if (language != null) 'language': language,
      if (audioPath != null) 'audio_path': audioPath,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AiCoachMessagesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String?>? sessionId,
    Value<String>? role,
    Value<String>? content,
    Value<String>? language,
    Value<String?>? audioPath,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return AiCoachMessagesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      sessionId: sessionId ?? this.sessionId,
      role: role ?? this.role,
      content: content ?? this.content,
      language: language ?? this.language,
      audioPath: audioPath ?? this.audioPath,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (audioPath.present) {
      map['audio_path'] = Variable<String>(audioPath.value);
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
    return (StringBuffer('AiCoachMessagesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('sessionId: $sessionId, ')
          ..write('role: $role, ')
          ..write('content: $content, ')
          ..write('language: $language, ')
          ..write('audioPath: $audioPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademiesTable extends Academies
    with TableInfo<$AcademiesTable, Academy> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademiesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _planTierMeta = const VerificationMeta(
    'planTier',
  );
  @override
  late final GeneratedColumn<String> planTier = GeneratedColumn<String>(
    'plan_tier',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _memberLimitMeta = const VerificationMeta(
    'memberLimit',
  );
  @override
  late final GeneratedColumn<int> memberLimit = GeneratedColumn<int>(
    'member_limit',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    name,
    ownerId,
    planTier,
    memberLimit,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academies';
  @override
  VerificationContext validateIntegrity(
    Insertable<Academy> instance, {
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
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('plan_tier')) {
      context.handle(
        _planTierMeta,
        planTier.isAcceptableOrUnknown(data['plan_tier']!, _planTierMeta),
      );
    } else if (isInserting) {
      context.missing(_planTierMeta);
    }
    if (data.containsKey('member_limit')) {
      context.handle(
        _memberLimitMeta,
        memberLimit.isAcceptableOrUnknown(
          data['member_limit']!,
          _memberLimitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_memberLimitMeta);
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
  Academy map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Academy(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      )!,
      planTier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_tier'],
      )!,
      memberLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}member_limit'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AcademiesTable createAlias(String alias) {
    return $AcademiesTable(attachedDatabase, alias);
  }
}

class Academy extends DataClass implements Insertable<Academy> {
  final String id;
  final String name;
  final String ownerId;
  final String planTier;
  final int memberLimit;
  final DateTime createdAt;
  const Academy({
    required this.id,
    required this.name,
    required this.ownerId,
    required this.planTier,
    required this.memberLimit,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['owner_id'] = Variable<String>(ownerId);
    map['plan_tier'] = Variable<String>(planTier);
    map['member_limit'] = Variable<int>(memberLimit);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AcademiesCompanion toCompanion(bool nullToAbsent) {
    return AcademiesCompanion(
      id: Value(id),
      name: Value(name),
      ownerId: Value(ownerId),
      planTier: Value(planTier),
      memberLimit: Value(memberLimit),
      createdAt: Value(createdAt),
    );
  }

  factory Academy.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Academy(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      ownerId: serializer.fromJson<String>(json['ownerId']),
      planTier: serializer.fromJson<String>(json['planTier']),
      memberLimit: serializer.fromJson<int>(json['memberLimit']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'ownerId': serializer.toJson<String>(ownerId),
      'planTier': serializer.toJson<String>(planTier),
      'memberLimit': serializer.toJson<int>(memberLimit),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Academy copyWith({
    String? id,
    String? name,
    String? ownerId,
    String? planTier,
    int? memberLimit,
    DateTime? createdAt,
  }) => Academy(
    id: id ?? this.id,
    name: name ?? this.name,
    ownerId: ownerId ?? this.ownerId,
    planTier: planTier ?? this.planTier,
    memberLimit: memberLimit ?? this.memberLimit,
    createdAt: createdAt ?? this.createdAt,
  );
  Academy copyWithCompanion(AcademiesCompanion data) {
    return Academy(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      planTier: data.planTier.present ? data.planTier.value : this.planTier,
      memberLimit: data.memberLimit.present
          ? data.memberLimit.value
          : this.memberLimit,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Academy(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('ownerId: $ownerId, ')
          ..write('planTier: $planTier, ')
          ..write('memberLimit: $memberLimit, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, ownerId, planTier, memberLimit, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Academy &&
          other.id == this.id &&
          other.name == this.name &&
          other.ownerId == this.ownerId &&
          other.planTier == this.planTier &&
          other.memberLimit == this.memberLimit &&
          other.createdAt == this.createdAt);
}

class AcademiesCompanion extends UpdateCompanion<Academy> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> ownerId;
  final Value<String> planTier;
  final Value<int> memberLimit;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AcademiesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.planTier = const Value.absent(),
    this.memberLimit = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademiesCompanion.insert({
    required String id,
    required String name,
    required String ownerId,
    required String planTier,
    required int memberLimit,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       ownerId = Value(ownerId),
       planTier = Value(planTier),
       memberLimit = Value(memberLimit);
  static Insertable<Academy> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? ownerId,
    Expression<String>? planTier,
    Expression<int>? memberLimit,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (ownerId != null) 'owner_id': ownerId,
      if (planTier != null) 'plan_tier': planTier,
      if (memberLimit != null) 'member_limit': memberLimit,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademiesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? ownerId,
    Value<String>? planTier,
    Value<int>? memberLimit,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return AcademiesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      ownerId: ownerId ?? this.ownerId,
      planTier: planTier ?? this.planTier,
      memberLimit: memberLimit ?? this.memberLimit,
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
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (planTier.present) {
      map['plan_tier'] = Variable<String>(planTier.value);
    }
    if (memberLimit.present) {
      map['member_limit'] = Variable<int>(memberLimit.value);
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
    return (StringBuffer('AcademiesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('ownerId: $ownerId, ')
          ..write('planTier: $planTier, ')
          ..write('memberLimit: $memberLimit, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademyCreditsTable extends AcademyCredits
    with TableInfo<$AcademyCreditsTable, AcademyCredit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademyCreditsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _academyIdMeta = const VerificationMeta(
    'academyId',
  );
  @override
  late final GeneratedColumn<String> academyId = GeneratedColumn<String>(
    'academy_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES academies (id)',
    ),
  );
  static const VerificationMeta _clipsQuotaMeta = const VerificationMeta(
    'clipsQuota',
  );
  @override
  late final GeneratedColumn<int> clipsQuota = GeneratedColumn<int>(
    'clips_quota',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clipsUsedMeta = const VerificationMeta(
    'clipsUsed',
  );
  @override
  late final GeneratedColumn<int> clipsUsed = GeneratedColumn<int>(
    'clips_used',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    academyId,
    clipsQuota,
    clipsUsed,
    expiresAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academy_credits';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademyCredit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('academy_id')) {
      context.handle(
        _academyIdMeta,
        academyId.isAcceptableOrUnknown(data['academy_id']!, _academyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_academyIdMeta);
    }
    if (data.containsKey('clips_quota')) {
      context.handle(
        _clipsQuotaMeta,
        clipsQuota.isAcceptableOrUnknown(data['clips_quota']!, _clipsQuotaMeta),
      );
    } else if (isInserting) {
      context.missing(_clipsQuotaMeta);
    }
    if (data.containsKey('clips_used')) {
      context.handle(
        _clipsUsedMeta,
        clipsUsed.isAcceptableOrUnknown(data['clips_used']!, _clipsUsedMeta),
      );
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademyCredit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademyCredit(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      academyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}academy_id'],
      )!,
      clipsQuota: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}clips_quota'],
      )!,
      clipsUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}clips_used'],
      )!,
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      )!,
    );
  }

  @override
  $AcademyCreditsTable createAlias(String alias) {
    return $AcademyCreditsTable(attachedDatabase, alias);
  }
}

class AcademyCredit extends DataClass implements Insertable<AcademyCredit> {
  final String id;
  final String academyId;
  final int clipsQuota;
  final int clipsUsed;
  final DateTime expiresAt;
  const AcademyCredit({
    required this.id,
    required this.academyId,
    required this.clipsQuota,
    required this.clipsUsed,
    required this.expiresAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['academy_id'] = Variable<String>(academyId);
    map['clips_quota'] = Variable<int>(clipsQuota);
    map['clips_used'] = Variable<int>(clipsUsed);
    map['expires_at'] = Variable<DateTime>(expiresAt);
    return map;
  }

  AcademyCreditsCompanion toCompanion(bool nullToAbsent) {
    return AcademyCreditsCompanion(
      id: Value(id),
      academyId: Value(academyId),
      clipsQuota: Value(clipsQuota),
      clipsUsed: Value(clipsUsed),
      expiresAt: Value(expiresAt),
    );
  }

  factory AcademyCredit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademyCredit(
      id: serializer.fromJson<String>(json['id']),
      academyId: serializer.fromJson<String>(json['academyId']),
      clipsQuota: serializer.fromJson<int>(json['clipsQuota']),
      clipsUsed: serializer.fromJson<int>(json['clipsUsed']),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'academyId': serializer.toJson<String>(academyId),
      'clipsQuota': serializer.toJson<int>(clipsQuota),
      'clipsUsed': serializer.toJson<int>(clipsUsed),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
    };
  }

  AcademyCredit copyWith({
    String? id,
    String? academyId,
    int? clipsQuota,
    int? clipsUsed,
    DateTime? expiresAt,
  }) => AcademyCredit(
    id: id ?? this.id,
    academyId: academyId ?? this.academyId,
    clipsQuota: clipsQuota ?? this.clipsQuota,
    clipsUsed: clipsUsed ?? this.clipsUsed,
    expiresAt: expiresAt ?? this.expiresAt,
  );
  AcademyCredit copyWithCompanion(AcademyCreditsCompanion data) {
    return AcademyCredit(
      id: data.id.present ? data.id.value : this.id,
      academyId: data.academyId.present ? data.academyId.value : this.academyId,
      clipsQuota: data.clipsQuota.present
          ? data.clipsQuota.value
          : this.clipsQuota,
      clipsUsed: data.clipsUsed.present ? data.clipsUsed.value : this.clipsUsed,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademyCredit(')
          ..write('id: $id, ')
          ..write('academyId: $academyId, ')
          ..write('clipsQuota: $clipsQuota, ')
          ..write('clipsUsed: $clipsUsed, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, academyId, clipsQuota, clipsUsed, expiresAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademyCredit &&
          other.id == this.id &&
          other.academyId == this.academyId &&
          other.clipsQuota == this.clipsQuota &&
          other.clipsUsed == this.clipsUsed &&
          other.expiresAt == this.expiresAt);
}

class AcademyCreditsCompanion extends UpdateCompanion<AcademyCredit> {
  final Value<String> id;
  final Value<String> academyId;
  final Value<int> clipsQuota;
  final Value<int> clipsUsed;
  final Value<DateTime> expiresAt;
  final Value<int> rowid;
  const AcademyCreditsCompanion({
    this.id = const Value.absent(),
    this.academyId = const Value.absent(),
    this.clipsQuota = const Value.absent(),
    this.clipsUsed = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademyCreditsCompanion.insert({
    required String id,
    required String academyId,
    required int clipsQuota,
    this.clipsUsed = const Value.absent(),
    required DateTime expiresAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       academyId = Value(academyId),
       clipsQuota = Value(clipsQuota),
       expiresAt = Value(expiresAt);
  static Insertable<AcademyCredit> custom({
    Expression<String>? id,
    Expression<String>? academyId,
    Expression<int>? clipsQuota,
    Expression<int>? clipsUsed,
    Expression<DateTime>? expiresAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (academyId != null) 'academy_id': academyId,
      if (clipsQuota != null) 'clips_quota': clipsQuota,
      if (clipsUsed != null) 'clips_used': clipsUsed,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademyCreditsCompanion copyWith({
    Value<String>? id,
    Value<String>? academyId,
    Value<int>? clipsQuota,
    Value<int>? clipsUsed,
    Value<DateTime>? expiresAt,
    Value<int>? rowid,
  }) {
    return AcademyCreditsCompanion(
      id: id ?? this.id,
      academyId: academyId ?? this.academyId,
      clipsQuota: clipsQuota ?? this.clipsQuota,
      clipsUsed: clipsUsed ?? this.clipsUsed,
      expiresAt: expiresAt ?? this.expiresAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (academyId.present) {
      map['academy_id'] = Variable<String>(academyId.value);
    }
    if (clipsQuota.present) {
      map['clips_quota'] = Variable<int>(clipsQuota.value);
    }
    if (clipsUsed.present) {
      map['clips_used'] = Variable<int>(clipsUsed.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademyCreditsCompanion(')
          ..write('id: $id, ')
          ..write('academyId: $academyId, ')
          ..write('clipsQuota: $clipsQuota, ')
          ..write('clipsUsed: $clipsUsed, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTable users = $UsersTable(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $DeliveriesTable deliveries = $DeliveriesTable(this);
  late final $PoseTelemetryTableTable poseTelemetryTable =
      $PoseTelemetryTableTable(this);
  late final $BatKinematicsTableTable batKinematicsTable =
      $BatKinematicsTableTable(this);
  late final $InjuryAlertsTable injuryAlerts = $InjuryAlertsTable(this);
  late final $DrillPrescriptionsTable drillPrescriptions =
      $DrillPrescriptionsTable(this);
  late final $WearableEventsTable wearableEvents = $WearableEventsTable(this);
  late final $CoachNotesTable coachNotes = $CoachNotesTable(this);
  late final $SkillAttemptsTable skillAttempts = $SkillAttemptsTable(this);
  late final $AiCoachMessagesTable aiCoachMessages = $AiCoachMessagesTable(
    this,
  );
  late final $AcademiesTable academies = $AcademiesTable(this);
  late final $AcademyCreditsTable academyCredits = $AcademyCreditsTable(this);
  late final Index idxUsersRole = Index(
    'idx_users_role',
    'CREATE INDEX idx_users_role ON users (role)',
  );
  late final Index idxSessionsUser = Index(
    'idx_sessions_user',
    'CREATE INDEX idx_sessions_user ON sessions (user_id, started_at)',
  );
  late final Index idxDeliveriesSession = Index(
    'idx_deliveries_session',
    'CREATE INDEX idx_deliveries_session ON deliveries (session_id, created_at)',
  );
  late final Index idxPoseDelivery = Index(
    'idx_pose_delivery',
    'CREATE INDEX idx_pose_delivery ON pose_telemetry_table (delivery_id)',
  );
  late final Index idxBatDelivery = Index(
    'idx_bat_delivery',
    'CREATE INDEX idx_bat_delivery ON bat_kinematics_table (delivery_id)',
  );
  late final Index idxAlertsUser = Index(
    'idx_alerts_user',
    'CREATE INDEX idx_alerts_user ON injury_alerts (user_id, created_at)',
  );
  late final Index idxDrillsUser = Index(
    'idx_drills_user',
    'CREATE INDEX idx_drills_user ON drill_prescriptions (user_id, completed)',
  );
  late final Index idxWearableSession = Index(
    'idx_wearable_session',
    'CREATE INDEX idx_wearable_session ON wearable_events (session_id, timestamp_ms)',
  );
  late final Index idxNotesDelivery = Index(
    'idx_notes_delivery',
    'CREATE INDEX idx_notes_delivery ON coach_notes (delivery_id)',
  );
  late final Index idxSkillsUser = Index(
    'idx_skills_user',
    'CREATE INDEX idx_skills_user ON skill_attempts (user_id, skill_id)',
  );
  late final Index idxCoachMsgsUser = Index(
    'idx_coach_msgs_user',
    'CREATE INDEX idx_coach_msgs_user ON ai_coach_messages (user_id, created_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    users,
    sessions,
    deliveries,
    poseTelemetryTable,
    batKinematicsTable,
    injuryAlerts,
    drillPrescriptions,
    wearableEvents,
    coachNotes,
    skillAttempts,
    aiCoachMessages,
    academies,
    academyCredits,
    idxUsersRole,
    idxSessionsUser,
    idxDeliveriesSession,
    idxPoseDelivery,
    idxBatDelivery,
    idxAlertsUser,
    idxDrillsUser,
    idxWearableSession,
    idxNotesDelivery,
    idxSkillsUser,
    idxCoachMsgsUser,
  ];
}

typedef $$UsersTableCreateCompanionBuilder = UsersCompanion Function({
  required String id,
  required String name,
  required String role,
  required String battingHand,
  required String bowlingArm,
  required String bowlingStyle,
  required String preferredBallType,
  Value<double> bodyMassKg,
  Value<String> language,
  Value<String> privacyMode,
  Value<String> subscriptionTier,
  Value<int> streakCount,
  Value<DateTime> createdAt,
  Value<int> rowid,
});
typedef $$UsersTableUpdateCompanionBuilder = UsersCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> role,
  Value<String> battingHand,
  Value<String> bowlingArm,
  Value<String> bowlingStyle,
  Value<String> preferredBallType,
  Value<double> bodyMassKg,
  Value<String> language,
  Value<String> privacyMode,
  Value<String> subscriptionTier,
  Value<int> streakCount,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$UsersTableReferences
    extends BaseReferences<_$AppDatabase, $UsersTable, User> {
  $$UsersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SessionsTable, List<Session>> _sessionsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sessions,
    aliasName: 'users__id__sessions__user_id',
  );

  $$SessionsTableProcessedTableManager get sessionsRefs {
    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InjuryAlertsTable, List<InjuryAlert>>
  _injuryAlertsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.injuryAlerts,
    aliasName: 'users__id__injury_alerts__user_id',
  );

  $$InjuryAlertsTableProcessedTableManager get injuryAlertsRefs {
    final manager = $$InjuryAlertsTableTableManager(
      $_db,
      $_db.injuryAlerts,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_injuryAlertsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DrillPrescriptionsTable, List<DrillPrescription>>
  _drillPrescriptionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.drillPrescriptions,
        aliasName: 'users__id__drill_prescriptions__user_id',
      );

  $$DrillPrescriptionsTableProcessedTableManager get drillPrescriptionsRefs {
    final manager = $$DrillPrescriptionsTableTableManager(
      $_db,
      $_db.drillPrescriptions,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _drillPrescriptionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WearableEventsTable, List<WearableEvent>>
  _wearableEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.wearableEvents,
    aliasName: 'users__id__wearable_events__user_id',
  );

  $$WearableEventsTableProcessedTableManager get wearableEventsRefs {
    final manager = $$WearableEventsTableTableManager(
      $_db,
      $_db.wearableEvents,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_wearableEventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SkillAttemptsTable, List<SkillAttempt>>
  _skillAttemptsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.skillAttempts,
    aliasName: 'users__id__skill_attempts__user_id',
  );

  $$SkillAttemptsTableProcessedTableManager get skillAttemptsRefs {
    final manager = $$SkillAttemptsTableTableManager(
      $_db,
      $_db.skillAttempts,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_skillAttemptsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AiCoachMessagesTable, List<AiCoachMessage>>
  _aiCoachMessagesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.aiCoachMessages,
    aliasName: 'users__id__ai_coach_messages__user_id',
  );

  $$AiCoachMessagesTableProcessedTableManager get aiCoachMessagesRefs {
    final manager = $$AiCoachMessagesTableTableManager(
      $_db,
      $_db.aiCoachMessages,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _aiCoachMessagesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AcademiesTable, List<Academy>>
  _academiesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.academies,
    aliasName: 'users__id__academies__owner_id',
  );

  $$AcademiesTableProcessedTableManager get academiesRefs {
    final manager = $$AcademiesTableTableManager(
      $_db,
      $_db.academies,
    ).filter((f) => f.ownerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_academiesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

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

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get battingHand => $composableBuilder(
    column: $table.battingHand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bowlingArm => $composableBuilder(
    column: $table.bowlingArm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bowlingStyle => $composableBuilder(
    column: $table.bowlingStyle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredBallType => $composableBuilder(
    column: $table.preferredBallType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bodyMassKg => $composableBuilder(
    column: $table.bodyMassKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get privacyMode => $composableBuilder(
    column: $table.privacyMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subscriptionTier => $composableBuilder(
    column: $table.subscriptionTier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streakCount => $composableBuilder(
    column: $table.streakCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sessionsRefs(
    Expression<bool> Function($$SessionsTableFilterComposer f) f,
  ) {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> injuryAlertsRefs(
    Expression<bool> Function($$InjuryAlertsTableFilterComposer f) f,
  ) {
    final $$InjuryAlertsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.injuryAlerts,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InjuryAlertsTableFilterComposer(
            $db: $db,
            $table: $db.injuryAlerts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> drillPrescriptionsRefs(
    Expression<bool> Function($$DrillPrescriptionsTableFilterComposer f) f,
  ) {
    final $$DrillPrescriptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.drillPrescriptions,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DrillPrescriptionsTableFilterComposer(
            $db: $db,
            $table: $db.drillPrescriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> wearableEventsRefs(
    Expression<bool> Function($$WearableEventsTableFilterComposer f) f,
  ) {
    final $$WearableEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.wearableEvents,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WearableEventsTableFilterComposer(
            $db: $db,
            $table: $db.wearableEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> skillAttemptsRefs(
    Expression<bool> Function($$SkillAttemptsTableFilterComposer f) f,
  ) {
    final $$SkillAttemptsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skillAttempts,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkillAttemptsTableFilterComposer(
            $db: $db,
            $table: $db.skillAttempts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> aiCoachMessagesRefs(
    Expression<bool> Function($$AiCoachMessagesTableFilterComposer f) f,
  ) {
    final $$AiCoachMessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.aiCoachMessages,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AiCoachMessagesTableFilterComposer(
            $db: $db,
            $table: $db.aiCoachMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> academiesRefs(
    Expression<bool> Function($$AcademiesTableFilterComposer f) f,
  ) {
    final $$AcademiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.academies,
      getReferencedColumn: (t) => t.ownerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademiesTableFilterComposer(
            $db: $db,
            $table: $db.academies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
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

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get battingHand => $composableBuilder(
    column: $table.battingHand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bowlingArm => $composableBuilder(
    column: $table.bowlingArm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bowlingStyle => $composableBuilder(
    column: $table.bowlingStyle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredBallType => $composableBuilder(
    column: $table.preferredBallType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bodyMassKg => $composableBuilder(
    column: $table.bodyMassKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get privacyMode => $composableBuilder(
    column: $table.privacyMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subscriptionTier => $composableBuilder(
    column: $table.subscriptionTier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streakCount => $composableBuilder(
    column: $table.streakCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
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

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get battingHand => $composableBuilder(
    column: $table.battingHand,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bowlingArm => $composableBuilder(
    column: $table.bowlingArm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bowlingStyle => $composableBuilder(
    column: $table.bowlingStyle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredBallType => $composableBuilder(
    column: $table.preferredBallType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bodyMassKg => $composableBuilder(
    column: $table.bodyMassKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get privacyMode => $composableBuilder(
    column: $table.privacyMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subscriptionTier => $composableBuilder(
    column: $table.subscriptionTier,
    builder: (column) => column,
  );

  GeneratedColumn<int> get streakCount => $composableBuilder(
    column: $table.streakCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> sessionsRefs<T extends Object>(
    Expression<T> Function($$SessionsTableAnnotationComposer a) f,
  ) {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> injuryAlertsRefs<T extends Object>(
    Expression<T> Function($$InjuryAlertsTableAnnotationComposer a) f,
  ) {
    final $$InjuryAlertsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.injuryAlerts,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InjuryAlertsTableAnnotationComposer(
            $db: $db,
            $table: $db.injuryAlerts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> drillPrescriptionsRefs<T extends Object>(
    Expression<T> Function($$DrillPrescriptionsTableAnnotationComposer a) f,
  ) {
    final $$DrillPrescriptionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.drillPrescriptions,
          getReferencedColumn: (t) => t.userId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DrillPrescriptionsTableAnnotationComposer(
                $db: $db,
                $table: $db.drillPrescriptions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> wearableEventsRefs<T extends Object>(
    Expression<T> Function($$WearableEventsTableAnnotationComposer a) f,
  ) {
    final $$WearableEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.wearableEvents,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WearableEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.wearableEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> skillAttemptsRefs<T extends Object>(
    Expression<T> Function($$SkillAttemptsTableAnnotationComposer a) f,
  ) {
    final $$SkillAttemptsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skillAttempts,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkillAttemptsTableAnnotationComposer(
            $db: $db,
            $table: $db.skillAttempts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> aiCoachMessagesRefs<T extends Object>(
    Expression<T> Function($$AiCoachMessagesTableAnnotationComposer a) f,
  ) {
    final $$AiCoachMessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.aiCoachMessages,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AiCoachMessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.aiCoachMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> academiesRefs<T extends Object>(
    Expression<T> Function($$AcademiesTableAnnotationComposer a) f,
  ) {
    final $$AcademiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.academies,
      getReferencedColumn: (t) => t.ownerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademiesTableAnnotationComposer(
            $db: $db,
            $table: $db.academies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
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
          (User, $$UsersTableReferences),
          User,
          PrefetchHooks Function({
            bool sessionsRefs,
            bool injuryAlertsRefs,
            bool drillPrescriptionsRefs,
            bool wearableEventsRefs,
            bool skillAttemptsRefs,
            bool aiCoachMessagesRefs,
            bool academiesRefs,
          })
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
                Value<String> name = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> battingHand = const Value.absent(),
                Value<String> bowlingArm = const Value.absent(),
                Value<String> bowlingStyle = const Value.absent(),
                Value<String> preferredBallType = const Value.absent(),
                Value<double> bodyMassKg = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> privacyMode = const Value.absent(),
                Value<String> subscriptionTier = const Value.absent(),
                Value<int> streakCount = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                name: name,
                role: role,
                battingHand: battingHand,
                bowlingArm: bowlingArm,
                bowlingStyle: bowlingStyle,
                preferredBallType: preferredBallType,
                bodyMassKg: bodyMassKg,
                language: language,
                privacyMode: privacyMode,
                subscriptionTier: subscriptionTier,
                streakCount: streakCount,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String role,
                required String battingHand,
                required String bowlingArm,
                required String bowlingStyle,
                required String preferredBallType,
                Value<double> bodyMassKg = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> privacyMode = const Value.absent(),
                Value<String> subscriptionTier = const Value.absent(),
                Value<int> streakCount = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                name: name,
                role: role,
                battingHand: battingHand,
                bowlingArm: bowlingArm,
                bowlingStyle: bowlingStyle,
                preferredBallType: preferredBallType,
                bodyMassKg: bodyMassKg,
                language: language,
                privacyMode: privacyMode,
                subscriptionTier: subscriptionTier,
                streakCount: streakCount,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UsersTable, User>(table),
                  $$UsersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sessionsRefs = false,
                injuryAlertsRefs = false,
                drillPrescriptionsRefs = false,
                wearableEventsRefs = false,
                skillAttemptsRefs = false,
                aiCoachMessagesRefs = false,
                academiesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sessionsRefs) db.sessions,
                    if (injuryAlertsRefs) db.injuryAlerts,
                    if (drillPrescriptionsRefs) db.drillPrescriptions,
                    if (wearableEventsRefs) db.wearableEvents,
                    if (skillAttemptsRefs) db.skillAttempts,
                    if (aiCoachMessagesRefs) db.aiCoachMessages,
                    if (academiesRefs) db.academies,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Session,
                          $SessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._sessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (injuryAlertsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          InjuryAlert,
                          $InjuryAlertsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._injuryAlertsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).injuryAlertsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (drillPrescriptionsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          DrillPrescription,
                          $DrillPrescriptionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._drillPrescriptionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).drillPrescriptionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (wearableEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          WearableEvent,
                          $WearableEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._wearableEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).wearableEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (skillAttemptsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          SkillAttempt,
                          $SkillAttemptsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._skillAttemptsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).skillAttemptsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (aiCoachMessagesRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          AiCoachMessage,
                          $AiCoachMessagesTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._aiCoachMessagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).aiCoachMessagesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (academiesRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Academy,
                          $AcademiesTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._academiesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).academiesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'owner_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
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
      (User, $$UsersTableReferences),
      User,
      PrefetchHooks Function({
        bool sessionsRefs,
        bool injuryAlertsRefs,
        bool drillPrescriptionsRefs,
        bool wearableEventsRefs,
        bool skillAttemptsRefs,
        bool aiCoachMessagesRefs,
        bool academiesRefs,
      })
    >;
typedef $$SessionsTableCreateCompanionBuilder = SessionsCompanion Function({
  required String id,
  required String userId,
  Value<String?> academyId,
  required String mode,
  required String feedType,
  required String ballType,
  Value<int> fps,
  Value<double> tripodHeightM,
  Value<double> tripodDistM,
  Value<String> homographyMatrixJson,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});
typedef $$SessionsTableUpdateCompanionBuilder = SessionsCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String?> academyId,
  Value<String> mode,
  Value<String> feedType,
  Value<String> ballType,
  Value<int> fps,
  Value<double> tripodHeightM,
  Value<double> tripodDistM,
  Value<String> homographyMatrixJson,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});

final class $$SessionsTableReferences
    extends BaseReferences<_$AppDatabase, $SessionsTable, Session> {
  $$SessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('sessions__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$DeliveriesTable, List<Delivery>>
  _deliveriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.deliveries,
    aliasName: 'sessions__id__deliveries__session_id',
  );

  $$DeliveriesTableProcessedTableManager get deliveriesRefs {
    final manager = $$DeliveriesTableTableManager(
      $_db,
      $_db.deliveries,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_deliveriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WearableEventsTable, List<WearableEvent>>
  _wearableEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.wearableEvents,
    aliasName: 'sessions__id__wearable_events__session_id',
  );

  $$WearableEventsTableProcessedTableManager get wearableEventsRefs {
    final manager = $$WearableEventsTableTableManager(
      $_db,
      $_db.wearableEvents,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_wearableEventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessionsTableFilterComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableFilterComposer({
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

  ColumnFilters<String> get academyId => $composableBuilder(
    column: $table.academyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feedType => $composableBuilder(
    column: $table.feedType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ballType => $composableBuilder(
    column: $table.ballType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fps => $composableBuilder(
    column: $table.fps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tripodHeightM => $composableBuilder(
    column: $table.tripodHeightM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tripodDistM => $composableBuilder(
    column: $table.tripodDistM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get homographyMatrixJson => $composableBuilder(
    column: $table.homographyMatrixJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> deliveriesRefs(
    Expression<bool> Function($$DeliveriesTableFilterComposer f) f,
  ) {
    final $$DeliveriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableFilterComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> wearableEventsRefs(
    Expression<bool> Function($$WearableEventsTableFilterComposer f) f,
  ) {
    final $$WearableEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.wearableEvents,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WearableEventsTableFilterComposer(
            $db: $db,
            $table: $db.wearableEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableOrderingComposer({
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

  ColumnOrderings<String> get academyId => $composableBuilder(
    column: $table.academyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feedType => $composableBuilder(
    column: $table.feedType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ballType => $composableBuilder(
    column: $table.ballType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fps => $composableBuilder(
    column: $table.fps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tripodHeightM => $composableBuilder(
    column: $table.tripodHeightM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tripodDistM => $composableBuilder(
    column: $table.tripodDistM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get homographyMatrixJson => $composableBuilder(
    column: $table.homographyMatrixJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get academyId =>
      $composableBuilder(column: $table.academyId, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get feedType =>
      $composableBuilder(column: $table.feedType, builder: (column) => column);

  GeneratedColumn<String> get ballType =>
      $composableBuilder(column: $table.ballType, builder: (column) => column);

  GeneratedColumn<int> get fps =>
      $composableBuilder(column: $table.fps, builder: (column) => column);

  GeneratedColumn<double> get tripodHeightM => $composableBuilder(
    column: $table.tripodHeightM,
    builder: (column) => column,
  );

  GeneratedColumn<double> get tripodDistM => $composableBuilder(
    column: $table.tripodDistM,
    builder: (column) => column,
  );

  GeneratedColumn<String> get homographyMatrixJson => $composableBuilder(
    column: $table.homographyMatrixJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> deliveriesRefs<T extends Object>(
    Expression<T> Function($$DeliveriesTableAnnotationComposer a) f,
  ) {
    final $$DeliveriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableAnnotationComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> wearableEventsRefs<T extends Object>(
    Expression<T> Function($$WearableEventsTableAnnotationComposer a) f,
  ) {
    final $$WearableEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.wearableEvents,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WearableEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.wearableEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionsTable,
          Session,
          $$SessionsTableFilterComposer,
          $$SessionsTableOrderingComposer,
          $$SessionsTableAnnotationComposer,
          $$SessionsTableCreateCompanionBuilder,
          $$SessionsTableUpdateCompanionBuilder,
          (Session, $$SessionsTableReferences),
          Session,
          PrefetchHooks Function({
            bool userId,
            bool deliveriesRefs,
            bool wearableEventsRefs,
          })
        > {
  $$SessionsTableTableManager(_$AppDatabase db, $SessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String?> academyId = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String> feedType = const Value.absent(),
                Value<String> ballType = const Value.absent(),
                Value<int> fps = const Value.absent(),
                Value<double> tripodHeightM = const Value.absent(),
                Value<double> tripodDistM = const Value.absent(),
                Value<String> homographyMatrixJson = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion(
                id: id,
                userId: userId,
                academyId: academyId,
                mode: mode,
                feedType: feedType,
                ballType: ballType,
                fps: fps,
                tripodHeightM: tripodHeightM,
                tripodDistM: tripodDistM,
                homographyMatrixJson: homographyMatrixJson,
                startedAt: startedAt,
                endedAt: endedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                Value<String?> academyId = const Value.absent(),
                required String mode,
                required String feedType,
                required String ballType,
                Value<int> fps = const Value.absent(),
                Value<double> tripodHeightM = const Value.absent(),
                Value<double> tripodDistM = const Value.absent(),
                Value<String> homographyMatrixJson = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion.insert(
                id: id,
                userId: userId,
                academyId: academyId,
                mode: mode,
                feedType: feedType,
                ballType: ballType,
                fps: fps,
                tripodHeightM: tripodHeightM,
                tripodDistM: tripodDistM,
                homographyMatrixJson: homographyMatrixJson,
                startedAt: startedAt,
                endedAt: endedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessionsTable, Session>(table),
                  $$SessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                userId = false,
                deliveriesRefs = false,
                wearableEventsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (deliveriesRefs) db.deliveries,
                    if (wearableEventsRefs) db.wearableEvents,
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
                        if (userId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.userId,
                            referencedTable: $$SessionsTableReferences
                                ._userIdTable(db),
                            referencedColumn: $$SessionsTableReferences
                                ._userIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (deliveriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Session,
                          $SessionsTable,
                          Delivery,
                          $DeliveriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._deliveriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).deliveriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                      if (wearableEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          Session,
                          $SessionsTable,
                          WearableEvent,
                          $WearableEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._wearableEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).wearableEventsRefs,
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

typedef $$SessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionsTable,
      Session,
      $$SessionsTableFilterComposer,
      $$SessionsTableOrderingComposer,
      $$SessionsTableAnnotationComposer,
      $$SessionsTableCreateCompanionBuilder,
      $$SessionsTableUpdateCompanionBuilder,
      (Session, $$SessionsTableReferences),
      Session,
      PrefetchHooks Function({
        bool userId,
        bool deliveriesRefs,
        bool wearableEventsRefs,
      })
    >;
typedef $$DeliveriesTableCreateCompanionBuilder = DeliveriesCompanion Function({
  required String id,
  required String sessionId,
  Value<String?> bowlerId,
  Value<String?> batterId,
  Value<String?> clipPath,
  Value<int> durationMs,
  required double speedKph,
  Value<double> swingDeg,
  Value<double> spinDeg,
  Value<double> spinRpm,
  required double releaseX,
  required double releaseY,
  required double releaseZ,
  required double bounceX,
  required double bounceY,
  required double stumpX,
  required double stumpY,
  Value<String> trajectory3dJson,
  Value<String> drsPitching,
  Value<String> drsImpact,
  Value<String> drsWickets,
  Value<String> shotType,
  Value<String> shotOutcome,
  Value<double> wagonAngleDeg,
  Value<double> wagonDistPct,
  Value<String> loftType,
  Value<String> footworkType,
  Value<String> shotIntent,
  Value<String> contactQuality,
  Value<double> confidenceScore,
  Value<DateTime> createdAt,
  Value<int> rowid,
});
typedef $$DeliveriesTableUpdateCompanionBuilder = DeliveriesCompanion Function({
  Value<String> id,
  Value<String> sessionId,
  Value<String?> bowlerId,
  Value<String?> batterId,
  Value<String?> clipPath,
  Value<int> durationMs,
  Value<double> speedKph,
  Value<double> swingDeg,
  Value<double> spinDeg,
  Value<double> spinRpm,
  Value<double> releaseX,
  Value<double> releaseY,
  Value<double> releaseZ,
  Value<double> bounceX,
  Value<double> bounceY,
  Value<double> stumpX,
  Value<double> stumpY,
  Value<String> trajectory3dJson,
  Value<String> drsPitching,
  Value<String> drsImpact,
  Value<String> drsWickets,
  Value<String> shotType,
  Value<String> shotOutcome,
  Value<double> wagonAngleDeg,
  Value<double> wagonDistPct,
  Value<String> loftType,
  Value<String> footworkType,
  Value<String> shotIntent,
  Value<String> contactQuality,
  Value<double> confidenceScore,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$DeliveriesTableReferences
    extends BaseReferences<_$AppDatabase, $DeliveriesTable, Delivery> {
  $$DeliveriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.sessions.createAlias('deliveries__session_id__sessions__id');

  $$SessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $PoseTelemetryTableTable,
    List<PoseTelemetryTableData>
  >
  _poseTelemetryTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.poseTelemetryTable,
        aliasName: 'deliveries__id__pose_telemetry_table__delivery_id',
      );

  $$PoseTelemetryTableTableProcessedTableManager get poseTelemetryTableRefs {
    final manager = $$PoseTelemetryTableTableTableManager(
      $_db,
      $_db.poseTelemetryTable,
    ).filter((f) => f.deliveryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _poseTelemetryTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $BatKinematicsTableTable,
    List<BatKinematicsTableData>
  >
  _batKinematicsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.batKinematicsTable,
        aliasName: 'deliveries__id__bat_kinematics_table__delivery_id',
      );

  $$BatKinematicsTableTableProcessedTableManager get batKinematicsTableRefs {
    final manager = $$BatKinematicsTableTableTableManager(
      $_db,
      $_db.batKinematicsTable,
    ).filter((f) => f.deliveryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _batKinematicsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InjuryAlertsTable, List<InjuryAlert>>
  _injuryAlertsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.injuryAlerts,
    aliasName: 'deliveries__id__injury_alerts__delivery_id',
  );

  $$InjuryAlertsTableProcessedTableManager get injuryAlertsRefs {
    final manager = $$InjuryAlertsTableTableManager(
      $_db,
      $_db.injuryAlerts,
    ).filter((f) => f.deliveryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_injuryAlertsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DrillPrescriptionsTable, List<DrillPrescription>>
  _drillPrescriptionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.drillPrescriptions,
        aliasName: 'deliveries__id__drill_prescriptions__delivery_id',
      );

  $$DrillPrescriptionsTableProcessedTableManager get drillPrescriptionsRefs {
    final manager = $$DrillPrescriptionsTableTableManager(
      $_db,
      $_db.drillPrescriptions,
    ).filter((f) => f.deliveryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _drillPrescriptionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CoachNotesTable, List<CoachNote>>
  _coachNotesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.coachNotes,
    aliasName: 'deliveries__id__coach_notes__delivery_id',
  );

  $$CoachNotesTableProcessedTableManager get coachNotesRefs {
    final manager = $$CoachNotesTableTableManager(
      $_db,
      $_db.coachNotes,
    ).filter((f) => f.deliveryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_coachNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DeliveriesTableFilterComposer
    extends Composer<_$AppDatabase, $DeliveriesTable> {
  $$DeliveriesTableFilterComposer({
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

  ColumnFilters<String> get bowlerId => $composableBuilder(
    column: $table.bowlerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batterId => $composableBuilder(
    column: $table.batterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clipPath => $composableBuilder(
    column: $table.clipPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get speedKph => $composableBuilder(
    column: $table.speedKph,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get swingDeg => $composableBuilder(
    column: $table.swingDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get spinDeg => $composableBuilder(
    column: $table.spinDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get spinRpm => $composableBuilder(
    column: $table.spinRpm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get releaseX => $composableBuilder(
    column: $table.releaseX,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get releaseY => $composableBuilder(
    column: $table.releaseY,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get releaseZ => $composableBuilder(
    column: $table.releaseZ,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bounceX => $composableBuilder(
    column: $table.bounceX,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bounceY => $composableBuilder(
    column: $table.bounceY,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stumpX => $composableBuilder(
    column: $table.stumpX,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stumpY => $composableBuilder(
    column: $table.stumpY,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trajectory3dJson => $composableBuilder(
    column: $table.trajectory3dJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get drsPitching => $composableBuilder(
    column: $table.drsPitching,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get drsImpact => $composableBuilder(
    column: $table.drsImpact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get drsWickets => $composableBuilder(
    column: $table.drsWickets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shotType => $composableBuilder(
    column: $table.shotType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shotOutcome => $composableBuilder(
    column: $table.shotOutcome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get wagonAngleDeg => $composableBuilder(
    column: $table.wagonAngleDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get wagonDistPct => $composableBuilder(
    column: $table.wagonDistPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loftType => $composableBuilder(
    column: $table.loftType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get footworkType => $composableBuilder(
    column: $table.footworkType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shotIntent => $composableBuilder(
    column: $table.shotIntent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactQuality => $composableBuilder(
    column: $table.contactQuality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidenceScore => $composableBuilder(
    column: $table.confidenceScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> poseTelemetryTableRefs(
    Expression<bool> Function($$PoseTelemetryTableTableFilterComposer f) f,
  ) {
    final $$PoseTelemetryTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.poseTelemetryTable,
      getReferencedColumn: (t) => t.deliveryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PoseTelemetryTableTableFilterComposer(
            $db: $db,
            $table: $db.poseTelemetryTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> batKinematicsTableRefs(
    Expression<bool> Function($$BatKinematicsTableTableFilterComposer f) f,
  ) {
    final $$BatKinematicsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.batKinematicsTable,
      getReferencedColumn: (t) => t.deliveryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatKinematicsTableTableFilterComposer(
            $db: $db,
            $table: $db.batKinematicsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> injuryAlertsRefs(
    Expression<bool> Function($$InjuryAlertsTableFilterComposer f) f,
  ) {
    final $$InjuryAlertsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.injuryAlerts,
      getReferencedColumn: (t) => t.deliveryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InjuryAlertsTableFilterComposer(
            $db: $db,
            $table: $db.injuryAlerts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> drillPrescriptionsRefs(
    Expression<bool> Function($$DrillPrescriptionsTableFilterComposer f) f,
  ) {
    final $$DrillPrescriptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.drillPrescriptions,
      getReferencedColumn: (t) => t.deliveryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DrillPrescriptionsTableFilterComposer(
            $db: $db,
            $table: $db.drillPrescriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> coachNotesRefs(
    Expression<bool> Function($$CoachNotesTableFilterComposer f) f,
  ) {
    final $$CoachNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.coachNotes,
      getReferencedColumn: (t) => t.deliveryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CoachNotesTableFilterComposer(
            $db: $db,
            $table: $db.coachNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DeliveriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DeliveriesTable> {
  $$DeliveriesTableOrderingComposer({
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

  ColumnOrderings<String> get bowlerId => $composableBuilder(
    column: $table.bowlerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batterId => $composableBuilder(
    column: $table.batterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clipPath => $composableBuilder(
    column: $table.clipPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get speedKph => $composableBuilder(
    column: $table.speedKph,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get swingDeg => $composableBuilder(
    column: $table.swingDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get spinDeg => $composableBuilder(
    column: $table.spinDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get spinRpm => $composableBuilder(
    column: $table.spinRpm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get releaseX => $composableBuilder(
    column: $table.releaseX,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get releaseY => $composableBuilder(
    column: $table.releaseY,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get releaseZ => $composableBuilder(
    column: $table.releaseZ,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bounceX => $composableBuilder(
    column: $table.bounceX,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bounceY => $composableBuilder(
    column: $table.bounceY,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stumpX => $composableBuilder(
    column: $table.stumpX,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stumpY => $composableBuilder(
    column: $table.stumpY,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trajectory3dJson => $composableBuilder(
    column: $table.trajectory3dJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get drsPitching => $composableBuilder(
    column: $table.drsPitching,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get drsImpact => $composableBuilder(
    column: $table.drsImpact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get drsWickets => $composableBuilder(
    column: $table.drsWickets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shotType => $composableBuilder(
    column: $table.shotType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shotOutcome => $composableBuilder(
    column: $table.shotOutcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get wagonAngleDeg => $composableBuilder(
    column: $table.wagonAngleDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get wagonDistPct => $composableBuilder(
    column: $table.wagonDistPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loftType => $composableBuilder(
    column: $table.loftType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get footworkType => $composableBuilder(
    column: $table.footworkType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shotIntent => $composableBuilder(
    column: $table.shotIntent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactQuality => $composableBuilder(
    column: $table.contactQuality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidenceScore => $composableBuilder(
    column: $table.confidenceScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeliveriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeliveriesTable> {
  $$DeliveriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get bowlerId =>
      $composableBuilder(column: $table.bowlerId, builder: (column) => column);

  GeneratedColumn<String> get batterId =>
      $composableBuilder(column: $table.batterId, builder: (column) => column);

  GeneratedColumn<String> get clipPath =>
      $composableBuilder(column: $table.clipPath, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<double> get speedKph =>
      $composableBuilder(column: $table.speedKph, builder: (column) => column);

  GeneratedColumn<double> get swingDeg =>
      $composableBuilder(column: $table.swingDeg, builder: (column) => column);

  GeneratedColumn<double> get spinDeg =>
      $composableBuilder(column: $table.spinDeg, builder: (column) => column);

  GeneratedColumn<double> get spinRpm =>
      $composableBuilder(column: $table.spinRpm, builder: (column) => column);

  GeneratedColumn<double> get releaseX =>
      $composableBuilder(column: $table.releaseX, builder: (column) => column);

  GeneratedColumn<double> get releaseY =>
      $composableBuilder(column: $table.releaseY, builder: (column) => column);

  GeneratedColumn<double> get releaseZ =>
      $composableBuilder(column: $table.releaseZ, builder: (column) => column);

  GeneratedColumn<double> get bounceX =>
      $composableBuilder(column: $table.bounceX, builder: (column) => column);

  GeneratedColumn<double> get bounceY =>
      $composableBuilder(column: $table.bounceY, builder: (column) => column);

  GeneratedColumn<double> get stumpX =>
      $composableBuilder(column: $table.stumpX, builder: (column) => column);

  GeneratedColumn<double> get stumpY =>
      $composableBuilder(column: $table.stumpY, builder: (column) => column);

  GeneratedColumn<String> get trajectory3dJson => $composableBuilder(
    column: $table.trajectory3dJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get drsPitching => $composableBuilder(
    column: $table.drsPitching,
    builder: (column) => column,
  );

  GeneratedColumn<String> get drsImpact =>
      $composableBuilder(column: $table.drsImpact, builder: (column) => column);

  GeneratedColumn<String> get drsWickets => $composableBuilder(
    column: $table.drsWickets,
    builder: (column) => column,
  );

  GeneratedColumn<String> get shotType =>
      $composableBuilder(column: $table.shotType, builder: (column) => column);

  GeneratedColumn<String> get shotOutcome => $composableBuilder(
    column: $table.shotOutcome,
    builder: (column) => column,
  );

  GeneratedColumn<double> get wagonAngleDeg => $composableBuilder(
    column: $table.wagonAngleDeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get wagonDistPct => $composableBuilder(
    column: $table.wagonDistPct,
    builder: (column) => column,
  );

  GeneratedColumn<String> get loftType =>
      $composableBuilder(column: $table.loftType, builder: (column) => column);

  GeneratedColumn<String> get footworkType => $composableBuilder(
    column: $table.footworkType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get shotIntent => $composableBuilder(
    column: $table.shotIntent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactQuality => $composableBuilder(
    column: $table.contactQuality,
    builder: (column) => column,
  );

  GeneratedColumn<double> get confidenceScore => $composableBuilder(
    column: $table.confidenceScore,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$SessionsTableAnnotationComposer get sessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> poseTelemetryTableRefs<T extends Object>(
    Expression<T> Function($$PoseTelemetryTableTableAnnotationComposer a) f,
  ) {
    final $$PoseTelemetryTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.poseTelemetryTable,
          getReferencedColumn: (t) => t.deliveryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PoseTelemetryTableTableAnnotationComposer(
                $db: $db,
                $table: $db.poseTelemetryTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> batKinematicsTableRefs<T extends Object>(
    Expression<T> Function($$BatKinematicsTableTableAnnotationComposer a) f,
  ) {
    final $$BatKinematicsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.batKinematicsTable,
          getReferencedColumn: (t) => t.deliveryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$BatKinematicsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.batKinematicsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> injuryAlertsRefs<T extends Object>(
    Expression<T> Function($$InjuryAlertsTableAnnotationComposer a) f,
  ) {
    final $$InjuryAlertsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.injuryAlerts,
      getReferencedColumn: (t) => t.deliveryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InjuryAlertsTableAnnotationComposer(
            $db: $db,
            $table: $db.injuryAlerts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> drillPrescriptionsRefs<T extends Object>(
    Expression<T> Function($$DrillPrescriptionsTableAnnotationComposer a) f,
  ) {
    final $$DrillPrescriptionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.drillPrescriptions,
          getReferencedColumn: (t) => t.deliveryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DrillPrescriptionsTableAnnotationComposer(
                $db: $db,
                $table: $db.drillPrescriptions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> coachNotesRefs<T extends Object>(
    Expression<T> Function($$CoachNotesTableAnnotationComposer a) f,
  ) {
    final $$CoachNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.coachNotes,
      getReferencedColumn: (t) => t.deliveryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CoachNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.coachNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DeliveriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DeliveriesTable,
          Delivery,
          $$DeliveriesTableFilterComposer,
          $$DeliveriesTableOrderingComposer,
          $$DeliveriesTableAnnotationComposer,
          $$DeliveriesTableCreateCompanionBuilder,
          $$DeliveriesTableUpdateCompanionBuilder,
          (Delivery, $$DeliveriesTableReferences),
          Delivery,
          PrefetchHooks Function({
            bool sessionId,
            bool poseTelemetryTableRefs,
            bool batKinematicsTableRefs,
            bool injuryAlertsRefs,
            bool drillPrescriptionsRefs,
            bool coachNotesRefs,
          })
        > {
  $$DeliveriesTableTableManager(_$AppDatabase db, $DeliveriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeliveriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeliveriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeliveriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String?> bowlerId = const Value.absent(),
                Value<String?> batterId = const Value.absent(),
                Value<String?> clipPath = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                Value<double> speedKph = const Value.absent(),
                Value<double> swingDeg = const Value.absent(),
                Value<double> spinDeg = const Value.absent(),
                Value<double> spinRpm = const Value.absent(),
                Value<double> releaseX = const Value.absent(),
                Value<double> releaseY = const Value.absent(),
                Value<double> releaseZ = const Value.absent(),
                Value<double> bounceX = const Value.absent(),
                Value<double> bounceY = const Value.absent(),
                Value<double> stumpX = const Value.absent(),
                Value<double> stumpY = const Value.absent(),
                Value<String> trajectory3dJson = const Value.absent(),
                Value<String> drsPitching = const Value.absent(),
                Value<String> drsImpact = const Value.absent(),
                Value<String> drsWickets = const Value.absent(),
                Value<String> shotType = const Value.absent(),
                Value<String> shotOutcome = const Value.absent(),
                Value<double> wagonAngleDeg = const Value.absent(),
                Value<double> wagonDistPct = const Value.absent(),
                Value<String> loftType = const Value.absent(),
                Value<String> footworkType = const Value.absent(),
                Value<String> shotIntent = const Value.absent(),
                Value<String> contactQuality = const Value.absent(),
                Value<double> confidenceScore = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeliveriesCompanion(
                id: id,
                sessionId: sessionId,
                bowlerId: bowlerId,
                batterId: batterId,
                clipPath: clipPath,
                durationMs: durationMs,
                speedKph: speedKph,
                swingDeg: swingDeg,
                spinDeg: spinDeg,
                spinRpm: spinRpm,
                releaseX: releaseX,
                releaseY: releaseY,
                releaseZ: releaseZ,
                bounceX: bounceX,
                bounceY: bounceY,
                stumpX: stumpX,
                stumpY: stumpY,
                trajectory3dJson: trajectory3dJson,
                drsPitching: drsPitching,
                drsImpact: drsImpact,
                drsWickets: drsWickets,
                shotType: shotType,
                shotOutcome: shotOutcome,
                wagonAngleDeg: wagonAngleDeg,
                wagonDistPct: wagonDistPct,
                loftType: loftType,
                footworkType: footworkType,
                shotIntent: shotIntent,
                contactQuality: contactQuality,
                confidenceScore: confidenceScore,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                Value<String?> bowlerId = const Value.absent(),
                Value<String?> batterId = const Value.absent(),
                Value<String?> clipPath = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                required double speedKph,
                Value<double> swingDeg = const Value.absent(),
                Value<double> spinDeg = const Value.absent(),
                Value<double> spinRpm = const Value.absent(),
                required double releaseX,
                required double releaseY,
                required double releaseZ,
                required double bounceX,
                required double bounceY,
                required double stumpX,
                required double stumpY,
                Value<String> trajectory3dJson = const Value.absent(),
                Value<String> drsPitching = const Value.absent(),
                Value<String> drsImpact = const Value.absent(),
                Value<String> drsWickets = const Value.absent(),
                Value<String> shotType = const Value.absent(),
                Value<String> shotOutcome = const Value.absent(),
                Value<double> wagonAngleDeg = const Value.absent(),
                Value<double> wagonDistPct = const Value.absent(),
                Value<String> loftType = const Value.absent(),
                Value<String> footworkType = const Value.absent(),
                Value<String> shotIntent = const Value.absent(),
                Value<String> contactQuality = const Value.absent(),
                Value<double> confidenceScore = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeliveriesCompanion.insert(
                id: id,
                sessionId: sessionId,
                bowlerId: bowlerId,
                batterId: batterId,
                clipPath: clipPath,
                durationMs: durationMs,
                speedKph: speedKph,
                swingDeg: swingDeg,
                spinDeg: spinDeg,
                spinRpm: spinRpm,
                releaseX: releaseX,
                releaseY: releaseY,
                releaseZ: releaseZ,
                bounceX: bounceX,
                bounceY: bounceY,
                stumpX: stumpX,
                stumpY: stumpY,
                trajectory3dJson: trajectory3dJson,
                drsPitching: drsPitching,
                drsImpact: drsImpact,
                drsWickets: drsWickets,
                shotType: shotType,
                shotOutcome: shotOutcome,
                wagonAngleDeg: wagonAngleDeg,
                wagonDistPct: wagonDistPct,
                loftType: loftType,
                footworkType: footworkType,
                shotIntent: shotIntent,
                contactQuality: contactQuality,
                confidenceScore: confidenceScore,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DeliveriesTable, Delivery>(table),
                  $$DeliveriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sessionId = false,
                poseTelemetryTableRefs = false,
                batKinematicsTableRefs = false,
                injuryAlertsRefs = false,
                drillPrescriptionsRefs = false,
                coachNotesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (poseTelemetryTableRefs) db.poseTelemetryTable,
                    if (batKinematicsTableRefs) db.batKinematicsTable,
                    if (injuryAlertsRefs) db.injuryAlerts,
                    if (drillPrescriptionsRefs) db.drillPrescriptions,
                    if (coachNotesRefs) db.coachNotes,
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
                        if (sessionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sessionId,
                            referencedTable: $$DeliveriesTableReferences
                                ._sessionIdTable(db),
                            referencedColumn: $$DeliveriesTableReferences
                                ._sessionIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (poseTelemetryTableRefs)
                        await $_getPrefetchedDataByColumns<
                          Delivery,
                          $DeliveriesTable,
                          PoseTelemetryTableData,
                          $PoseTelemetryTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$DeliveriesTableReferences
                              ._poseTelemetryTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DeliveriesTableReferences(
                                db,
                                table,
                                p0,
                              ).poseTelemetryTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'delivery_id',
                          typedResults: items,
                        ),
                      if (batKinematicsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          Delivery,
                          $DeliveriesTable,
                          BatKinematicsTableData,
                          $BatKinematicsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$DeliveriesTableReferences
                              ._batKinematicsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DeliveriesTableReferences(
                                db,
                                table,
                                p0,
                              ).batKinematicsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'delivery_id',
                          typedResults: items,
                        ),
                      if (injuryAlertsRefs)
                        await $_getPrefetchedDataByColumns<
                          Delivery,
                          $DeliveriesTable,
                          InjuryAlert,
                          $InjuryAlertsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DeliveriesTableReferences
                              ._injuryAlertsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DeliveriesTableReferences(
                                db,
                                table,
                                p0,
                              ).injuryAlertsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'delivery_id',
                          typedResults: items,
                        ),
                      if (drillPrescriptionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Delivery,
                          $DeliveriesTable,
                          DrillPrescription,
                          $DrillPrescriptionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DeliveriesTableReferences
                              ._drillPrescriptionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DeliveriesTableReferences(
                                db,
                                table,
                                p0,
                              ).drillPrescriptionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'delivery_id',
                          typedResults: items,
                        ),
                      if (coachNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          Delivery,
                          $DeliveriesTable,
                          CoachNote,
                          $CoachNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$DeliveriesTableReferences
                              ._coachNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DeliveriesTableReferences(
                                db,
                                table,
                                p0,
                              ).coachNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'delivery_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DeliveriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DeliveriesTable,
      Delivery,
      $$DeliveriesTableFilterComposer,
      $$DeliveriesTableOrderingComposer,
      $$DeliveriesTableAnnotationComposer,
      $$DeliveriesTableCreateCompanionBuilder,
      $$DeliveriesTableUpdateCompanionBuilder,
      (Delivery, $$DeliveriesTableReferences),
      Delivery,
      PrefetchHooks Function({
        bool sessionId,
        bool poseTelemetryTableRefs,
        bool batKinematicsTableRefs,
        bool injuryAlertsRefs,
        bool drillPrescriptionsRefs,
        bool coachNotesRefs,
      })
    >;
typedef $$PoseTelemetryTableTableCreateCompanionBuilder =
    PoseTelemetryTableCompanion Function({
      required String id,
      required String deliveryId,
      Value<String> keypoints3dJson,
      required double stanceScore,
      required double headTiltDeg,
      required double eyeSteadinessScore,
      required double backliftPlaneDeg,
      required double frontKneeFlexionDeg,
      required double contactPadOffsetCm,
      required double runupStrideM,
      required double approachSpeedKph,
      required double frontKneeCollapseDeg,
      required double landingLoadNEst,
      required double releaseHeightM,
      required double lateralTrunkFlexionDeg,
      required double hipShoulderSepDeg,
      Value<String> bat5AxisJson,
      Value<String> bowl4AxisJson,
      Value<int> rowid,
    });
typedef $$PoseTelemetryTableTableUpdateCompanionBuilder =
    PoseTelemetryTableCompanion Function({
      Value<String> id,
      Value<String> deliveryId,
      Value<String> keypoints3dJson,
      Value<double> stanceScore,
      Value<double> headTiltDeg,
      Value<double> eyeSteadinessScore,
      Value<double> backliftPlaneDeg,
      Value<double> frontKneeFlexionDeg,
      Value<double> contactPadOffsetCm,
      Value<double> runupStrideM,
      Value<double> approachSpeedKph,
      Value<double> frontKneeCollapseDeg,
      Value<double> landingLoadNEst,
      Value<double> releaseHeightM,
      Value<double> lateralTrunkFlexionDeg,
      Value<double> hipShoulderSepDeg,
      Value<String> bat5AxisJson,
      Value<String> bowl4AxisJson,
      Value<int> rowid,
    });

final class $$PoseTelemetryTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PoseTelemetryTableTable,
          PoseTelemetryTableData
        > {
  $$PoseTelemetryTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DeliveriesTable _deliveryIdTable(_$AppDatabase db) => db.deliveries
      .createAlias('pose_telemetry_table__delivery_id__deliveries__id');

  $$DeliveriesTableProcessedTableManager get deliveryId {
    final $_column = $_itemColumn<String>('delivery_id')!;

    final manager = $$DeliveriesTableTableManager(
      $_db,
      $_db.deliveries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_deliveryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PoseTelemetryTableTableFilterComposer
    extends Composer<_$AppDatabase, $PoseTelemetryTableTable> {
  $$PoseTelemetryTableTableFilterComposer({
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

  ColumnFilters<String> get keypoints3dJson => $composableBuilder(
    column: $table.keypoints3dJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stanceScore => $composableBuilder(
    column: $table.stanceScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get headTiltDeg => $composableBuilder(
    column: $table.headTiltDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get eyeSteadinessScore => $composableBuilder(
    column: $table.eyeSteadinessScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get backliftPlaneDeg => $composableBuilder(
    column: $table.backliftPlaneDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get frontKneeFlexionDeg => $composableBuilder(
    column: $table.frontKneeFlexionDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get contactPadOffsetCm => $composableBuilder(
    column: $table.contactPadOffsetCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get runupStrideM => $composableBuilder(
    column: $table.runupStrideM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get approachSpeedKph => $composableBuilder(
    column: $table.approachSpeedKph,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get frontKneeCollapseDeg => $composableBuilder(
    column: $table.frontKneeCollapseDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get landingLoadNEst => $composableBuilder(
    column: $table.landingLoadNEst,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get releaseHeightM => $composableBuilder(
    column: $table.releaseHeightM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lateralTrunkFlexionDeg => $composableBuilder(
    column: $table.lateralTrunkFlexionDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hipShoulderSepDeg => $composableBuilder(
    column: $table.hipShoulderSepDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bat5AxisJson => $composableBuilder(
    column: $table.bat5AxisJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bowl4AxisJson => $composableBuilder(
    column: $table.bowl4AxisJson,
    builder: (column) => ColumnFilters(column),
  );

  $$DeliveriesTableFilterComposer get deliveryId {
    final $$DeliveriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableFilterComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PoseTelemetryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PoseTelemetryTableTable> {
  $$PoseTelemetryTableTableOrderingComposer({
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

  ColumnOrderings<String> get keypoints3dJson => $composableBuilder(
    column: $table.keypoints3dJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stanceScore => $composableBuilder(
    column: $table.stanceScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get headTiltDeg => $composableBuilder(
    column: $table.headTiltDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get eyeSteadinessScore => $composableBuilder(
    column: $table.eyeSteadinessScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get backliftPlaneDeg => $composableBuilder(
    column: $table.backliftPlaneDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get frontKneeFlexionDeg => $composableBuilder(
    column: $table.frontKneeFlexionDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get contactPadOffsetCm => $composableBuilder(
    column: $table.contactPadOffsetCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get runupStrideM => $composableBuilder(
    column: $table.runupStrideM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get approachSpeedKph => $composableBuilder(
    column: $table.approachSpeedKph,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get frontKneeCollapseDeg => $composableBuilder(
    column: $table.frontKneeCollapseDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get landingLoadNEst => $composableBuilder(
    column: $table.landingLoadNEst,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get releaseHeightM => $composableBuilder(
    column: $table.releaseHeightM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lateralTrunkFlexionDeg => $composableBuilder(
    column: $table.lateralTrunkFlexionDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hipShoulderSepDeg => $composableBuilder(
    column: $table.hipShoulderSepDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bat5AxisJson => $composableBuilder(
    column: $table.bat5AxisJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bowl4AxisJson => $composableBuilder(
    column: $table.bowl4AxisJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$DeliveriesTableOrderingComposer get deliveryId {
    final $$DeliveriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableOrderingComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PoseTelemetryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PoseTelemetryTableTable> {
  $$PoseTelemetryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get keypoints3dJson => $composableBuilder(
    column: $table.keypoints3dJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get stanceScore => $composableBuilder(
    column: $table.stanceScore,
    builder: (column) => column,
  );

  GeneratedColumn<double> get headTiltDeg => $composableBuilder(
    column: $table.headTiltDeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get eyeSteadinessScore => $composableBuilder(
    column: $table.eyeSteadinessScore,
    builder: (column) => column,
  );

  GeneratedColumn<double> get backliftPlaneDeg => $composableBuilder(
    column: $table.backliftPlaneDeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get frontKneeFlexionDeg => $composableBuilder(
    column: $table.frontKneeFlexionDeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get contactPadOffsetCm => $composableBuilder(
    column: $table.contactPadOffsetCm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get runupStrideM => $composableBuilder(
    column: $table.runupStrideM,
    builder: (column) => column,
  );

  GeneratedColumn<double> get approachSpeedKph => $composableBuilder(
    column: $table.approachSpeedKph,
    builder: (column) => column,
  );

  GeneratedColumn<double> get frontKneeCollapseDeg => $composableBuilder(
    column: $table.frontKneeCollapseDeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get landingLoadNEst => $composableBuilder(
    column: $table.landingLoadNEst,
    builder: (column) => column,
  );

  GeneratedColumn<double> get releaseHeightM => $composableBuilder(
    column: $table.releaseHeightM,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lateralTrunkFlexionDeg => $composableBuilder(
    column: $table.lateralTrunkFlexionDeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get hipShoulderSepDeg => $composableBuilder(
    column: $table.hipShoulderSepDeg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bat5AxisJson => $composableBuilder(
    column: $table.bat5AxisJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bowl4AxisJson => $composableBuilder(
    column: $table.bowl4AxisJson,
    builder: (column) => column,
  );

  $$DeliveriesTableAnnotationComposer get deliveryId {
    final $$DeliveriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableAnnotationComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PoseTelemetryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PoseTelemetryTableTable,
          PoseTelemetryTableData,
          $$PoseTelemetryTableTableFilterComposer,
          $$PoseTelemetryTableTableOrderingComposer,
          $$PoseTelemetryTableTableAnnotationComposer,
          $$PoseTelemetryTableTableCreateCompanionBuilder,
          $$PoseTelemetryTableTableUpdateCompanionBuilder,
          (PoseTelemetryTableData, $$PoseTelemetryTableTableReferences),
          PoseTelemetryTableData,
          PrefetchHooks Function({bool deliveryId})
        > {
  $$PoseTelemetryTableTableTableManager(
    _$AppDatabase db,
    $PoseTelemetryTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PoseTelemetryTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PoseTelemetryTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PoseTelemetryTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> deliveryId = const Value.absent(),
                Value<String> keypoints3dJson = const Value.absent(),
                Value<double> stanceScore = const Value.absent(),
                Value<double> headTiltDeg = const Value.absent(),
                Value<double> eyeSteadinessScore = const Value.absent(),
                Value<double> backliftPlaneDeg = const Value.absent(),
                Value<double> frontKneeFlexionDeg = const Value.absent(),
                Value<double> contactPadOffsetCm = const Value.absent(),
                Value<double> runupStrideM = const Value.absent(),
                Value<double> approachSpeedKph = const Value.absent(),
                Value<double> frontKneeCollapseDeg = const Value.absent(),
                Value<double> landingLoadNEst = const Value.absent(),
                Value<double> releaseHeightM = const Value.absent(),
                Value<double> lateralTrunkFlexionDeg = const Value.absent(),
                Value<double> hipShoulderSepDeg = const Value.absent(),
                Value<String> bat5AxisJson = const Value.absent(),
                Value<String> bowl4AxisJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PoseTelemetryTableCompanion(
                id: id,
                deliveryId: deliveryId,
                keypoints3dJson: keypoints3dJson,
                stanceScore: stanceScore,
                headTiltDeg: headTiltDeg,
                eyeSteadinessScore: eyeSteadinessScore,
                backliftPlaneDeg: backliftPlaneDeg,
                frontKneeFlexionDeg: frontKneeFlexionDeg,
                contactPadOffsetCm: contactPadOffsetCm,
                runupStrideM: runupStrideM,
                approachSpeedKph: approachSpeedKph,
                frontKneeCollapseDeg: frontKneeCollapseDeg,
                landingLoadNEst: landingLoadNEst,
                releaseHeightM: releaseHeightM,
                lateralTrunkFlexionDeg: lateralTrunkFlexionDeg,
                hipShoulderSepDeg: hipShoulderSepDeg,
                bat5AxisJson: bat5AxisJson,
                bowl4AxisJson: bowl4AxisJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String deliveryId,
                Value<String> keypoints3dJson = const Value.absent(),
                required double stanceScore,
                required double headTiltDeg,
                required double eyeSteadinessScore,
                required double backliftPlaneDeg,
                required double frontKneeFlexionDeg,
                required double contactPadOffsetCm,
                required double runupStrideM,
                required double approachSpeedKph,
                required double frontKneeCollapseDeg,
                required double landingLoadNEst,
                required double releaseHeightM,
                required double lateralTrunkFlexionDeg,
                required double hipShoulderSepDeg,
                Value<String> bat5AxisJson = const Value.absent(),
                Value<String> bowl4AxisJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PoseTelemetryTableCompanion.insert(
                id: id,
                deliveryId: deliveryId,
                keypoints3dJson: keypoints3dJson,
                stanceScore: stanceScore,
                headTiltDeg: headTiltDeg,
                eyeSteadinessScore: eyeSteadinessScore,
                backliftPlaneDeg: backliftPlaneDeg,
                frontKneeFlexionDeg: frontKneeFlexionDeg,
                contactPadOffsetCm: contactPadOffsetCm,
                runupStrideM: runupStrideM,
                approachSpeedKph: approachSpeedKph,
                frontKneeCollapseDeg: frontKneeCollapseDeg,
                landingLoadNEst: landingLoadNEst,
                releaseHeightM: releaseHeightM,
                lateralTrunkFlexionDeg: lateralTrunkFlexionDeg,
                hipShoulderSepDeg: hipShoulderSepDeg,
                bat5AxisJson: bat5AxisJson,
                bowl4AxisJson: bowl4AxisJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PoseTelemetryTableTable, PoseTelemetryTableData>(
                    table,
                  ),
                  $$PoseTelemetryTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({deliveryId = false}) {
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
                    if (deliveryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.deliveryId,
                        referencedTable: $$PoseTelemetryTableTableReferences
                            ._deliveryIdTable(db),
                        referencedColumn: $$PoseTelemetryTableTableReferences
                            ._deliveryIdTable(db)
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

typedef $$PoseTelemetryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PoseTelemetryTableTable,
      PoseTelemetryTableData,
      $$PoseTelemetryTableTableFilterComposer,
      $$PoseTelemetryTableTableOrderingComposer,
      $$PoseTelemetryTableTableAnnotationComposer,
      $$PoseTelemetryTableTableCreateCompanionBuilder,
      $$PoseTelemetryTableTableUpdateCompanionBuilder,
      (PoseTelemetryTableData, $$PoseTelemetryTableTableReferences),
      PoseTelemetryTableData,
      PrefetchHooks Function({bool deliveryId})
    >;
typedef $$BatKinematicsTableTableCreateCompanionBuilder =
    BatKinematicsTableCompanion Function({
      required String id,
      required String deliveryId,
      Value<String> source,
      required double maxBatSpeedKph,
      required double impactBatSpeedKph,
      required double powerWatts,
      required double efficiencyPct,
      required double timeToImpactMs,
      required double backliftAngleDeg,
      required double backliftDirDeg,
      required double downswingAngleDeg,
      required double downswingDirDeg,
      required double batFaceAngleDeg,
      required double followThroughAngleDeg,
      Value<String> swing3dPointsJson,
      Value<int> rowid,
    });
typedef $$BatKinematicsTableTableUpdateCompanionBuilder =
    BatKinematicsTableCompanion Function({
      Value<String> id,
      Value<String> deliveryId,
      Value<String> source,
      Value<double> maxBatSpeedKph,
      Value<double> impactBatSpeedKph,
      Value<double> powerWatts,
      Value<double> efficiencyPct,
      Value<double> timeToImpactMs,
      Value<double> backliftAngleDeg,
      Value<double> backliftDirDeg,
      Value<double> downswingAngleDeg,
      Value<double> downswingDirDeg,
      Value<double> batFaceAngleDeg,
      Value<double> followThroughAngleDeg,
      Value<String> swing3dPointsJson,
      Value<int> rowid,
    });

final class $$BatKinematicsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $BatKinematicsTableTable,
          BatKinematicsTableData
        > {
  $$BatKinematicsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DeliveriesTable _deliveryIdTable(_$AppDatabase db) => db.deliveries
      .createAlias('bat_kinematics_table__delivery_id__deliveries__id');

  $$DeliveriesTableProcessedTableManager get deliveryId {
    final $_column = $_itemColumn<String>('delivery_id')!;

    final manager = $$DeliveriesTableTableManager(
      $_db,
      $_db.deliveries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_deliveryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BatKinematicsTableTableFilterComposer
    extends Composer<_$AppDatabase, $BatKinematicsTableTable> {
  $$BatKinematicsTableTableFilterComposer({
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

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxBatSpeedKph => $composableBuilder(
    column: $table.maxBatSpeedKph,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get impactBatSpeedKph => $composableBuilder(
    column: $table.impactBatSpeedKph,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get powerWatts => $composableBuilder(
    column: $table.powerWatts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get efficiencyPct => $composableBuilder(
    column: $table.efficiencyPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get timeToImpactMs => $composableBuilder(
    column: $table.timeToImpactMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get backliftAngleDeg => $composableBuilder(
    column: $table.backliftAngleDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get backliftDirDeg => $composableBuilder(
    column: $table.backliftDirDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get downswingAngleDeg => $composableBuilder(
    column: $table.downswingAngleDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get downswingDirDeg => $composableBuilder(
    column: $table.downswingDirDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get batFaceAngleDeg => $composableBuilder(
    column: $table.batFaceAngleDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get followThroughAngleDeg => $composableBuilder(
    column: $table.followThroughAngleDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get swing3dPointsJson => $composableBuilder(
    column: $table.swing3dPointsJson,
    builder: (column) => ColumnFilters(column),
  );

  $$DeliveriesTableFilterComposer get deliveryId {
    final $$DeliveriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableFilterComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BatKinematicsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $BatKinematicsTableTable> {
  $$BatKinematicsTableTableOrderingComposer({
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

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxBatSpeedKph => $composableBuilder(
    column: $table.maxBatSpeedKph,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get impactBatSpeedKph => $composableBuilder(
    column: $table.impactBatSpeedKph,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get powerWatts => $composableBuilder(
    column: $table.powerWatts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get efficiencyPct => $composableBuilder(
    column: $table.efficiencyPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get timeToImpactMs => $composableBuilder(
    column: $table.timeToImpactMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get backliftAngleDeg => $composableBuilder(
    column: $table.backliftAngleDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get backliftDirDeg => $composableBuilder(
    column: $table.backliftDirDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get downswingAngleDeg => $composableBuilder(
    column: $table.downswingAngleDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get downswingDirDeg => $composableBuilder(
    column: $table.downswingDirDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get batFaceAngleDeg => $composableBuilder(
    column: $table.batFaceAngleDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get followThroughAngleDeg => $composableBuilder(
    column: $table.followThroughAngleDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get swing3dPointsJson => $composableBuilder(
    column: $table.swing3dPointsJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$DeliveriesTableOrderingComposer get deliveryId {
    final $$DeliveriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableOrderingComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BatKinematicsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $BatKinematicsTableTable> {
  $$BatKinematicsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<double> get maxBatSpeedKph => $composableBuilder(
    column: $table.maxBatSpeedKph,
    builder: (column) => column,
  );

  GeneratedColumn<double> get impactBatSpeedKph => $composableBuilder(
    column: $table.impactBatSpeedKph,
    builder: (column) => column,
  );

  GeneratedColumn<double> get powerWatts => $composableBuilder(
    column: $table.powerWatts,
    builder: (column) => column,
  );

  GeneratedColumn<double> get efficiencyPct => $composableBuilder(
    column: $table.efficiencyPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get timeToImpactMs => $composableBuilder(
    column: $table.timeToImpactMs,
    builder: (column) => column,
  );

  GeneratedColumn<double> get backliftAngleDeg => $composableBuilder(
    column: $table.backliftAngleDeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get backliftDirDeg => $composableBuilder(
    column: $table.backliftDirDeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get downswingAngleDeg => $composableBuilder(
    column: $table.downswingAngleDeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get downswingDirDeg => $composableBuilder(
    column: $table.downswingDirDeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get batFaceAngleDeg => $composableBuilder(
    column: $table.batFaceAngleDeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get followThroughAngleDeg => $composableBuilder(
    column: $table.followThroughAngleDeg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get swing3dPointsJson => $composableBuilder(
    column: $table.swing3dPointsJson,
    builder: (column) => column,
  );

  $$DeliveriesTableAnnotationComposer get deliveryId {
    final $$DeliveriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableAnnotationComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BatKinematicsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BatKinematicsTableTable,
          BatKinematicsTableData,
          $$BatKinematicsTableTableFilterComposer,
          $$BatKinematicsTableTableOrderingComposer,
          $$BatKinematicsTableTableAnnotationComposer,
          $$BatKinematicsTableTableCreateCompanionBuilder,
          $$BatKinematicsTableTableUpdateCompanionBuilder,
          (BatKinematicsTableData, $$BatKinematicsTableTableReferences),
          BatKinematicsTableData,
          PrefetchHooks Function({bool deliveryId})
        > {
  $$BatKinematicsTableTableTableManager(
    _$AppDatabase db,
    $BatKinematicsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BatKinematicsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BatKinematicsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BatKinematicsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> deliveryId = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<double> maxBatSpeedKph = const Value.absent(),
                Value<double> impactBatSpeedKph = const Value.absent(),
                Value<double> powerWatts = const Value.absent(),
                Value<double> efficiencyPct = const Value.absent(),
                Value<double> timeToImpactMs = const Value.absent(),
                Value<double> backliftAngleDeg = const Value.absent(),
                Value<double> backliftDirDeg = const Value.absent(),
                Value<double> downswingAngleDeg = const Value.absent(),
                Value<double> downswingDirDeg = const Value.absent(),
                Value<double> batFaceAngleDeg = const Value.absent(),
                Value<double> followThroughAngleDeg = const Value.absent(),
                Value<String> swing3dPointsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BatKinematicsTableCompanion(
                id: id,
                deliveryId: deliveryId,
                source: source,
                maxBatSpeedKph: maxBatSpeedKph,
                impactBatSpeedKph: impactBatSpeedKph,
                powerWatts: powerWatts,
                efficiencyPct: efficiencyPct,
                timeToImpactMs: timeToImpactMs,
                backliftAngleDeg: backliftAngleDeg,
                backliftDirDeg: backliftDirDeg,
                downswingAngleDeg: downswingAngleDeg,
                downswingDirDeg: downswingDirDeg,
                batFaceAngleDeg: batFaceAngleDeg,
                followThroughAngleDeg: followThroughAngleDeg,
                swing3dPointsJson: swing3dPointsJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String deliveryId,
                Value<String> source = const Value.absent(),
                required double maxBatSpeedKph,
                required double impactBatSpeedKph,
                required double powerWatts,
                required double efficiencyPct,
                required double timeToImpactMs,
                required double backliftAngleDeg,
                required double backliftDirDeg,
                required double downswingAngleDeg,
                required double downswingDirDeg,
                required double batFaceAngleDeg,
                required double followThroughAngleDeg,
                Value<String> swing3dPointsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BatKinematicsTableCompanion.insert(
                id: id,
                deliveryId: deliveryId,
                source: source,
                maxBatSpeedKph: maxBatSpeedKph,
                impactBatSpeedKph: impactBatSpeedKph,
                powerWatts: powerWatts,
                efficiencyPct: efficiencyPct,
                timeToImpactMs: timeToImpactMs,
                backliftAngleDeg: backliftAngleDeg,
                backliftDirDeg: backliftDirDeg,
                downswingAngleDeg: downswingAngleDeg,
                downswingDirDeg: downswingDirDeg,
                batFaceAngleDeg: batFaceAngleDeg,
                followThroughAngleDeg: followThroughAngleDeg,
                swing3dPointsJson: swing3dPointsJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BatKinematicsTableTable, BatKinematicsTableData>(
                    table,
                  ),
                  $$BatKinematicsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({deliveryId = false}) {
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
                    if (deliveryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.deliveryId,
                        referencedTable: $$BatKinematicsTableTableReferences
                            ._deliveryIdTable(db),
                        referencedColumn: $$BatKinematicsTableTableReferences
                            ._deliveryIdTable(db)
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

typedef $$BatKinematicsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BatKinematicsTableTable,
      BatKinematicsTableData,
      $$BatKinematicsTableTableFilterComposer,
      $$BatKinematicsTableTableOrderingComposer,
      $$BatKinematicsTableTableAnnotationComposer,
      $$BatKinematicsTableTableCreateCompanionBuilder,
      $$BatKinematicsTableTableUpdateCompanionBuilder,
      (BatKinematicsTableData, $$BatKinematicsTableTableReferences),
      BatKinematicsTableData,
      PrefetchHooks Function({bool deliveryId})
    >;
typedef $$InjuryAlertsTableCreateCompanionBuilder =
    InjuryAlertsCompanion Function({
      required String id,
      required String deliveryId,
      required String userId,
      required String alertType,
      required String severity,
      required double measuredValue,
      required double thresholdValue,
      required String message,
      Value<bool> acknowledged,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$InjuryAlertsTableUpdateCompanionBuilder =
    InjuryAlertsCompanion Function({
      Value<String> id,
      Value<String> deliveryId,
      Value<String> userId,
      Value<String> alertType,
      Value<String> severity,
      Value<double> measuredValue,
      Value<double> thresholdValue,
      Value<String> message,
      Value<bool> acknowledged,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$InjuryAlertsTableReferences
    extends BaseReferences<_$AppDatabase, $InjuryAlertsTable, InjuryAlert> {
  $$InjuryAlertsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DeliveriesTable _deliveryIdTable(_$AppDatabase db) =>
      db.deliveries.createAlias('injury_alerts__delivery_id__deliveries__id');

  $$DeliveriesTableProcessedTableManager get deliveryId {
    final $_column = $_itemColumn<String>('delivery_id')!;

    final manager = $$DeliveriesTableTableManager(
      $_db,
      $_db.deliveries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_deliveryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('injury_alerts__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InjuryAlertsTableFilterComposer
    extends Composer<_$AppDatabase, $InjuryAlertsTable> {
  $$InjuryAlertsTableFilterComposer({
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

  ColumnFilters<String> get alertType => $composableBuilder(
    column: $table.alertType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get measuredValue => $composableBuilder(
    column: $table.measuredValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get thresholdValue => $composableBuilder(
    column: $table.thresholdValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get acknowledged => $composableBuilder(
    column: $table.acknowledged,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DeliveriesTableFilterComposer get deliveryId {
    final $$DeliveriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableFilterComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InjuryAlertsTableOrderingComposer
    extends Composer<_$AppDatabase, $InjuryAlertsTable> {
  $$InjuryAlertsTableOrderingComposer({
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

  ColumnOrderings<String> get alertType => $composableBuilder(
    column: $table.alertType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get measuredValue => $composableBuilder(
    column: $table.measuredValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get thresholdValue => $composableBuilder(
    column: $table.thresholdValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get acknowledged => $composableBuilder(
    column: $table.acknowledged,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DeliveriesTableOrderingComposer get deliveryId {
    final $$DeliveriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableOrderingComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InjuryAlertsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InjuryAlertsTable> {
  $$InjuryAlertsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get alertType =>
      $composableBuilder(column: $table.alertType, builder: (column) => column);

  GeneratedColumn<String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<double> get measuredValue => $composableBuilder(
    column: $table.measuredValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get thresholdValue => $composableBuilder(
    column: $table.thresholdValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<bool> get acknowledged => $composableBuilder(
    column: $table.acknowledged,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$DeliveriesTableAnnotationComposer get deliveryId {
    final $$DeliveriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableAnnotationComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InjuryAlertsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InjuryAlertsTable,
          InjuryAlert,
          $$InjuryAlertsTableFilterComposer,
          $$InjuryAlertsTableOrderingComposer,
          $$InjuryAlertsTableAnnotationComposer,
          $$InjuryAlertsTableCreateCompanionBuilder,
          $$InjuryAlertsTableUpdateCompanionBuilder,
          (InjuryAlert, $$InjuryAlertsTableReferences),
          InjuryAlert,
          PrefetchHooks Function({bool deliveryId, bool userId})
        > {
  $$InjuryAlertsTableTableManager(_$AppDatabase db, $InjuryAlertsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InjuryAlertsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InjuryAlertsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InjuryAlertsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> deliveryId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> alertType = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<double> measuredValue = const Value.absent(),
                Value<double> thresholdValue = const Value.absent(),
                Value<String> message = const Value.absent(),
                Value<bool> acknowledged = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InjuryAlertsCompanion(
                id: id,
                deliveryId: deliveryId,
                userId: userId,
                alertType: alertType,
                severity: severity,
                measuredValue: measuredValue,
                thresholdValue: thresholdValue,
                message: message,
                acknowledged: acknowledged,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String deliveryId,
                required String userId,
                required String alertType,
                required String severity,
                required double measuredValue,
                required double thresholdValue,
                required String message,
                Value<bool> acknowledged = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InjuryAlertsCompanion.insert(
                id: id,
                deliveryId: deliveryId,
                userId: userId,
                alertType: alertType,
                severity: severity,
                measuredValue: measuredValue,
                thresholdValue: thresholdValue,
                message: message,
                acknowledged: acknowledged,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InjuryAlertsTable, InjuryAlert>(table),
                  $$InjuryAlertsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({deliveryId = false, userId = false}) {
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
                    if (deliveryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.deliveryId,
                        referencedTable: $$InjuryAlertsTableReferences
                            ._deliveryIdTable(db),
                        referencedColumn: $$InjuryAlertsTableReferences
                            ._deliveryIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$InjuryAlertsTableReferences
                            ._userIdTable(db),
                        referencedColumn: $$InjuryAlertsTableReferences
                            ._userIdTable(db)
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

typedef $$InjuryAlertsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InjuryAlertsTable,
      InjuryAlert,
      $$InjuryAlertsTableFilterComposer,
      $$InjuryAlertsTableOrderingComposer,
      $$InjuryAlertsTableAnnotationComposer,
      $$InjuryAlertsTableCreateCompanionBuilder,
      $$InjuryAlertsTableUpdateCompanionBuilder,
      (InjuryAlert, $$InjuryAlertsTableReferences),
      InjuryAlert,
      PrefetchHooks Function({bool deliveryId, bool userId})
    >;
typedef $$DrillPrescriptionsTableCreateCompanionBuilder =
    DrillPrescriptionsCompanion Function({
      required String id,
      required String deliveryId,
      required String userId,
      required String rootCause,
      required String consequence,
      required String drillName,
      required int sets,
      required int reps,
      required String category,
      required String videoUrl,
      Value<bool> completed,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$DrillPrescriptionsTableUpdateCompanionBuilder =
    DrillPrescriptionsCompanion Function({
      Value<String> id,
      Value<String> deliveryId,
      Value<String> userId,
      Value<String> rootCause,
      Value<String> consequence,
      Value<String> drillName,
      Value<int> sets,
      Value<int> reps,
      Value<String> category,
      Value<String> videoUrl,
      Value<bool> completed,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$DrillPrescriptionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DrillPrescriptionsTable,
          DrillPrescription
        > {
  $$DrillPrescriptionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DeliveriesTable _deliveryIdTable(_$AppDatabase db) => db.deliveries
      .createAlias('drill_prescriptions__delivery_id__deliveries__id');

  $$DeliveriesTableProcessedTableManager get deliveryId {
    final $_column = $_itemColumn<String>('delivery_id')!;

    final manager = $$DeliveriesTableTableManager(
      $_db,
      $_db.deliveries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_deliveryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('drill_prescriptions__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DrillPrescriptionsTableFilterComposer
    extends Composer<_$AppDatabase, $DrillPrescriptionsTable> {
  $$DrillPrescriptionsTableFilterComposer({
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

  ColumnFilters<String> get rootCause => $composableBuilder(
    column: $table.rootCause,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consequence => $composableBuilder(
    column: $table.consequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get drillName => $composableBuilder(
    column: $table.drillName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sets => $composableBuilder(
    column: $table.sets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get videoUrl => $composableBuilder(
    column: $table.videoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DeliveriesTableFilterComposer get deliveryId {
    final $$DeliveriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableFilterComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DrillPrescriptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $DrillPrescriptionsTable> {
  $$DrillPrescriptionsTableOrderingComposer({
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

  ColumnOrderings<String> get rootCause => $composableBuilder(
    column: $table.rootCause,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consequence => $composableBuilder(
    column: $table.consequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get drillName => $composableBuilder(
    column: $table.drillName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sets => $composableBuilder(
    column: $table.sets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get videoUrl => $composableBuilder(
    column: $table.videoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DeliveriesTableOrderingComposer get deliveryId {
    final $$DeliveriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableOrderingComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DrillPrescriptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DrillPrescriptionsTable> {
  $$DrillPrescriptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get rootCause =>
      $composableBuilder(column: $table.rootCause, builder: (column) => column);

  GeneratedColumn<String> get consequence => $composableBuilder(
    column: $table.consequence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get drillName =>
      $composableBuilder(column: $table.drillName, builder: (column) => column);

  GeneratedColumn<int> get sets =>
      $composableBuilder(column: $table.sets, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get videoUrl =>
      $composableBuilder(column: $table.videoUrl, builder: (column) => column);

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$DeliveriesTableAnnotationComposer get deliveryId {
    final $$DeliveriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableAnnotationComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DrillPrescriptionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DrillPrescriptionsTable,
          DrillPrescription,
          $$DrillPrescriptionsTableFilterComposer,
          $$DrillPrescriptionsTableOrderingComposer,
          $$DrillPrescriptionsTableAnnotationComposer,
          $$DrillPrescriptionsTableCreateCompanionBuilder,
          $$DrillPrescriptionsTableUpdateCompanionBuilder,
          (DrillPrescription, $$DrillPrescriptionsTableReferences),
          DrillPrescription,
          PrefetchHooks Function({bool deliveryId, bool userId})
        > {
  $$DrillPrescriptionsTableTableManager(
    _$AppDatabase db,
    $DrillPrescriptionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DrillPrescriptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DrillPrescriptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DrillPrescriptionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> deliveryId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> rootCause = const Value.absent(),
                Value<String> consequence = const Value.absent(),
                Value<String> drillName = const Value.absent(),
                Value<int> sets = const Value.absent(),
                Value<int> reps = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> videoUrl = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DrillPrescriptionsCompanion(
                id: id,
                deliveryId: deliveryId,
                userId: userId,
                rootCause: rootCause,
                consequence: consequence,
                drillName: drillName,
                sets: sets,
                reps: reps,
                category: category,
                videoUrl: videoUrl,
                completed: completed,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String deliveryId,
                required String userId,
                required String rootCause,
                required String consequence,
                required String drillName,
                required int sets,
                required int reps,
                required String category,
                required String videoUrl,
                Value<bool> completed = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DrillPrescriptionsCompanion.insert(
                id: id,
                deliveryId: deliveryId,
                userId: userId,
                rootCause: rootCause,
                consequence: consequence,
                drillName: drillName,
                sets: sets,
                reps: reps,
                category: category,
                videoUrl: videoUrl,
                completed: completed,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DrillPrescriptionsTable, DrillPrescription>(
                    table,
                  ),
                  $$DrillPrescriptionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({deliveryId = false, userId = false}) {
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
                    if (deliveryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.deliveryId,
                        referencedTable: $$DrillPrescriptionsTableReferences
                            ._deliveryIdTable(db),
                        referencedColumn: $$DrillPrescriptionsTableReferences
                            ._deliveryIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$DrillPrescriptionsTableReferences
                            ._userIdTable(db),
                        referencedColumn: $$DrillPrescriptionsTableReferences
                            ._userIdTable(db)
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

typedef $$DrillPrescriptionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DrillPrescriptionsTable,
      DrillPrescription,
      $$DrillPrescriptionsTableFilterComposer,
      $$DrillPrescriptionsTableOrderingComposer,
      $$DrillPrescriptionsTableAnnotationComposer,
      $$DrillPrescriptionsTableCreateCompanionBuilder,
      $$DrillPrescriptionsTableUpdateCompanionBuilder,
      (DrillPrescription, $$DrillPrescriptionsTableReferences),
      DrillPrescription,
      PrefetchHooks Function({bool deliveryId, bool userId})
    >;
typedef $$WearableEventsTableCreateCompanionBuilder =
    WearableEventsCompanion Function({
      required String id,
      required String sessionId,
      required String userId,
      required String deviceType,
      required String eventType,
      required int timestampMs,
      Value<double> wristSpeedDps,
      Value<double> peakGForce,
      Value<String> contactLabel,
      Value<double> gymLoadRpe,
      Value<int> rowid,
    });
typedef $$WearableEventsTableUpdateCompanionBuilder =
    WearableEventsCompanion Function({
      Value<String> id,
      Value<String> sessionId,
      Value<String> userId,
      Value<String> deviceType,
      Value<String> eventType,
      Value<int> timestampMs,
      Value<double> wristSpeedDps,
      Value<double> peakGForce,
      Value<String> contactLabel,
      Value<double> gymLoadRpe,
      Value<int> rowid,
    });

final class $$WearableEventsTableReferences
    extends BaseReferences<_$AppDatabase, $WearableEventsTable, WearableEvent> {
  $$WearableEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.sessions.createAlias('wearable_events__session_id__sessions__id');

  $$SessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('wearable_events__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WearableEventsTableFilterComposer
    extends Composer<_$AppDatabase, $WearableEventsTable> {
  $$WearableEventsTableFilterComposer({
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

  ColumnFilters<String> get deviceType => $composableBuilder(
    column: $table.deviceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get wristSpeedDps => $composableBuilder(
    column: $table.wristSpeedDps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get peakGForce => $composableBuilder(
    column: $table.peakGForce,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactLabel => $composableBuilder(
    column: $table.contactLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gymLoadRpe => $composableBuilder(
    column: $table.gymLoadRpe,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WearableEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $WearableEventsTable> {
  $$WearableEventsTableOrderingComposer({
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

  ColumnOrderings<String> get deviceType => $composableBuilder(
    column: $table.deviceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get wristSpeedDps => $composableBuilder(
    column: $table.wristSpeedDps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get peakGForce => $composableBuilder(
    column: $table.peakGForce,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactLabel => $composableBuilder(
    column: $table.contactLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gymLoadRpe => $composableBuilder(
    column: $table.gymLoadRpe,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WearableEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WearableEventsTable> {
  $$WearableEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceType => $composableBuilder(
    column: $table.deviceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => column,
  );

  GeneratedColumn<double> get wristSpeedDps => $composableBuilder(
    column: $table.wristSpeedDps,
    builder: (column) => column,
  );

  GeneratedColumn<double> get peakGForce => $composableBuilder(
    column: $table.peakGForce,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactLabel => $composableBuilder(
    column: $table.contactLabel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gymLoadRpe => $composableBuilder(
    column: $table.gymLoadRpe,
    builder: (column) => column,
  );

  $$SessionsTableAnnotationComposer get sessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WearableEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WearableEventsTable,
          WearableEvent,
          $$WearableEventsTableFilterComposer,
          $$WearableEventsTableOrderingComposer,
          $$WearableEventsTableAnnotationComposer,
          $$WearableEventsTableCreateCompanionBuilder,
          $$WearableEventsTableUpdateCompanionBuilder,
          (WearableEvent, $$WearableEventsTableReferences),
          WearableEvent,
          PrefetchHooks Function({bool sessionId, bool userId})
        > {
  $$WearableEventsTableTableManager(
    _$AppDatabase db,
    $WearableEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WearableEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WearableEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WearableEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> deviceType = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<int> timestampMs = const Value.absent(),
                Value<double> wristSpeedDps = const Value.absent(),
                Value<double> peakGForce = const Value.absent(),
                Value<String> contactLabel = const Value.absent(),
                Value<double> gymLoadRpe = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WearableEventsCompanion(
                id: id,
                sessionId: sessionId,
                userId: userId,
                deviceType: deviceType,
                eventType: eventType,
                timestampMs: timestampMs,
                wristSpeedDps: wristSpeedDps,
                peakGForce: peakGForce,
                contactLabel: contactLabel,
                gymLoadRpe: gymLoadRpe,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                required String userId,
                required String deviceType,
                required String eventType,
                required int timestampMs,
                Value<double> wristSpeedDps = const Value.absent(),
                Value<double> peakGForce = const Value.absent(),
                Value<String> contactLabel = const Value.absent(),
                Value<double> gymLoadRpe = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WearableEventsCompanion.insert(
                id: id,
                sessionId: sessionId,
                userId: userId,
                deviceType: deviceType,
                eventType: eventType,
                timestampMs: timestampMs,
                wristSpeedDps: wristSpeedDps,
                peakGForce: peakGForce,
                contactLabel: contactLabel,
                gymLoadRpe: gymLoadRpe,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WearableEventsTable, WearableEvent>(table),
                  $$WearableEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false, userId = false}) {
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
                        referencedTable: $$WearableEventsTableReferences
                            ._sessionIdTable(db),
                        referencedColumn: $$WearableEventsTableReferences
                            ._sessionIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$WearableEventsTableReferences
                            ._userIdTable(db),
                        referencedColumn: $$WearableEventsTableReferences
                            ._userIdTable(db)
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

typedef $$WearableEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WearableEventsTable,
      WearableEvent,
      $$WearableEventsTableFilterComposer,
      $$WearableEventsTableOrderingComposer,
      $$WearableEventsTableAnnotationComposer,
      $$WearableEventsTableCreateCompanionBuilder,
      $$WearableEventsTableUpdateCompanionBuilder,
      (WearableEvent, $$WearableEventsTableReferences),
      WearableEvent,
      PrefetchHooks Function({bool sessionId, bool userId})
    >;
typedef $$CoachNotesTableCreateCompanionBuilder = CoachNotesCompanion Function({
  required String id,
  required String deliveryId,
  required String authorId,
  Value<int> frameMs,
  Value<String> drawingsJson,
  Value<String?> voiceNotePath,
  Value<String> textNote,
  Value<DateTime> createdAt,
  Value<int> rowid,
});
typedef $$CoachNotesTableUpdateCompanionBuilder = CoachNotesCompanion Function({
  Value<String> id,
  Value<String> deliveryId,
  Value<String> authorId,
  Value<int> frameMs,
  Value<String> drawingsJson,
  Value<String?> voiceNotePath,
  Value<String> textNote,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$CoachNotesTableReferences
    extends BaseReferences<_$AppDatabase, $CoachNotesTable, CoachNote> {
  $$CoachNotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DeliveriesTable _deliveryIdTable(_$AppDatabase db) =>
      db.deliveries.createAlias('coach_notes__delivery_id__deliveries__id');

  $$DeliveriesTableProcessedTableManager get deliveryId {
    final $_column = $_itemColumn<String>('delivery_id')!;

    final manager = $$DeliveriesTableTableManager(
      $_db,
      $_db.deliveries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_deliveryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CoachNotesTableFilterComposer
    extends Composer<_$AppDatabase, $CoachNotesTable> {
  $$CoachNotesTableFilterComposer({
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

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get frameMs => $composableBuilder(
    column: $table.frameMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get drawingsJson => $composableBuilder(
    column: $table.drawingsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get voiceNotePath => $composableBuilder(
    column: $table.voiceNotePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textNote => $composableBuilder(
    column: $table.textNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DeliveriesTableFilterComposer get deliveryId {
    final $$DeliveriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableFilterComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CoachNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $CoachNotesTable> {
  $$CoachNotesTableOrderingComposer({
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

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get frameMs => $composableBuilder(
    column: $table.frameMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get drawingsJson => $composableBuilder(
    column: $table.drawingsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get voiceNotePath => $composableBuilder(
    column: $table.voiceNotePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textNote => $composableBuilder(
    column: $table.textNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DeliveriesTableOrderingComposer get deliveryId {
    final $$DeliveriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableOrderingComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CoachNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CoachNotesTable> {
  $$CoachNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<int> get frameMs =>
      $composableBuilder(column: $table.frameMs, builder: (column) => column);

  GeneratedColumn<String> get drawingsJson => $composableBuilder(
    column: $table.drawingsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get voiceNotePath => $composableBuilder(
    column: $table.voiceNotePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get textNote =>
      $composableBuilder(column: $table.textNote, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$DeliveriesTableAnnotationComposer get deliveryId {
    final $$DeliveriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deliveryId,
      referencedTable: $db.deliveries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeliveriesTableAnnotationComposer(
            $db: $db,
            $table: $db.deliveries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CoachNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CoachNotesTable,
          CoachNote,
          $$CoachNotesTableFilterComposer,
          $$CoachNotesTableOrderingComposer,
          $$CoachNotesTableAnnotationComposer,
          $$CoachNotesTableCreateCompanionBuilder,
          $$CoachNotesTableUpdateCompanionBuilder,
          (CoachNote, $$CoachNotesTableReferences),
          CoachNote,
          PrefetchHooks Function({bool deliveryId})
        > {
  $$CoachNotesTableTableManager(_$AppDatabase db, $CoachNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CoachNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CoachNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CoachNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> deliveryId = const Value.absent(),
                Value<String> authorId = const Value.absent(),
                Value<int> frameMs = const Value.absent(),
                Value<String> drawingsJson = const Value.absent(),
                Value<String?> voiceNotePath = const Value.absent(),
                Value<String> textNote = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CoachNotesCompanion(
                id: id,
                deliveryId: deliveryId,
                authorId: authorId,
                frameMs: frameMs,
                drawingsJson: drawingsJson,
                voiceNotePath: voiceNotePath,
                textNote: textNote,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String deliveryId,
                required String authorId,
                Value<int> frameMs = const Value.absent(),
                Value<String> drawingsJson = const Value.absent(),
                Value<String?> voiceNotePath = const Value.absent(),
                Value<String> textNote = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CoachNotesCompanion.insert(
                id: id,
                deliveryId: deliveryId,
                authorId: authorId,
                frameMs: frameMs,
                drawingsJson: drawingsJson,
                voiceNotePath: voiceNotePath,
                textNote: textNote,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CoachNotesTable, CoachNote>(table),
                  $$CoachNotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({deliveryId = false}) {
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
                    if (deliveryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.deliveryId,
                        referencedTable: $$CoachNotesTableReferences
                            ._deliveryIdTable(db),
                        referencedColumn: $$CoachNotesTableReferences
                            ._deliveryIdTable(db)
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

typedef $$CoachNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CoachNotesTable,
      CoachNote,
      $$CoachNotesTableFilterComposer,
      $$CoachNotesTableOrderingComposer,
      $$CoachNotesTableAnnotationComposer,
      $$CoachNotesTableCreateCompanionBuilder,
      $$CoachNotesTableUpdateCompanionBuilder,
      (CoachNote, $$CoachNotesTableReferences),
      CoachNote,
      PrefetchHooks Function({bool deliveryId})
    >;
typedef $$SkillAttemptsTableCreateCompanionBuilder =
    SkillAttemptsCompanion Function({
      required String id,
      required String userId,
      required String skillId,
      required int consecutiveHits,
      Value<int> targetHits,
      Value<bool> passed,
      required double bestAccuracyCm,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$SkillAttemptsTableUpdateCompanionBuilder =
    SkillAttemptsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> skillId,
      Value<int> consecutiveHits,
      Value<int> targetHits,
      Value<bool> passed,
      Value<double> bestAccuracyCm,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$SkillAttemptsTableReferences
    extends BaseReferences<_$AppDatabase, $SkillAttemptsTable, SkillAttempt> {
  $$SkillAttemptsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('skill_attempts__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SkillAttemptsTableFilterComposer
    extends Composer<_$AppDatabase, $SkillAttemptsTable> {
  $$SkillAttemptsTableFilterComposer({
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

  ColumnFilters<String> get skillId => $composableBuilder(
    column: $table.skillId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get consecutiveHits => $composableBuilder(
    column: $table.consecutiveHits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetHits => $composableBuilder(
    column: $table.targetHits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get passed => $composableBuilder(
    column: $table.passed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bestAccuracyCm => $composableBuilder(
    column: $table.bestAccuracyCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillAttemptsTableOrderingComposer
    extends Composer<_$AppDatabase, $SkillAttemptsTable> {
  $$SkillAttemptsTableOrderingComposer({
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

  ColumnOrderings<String> get skillId => $composableBuilder(
    column: $table.skillId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get consecutiveHits => $composableBuilder(
    column: $table.consecutiveHits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetHits => $composableBuilder(
    column: $table.targetHits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get passed => $composableBuilder(
    column: $table.passed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bestAccuracyCm => $composableBuilder(
    column: $table.bestAccuracyCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillAttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SkillAttemptsTable> {
  $$SkillAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get skillId =>
      $composableBuilder(column: $table.skillId, builder: (column) => column);

  GeneratedColumn<int> get consecutiveHits => $composableBuilder(
    column: $table.consecutiveHits,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetHits => $composableBuilder(
    column: $table.targetHits,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get passed =>
      $composableBuilder(column: $table.passed, builder: (column) => column);

  GeneratedColumn<double> get bestAccuracyCm => $composableBuilder(
    column: $table.bestAccuracyCm,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillAttemptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SkillAttemptsTable,
          SkillAttempt,
          $$SkillAttemptsTableFilterComposer,
          $$SkillAttemptsTableOrderingComposer,
          $$SkillAttemptsTableAnnotationComposer,
          $$SkillAttemptsTableCreateCompanionBuilder,
          $$SkillAttemptsTableUpdateCompanionBuilder,
          (SkillAttempt, $$SkillAttemptsTableReferences),
          SkillAttempt,
          PrefetchHooks Function({bool userId})
        > {
  $$SkillAttemptsTableTableManager(_$AppDatabase db, $SkillAttemptsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SkillAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SkillAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SkillAttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> skillId = const Value.absent(),
                Value<int> consecutiveHits = const Value.absent(),
                Value<int> targetHits = const Value.absent(),
                Value<bool> passed = const Value.absent(),
                Value<double> bestAccuracyCm = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SkillAttemptsCompanion(
                id: id,
                userId: userId,
                skillId: skillId,
                consecutiveHits: consecutiveHits,
                targetHits: targetHits,
                passed: passed,
                bestAccuracyCm: bestAccuracyCm,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String skillId,
                required int consecutiveHits,
                Value<int> targetHits = const Value.absent(),
                Value<bool> passed = const Value.absent(),
                required double bestAccuracyCm,
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SkillAttemptsCompanion.insert(
                id: id,
                userId: userId,
                skillId: skillId,
                consecutiveHits: consecutiveHits,
                targetHits: targetHits,
                passed: passed,
                bestAccuracyCm: bestAccuracyCm,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SkillAttemptsTable, SkillAttempt>(table),
                  $$SkillAttemptsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userId = false}) {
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
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$SkillAttemptsTableReferences
                            ._userIdTable(db),
                        referencedColumn: $$SkillAttemptsTableReferences
                            ._userIdTable(db)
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

typedef $$SkillAttemptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SkillAttemptsTable,
      SkillAttempt,
      $$SkillAttemptsTableFilterComposer,
      $$SkillAttemptsTableOrderingComposer,
      $$SkillAttemptsTableAnnotationComposer,
      $$SkillAttemptsTableCreateCompanionBuilder,
      $$SkillAttemptsTableUpdateCompanionBuilder,
      (SkillAttempt, $$SkillAttemptsTableReferences),
      SkillAttempt,
      PrefetchHooks Function({bool userId})
    >;
typedef $$AiCoachMessagesTableCreateCompanionBuilder =
    AiCoachMessagesCompanion Function({
      required String id,
      required String userId,
      Value<String?> sessionId,
      required String role,
      required String content,
      Value<String> language,
      Value<String?> audioPath,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$AiCoachMessagesTableUpdateCompanionBuilder =
    AiCoachMessagesCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String?> sessionId,
      Value<String> role,
      Value<String> content,
      Value<String> language,
      Value<String?> audioPath,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$AiCoachMessagesTableReferences
    extends
        BaseReferences<_$AppDatabase, $AiCoachMessagesTable, AiCoachMessage> {
  $$AiCoachMessagesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('ai_coach_messages__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AiCoachMessagesTableFilterComposer
    extends Composer<_$AppDatabase, $AiCoachMessagesTable> {
  $$AiCoachMessagesTableFilterComposer({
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

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get audioPath => $composableBuilder(
    column: $table.audioPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AiCoachMessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $AiCoachMessagesTable> {
  $$AiCoachMessagesTableOrderingComposer({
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

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audioPath => $composableBuilder(
    column: $table.audioPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AiCoachMessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AiCoachMessagesTable> {
  $$AiCoachMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get audioPath =>
      $composableBuilder(column: $table.audioPath, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AiCoachMessagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AiCoachMessagesTable,
          AiCoachMessage,
          $$AiCoachMessagesTableFilterComposer,
          $$AiCoachMessagesTableOrderingComposer,
          $$AiCoachMessagesTableAnnotationComposer,
          $$AiCoachMessagesTableCreateCompanionBuilder,
          $$AiCoachMessagesTableUpdateCompanionBuilder,
          (AiCoachMessage, $$AiCoachMessagesTableReferences),
          AiCoachMessage,
          PrefetchHooks Function({bool userId})
        > {
  $$AiCoachMessagesTableTableManager(
    _$AppDatabase db,
    $AiCoachMessagesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AiCoachMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AiCoachMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AiCoachMessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String?> sessionId = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String?> audioPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AiCoachMessagesCompanion(
                id: id,
                userId: userId,
                sessionId: sessionId,
                role: role,
                content: content,
                language: language,
                audioPath: audioPath,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                Value<String?> sessionId = const Value.absent(),
                required String role,
                required String content,
                Value<String> language = const Value.absent(),
                Value<String?> audioPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AiCoachMessagesCompanion.insert(
                id: id,
                userId: userId,
                sessionId: sessionId,
                role: role,
                content: content,
                language: language,
                audioPath: audioPath,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AiCoachMessagesTable, AiCoachMessage>(table),
                  $$AiCoachMessagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userId = false}) {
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
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$AiCoachMessagesTableReferences
                            ._userIdTable(db),
                        referencedColumn: $$AiCoachMessagesTableReferences
                            ._userIdTable(db)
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

typedef $$AiCoachMessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AiCoachMessagesTable,
      AiCoachMessage,
      $$AiCoachMessagesTableFilterComposer,
      $$AiCoachMessagesTableOrderingComposer,
      $$AiCoachMessagesTableAnnotationComposer,
      $$AiCoachMessagesTableCreateCompanionBuilder,
      $$AiCoachMessagesTableUpdateCompanionBuilder,
      (AiCoachMessage, $$AiCoachMessagesTableReferences),
      AiCoachMessage,
      PrefetchHooks Function({bool userId})
    >;
typedef $$AcademiesTableCreateCompanionBuilder = AcademiesCompanion Function({
  required String id,
  required String name,
  required String ownerId,
  required String planTier,
  required int memberLimit,
  Value<DateTime> createdAt,
  Value<int> rowid,
});
typedef $$AcademiesTableUpdateCompanionBuilder = AcademiesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> ownerId,
  Value<String> planTier,
  Value<int> memberLimit,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$AcademiesTableReferences
    extends BaseReferences<_$AppDatabase, $AcademiesTable, Academy> {
  $$AcademiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _ownerIdTable(_$AppDatabase db) =>
      db.users.createAlias('academies__owner_id__users__id');

  $$UsersTableProcessedTableManager get ownerId {
    final $_column = $_itemColumn<String>('owner_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ownerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AcademyCreditsTable, List<AcademyCredit>>
  _academyCreditsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.academyCredits,
    aliasName: 'academies__id__academy_credits__academy_id',
  );

  $$AcademyCreditsTableProcessedTableManager get academyCreditsRefs {
    final manager = $$AcademyCreditsTableTableManager(
      $_db,
      $_db.academyCredits,
    ).filter((f) => f.academyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_academyCreditsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AcademiesTableFilterComposer
    extends Composer<_$AppDatabase, $AcademiesTable> {
  $$AcademiesTableFilterComposer({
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

  ColumnFilters<String> get planTier => $composableBuilder(
    column: $table.planTier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get memberLimit => $composableBuilder(
    column: $table.memberLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get ownerId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> academyCreditsRefs(
    Expression<bool> Function($$AcademyCreditsTableFilterComposer f) f,
  ) {
    final $$AcademyCreditsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.academyCredits,
      getReferencedColumn: (t) => t.academyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademyCreditsTableFilterComposer(
            $db: $db,
            $table: $db.academyCredits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AcademiesTableOrderingComposer
    extends Composer<_$AppDatabase, $AcademiesTable> {
  $$AcademiesTableOrderingComposer({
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

  ColumnOrderings<String> get planTier => $composableBuilder(
    column: $table.planTier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get memberLimit => $composableBuilder(
    column: $table.memberLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get ownerId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AcademiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcademiesTable> {
  $$AcademiesTableAnnotationComposer({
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

  GeneratedColumn<String> get planTier =>
      $composableBuilder(column: $table.planTier, builder: (column) => column);

  GeneratedColumn<int> get memberLimit => $composableBuilder(
    column: $table.memberLimit,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get ownerId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> academyCreditsRefs<T extends Object>(
    Expression<T> Function($$AcademyCreditsTableAnnotationComposer a) f,
  ) {
    final $$AcademyCreditsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.academyCredits,
      getReferencedColumn: (t) => t.academyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademyCreditsTableAnnotationComposer(
            $db: $db,
            $table: $db.academyCredits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AcademiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcademiesTable,
          Academy,
          $$AcademiesTableFilterComposer,
          $$AcademiesTableOrderingComposer,
          $$AcademiesTableAnnotationComposer,
          $$AcademiesTableCreateCompanionBuilder,
          $$AcademiesTableUpdateCompanionBuilder,
          (Academy, $$AcademiesTableReferences),
          Academy,
          PrefetchHooks Function({bool ownerId, bool academyCreditsRefs})
        > {
  $$AcademiesTableTableManager(_$AppDatabase db, $AcademiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcademiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> ownerId = const Value.absent(),
                Value<String> planTier = const Value.absent(),
                Value<int> memberLimit = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademiesCompanion(
                id: id,
                name: name,
                ownerId: ownerId,
                planTier: planTier,
                memberLimit: memberLimit,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String ownerId,
                required String planTier,
                required int memberLimit,
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademiesCompanion.insert(
                id: id,
                name: name,
                ownerId: ownerId,
                planTier: planTier,
                memberLimit: memberLimit,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcademiesTable, Academy>(table),
                  $$AcademiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({ownerId = false, academyCreditsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (academyCreditsRefs) db.academyCredits,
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
                        if (ownerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.ownerId,
                            referencedTable: $$AcademiesTableReferences
                                ._ownerIdTable(db),
                            referencedColumn: $$AcademiesTableReferences
                                ._ownerIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (academyCreditsRefs)
                        await $_getPrefetchedDataByColumns<
                          Academy,
                          $AcademiesTable,
                          AcademyCredit,
                          $AcademyCreditsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AcademiesTableReferences
                              ._academyCreditsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AcademiesTableReferences(
                                db,
                                table,
                                p0,
                              ).academyCreditsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'academy_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AcademiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcademiesTable,
      Academy,
      $$AcademiesTableFilterComposer,
      $$AcademiesTableOrderingComposer,
      $$AcademiesTableAnnotationComposer,
      $$AcademiesTableCreateCompanionBuilder,
      $$AcademiesTableUpdateCompanionBuilder,
      (Academy, $$AcademiesTableReferences),
      Academy,
      PrefetchHooks Function({bool ownerId, bool academyCreditsRefs})
    >;
typedef $$AcademyCreditsTableCreateCompanionBuilder =
    AcademyCreditsCompanion Function({
      required String id,
      required String academyId,
      required int clipsQuota,
      Value<int> clipsUsed,
      required DateTime expiresAt,
      Value<int> rowid,
    });
typedef $$AcademyCreditsTableUpdateCompanionBuilder =
    AcademyCreditsCompanion Function({
      Value<String> id,
      Value<String> academyId,
      Value<int> clipsQuota,
      Value<int> clipsUsed,
      Value<DateTime> expiresAt,
      Value<int> rowid,
    });

final class $$AcademyCreditsTableReferences
    extends BaseReferences<_$AppDatabase, $AcademyCreditsTable, AcademyCredit> {
  $$AcademyCreditsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AcademiesTable _academyIdTable(_$AppDatabase db) =>
      db.academies.createAlias('academy_credits__academy_id__academies__id');

  $$AcademiesTableProcessedTableManager get academyId {
    final $_column = $_itemColumn<String>('academy_id')!;

    final manager = $$AcademiesTableTableManager(
      $_db,
      $_db.academies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_academyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AcademyCreditsTableFilterComposer
    extends Composer<_$AppDatabase, $AcademyCreditsTable> {
  $$AcademyCreditsTableFilterComposer({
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

  ColumnFilters<int> get clipsQuota => $composableBuilder(
    column: $table.clipsQuota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get clipsUsed => $composableBuilder(
    column: $table.clipsUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );

  $$AcademiesTableFilterComposer get academyId {
    final $$AcademiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academyId,
      referencedTable: $db.academies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademiesTableFilterComposer(
            $db: $db,
            $table: $db.academies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AcademyCreditsTableOrderingComposer
    extends Composer<_$AppDatabase, $AcademyCreditsTable> {
  $$AcademyCreditsTableOrderingComposer({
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

  ColumnOrderings<int> get clipsQuota => $composableBuilder(
    column: $table.clipsQuota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get clipsUsed => $composableBuilder(
    column: $table.clipsUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AcademiesTableOrderingComposer get academyId {
    final $$AcademiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academyId,
      referencedTable: $db.academies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademiesTableOrderingComposer(
            $db: $db,
            $table: $db.academies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AcademyCreditsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcademyCreditsTable> {
  $$AcademyCreditsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get clipsQuota => $composableBuilder(
    column: $table.clipsQuota,
    builder: (column) => column,
  );

  GeneratedColumn<int> get clipsUsed =>
      $composableBuilder(column: $table.clipsUsed, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  $$AcademiesTableAnnotationComposer get academyId {
    final $$AcademiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academyId,
      referencedTable: $db.academies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademiesTableAnnotationComposer(
            $db: $db,
            $table: $db.academies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AcademyCreditsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcademyCreditsTable,
          AcademyCredit,
          $$AcademyCreditsTableFilterComposer,
          $$AcademyCreditsTableOrderingComposer,
          $$AcademyCreditsTableAnnotationComposer,
          $$AcademyCreditsTableCreateCompanionBuilder,
          $$AcademyCreditsTableUpdateCompanionBuilder,
          (AcademyCredit, $$AcademyCreditsTableReferences),
          AcademyCredit,
          PrefetchHooks Function({bool academyId})
        > {
  $$AcademyCreditsTableTableManager(
    _$AppDatabase db,
    $AcademyCreditsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademyCreditsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademyCreditsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcademyCreditsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> academyId = const Value.absent(),
                Value<int> clipsQuota = const Value.absent(),
                Value<int> clipsUsed = const Value.absent(),
                Value<DateTime> expiresAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademyCreditsCompanion(
                id: id,
                academyId: academyId,
                clipsQuota: clipsQuota,
                clipsUsed: clipsUsed,
                expiresAt: expiresAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String academyId,
                required int clipsQuota,
                Value<int> clipsUsed = const Value.absent(),
                required DateTime expiresAt,
                Value<int> rowid = const Value.absent(),
              }) => AcademyCreditsCompanion.insert(
                id: id,
                academyId: academyId,
                clipsQuota: clipsQuota,
                clipsUsed: clipsUsed,
                expiresAt: expiresAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcademyCreditsTable, AcademyCredit>(table),
                  $$AcademyCreditsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({academyId = false}) {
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
                    if (academyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.academyId,
                        referencedTable: $$AcademyCreditsTableReferences
                            ._academyIdTable(db),
                        referencedColumn: $$AcademyCreditsTableReferences
                            ._academyIdTable(db)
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

typedef $$AcademyCreditsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcademyCreditsTable,
      AcademyCredit,
      $$AcademyCreditsTableFilterComposer,
      $$AcademyCreditsTableOrderingComposer,
      $$AcademyCreditsTableAnnotationComposer,
      $$AcademyCreditsTableCreateCompanionBuilder,
      $$AcademyCreditsTableUpdateCompanionBuilder,
      (AcademyCredit, $$AcademyCreditsTableReferences),
      AcademyCredit,
      PrefetchHooks Function({bool academyId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$DeliveriesTableTableManager get deliveries =>
      $$DeliveriesTableTableManager(_db, _db.deliveries);
  $$PoseTelemetryTableTableTableManager get poseTelemetryTable =>
      $$PoseTelemetryTableTableTableManager(_db, _db.poseTelemetryTable);
  $$BatKinematicsTableTableTableManager get batKinematicsTable =>
      $$BatKinematicsTableTableTableManager(_db, _db.batKinematicsTable);
  $$InjuryAlertsTableTableManager get injuryAlerts =>
      $$InjuryAlertsTableTableManager(_db, _db.injuryAlerts);
  $$DrillPrescriptionsTableTableManager get drillPrescriptions =>
      $$DrillPrescriptionsTableTableManager(_db, _db.drillPrescriptions);
  $$WearableEventsTableTableManager get wearableEvents =>
      $$WearableEventsTableTableManager(_db, _db.wearableEvents);
  $$CoachNotesTableTableManager get coachNotes =>
      $$CoachNotesTableTableManager(_db, _db.coachNotes);
  $$SkillAttemptsTableTableManager get skillAttempts =>
      $$SkillAttemptsTableTableManager(_db, _db.skillAttempts);
  $$AiCoachMessagesTableTableManager get aiCoachMessages =>
      $$AiCoachMessagesTableTableManager(_db, _db.aiCoachMessages);
  $$AcademiesTableTableManager get academies =>
      $$AcademiesTableTableManager(_db, _db.academies);
  $$AcademyCreditsTableTableManager get academyCredits =>
      $$AcademyCreditsTableTableManager(_db, _db.academyCredits);
}
