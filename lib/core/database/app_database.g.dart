// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AthanSoundsTable extends AthanSounds
    with TableInfo<$AthanSoundsTable, AthanSoundRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AthanSoundsTable(this.attachedDatabase, [this._alias]);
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
  @override
  late final GeneratedColumnWithTypeConverter<Prayer, String> prayer =
      GeneratedColumn<String>(
        'prayer',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Prayer>($AthanSoundsTable.$converterprayer);
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 255,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentHashMeta = const VerificationMeta(
    'contentHash',
  );
  @override
  late final GeneratedColumn<String> contentHash = GeneratedColumn<String>(
    'content_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedAtMeta = const VerificationMeta(
    'importedAt',
  );
  @override
  late final GeneratedColumn<DateTime> importedAt = GeneratedColumn<DateTime>(
    'imported_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    prayer,
    displayName,
    filePath,
    durationMs,
    sizeBytes,
    contentHash,
    importedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'athan_sounds';
  @override
  VerificationContext validateIntegrity(
    Insertable<AthanSoundRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('content_hash')) {
      context.handle(
        _contentHashMeta,
        contentHash.isAcceptableOrUnknown(
          data['content_hash']!,
          _contentHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentHashMeta);
    }
    if (data.containsKey('imported_at')) {
      context.handle(
        _importedAtMeta,
        importedAt.isAcceptableOrUnknown(data['imported_at']!, _importedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_importedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {prayer, contentHash},
  ];
  @override
  AthanSoundRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AthanSoundRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      prayer: $AthanSoundsTable.$converterprayer.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}prayer'],
        )!,
      ),
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      ),
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      contentHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_hash'],
      )!,
      importedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}imported_at'],
      )!,
    );
  }

  @override
  $AthanSoundsTable createAlias(String alias) {
    return $AthanSoundsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Prayer, String, String> $converterprayer =
      const EnumNameConverter<Prayer>(Prayer.values);
}

class AthanSoundRow extends DataClass implements Insertable<AthanSoundRow> {
  final int id;
  final Prayer prayer;
  final String displayName;

  /// Absolute path of the private copy inside app storage.
  final String filePath;
  final int? durationMs;
  final int sizeBytes;

  /// SHA-256 of the file bytes; used to reject duplicates in a folder.
  final String contentHash;
  final DateTime importedAt;
  const AthanSoundRow({
    required this.id,
    required this.prayer,
    required this.displayName,
    required this.filePath,
    this.durationMs,
    required this.sizeBytes,
    required this.contentHash,
    required this.importedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['prayer'] = Variable<String>(
        $AthanSoundsTable.$converterprayer.toSql(prayer),
      );
    }
    map['display_name'] = Variable<String>(displayName);
    map['file_path'] = Variable<String>(filePath);
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['content_hash'] = Variable<String>(contentHash);
    map['imported_at'] = Variable<DateTime>(importedAt);
    return map;
  }

  AthanSoundsCompanion toCompanion(bool nullToAbsent) {
    return AthanSoundsCompanion(
      id: Value(id),
      prayer: Value(prayer),
      displayName: Value(displayName),
      filePath: Value(filePath),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      sizeBytes: Value(sizeBytes),
      contentHash: Value(contentHash),
      importedAt: Value(importedAt),
    );
  }

  factory AthanSoundRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AthanSoundRow(
      id: serializer.fromJson<int>(json['id']),
      prayer: $AthanSoundsTable.$converterprayer.fromJson(
        serializer.fromJson<String>(json['prayer']),
      ),
      displayName: serializer.fromJson<String>(json['displayName']),
      filePath: serializer.fromJson<String>(json['filePath']),
      durationMs: serializer.fromJson<int?>(json['durationMs']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      contentHash: serializer.fromJson<String>(json['contentHash']),
      importedAt: serializer.fromJson<DateTime>(json['importedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'prayer': serializer.toJson<String>(
        $AthanSoundsTable.$converterprayer.toJson(prayer),
      ),
      'displayName': serializer.toJson<String>(displayName),
      'filePath': serializer.toJson<String>(filePath),
      'durationMs': serializer.toJson<int?>(durationMs),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'contentHash': serializer.toJson<String>(contentHash),
      'importedAt': serializer.toJson<DateTime>(importedAt),
    };
  }

  AthanSoundRow copyWith({
    int? id,
    Prayer? prayer,
    String? displayName,
    String? filePath,
    Value<int?> durationMs = const Value.absent(),
    int? sizeBytes,
    String? contentHash,
    DateTime? importedAt,
  }) => AthanSoundRow(
    id: id ?? this.id,
    prayer: prayer ?? this.prayer,
    displayName: displayName ?? this.displayName,
    filePath: filePath ?? this.filePath,
    durationMs: durationMs.present ? durationMs.value : this.durationMs,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    contentHash: contentHash ?? this.contentHash,
    importedAt: importedAt ?? this.importedAt,
  );
  AthanSoundRow copyWithCompanion(AthanSoundsCompanion data) {
    return AthanSoundRow(
      id: data.id.present ? data.id.value : this.id,
      prayer: data.prayer.present ? data.prayer.value : this.prayer,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      contentHash: data.contentHash.present
          ? data.contentHash.value
          : this.contentHash,
      importedAt: data.importedAt.present
          ? data.importedAt.value
          : this.importedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AthanSoundRow(')
          ..write('id: $id, ')
          ..write('prayer: $prayer, ')
          ..write('displayName: $displayName, ')
          ..write('filePath: $filePath, ')
          ..write('durationMs: $durationMs, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('contentHash: $contentHash, ')
          ..write('importedAt: $importedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    prayer,
    displayName,
    filePath,
    durationMs,
    sizeBytes,
    contentHash,
    importedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AthanSoundRow &&
          other.id == this.id &&
          other.prayer == this.prayer &&
          other.displayName == this.displayName &&
          other.filePath == this.filePath &&
          other.durationMs == this.durationMs &&
          other.sizeBytes == this.sizeBytes &&
          other.contentHash == this.contentHash &&
          other.importedAt == this.importedAt);
}

class AthanSoundsCompanion extends UpdateCompanion<AthanSoundRow> {
  final Value<int> id;
  final Value<Prayer> prayer;
  final Value<String> displayName;
  final Value<String> filePath;
  final Value<int?> durationMs;
  final Value<int> sizeBytes;
  final Value<String> contentHash;
  final Value<DateTime> importedAt;
  const AthanSoundsCompanion({
    this.id = const Value.absent(),
    this.prayer = const Value.absent(),
    this.displayName = const Value.absent(),
    this.filePath = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.contentHash = const Value.absent(),
    this.importedAt = const Value.absent(),
  });
  AthanSoundsCompanion.insert({
    this.id = const Value.absent(),
    required Prayer prayer,
    required String displayName,
    required String filePath,
    this.durationMs = const Value.absent(),
    required int sizeBytes,
    required String contentHash,
    required DateTime importedAt,
  }) : prayer = Value(prayer),
       displayName = Value(displayName),
       filePath = Value(filePath),
       sizeBytes = Value(sizeBytes),
       contentHash = Value(contentHash),
       importedAt = Value(importedAt);
  static Insertable<AthanSoundRow> custom({
    Expression<int>? id,
    Expression<String>? prayer,
    Expression<String>? displayName,
    Expression<String>? filePath,
    Expression<int>? durationMs,
    Expression<int>? sizeBytes,
    Expression<String>? contentHash,
    Expression<DateTime>? importedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (prayer != null) 'prayer': prayer,
      if (displayName != null) 'display_name': displayName,
      if (filePath != null) 'file_path': filePath,
      if (durationMs != null) 'duration_ms': durationMs,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (contentHash != null) 'content_hash': contentHash,
      if (importedAt != null) 'imported_at': importedAt,
    });
  }

  AthanSoundsCompanion copyWith({
    Value<int>? id,
    Value<Prayer>? prayer,
    Value<String>? displayName,
    Value<String>? filePath,
    Value<int?>? durationMs,
    Value<int>? sizeBytes,
    Value<String>? contentHash,
    Value<DateTime>? importedAt,
  }) {
    return AthanSoundsCompanion(
      id: id ?? this.id,
      prayer: prayer ?? this.prayer,
      displayName: displayName ?? this.displayName,
      filePath: filePath ?? this.filePath,
      durationMs: durationMs ?? this.durationMs,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      contentHash: contentHash ?? this.contentHash,
      importedAt: importedAt ?? this.importedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (prayer.present) {
      map['prayer'] = Variable<String>(
        $AthanSoundsTable.$converterprayer.toSql(prayer.value),
      );
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (contentHash.present) {
      map['content_hash'] = Variable<String>(contentHash.value);
    }
    if (importedAt.present) {
      map['imported_at'] = Variable<DateTime>(importedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AthanSoundsCompanion(')
          ..write('id: $id, ')
          ..write('prayer: $prayer, ')
          ..write('displayName: $displayName, ')
          ..write('filePath: $filePath, ')
          ..write('durationMs: $durationMs, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('contentHash: $contentHash, ')
          ..write('importedAt: $importedAt')
          ..write(')'))
        .toString();
  }
}

class $AlertSoundsTable extends AlertSounds
    with TableInfo<$AlertSoundsTable, AlertSoundRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlertSoundsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 255,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentHashMeta = const VerificationMeta(
    'contentHash',
  );
  @override
  late final GeneratedColumn<String> contentHash = GeneratedColumn<String>(
    'content_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _importedAtMeta = const VerificationMeta(
    'importedAt',
  );
  @override
  late final GeneratedColumn<DateTime> importedAt = GeneratedColumn<DateTime>(
    'imported_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    displayName,
    filePath,
    durationMs,
    sizeBytes,
    contentHash,
    importedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alert_sounds';
  @override
  VerificationContext validateIntegrity(
    Insertable<AlertSoundRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('content_hash')) {
      context.handle(
        _contentHashMeta,
        contentHash.isAcceptableOrUnknown(
          data['content_hash']!,
          _contentHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentHashMeta);
    }
    if (data.containsKey('imported_at')) {
      context.handle(
        _importedAtMeta,
        importedAt.isAcceptableOrUnknown(data['imported_at']!, _importedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_importedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AlertSoundRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AlertSoundRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      ),
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      contentHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_hash'],
      )!,
      importedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}imported_at'],
      )!,
    );
  }

  @override
  $AlertSoundsTable createAlias(String alias) {
    return $AlertSoundsTable(attachedDatabase, alias);
  }
}

class AlertSoundRow extends DataClass implements Insertable<AlertSoundRow> {
  final int id;
  final String displayName;
  final String filePath;
  final int? durationMs;
  final int sizeBytes;
  final String contentHash;
  final DateTime importedAt;
  const AlertSoundRow({
    required this.id,
    required this.displayName,
    required this.filePath,
    this.durationMs,
    required this.sizeBytes,
    required this.contentHash,
    required this.importedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['display_name'] = Variable<String>(displayName);
    map['file_path'] = Variable<String>(filePath);
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['content_hash'] = Variable<String>(contentHash);
    map['imported_at'] = Variable<DateTime>(importedAt);
    return map;
  }

  AlertSoundsCompanion toCompanion(bool nullToAbsent) {
    return AlertSoundsCompanion(
      id: Value(id),
      displayName: Value(displayName),
      filePath: Value(filePath),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      sizeBytes: Value(sizeBytes),
      contentHash: Value(contentHash),
      importedAt: Value(importedAt),
    );
  }

  factory AlertSoundRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AlertSoundRow(
      id: serializer.fromJson<int>(json['id']),
      displayName: serializer.fromJson<String>(json['displayName']),
      filePath: serializer.fromJson<String>(json['filePath']),
      durationMs: serializer.fromJson<int?>(json['durationMs']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      contentHash: serializer.fromJson<String>(json['contentHash']),
      importedAt: serializer.fromJson<DateTime>(json['importedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'displayName': serializer.toJson<String>(displayName),
      'filePath': serializer.toJson<String>(filePath),
      'durationMs': serializer.toJson<int?>(durationMs),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'contentHash': serializer.toJson<String>(contentHash),
      'importedAt': serializer.toJson<DateTime>(importedAt),
    };
  }

  AlertSoundRow copyWith({
    int? id,
    String? displayName,
    String? filePath,
    Value<int?> durationMs = const Value.absent(),
    int? sizeBytes,
    String? contentHash,
    DateTime? importedAt,
  }) => AlertSoundRow(
    id: id ?? this.id,
    displayName: displayName ?? this.displayName,
    filePath: filePath ?? this.filePath,
    durationMs: durationMs.present ? durationMs.value : this.durationMs,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    contentHash: contentHash ?? this.contentHash,
    importedAt: importedAt ?? this.importedAt,
  );
  AlertSoundRow copyWithCompanion(AlertSoundsCompanion data) {
    return AlertSoundRow(
      id: data.id.present ? data.id.value : this.id,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      contentHash: data.contentHash.present
          ? data.contentHash.value
          : this.contentHash,
      importedAt: data.importedAt.present
          ? data.importedAt.value
          : this.importedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AlertSoundRow(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('filePath: $filePath, ')
          ..write('durationMs: $durationMs, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('contentHash: $contentHash, ')
          ..write('importedAt: $importedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    displayName,
    filePath,
    durationMs,
    sizeBytes,
    contentHash,
    importedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AlertSoundRow &&
          other.id == this.id &&
          other.displayName == this.displayName &&
          other.filePath == this.filePath &&
          other.durationMs == this.durationMs &&
          other.sizeBytes == this.sizeBytes &&
          other.contentHash == this.contentHash &&
          other.importedAt == this.importedAt);
}

class AlertSoundsCompanion extends UpdateCompanion<AlertSoundRow> {
  final Value<int> id;
  final Value<String> displayName;
  final Value<String> filePath;
  final Value<int?> durationMs;
  final Value<int> sizeBytes;
  final Value<String> contentHash;
  final Value<DateTime> importedAt;
  const AlertSoundsCompanion({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.filePath = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.contentHash = const Value.absent(),
    this.importedAt = const Value.absent(),
  });
  AlertSoundsCompanion.insert({
    this.id = const Value.absent(),
    required String displayName,
    required String filePath,
    this.durationMs = const Value.absent(),
    required int sizeBytes,
    required String contentHash,
    required DateTime importedAt,
  }) : displayName = Value(displayName),
       filePath = Value(filePath),
       sizeBytes = Value(sizeBytes),
       contentHash = Value(contentHash),
       importedAt = Value(importedAt);
  static Insertable<AlertSoundRow> custom({
    Expression<int>? id,
    Expression<String>? displayName,
    Expression<String>? filePath,
    Expression<int>? durationMs,
    Expression<int>? sizeBytes,
    Expression<String>? contentHash,
    Expression<DateTime>? importedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (displayName != null) 'display_name': displayName,
      if (filePath != null) 'file_path': filePath,
      if (durationMs != null) 'duration_ms': durationMs,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (contentHash != null) 'content_hash': contentHash,
      if (importedAt != null) 'imported_at': importedAt,
    });
  }

  AlertSoundsCompanion copyWith({
    Value<int>? id,
    Value<String>? displayName,
    Value<String>? filePath,
    Value<int?>? durationMs,
    Value<int>? sizeBytes,
    Value<String>? contentHash,
    Value<DateTime>? importedAt,
  }) {
    return AlertSoundsCompanion(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      filePath: filePath ?? this.filePath,
      durationMs: durationMs ?? this.durationMs,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      contentHash: contentHash ?? this.contentHash,
      importedAt: importedAt ?? this.importedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (contentHash.present) {
      map['content_hash'] = Variable<String>(contentHash.value);
    }
    if (importedAt.present) {
      map['imported_at'] = Variable<DateTime>(importedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlertSoundsCompanion(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('filePath: $filePath, ')
          ..write('durationMs: $durationMs, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('contentHash: $contentHash, ')
          ..write('importedAt: $importedAt')
          ..write(')'))
        .toString();
  }
}

class $CustomAlertsTable extends CustomAlerts
    with TableInfo<$CustomAlertsTable, CustomAlertRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomAlertsTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Prayer, String> prayer =
      GeneratedColumn<String>(
        'prayer',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Prayer>($CustomAlertsTable.$converterprayer);
  @override
  late final GeneratedColumnWithTypeConverter<OffsetDirection, String>
  direction = GeneratedColumn<String>(
    'direction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<OffsetDirection>($CustomAlertsTable.$converterdirection);
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    check: () => ComparableExpr(offsetMinutes).isBetweenValues(0, 180),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _daysMaskMeta = const VerificationMeta(
    'daysMask',
  );
  @override
  late final GeneratedColumn<int> daysMask = GeneratedColumn<int>(
    'days_mask',
    aliasedName,
    false,
    check: () => ComparableExpr(daysMask).isBetweenValues(1, 127),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _soundIdMeta = const VerificationMeta(
    'soundId',
  );
  @override
  late final GeneratedColumn<int> soundId = GeneratedColumn<int>(
    'sound_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES alert_sounds (id) ON DELETE RESTRICT',
    ),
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
    id,
    name,
    prayer,
    direction,
    offsetMinutes,
    daysMask,
    soundId,
    enabled,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_alerts';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomAlertRow> instance, {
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
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('days_mask')) {
      context.handle(
        _daysMaskMeta,
        daysMask.isAcceptableOrUnknown(data['days_mask']!, _daysMaskMeta),
      );
    } else if (isInserting) {
      context.missing(_daysMaskMeta);
    }
    if (data.containsKey('sound_id')) {
      context.handle(
        _soundIdMeta,
        soundId.isAcceptableOrUnknown(data['sound_id']!, _soundIdMeta),
      );
    } else if (isInserting) {
      context.missing(_soundIdMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomAlertRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomAlertRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      prayer: $CustomAlertsTable.$converterprayer.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}prayer'],
        )!,
      ),
      direction: $CustomAlertsTable.$converterdirection.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}direction'],
        )!,
      ),
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      daysMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_mask'],
      )!,
      soundId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sound_id'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CustomAlertsTable createAlias(String alias) {
    return $CustomAlertsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Prayer, String, String> $converterprayer =
      const EnumNameConverter<Prayer>(Prayer.values);
  static JsonTypeConverter2<OffsetDirection, String, String>
  $converterdirection = const EnumNameConverter<OffsetDirection>(
    OffsetDirection.values,
  );
}

class CustomAlertRow extends DataClass implements Insertable<CustomAlertRow> {
  final int id;
  final String name;
  final Prayer prayer;
  final OffsetDirection direction;
  final int offsetMinutes;

  /// Bit (weekday - 1) per selected day, Monday = bit 0. At least one day.
  final int daysMask;

  /// A sound in use cannot be deleted (FK RESTRICT; T3-03 shows a message).
  final int soundId;
  final bool enabled;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CustomAlertRow({
    required this.id,
    required this.name,
    required this.prayer,
    required this.direction,
    required this.offsetMinutes,
    required this.daysMask,
    required this.soundId,
    required this.enabled,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    {
      map['prayer'] = Variable<String>(
        $CustomAlertsTable.$converterprayer.toSql(prayer),
      );
    }
    {
      map['direction'] = Variable<String>(
        $CustomAlertsTable.$converterdirection.toSql(direction),
      );
    }
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['days_mask'] = Variable<int>(daysMask);
    map['sound_id'] = Variable<int>(soundId);
    map['enabled'] = Variable<bool>(enabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CustomAlertsCompanion toCompanion(bool nullToAbsent) {
    return CustomAlertsCompanion(
      id: Value(id),
      name: Value(name),
      prayer: Value(prayer),
      direction: Value(direction),
      offsetMinutes: Value(offsetMinutes),
      daysMask: Value(daysMask),
      soundId: Value(soundId),
      enabled: Value(enabled),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CustomAlertRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomAlertRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      prayer: $CustomAlertsTable.$converterprayer.fromJson(
        serializer.fromJson<String>(json['prayer']),
      ),
      direction: $CustomAlertsTable.$converterdirection.fromJson(
        serializer.fromJson<String>(json['direction']),
      ),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      daysMask: serializer.fromJson<int>(json['daysMask']),
      soundId: serializer.fromJson<int>(json['soundId']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'prayer': serializer.toJson<String>(
        $CustomAlertsTable.$converterprayer.toJson(prayer),
      ),
      'direction': serializer.toJson<String>(
        $CustomAlertsTable.$converterdirection.toJson(direction),
      ),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'daysMask': serializer.toJson<int>(daysMask),
      'soundId': serializer.toJson<int>(soundId),
      'enabled': serializer.toJson<bool>(enabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CustomAlertRow copyWith({
    int? id,
    String? name,
    Prayer? prayer,
    OffsetDirection? direction,
    int? offsetMinutes,
    int? daysMask,
    int? soundId,
    bool? enabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => CustomAlertRow(
    id: id ?? this.id,
    name: name ?? this.name,
    prayer: prayer ?? this.prayer,
    direction: direction ?? this.direction,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    daysMask: daysMask ?? this.daysMask,
    soundId: soundId ?? this.soundId,
    enabled: enabled ?? this.enabled,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CustomAlertRow copyWithCompanion(CustomAlertsCompanion data) {
    return CustomAlertRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      prayer: data.prayer.present ? data.prayer.value : this.prayer,
      direction: data.direction.present ? data.direction.value : this.direction,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      daysMask: data.daysMask.present ? data.daysMask.value : this.daysMask,
      soundId: data.soundId.present ? data.soundId.value : this.soundId,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomAlertRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('prayer: $prayer, ')
          ..write('direction: $direction, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('daysMask: $daysMask, ')
          ..write('soundId: $soundId, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    prayer,
    direction,
    offsetMinutes,
    daysMask,
    soundId,
    enabled,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomAlertRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.prayer == this.prayer &&
          other.direction == this.direction &&
          other.offsetMinutes == this.offsetMinutes &&
          other.daysMask == this.daysMask &&
          other.soundId == this.soundId &&
          other.enabled == this.enabled &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CustomAlertsCompanion extends UpdateCompanion<CustomAlertRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<Prayer> prayer;
  final Value<OffsetDirection> direction;
  final Value<int> offsetMinutes;
  final Value<int> daysMask;
  final Value<int> soundId;
  final Value<bool> enabled;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const CustomAlertsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.prayer = const Value.absent(),
    this.direction = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.daysMask = const Value.absent(),
    this.soundId = const Value.absent(),
    this.enabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CustomAlertsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required Prayer prayer,
    required OffsetDirection direction,
    required int offsetMinutes,
    required int daysMask,
    required int soundId,
    this.enabled = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       prayer = Value(prayer),
       direction = Value(direction),
       offsetMinutes = Value(offsetMinutes),
       daysMask = Value(daysMask),
       soundId = Value(soundId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CustomAlertRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? prayer,
    Expression<String>? direction,
    Expression<int>? offsetMinutes,
    Expression<int>? daysMask,
    Expression<int>? soundId,
    Expression<bool>? enabled,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (prayer != null) 'prayer': prayer,
      if (direction != null) 'direction': direction,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (daysMask != null) 'days_mask': daysMask,
      if (soundId != null) 'sound_id': soundId,
      if (enabled != null) 'enabled': enabled,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CustomAlertsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<Prayer>? prayer,
    Value<OffsetDirection>? direction,
    Value<int>? offsetMinutes,
    Value<int>? daysMask,
    Value<int>? soundId,
    Value<bool>? enabled,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return CustomAlertsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      prayer: prayer ?? this.prayer,
      direction: direction ?? this.direction,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      daysMask: daysMask ?? this.daysMask,
      soundId: soundId ?? this.soundId,
      enabled: enabled ?? this.enabled,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (prayer.present) {
      map['prayer'] = Variable<String>(
        $CustomAlertsTable.$converterprayer.toSql(prayer.value),
      );
    }
    if (direction.present) {
      map['direction'] = Variable<String>(
        $CustomAlertsTable.$converterdirection.toSql(direction.value),
      );
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (daysMask.present) {
      map['days_mask'] = Variable<int>(daysMask.value);
    }
    if (soundId.present) {
      map['sound_id'] = Variable<int>(soundId.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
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
    return (StringBuffer('CustomAlertsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('prayer: $prayer, ')
          ..write('direction: $direction, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('daysMask: $daysMask, ')
          ..write('soundId: $soundId, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $PrayerDaysTable extends PrayerDays
    with TableInfo<$PrayerDaysTable, PrayerDayRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrayerDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationKeyMeta = const VerificationMeta(
    'locationKey',
  );
  @override
  late final GeneratedColumn<String> locationKey = GeneratedColumn<String>(
    'location_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fajrMeta = const VerificationMeta('fajr');
  @override
  late final GeneratedColumn<int> fajr = GeneratedColumn<int>(
    'fajr',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sunriseMeta = const VerificationMeta(
    'sunrise',
  );
  @override
  late final GeneratedColumn<int> sunrise = GeneratedColumn<int>(
    'sunrise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dhuhrMeta = const VerificationMeta('dhuhr');
  @override
  late final GeneratedColumn<int> dhuhr = GeneratedColumn<int>(
    'dhuhr',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _asrMeta = const VerificationMeta('asr');
  @override
  late final GeneratedColumn<int> asr = GeneratedColumn<int>(
    'asr',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maghribMeta = const VerificationMeta(
    'maghrib',
  );
  @override
  late final GeneratedColumn<int> maghrib = GeneratedColumn<int>(
    'maghrib',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ishaMeta = const VerificationMeta('isha');
  @override
  late final GeneratedColumn<int> isha = GeneratedColumn<int>(
    'isha',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _computedAtMeta = const VerificationMeta(
    'computedAt',
  );
  @override
  late final GeneratedColumn<int> computedAt = GeneratedColumn<int>(
    'computed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    date,
    locationKey,
    fajr,
    sunrise,
    dhuhr,
    asr,
    maghrib,
    isha,
    source,
    computedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prayer_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<PrayerDayRow> instance, {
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
    if (data.containsKey('location_key')) {
      context.handle(
        _locationKeyMeta,
        locationKey.isAcceptableOrUnknown(
          data['location_key']!,
          _locationKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_locationKeyMeta);
    }
    if (data.containsKey('fajr')) {
      context.handle(
        _fajrMeta,
        fajr.isAcceptableOrUnknown(data['fajr']!, _fajrMeta),
      );
    } else if (isInserting) {
      context.missing(_fajrMeta);
    }
    if (data.containsKey('sunrise')) {
      context.handle(
        _sunriseMeta,
        sunrise.isAcceptableOrUnknown(data['sunrise']!, _sunriseMeta),
      );
    } else if (isInserting) {
      context.missing(_sunriseMeta);
    }
    if (data.containsKey('dhuhr')) {
      context.handle(
        _dhuhrMeta,
        dhuhr.isAcceptableOrUnknown(data['dhuhr']!, _dhuhrMeta),
      );
    } else if (isInserting) {
      context.missing(_dhuhrMeta);
    }
    if (data.containsKey('asr')) {
      context.handle(
        _asrMeta,
        asr.isAcceptableOrUnknown(data['asr']!, _asrMeta),
      );
    } else if (isInserting) {
      context.missing(_asrMeta);
    }
    if (data.containsKey('maghrib')) {
      context.handle(
        _maghribMeta,
        maghrib.isAcceptableOrUnknown(data['maghrib']!, _maghribMeta),
      );
    } else if (isInserting) {
      context.missing(_maghribMeta);
    }
    if (data.containsKey('isha')) {
      context.handle(
        _ishaMeta,
        isha.isAcceptableOrUnknown(data['isha']!, _ishaMeta),
      );
    } else if (isInserting) {
      context.missing(_ishaMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('computed_at')) {
      context.handle(
        _computedAtMeta,
        computedAt.isAcceptableOrUnknown(data['computed_at']!, _computedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_computedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {date, locationKey};
  @override
  PrayerDayRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrayerDayRow(
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      locationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location_key'],
      )!,
      fajr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fajr'],
      )!,
      sunrise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sunrise'],
      )!,
      dhuhr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dhuhr'],
      )!,
      asr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}asr'],
      )!,
      maghrib: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}maghrib'],
      )!,
      isha: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}isha'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      computedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}computed_at'],
      )!,
    );
  }

  @override
  $PrayerDaysTable createAlias(String alias) {
    return $PrayerDaysTable(attachedDatabase, alias);
  }
}

class PrayerDayRow extends DataClass implements Insertable<PrayerDayRow> {
  /// Local calendar date at the location, "yyyy-MM-dd".
  final String date;

  /// [AppLocation.cacheKey].
  final String locationKey;
  final int fajr;
  final int sunrise;
  final int dhuhr;
  final int asr;
  final int maghrib;
  final int isha;

  /// "local" (computed with Umm Al-Qura on the device) or "aladhan".
  final String source;
  final int computedAt;
  const PrayerDayRow({
    required this.date,
    required this.locationKey,
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
    required this.source,
    required this.computedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['date'] = Variable<String>(date);
    map['location_key'] = Variable<String>(locationKey);
    map['fajr'] = Variable<int>(fajr);
    map['sunrise'] = Variable<int>(sunrise);
    map['dhuhr'] = Variable<int>(dhuhr);
    map['asr'] = Variable<int>(asr);
    map['maghrib'] = Variable<int>(maghrib);
    map['isha'] = Variable<int>(isha);
    map['source'] = Variable<String>(source);
    map['computed_at'] = Variable<int>(computedAt);
    return map;
  }

  PrayerDaysCompanion toCompanion(bool nullToAbsent) {
    return PrayerDaysCompanion(
      date: Value(date),
      locationKey: Value(locationKey),
      fajr: Value(fajr),
      sunrise: Value(sunrise),
      dhuhr: Value(dhuhr),
      asr: Value(asr),
      maghrib: Value(maghrib),
      isha: Value(isha),
      source: Value(source),
      computedAt: Value(computedAt),
    );
  }

  factory PrayerDayRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrayerDayRow(
      date: serializer.fromJson<String>(json['date']),
      locationKey: serializer.fromJson<String>(json['locationKey']),
      fajr: serializer.fromJson<int>(json['fajr']),
      sunrise: serializer.fromJson<int>(json['sunrise']),
      dhuhr: serializer.fromJson<int>(json['dhuhr']),
      asr: serializer.fromJson<int>(json['asr']),
      maghrib: serializer.fromJson<int>(json['maghrib']),
      isha: serializer.fromJson<int>(json['isha']),
      source: serializer.fromJson<String>(json['source']),
      computedAt: serializer.fromJson<int>(json['computedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'date': serializer.toJson<String>(date),
      'locationKey': serializer.toJson<String>(locationKey),
      'fajr': serializer.toJson<int>(fajr),
      'sunrise': serializer.toJson<int>(sunrise),
      'dhuhr': serializer.toJson<int>(dhuhr),
      'asr': serializer.toJson<int>(asr),
      'maghrib': serializer.toJson<int>(maghrib),
      'isha': serializer.toJson<int>(isha),
      'source': serializer.toJson<String>(source),
      'computedAt': serializer.toJson<int>(computedAt),
    };
  }

  PrayerDayRow copyWith({
    String? date,
    String? locationKey,
    int? fajr,
    int? sunrise,
    int? dhuhr,
    int? asr,
    int? maghrib,
    int? isha,
    String? source,
    int? computedAt,
  }) => PrayerDayRow(
    date: date ?? this.date,
    locationKey: locationKey ?? this.locationKey,
    fajr: fajr ?? this.fajr,
    sunrise: sunrise ?? this.sunrise,
    dhuhr: dhuhr ?? this.dhuhr,
    asr: asr ?? this.asr,
    maghrib: maghrib ?? this.maghrib,
    isha: isha ?? this.isha,
    source: source ?? this.source,
    computedAt: computedAt ?? this.computedAt,
  );
  PrayerDayRow copyWithCompanion(PrayerDaysCompanion data) {
    return PrayerDayRow(
      date: data.date.present ? data.date.value : this.date,
      locationKey: data.locationKey.present
          ? data.locationKey.value
          : this.locationKey,
      fajr: data.fajr.present ? data.fajr.value : this.fajr,
      sunrise: data.sunrise.present ? data.sunrise.value : this.sunrise,
      dhuhr: data.dhuhr.present ? data.dhuhr.value : this.dhuhr,
      asr: data.asr.present ? data.asr.value : this.asr,
      maghrib: data.maghrib.present ? data.maghrib.value : this.maghrib,
      isha: data.isha.present ? data.isha.value : this.isha,
      source: data.source.present ? data.source.value : this.source,
      computedAt: data.computedAt.present
          ? data.computedAt.value
          : this.computedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrayerDayRow(')
          ..write('date: $date, ')
          ..write('locationKey: $locationKey, ')
          ..write('fajr: $fajr, ')
          ..write('sunrise: $sunrise, ')
          ..write('dhuhr: $dhuhr, ')
          ..write('asr: $asr, ')
          ..write('maghrib: $maghrib, ')
          ..write('isha: $isha, ')
          ..write('source: $source, ')
          ..write('computedAt: $computedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    date,
    locationKey,
    fajr,
    sunrise,
    dhuhr,
    asr,
    maghrib,
    isha,
    source,
    computedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrayerDayRow &&
          other.date == this.date &&
          other.locationKey == this.locationKey &&
          other.fajr == this.fajr &&
          other.sunrise == this.sunrise &&
          other.dhuhr == this.dhuhr &&
          other.asr == this.asr &&
          other.maghrib == this.maghrib &&
          other.isha == this.isha &&
          other.source == this.source &&
          other.computedAt == this.computedAt);
}

class PrayerDaysCompanion extends UpdateCompanion<PrayerDayRow> {
  final Value<String> date;
  final Value<String> locationKey;
  final Value<int> fajr;
  final Value<int> sunrise;
  final Value<int> dhuhr;
  final Value<int> asr;
  final Value<int> maghrib;
  final Value<int> isha;
  final Value<String> source;
  final Value<int> computedAt;
  final Value<int> rowid;
  const PrayerDaysCompanion({
    this.date = const Value.absent(),
    this.locationKey = const Value.absent(),
    this.fajr = const Value.absent(),
    this.sunrise = const Value.absent(),
    this.dhuhr = const Value.absent(),
    this.asr = const Value.absent(),
    this.maghrib = const Value.absent(),
    this.isha = const Value.absent(),
    this.source = const Value.absent(),
    this.computedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrayerDaysCompanion.insert({
    required String date,
    required String locationKey,
    required int fajr,
    required int sunrise,
    required int dhuhr,
    required int asr,
    required int maghrib,
    required int isha,
    required String source,
    required int computedAt,
    this.rowid = const Value.absent(),
  }) : date = Value(date),
       locationKey = Value(locationKey),
       fajr = Value(fajr),
       sunrise = Value(sunrise),
       dhuhr = Value(dhuhr),
       asr = Value(asr),
       maghrib = Value(maghrib),
       isha = Value(isha),
       source = Value(source),
       computedAt = Value(computedAt);
  static Insertable<PrayerDayRow> custom({
    Expression<String>? date,
    Expression<String>? locationKey,
    Expression<int>? fajr,
    Expression<int>? sunrise,
    Expression<int>? dhuhr,
    Expression<int>? asr,
    Expression<int>? maghrib,
    Expression<int>? isha,
    Expression<String>? source,
    Expression<int>? computedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (date != null) 'date': date,
      if (locationKey != null) 'location_key': locationKey,
      if (fajr != null) 'fajr': fajr,
      if (sunrise != null) 'sunrise': sunrise,
      if (dhuhr != null) 'dhuhr': dhuhr,
      if (asr != null) 'asr': asr,
      if (maghrib != null) 'maghrib': maghrib,
      if (isha != null) 'isha': isha,
      if (source != null) 'source': source,
      if (computedAt != null) 'computed_at': computedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrayerDaysCompanion copyWith({
    Value<String>? date,
    Value<String>? locationKey,
    Value<int>? fajr,
    Value<int>? sunrise,
    Value<int>? dhuhr,
    Value<int>? asr,
    Value<int>? maghrib,
    Value<int>? isha,
    Value<String>? source,
    Value<int>? computedAt,
    Value<int>? rowid,
  }) {
    return PrayerDaysCompanion(
      date: date ?? this.date,
      locationKey: locationKey ?? this.locationKey,
      fajr: fajr ?? this.fajr,
      sunrise: sunrise ?? this.sunrise,
      dhuhr: dhuhr ?? this.dhuhr,
      asr: asr ?? this.asr,
      maghrib: maghrib ?? this.maghrib,
      isha: isha ?? this.isha,
      source: source ?? this.source,
      computedAt: computedAt ?? this.computedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (locationKey.present) {
      map['location_key'] = Variable<String>(locationKey.value);
    }
    if (fajr.present) {
      map['fajr'] = Variable<int>(fajr.value);
    }
    if (sunrise.present) {
      map['sunrise'] = Variable<int>(sunrise.value);
    }
    if (dhuhr.present) {
      map['dhuhr'] = Variable<int>(dhuhr.value);
    }
    if (asr.present) {
      map['asr'] = Variable<int>(asr.value);
    }
    if (maghrib.present) {
      map['maghrib'] = Variable<int>(maghrib.value);
    }
    if (isha.present) {
      map['isha'] = Variable<int>(isha.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (computedAt.present) {
      map['computed_at'] = Variable<int>(computedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrayerDaysCompanion(')
          ..write('date: $date, ')
          ..write('locationKey: $locationKey, ')
          ..write('fajr: $fajr, ')
          ..write('sunrise: $sunrise, ')
          ..write('dhuhr: $dhuhr, ')
          ..write('asr: $asr, ')
          ..write('maghrib: $maghrib, ')
          ..write('isha: $isha, ')
          ..write('source: $source, ')
          ..write('computedAt: $computedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings
    with TableInfo<$SettingsTable, SettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingRow> instance, {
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
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class SettingRow extends DataClass implements Insertable<SettingRow> {
  final String key;
  final String value;
  const SettingRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(key: Value(key), value: Value(value));
  }

  factory SettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  SettingRow copyWith({String? key, String? value}) =>
      SettingRow(key: key ?? this.key, value: value ?? this.value);
  SettingRow copyWithCompanion(SettingsCompanion data) {
    return SettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<SettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<SettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AthanSoundsTable athanSounds = $AthanSoundsTable(this);
  late final $AlertSoundsTable alertSounds = $AlertSoundsTable(this);
  late final $CustomAlertsTable customAlerts = $CustomAlertsTable(this);
  late final $PrayerDaysTable prayerDays = $PrayerDaysTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final AthanSoundsDao athanSoundsDao = AthanSoundsDao(
    this as AppDatabase,
  );
  late final AlertSoundsDao alertSoundsDao = AlertSoundsDao(
    this as AppDatabase,
  );
  late final CustomAlertsDao customAlertsDao = CustomAlertsDao(
    this as AppDatabase,
  );
  late final PrayerDaysDao prayerDaysDao = PrayerDaysDao(this as AppDatabase);
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    athanSounds,
    alertSounds,
    customAlerts,
    prayerDays,
    settings,
  ];
}

typedef $$AthanSoundsTableCreateCompanionBuilder =
    AthanSoundsCompanion Function({
      Value<int> id,
      required Prayer prayer,
      required String displayName,
      required String filePath,
      Value<int?> durationMs,
      required int sizeBytes,
      required String contentHash,
      required DateTime importedAt,
    });
typedef $$AthanSoundsTableUpdateCompanionBuilder =
    AthanSoundsCompanion Function({
      Value<int> id,
      Value<Prayer> prayer,
      Value<String> displayName,
      Value<String> filePath,
      Value<int?> durationMs,
      Value<int> sizeBytes,
      Value<String> contentHash,
      Value<DateTime> importedAt,
    });

class $$AthanSoundsTableFilterComposer
    extends Composer<_$AppDatabase, $AthanSoundsTable> {
  $$AthanSoundsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<Prayer, Prayer, String> get prayer =>
      $composableBuilder(
        column: $table.prayer,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentHash => $composableBuilder(
    column: $table.contentHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AthanSoundsTableOrderingComposer
    extends Composer<_$AppDatabase, $AthanSoundsTable> {
  $$AthanSoundsTableOrderingComposer({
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

  ColumnOrderings<String> get prayer => $composableBuilder(
    column: $table.prayer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentHash => $composableBuilder(
    column: $table.contentHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AthanSoundsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AthanSoundsTable> {
  $$AthanSoundsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Prayer, String> get prayer =>
      $composableBuilder(column: $table.prayer, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<String> get contentHash => $composableBuilder(
    column: $table.contentHash,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => column,
  );
}

class $$AthanSoundsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AthanSoundsTable,
          AthanSoundRow,
          $$AthanSoundsTableFilterComposer,
          $$AthanSoundsTableOrderingComposer,
          $$AthanSoundsTableAnnotationComposer,
          $$AthanSoundsTableCreateCompanionBuilder,
          $$AthanSoundsTableUpdateCompanionBuilder,
          (
            AthanSoundRow,
            BaseReferences<_$AppDatabase, $AthanSoundsTable, AthanSoundRow>,
          ),
          AthanSoundRow,
          PrefetchHooks Function()
        > {
  $$AthanSoundsTableTableManager(_$AppDatabase db, $AthanSoundsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AthanSoundsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AthanSoundsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AthanSoundsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<Prayer> prayer = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<String> contentHash = const Value.absent(),
                Value<DateTime> importedAt = const Value.absent(),
              }) => AthanSoundsCompanion(
                id: id,
                prayer: prayer,
                displayName: displayName,
                filePath: filePath,
                durationMs: durationMs,
                sizeBytes: sizeBytes,
                contentHash: contentHash,
                importedAt: importedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required Prayer prayer,
                required String displayName,
                required String filePath,
                Value<int?> durationMs = const Value.absent(),
                required int sizeBytes,
                required String contentHash,
                required DateTime importedAt,
              }) => AthanSoundsCompanion.insert(
                id: id,
                prayer: prayer,
                displayName: displayName,
                filePath: filePath,
                durationMs: durationMs,
                sizeBytes: sizeBytes,
                contentHash: contentHash,
                importedAt: importedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AthanSoundsTable, AthanSoundRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AthanSoundsTable,
                    AthanSoundRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AthanSoundsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AthanSoundsTable,
      AthanSoundRow,
      $$AthanSoundsTableFilterComposer,
      $$AthanSoundsTableOrderingComposer,
      $$AthanSoundsTableAnnotationComposer,
      $$AthanSoundsTableCreateCompanionBuilder,
      $$AthanSoundsTableUpdateCompanionBuilder,
      (
        AthanSoundRow,
        BaseReferences<_$AppDatabase, $AthanSoundsTable, AthanSoundRow>,
      ),
      AthanSoundRow,
      PrefetchHooks Function()
    >;
typedef $$AlertSoundsTableCreateCompanionBuilder =
    AlertSoundsCompanion Function({
      Value<int> id,
      required String displayName,
      required String filePath,
      Value<int?> durationMs,
      required int sizeBytes,
      required String contentHash,
      required DateTime importedAt,
    });
typedef $$AlertSoundsTableUpdateCompanionBuilder =
    AlertSoundsCompanion Function({
      Value<int> id,
      Value<String> displayName,
      Value<String> filePath,
      Value<int?> durationMs,
      Value<int> sizeBytes,
      Value<String> contentHash,
      Value<DateTime> importedAt,
    });

final class $$AlertSoundsTableReferences
    extends BaseReferences<_$AppDatabase, $AlertSoundsTable, AlertSoundRow> {
  $$AlertSoundsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CustomAlertsTable, List<CustomAlertRow>>
  _customAlertsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.customAlerts,
    aliasName: 'alert_sounds__id__custom_alerts__sound_id',
  );

  $$CustomAlertsTableProcessedTableManager get customAlertsRefs {
    final manager = $$CustomAlertsTableTableManager(
      $_db,
      $_db.customAlerts,
    ).filter((f) => f.soundId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_customAlertsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AlertSoundsTableFilterComposer
    extends Composer<_$AppDatabase, $AlertSoundsTable> {
  $$AlertSoundsTableFilterComposer({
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

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentHash => $composableBuilder(
    column: $table.contentHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> customAlertsRefs(
    Expression<bool> Function($$CustomAlertsTableFilterComposer f) f,
  ) {
    final $$CustomAlertsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customAlerts,
      getReferencedColumn: (t) => t.soundId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomAlertsTableFilterComposer(
            $db: $db,
            $table: $db.customAlerts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AlertSoundsTableOrderingComposer
    extends Composer<_$AppDatabase, $AlertSoundsTable> {
  $$AlertSoundsTableOrderingComposer({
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

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentHash => $composableBuilder(
    column: $table.contentHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AlertSoundsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlertSoundsTable> {
  $$AlertSoundsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<String> get contentHash => $composableBuilder(
    column: $table.contentHash,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => column,
  );

  Expression<T> customAlertsRefs<T extends Object>(
    Expression<T> Function($$CustomAlertsTableAnnotationComposer a) f,
  ) {
    final $$CustomAlertsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customAlerts,
      getReferencedColumn: (t) => t.soundId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomAlertsTableAnnotationComposer(
            $db: $db,
            $table: $db.customAlerts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AlertSoundsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlertSoundsTable,
          AlertSoundRow,
          $$AlertSoundsTableFilterComposer,
          $$AlertSoundsTableOrderingComposer,
          $$AlertSoundsTableAnnotationComposer,
          $$AlertSoundsTableCreateCompanionBuilder,
          $$AlertSoundsTableUpdateCompanionBuilder,
          (AlertSoundRow, $$AlertSoundsTableReferences),
          AlertSoundRow,
          PrefetchHooks Function({bool customAlertsRefs})
        > {
  $$AlertSoundsTableTableManager(_$AppDatabase db, $AlertSoundsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlertSoundsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlertSoundsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlertSoundsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<String> contentHash = const Value.absent(),
                Value<DateTime> importedAt = const Value.absent(),
              }) => AlertSoundsCompanion(
                id: id,
                displayName: displayName,
                filePath: filePath,
                durationMs: durationMs,
                sizeBytes: sizeBytes,
                contentHash: contentHash,
                importedAt: importedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String displayName,
                required String filePath,
                Value<int?> durationMs = const Value.absent(),
                required int sizeBytes,
                required String contentHash,
                required DateTime importedAt,
              }) => AlertSoundsCompanion.insert(
                id: id,
                displayName: displayName,
                filePath: filePath,
                durationMs: durationMs,
                sizeBytes: sizeBytes,
                contentHash: contentHash,
                importedAt: importedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AlertSoundsTable, AlertSoundRow>(table),
                  $$AlertSoundsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({customAlertsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (customAlertsRefs) db.customAlerts],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (customAlertsRefs)
                    await $_getPrefetchedDataByColumns<
                      AlertSoundRow,
                      $AlertSoundsTable,
                      CustomAlertRow,
                      $CustomAlertsTable
                    >(
                      currentTable: table,
                      referencedTable: $$AlertSoundsTableReferences
                          ._customAlertsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$AlertSoundsTableReferences(
                            db,
                            table,
                            p0,
                          ).customAlertsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'sound_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$AlertSoundsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlertSoundsTable,
      AlertSoundRow,
      $$AlertSoundsTableFilterComposer,
      $$AlertSoundsTableOrderingComposer,
      $$AlertSoundsTableAnnotationComposer,
      $$AlertSoundsTableCreateCompanionBuilder,
      $$AlertSoundsTableUpdateCompanionBuilder,
      (AlertSoundRow, $$AlertSoundsTableReferences),
      AlertSoundRow,
      PrefetchHooks Function({bool customAlertsRefs})
    >;
typedef $$CustomAlertsTableCreateCompanionBuilder =
    CustomAlertsCompanion Function({
      Value<int> id,
      required String name,
      required Prayer prayer,
      required OffsetDirection direction,
      required int offsetMinutes,
      required int daysMask,
      required int soundId,
      Value<bool> enabled,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$CustomAlertsTableUpdateCompanionBuilder =
    CustomAlertsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<Prayer> prayer,
      Value<OffsetDirection> direction,
      Value<int> offsetMinutes,
      Value<int> daysMask,
      Value<int> soundId,
      Value<bool> enabled,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$CustomAlertsTableReferences
    extends BaseReferences<_$AppDatabase, $CustomAlertsTable, CustomAlertRow> {
  $$CustomAlertsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AlertSoundsTable _soundIdTable(_$AppDatabase db) =>
      db.alertSounds.createAlias('custom_alerts__sound_id__alert_sounds__id');

  $$AlertSoundsTableProcessedTableManager get soundId {
    final $_column = $_itemColumn<int>('sound_id')!;

    final manager = $$AlertSoundsTableTableManager(
      $_db,
      $_db.alertSounds,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_soundIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CustomAlertsTableFilterComposer
    extends Composer<_$AppDatabase, $CustomAlertsTable> {
  $$CustomAlertsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<Prayer, Prayer, String> get prayer =>
      $composableBuilder(
        column: $table.prayer,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<OffsetDirection, OffsetDirection, String>
  get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysMask => $composableBuilder(
    column: $table.daysMask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$AlertSoundsTableFilterComposer get soundId {
    final $$AlertSoundsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soundId,
      referencedTable: $db.alertSounds,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlertSoundsTableFilterComposer(
            $db: $db,
            $table: $db.alertSounds,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomAlertsTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomAlertsTable> {
  $$CustomAlertsTableOrderingComposer({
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

  ColumnOrderings<String> get prayer => $composableBuilder(
    column: $table.prayer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysMask => $composableBuilder(
    column: $table.daysMask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AlertSoundsTableOrderingComposer get soundId {
    final $$AlertSoundsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soundId,
      referencedTable: $db.alertSounds,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlertSoundsTableOrderingComposer(
            $db: $db,
            $table: $db.alertSounds,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomAlertsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomAlertsTable> {
  $$CustomAlertsTableAnnotationComposer({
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

  GeneratedColumnWithTypeConverter<Prayer, String> get prayer =>
      $composableBuilder(column: $table.prayer, builder: (column) => column);

  GeneratedColumnWithTypeConverter<OffsetDirection, String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get daysMask =>
      $composableBuilder(column: $table.daysMask, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$AlertSoundsTableAnnotationComposer get soundId {
    final $$AlertSoundsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soundId,
      referencedTable: $db.alertSounds,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlertSoundsTableAnnotationComposer(
            $db: $db,
            $table: $db.alertSounds,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomAlertsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomAlertsTable,
          CustomAlertRow,
          $$CustomAlertsTableFilterComposer,
          $$CustomAlertsTableOrderingComposer,
          $$CustomAlertsTableAnnotationComposer,
          $$CustomAlertsTableCreateCompanionBuilder,
          $$CustomAlertsTableUpdateCompanionBuilder,
          (CustomAlertRow, $$CustomAlertsTableReferences),
          CustomAlertRow,
          PrefetchHooks Function({bool soundId})
        > {
  $$CustomAlertsTableTableManager(_$AppDatabase db, $CustomAlertsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomAlertsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomAlertsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomAlertsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<Prayer> prayer = const Value.absent(),
                Value<OffsetDirection> direction = const Value.absent(),
                Value<int> offsetMinutes = const Value.absent(),
                Value<int> daysMask = const Value.absent(),
                Value<int> soundId = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CustomAlertsCompanion(
                id: id,
                name: name,
                prayer: prayer,
                direction: direction,
                offsetMinutes: offsetMinutes,
                daysMask: daysMask,
                soundId: soundId,
                enabled: enabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required Prayer prayer,
                required OffsetDirection direction,
                required int offsetMinutes,
                required int daysMask,
                required int soundId,
                Value<bool> enabled = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => CustomAlertsCompanion.insert(
                id: id,
                name: name,
                prayer: prayer,
                direction: direction,
                offsetMinutes: offsetMinutes,
                daysMask: daysMask,
                soundId: soundId,
                enabled: enabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomAlertsTable, CustomAlertRow>(table),
                  $$CustomAlertsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({soundId = false}) {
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
                    if (soundId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.soundId,
                        referencedTable: $$CustomAlertsTableReferences
                            ._soundIdTable(db),
                        referencedColumn: $$CustomAlertsTableReferences
                            ._soundIdTable(db)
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

typedef $$CustomAlertsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomAlertsTable,
      CustomAlertRow,
      $$CustomAlertsTableFilterComposer,
      $$CustomAlertsTableOrderingComposer,
      $$CustomAlertsTableAnnotationComposer,
      $$CustomAlertsTableCreateCompanionBuilder,
      $$CustomAlertsTableUpdateCompanionBuilder,
      (CustomAlertRow, $$CustomAlertsTableReferences),
      CustomAlertRow,
      PrefetchHooks Function({bool soundId})
    >;
typedef $$PrayerDaysTableCreateCompanionBuilder = PrayerDaysCompanion Function({
  required String date,
  required String locationKey,
  required int fajr,
  required int sunrise,
  required int dhuhr,
  required int asr,
  required int maghrib,
  required int isha,
  required String source,
  required int computedAt,
  Value<int> rowid,
});
typedef $$PrayerDaysTableUpdateCompanionBuilder = PrayerDaysCompanion Function({
  Value<String> date,
  Value<String> locationKey,
  Value<int> fajr,
  Value<int> sunrise,
  Value<int> dhuhr,
  Value<int> asr,
  Value<int> maghrib,
  Value<int> isha,
  Value<String> source,
  Value<int> computedAt,
  Value<int> rowid,
});

class $$PrayerDaysTableFilterComposer
    extends Composer<_$AppDatabase, $PrayerDaysTable> {
  $$PrayerDaysTableFilterComposer({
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

  ColumnFilters<String> get locationKey => $composableBuilder(
    column: $table.locationKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fajr => $composableBuilder(
    column: $table.fajr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sunrise => $composableBuilder(
    column: $table.sunrise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dhuhr => $composableBuilder(
    column: $table.dhuhr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get asr => $composableBuilder(
    column: $table.asr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maghrib => $composableBuilder(
    column: $table.maghrib,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isha => $composableBuilder(
    column: $table.isha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get computedAt => $composableBuilder(
    column: $table.computedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PrayerDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $PrayerDaysTable> {
  $$PrayerDaysTableOrderingComposer({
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

  ColumnOrderings<String> get locationKey => $composableBuilder(
    column: $table.locationKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fajr => $composableBuilder(
    column: $table.fajr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sunrise => $composableBuilder(
    column: $table.sunrise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dhuhr => $composableBuilder(
    column: $table.dhuhr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get asr => $composableBuilder(
    column: $table.asr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maghrib => $composableBuilder(
    column: $table.maghrib,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isha => $composableBuilder(
    column: $table.isha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get computedAt => $composableBuilder(
    column: $table.computedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrayerDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrayerDaysTable> {
  $$PrayerDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get locationKey => $composableBuilder(
    column: $table.locationKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fajr =>
      $composableBuilder(column: $table.fajr, builder: (column) => column);

  GeneratedColumn<int> get sunrise =>
      $composableBuilder(column: $table.sunrise, builder: (column) => column);

  GeneratedColumn<int> get dhuhr =>
      $composableBuilder(column: $table.dhuhr, builder: (column) => column);

  GeneratedColumn<int> get asr =>
      $composableBuilder(column: $table.asr, builder: (column) => column);

  GeneratedColumn<int> get maghrib =>
      $composableBuilder(column: $table.maghrib, builder: (column) => column);

  GeneratedColumn<int> get isha =>
      $composableBuilder(column: $table.isha, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get computedAt => $composableBuilder(
    column: $table.computedAt,
    builder: (column) => column,
  );
}

class $$PrayerDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PrayerDaysTable,
          PrayerDayRow,
          $$PrayerDaysTableFilterComposer,
          $$PrayerDaysTableOrderingComposer,
          $$PrayerDaysTableAnnotationComposer,
          $$PrayerDaysTableCreateCompanionBuilder,
          $$PrayerDaysTableUpdateCompanionBuilder,
          (
            PrayerDayRow,
            BaseReferences<_$AppDatabase, $PrayerDaysTable, PrayerDayRow>,
          ),
          PrayerDayRow,
          PrefetchHooks Function()
        > {
  $$PrayerDaysTableTableManager(_$AppDatabase db, $PrayerDaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrayerDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrayerDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrayerDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> date = const Value.absent(),
                Value<String> locationKey = const Value.absent(),
                Value<int> fajr = const Value.absent(),
                Value<int> sunrise = const Value.absent(),
                Value<int> dhuhr = const Value.absent(),
                Value<int> asr = const Value.absent(),
                Value<int> maghrib = const Value.absent(),
                Value<int> isha = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> computedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrayerDaysCompanion(
                date: date,
                locationKey: locationKey,
                fajr: fajr,
                sunrise: sunrise,
                dhuhr: dhuhr,
                asr: asr,
                maghrib: maghrib,
                isha: isha,
                source: source,
                computedAt: computedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String date,
                required String locationKey,
                required int fajr,
                required int sunrise,
                required int dhuhr,
                required int asr,
                required int maghrib,
                required int isha,
                required String source,
                required int computedAt,
                Value<int> rowid = const Value.absent(),
              }) => PrayerDaysCompanion.insert(
                date: date,
                locationKey: locationKey,
                fajr: fajr,
                sunrise: sunrise,
                dhuhr: dhuhr,
                asr: asr,
                maghrib: maghrib,
                isha: isha,
                source: source,
                computedAt: computedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PrayerDaysTable, PrayerDayRow>(table),
                  BaseReferences<_$AppDatabase, $PrayerDaysTable, PrayerDayRow>(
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

typedef $$PrayerDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PrayerDaysTable,
      PrayerDayRow,
      $$PrayerDaysTableFilterComposer,
      $$PrayerDaysTableOrderingComposer,
      $$PrayerDaysTableAnnotationComposer,
      $$PrayerDaysTableCreateCompanionBuilder,
      $$PrayerDaysTableUpdateCompanionBuilder,
      (
        PrayerDayRow,
        BaseReferences<_$AppDatabase, $PrayerDaysTable, PrayerDayRow>,
      ),
      PrayerDayRow,
      PrefetchHooks Function()
    >;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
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

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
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

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          SettingRow,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (
            SettingRow,
            BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>,
          ),
          SettingRow,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, SettingRow>(table),
                  BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>(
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

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      SettingRow,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (SettingRow, BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>),
      SettingRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AthanSoundsTableTableManager get athanSounds =>
      $$AthanSoundsTableTableManager(_db, _db.athanSounds);
  $$AlertSoundsTableTableManager get alertSounds =>
      $$AlertSoundsTableTableManager(_db, _db.alertSounds);
  $$CustomAlertsTableTableManager get customAlerts =>
      $$CustomAlertsTableTableManager(_db, _db.customAlerts);
  $$PrayerDaysTableTableManager get prayerDays =>
      $$PrayerDaysTableTableManager(_db, _db.prayerDays);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}

mixin _$AthanSoundsDaoMixin on DatabaseAccessor<AppDatabase> {
  $AthanSoundsTable get athanSounds => attachedDatabase.athanSounds;
  AthanSoundsDaoManager get managers => AthanSoundsDaoManager(this);
}

class AthanSoundsDaoManager {
  final _$AthanSoundsDaoMixin _db;
  AthanSoundsDaoManager(this._db);
  $$AthanSoundsTableTableManager get athanSounds =>
      $$AthanSoundsTableTableManager(_db.attachedDatabase, _db.athanSounds);
}

mixin _$AlertSoundsDaoMixin on DatabaseAccessor<AppDatabase> {
  $AlertSoundsTable get alertSounds => attachedDatabase.alertSounds;
  $CustomAlertsTable get customAlerts => attachedDatabase.customAlerts;
  AlertSoundsDaoManager get managers => AlertSoundsDaoManager(this);
}

class AlertSoundsDaoManager {
  final _$AlertSoundsDaoMixin _db;
  AlertSoundsDaoManager(this._db);
  $$AlertSoundsTableTableManager get alertSounds =>
      $$AlertSoundsTableTableManager(_db.attachedDatabase, _db.alertSounds);
  $$CustomAlertsTableTableManager get customAlerts =>
      $$CustomAlertsTableTableManager(_db.attachedDatabase, _db.customAlerts);
}

mixin _$CustomAlertsDaoMixin on DatabaseAccessor<AppDatabase> {
  $AlertSoundsTable get alertSounds => attachedDatabase.alertSounds;
  $CustomAlertsTable get customAlerts => attachedDatabase.customAlerts;
  CustomAlertsDaoManager get managers => CustomAlertsDaoManager(this);
}

class CustomAlertsDaoManager {
  final _$CustomAlertsDaoMixin _db;
  CustomAlertsDaoManager(this._db);
  $$AlertSoundsTableTableManager get alertSounds =>
      $$AlertSoundsTableTableManager(_db.attachedDatabase, _db.alertSounds);
  $$CustomAlertsTableTableManager get customAlerts =>
      $$CustomAlertsTableTableManager(_db.attachedDatabase, _db.customAlerts);
}

mixin _$PrayerDaysDaoMixin on DatabaseAccessor<AppDatabase> {
  $PrayerDaysTable get prayerDays => attachedDatabase.prayerDays;
  PrayerDaysDaoManager get managers => PrayerDaysDaoManager(this);
}

class PrayerDaysDaoManager {
  final _$PrayerDaysDaoMixin _db;
  PrayerDaysDaoManager(this._db);
  $$PrayerDaysTableTableManager get prayerDays =>
      $$PrayerDaysTableTableManager(_db.attachedDatabase, _db.prayerDays);
}

mixin _$SettingsDaoMixin on DatabaseAccessor<AppDatabase> {
  $SettingsTable get settings => attachedDatabase.settings;
  SettingsDaoManager get managers => SettingsDaoManager(this);
}

class SettingsDaoManager {
  final _$SettingsDaoMixin _db;
  SettingsDaoManager(this._db);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db.attachedDatabase, _db.settings);
}
