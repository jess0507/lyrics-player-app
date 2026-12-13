// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TracksTable extends Tracks with TableInfo<$TracksTable, TrackEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TracksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<String> trackId = GeneratedColumn<String>(
    'track_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _modifiedMsMeta = const VerificationMeta(
    'modifiedMs',
  );
  @override
  late final GeneratedColumn<int> modifiedMs = GeneratedColumn<int>(
    'modified_ms',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _artistMeta = const VerificationMeta('artist');
  @override
  late final GeneratedColumn<String> artist = GeneratedColumn<String>(
    'artist',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _albumMeta = const VerificationMeta('album');
  @override
  late final GeneratedColumn<String> album = GeneratedColumn<String>(
    'album',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _albumIdMeta = const VerificationMeta(
    'albumId',
  );
  @override
  late final GeneratedColumn<int> albumId = GeneratedColumn<int>(
    'album_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  static const VerificationMeta _coverImagePathMeta = const VerificationMeta(
    'coverImagePath',
  );
  @override
  late final GeneratedColumn<String> coverImagePath = GeneratedColumn<String>(
    'cover_image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coverColorValueMeta = const VerificationMeta(
    'coverColorValue',
  );
  @override
  late final GeneratedColumn<int> coverColorValue = GeneratedColumn<int>(
    'cover_color_value',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lyricsSha256Meta = const VerificationMeta(
    'lyricsSha256',
  );
  @override
  late final GeneratedColumn<String> lyricsSha256 = GeneratedColumn<String>(
    'lyrics_sha256',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> addedAt =
      GeneratedColumn<int>(
        'added_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($TracksTable.$converteraddedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($TracksTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    path,
    trackId,
    sizeBytes,
    modifiedMs,
    title,
    artist,
    album,
    albumId,
    durationMs,
    coverImagePath,
    coverColorValue,
    lyricsSha256,
    addedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tracks';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrackEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('modified_ms')) {
      context.handle(
        _modifiedMsMeta,
        modifiedMs.isAcceptableOrUnknown(data['modified_ms']!, _modifiedMsMeta),
      );
    } else if (isInserting) {
      context.missing(_modifiedMsMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('artist')) {
      context.handle(
        _artistMeta,
        artist.isAcceptableOrUnknown(data['artist']!, _artistMeta),
      );
    }
    if (data.containsKey('album')) {
      context.handle(
        _albumMeta,
        album.isAcceptableOrUnknown(data['album']!, _albumMeta),
      );
    }
    if (data.containsKey('album_id')) {
      context.handle(
        _albumIdMeta,
        albumId.isAcceptableOrUnknown(data['album_id']!, _albumIdMeta),
      );
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('cover_image_path')) {
      context.handle(
        _coverImagePathMeta,
        coverImagePath.isAcceptableOrUnknown(
          data['cover_image_path']!,
          _coverImagePathMeta,
        ),
      );
    }
    if (data.containsKey('cover_color_value')) {
      context.handle(
        _coverColorValueMeta,
        coverColorValue.isAcceptableOrUnknown(
          data['cover_color_value']!,
          _coverColorValueMeta,
        ),
      );
    }
    if (data.containsKey('lyrics_sha256')) {
      context.handle(
        _lyricsSha256Meta,
        lyricsSha256.isAcceptableOrUnknown(
          data['lyrics_sha256']!,
          _lyricsSha256Meta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrackEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrackEntity.fromRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_id'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      modifiedMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}modified_ms'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      artist: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artist'],
      ),
      album: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}album'],
      ),
      albumId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}album_id'],
      ),
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      ),
      coverImagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_image_path'],
      ),
      coverColorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cover_color_value'],
      ),
      lyricsSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lyrics_sha256'],
      ),
      addedAt: $TracksTable.$converteraddedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}added_at'],
        )!,
      ),
      updatedAt: $TracksTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $TracksTable createAlias(String alias) {
    return $TracksTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converteraddedAt =
      const EpochMicrosConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const EpochMicrosConverter();
}

class TracksCompanion extends UpdateCompanion<TrackEntity> {
  final Value<int> id;
  final Value<String> path;
  final Value<String> trackId;
  final Value<int> sizeBytes;
  final Value<int> modifiedMs;
  final Value<String?> title;
  final Value<String?> artist;
  final Value<String?> album;
  final Value<int?> albumId;
  final Value<int?> durationMs;
  final Value<String?> coverImagePath;
  final Value<int?> coverColorValue;
  final Value<String?> lyricsSha256;
  final Value<DateTime> addedAt;
  final Value<DateTime> updatedAt;
  const TracksCompanion({
    this.id = const Value.absent(),
    this.path = const Value.absent(),
    this.trackId = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.modifiedMs = const Value.absent(),
    this.title = const Value.absent(),
    this.artist = const Value.absent(),
    this.album = const Value.absent(),
    this.albumId = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.coverImagePath = const Value.absent(),
    this.coverColorValue = const Value.absent(),
    this.lyricsSha256 = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  TracksCompanion.insert({
    this.id = const Value.absent(),
    required String path,
    required String trackId,
    required int sizeBytes,
    required int modifiedMs,
    this.title = const Value.absent(),
    this.artist = const Value.absent(),
    this.album = const Value.absent(),
    this.albumId = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.coverImagePath = const Value.absent(),
    this.coverColorValue = const Value.absent(),
    this.lyricsSha256 = const Value.absent(),
    required DateTime addedAt,
    required DateTime updatedAt,
  }) : path = Value(path),
       trackId = Value(trackId),
       sizeBytes = Value(sizeBytes),
       modifiedMs = Value(modifiedMs),
       addedAt = Value(addedAt),
       updatedAt = Value(updatedAt);
  static Insertable<TrackEntity> custom({
    Expression<int>? id,
    Expression<String>? path,
    Expression<String>? trackId,
    Expression<int>? sizeBytes,
    Expression<int>? modifiedMs,
    Expression<String>? title,
    Expression<String>? artist,
    Expression<String>? album,
    Expression<int>? albumId,
    Expression<int>? durationMs,
    Expression<String>? coverImagePath,
    Expression<int>? coverColorValue,
    Expression<String>? lyricsSha256,
    Expression<int>? addedAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (path != null) 'path': path,
      if (trackId != null) 'track_id': trackId,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (modifiedMs != null) 'modified_ms': modifiedMs,
      if (title != null) 'title': title,
      if (artist != null) 'artist': artist,
      if (album != null) 'album': album,
      if (albumId != null) 'album_id': albumId,
      if (durationMs != null) 'duration_ms': durationMs,
      if (coverImagePath != null) 'cover_image_path': coverImagePath,
      if (coverColorValue != null) 'cover_color_value': coverColorValue,
      if (lyricsSha256 != null) 'lyrics_sha256': lyricsSha256,
      if (addedAt != null) 'added_at': addedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  TracksCompanion copyWith({
    Value<int>? id,
    Value<String>? path,
    Value<String>? trackId,
    Value<int>? sizeBytes,
    Value<int>? modifiedMs,
    Value<String?>? title,
    Value<String?>? artist,
    Value<String?>? album,
    Value<int?>? albumId,
    Value<int?>? durationMs,
    Value<String?>? coverImagePath,
    Value<int?>? coverColorValue,
    Value<String?>? lyricsSha256,
    Value<DateTime>? addedAt,
    Value<DateTime>? updatedAt,
  }) {
    return TracksCompanion(
      id: id ?? this.id,
      path: path ?? this.path,
      trackId: trackId ?? this.trackId,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      modifiedMs: modifiedMs ?? this.modifiedMs,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      album: album ?? this.album,
      albumId: albumId ?? this.albumId,
      durationMs: durationMs ?? this.durationMs,
      coverImagePath: coverImagePath ?? this.coverImagePath,
      coverColorValue: coverColorValue ?? this.coverColorValue,
      lyricsSha256: lyricsSha256 ?? this.lyricsSha256,
      addedAt: addedAt ?? this.addedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (trackId.present) {
      map['track_id'] = Variable<String>(trackId.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (modifiedMs.present) {
      map['modified_ms'] = Variable<int>(modifiedMs.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (artist.present) {
      map['artist'] = Variable<String>(artist.value);
    }
    if (album.present) {
      map['album'] = Variable<String>(album.value);
    }
    if (albumId.present) {
      map['album_id'] = Variable<int>(albumId.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (coverImagePath.present) {
      map['cover_image_path'] = Variable<String>(coverImagePath.value);
    }
    if (coverColorValue.present) {
      map['cover_color_value'] = Variable<int>(coverColorValue.value);
    }
    if (lyricsSha256.present) {
      map['lyrics_sha256'] = Variable<String>(lyricsSha256.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<int>(
        $TracksTable.$converteraddedAt.toSql(addedAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $TracksTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TracksCompanion(')
          ..write('id: $id, ')
          ..write('path: $path, ')
          ..write('trackId: $trackId, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('modifiedMs: $modifiedMs, ')
          ..write('title: $title, ')
          ..write('artist: $artist, ')
          ..write('album: $album, ')
          ..write('albumId: $albumId, ')
          ..write('durationMs: $durationMs, ')
          ..write('coverImagePath: $coverImagePath, ')
          ..write('coverColorValue: $coverColorValue, ')
          ..write('lyricsSha256: $lyricsSha256, ')
          ..write('addedAt: $addedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TrackLyricsTable extends TrackLyrics
    with TableInfo<$TrackLyricsTable, LyricsEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrackLyricsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<String> trackId = GeneratedColumn<String>(
    'track_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
  @override
  late final GeneratedColumnWithTypeConverter<LyricsFormat, int> format =
      GeneratedColumn<int>(
        'format',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<LyricsFormat>($TrackLyricsTable.$converterformat);
  @override
  late final GeneratedColumnWithTypeConverter<LyricsSource, int> source =
      GeneratedColumn<int>(
        'source',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<LyricsSource>($TrackLyricsTable.$convertersource);
  @override
  late final GeneratedColumnWithTypeConverter<LyricsKind, int> kind =
      GeneratedColumn<int>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<LyricsKind>($TrackLyricsTable.$converterkind);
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
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
    'job_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> addedAt =
      GeneratedColumn<int>(
        'added_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($TrackLyricsTable.$converteraddedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    trackId,
    title,
    format,
    source,
    kind,
    content,
    jobId,
    addedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lyrics';
  @override
  VerificationContext validateIntegrity(
    Insertable<LyricsEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('job_id')) {
      context.handle(
        _jobIdMeta,
        jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LyricsEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LyricsEntity.fromRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      format: $TrackLyricsTable.$converterformat.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}format'],
        )!,
      ),
      source: $TrackLyricsTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}source'],
        )!,
      ),
      kind: $TrackLyricsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}kind'],
        )!,
      ),
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      jobId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_id'],
      ),
      addedAt: $TrackLyricsTable.$converteraddedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}added_at'],
        )!,
      ),
    );
  }

  @override
  $TrackLyricsTable createAlias(String alias) {
    return $TrackLyricsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<LyricsFormat, int, int> $converterformat =
      const EnumIndexConverter<LyricsFormat>(LyricsFormat.values);
  static JsonTypeConverter2<LyricsSource, int, int> $convertersource =
      const EnumIndexConverter<LyricsSource>(LyricsSource.values);
  static JsonTypeConverter2<LyricsKind, int, int> $converterkind =
      const EnumIndexConverter<LyricsKind>(LyricsKind.values);
  static TypeConverter<DateTime, int> $converteraddedAt =
      const EpochMicrosConverter();
}

class TrackLyricsCompanion extends UpdateCompanion<LyricsEntity> {
  final Value<int> id;
  final Value<String> trackId;
  final Value<String> title;
  final Value<LyricsFormat> format;
  final Value<LyricsSource> source;
  final Value<LyricsKind> kind;
  final Value<String> content;
  final Value<String?> jobId;
  final Value<DateTime> addedAt;
  const TrackLyricsCompanion({
    this.id = const Value.absent(),
    this.trackId = const Value.absent(),
    this.title = const Value.absent(),
    this.format = const Value.absent(),
    this.source = const Value.absent(),
    this.kind = const Value.absent(),
    this.content = const Value.absent(),
    this.jobId = const Value.absent(),
    this.addedAt = const Value.absent(),
  });
  TrackLyricsCompanion.insert({
    this.id = const Value.absent(),
    required String trackId,
    required String title,
    required LyricsFormat format,
    required LyricsSource source,
    required LyricsKind kind,
    required String content,
    this.jobId = const Value.absent(),
    required DateTime addedAt,
  }) : trackId = Value(trackId),
       title = Value(title),
       format = Value(format),
       source = Value(source),
       kind = Value(kind),
       content = Value(content),
       addedAt = Value(addedAt);
  static Insertable<LyricsEntity> custom({
    Expression<int>? id,
    Expression<String>? trackId,
    Expression<String>? title,
    Expression<int>? format,
    Expression<int>? source,
    Expression<int>? kind,
    Expression<String>? content,
    Expression<String>? jobId,
    Expression<int>? addedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (trackId != null) 'track_id': trackId,
      if (title != null) 'title': title,
      if (format != null) 'format': format,
      if (source != null) 'source': source,
      if (kind != null) 'kind': kind,
      if (content != null) 'content': content,
      if (jobId != null) 'job_id': jobId,
      if (addedAt != null) 'added_at': addedAt,
    });
  }

  TrackLyricsCompanion copyWith({
    Value<int>? id,
    Value<String>? trackId,
    Value<String>? title,
    Value<LyricsFormat>? format,
    Value<LyricsSource>? source,
    Value<LyricsKind>? kind,
    Value<String>? content,
    Value<String?>? jobId,
    Value<DateTime>? addedAt,
  }) {
    return TrackLyricsCompanion(
      id: id ?? this.id,
      trackId: trackId ?? this.trackId,
      title: title ?? this.title,
      format: format ?? this.format,
      source: source ?? this.source,
      kind: kind ?? this.kind,
      content: content ?? this.content,
      jobId: jobId ?? this.jobId,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (trackId.present) {
      map['track_id'] = Variable<String>(trackId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (format.present) {
      map['format'] = Variable<int>(
        $TrackLyricsTable.$converterformat.toSql(format.value),
      );
    }
    if (source.present) {
      map['source'] = Variable<int>(
        $TrackLyricsTable.$convertersource.toSql(source.value),
      );
    }
    if (kind.present) {
      map['kind'] = Variable<int>(
        $TrackLyricsTable.$converterkind.toSql(kind.value),
      );
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<int>(
        $TrackLyricsTable.$converteraddedAt.toSql(addedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrackLyricsCompanion(')
          ..write('id: $id, ')
          ..write('trackId: $trackId, ')
          ..write('title: $title, ')
          ..write('format: $format, ')
          ..write('source: $source, ')
          ..write('kind: $kind, ')
          ..write('content: $content, ')
          ..write('jobId: $jobId, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }
}

class $PlaylistsTable extends Playlists
    with TableInfo<$PlaylistsTable, PlaylistEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaylistsTable(this.attachedDatabase, [this._alias]);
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
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> trackIds =
      GeneratedColumn<String>(
        'track_ids',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($PlaylistsTable.$convertertrackIds);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PlaylistsTable.$convertercreatedAt);
  static const VerificationMeta _isFavoritesMeta = const VerificationMeta(
    'isFavorites',
  );
  @override
  late final GeneratedColumn<bool> isFavorites = GeneratedColumn<bool>(
    'is_favorites',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorites" IN (0, 1))',
    ),
  );
  static const VerificationMeta _isRecentlyPlayedMeta = const VerificationMeta(
    'isRecentlyPlayed',
  );
  @override
  late final GeneratedColumn<bool> isRecentlyPlayed = GeneratedColumn<bool>(
    'is_recently_played',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_recently_played" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<RecentlyPlayedEntry>, String>
  recentlyPlayed =
      GeneratedColumn<String>(
        'recently_played',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<RecentlyPlayedEntry>>(
        $PlaylistsTable.$converterrecentlyPlayed,
      );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, int> lastPlayedAt =
      GeneratedColumn<int>(
        'last_played_at',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($PlaylistsTable.$converterlastPlayedAtn);
  static const VerificationMeta _sortFieldMeta = const VerificationMeta(
    'sortField',
  );
  @override
  late final GeneratedColumn<String> sortField = GeneratedColumn<String>(
    'sort_field',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortDescendingMeta = const VerificationMeta(
    'sortDescending',
  );
  @override
  late final GeneratedColumn<bool> sortDescending = GeneratedColumn<bool>(
    'sort_descending',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sort_descending" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    trackIds,
    createdAt,
    isFavorites,
    isRecentlyPlayed,
    recentlyPlayed,
    lastPlayedAt,
    sortField,
    sortDescending,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playlists';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlaylistEntity> instance, {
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
    if (data.containsKey('is_favorites')) {
      context.handle(
        _isFavoritesMeta,
        isFavorites.isAcceptableOrUnknown(
          data['is_favorites']!,
          _isFavoritesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isFavoritesMeta);
    }
    if (data.containsKey('is_recently_played')) {
      context.handle(
        _isRecentlyPlayedMeta,
        isRecentlyPlayed.isAcceptableOrUnknown(
          data['is_recently_played']!,
          _isRecentlyPlayedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isRecentlyPlayedMeta);
    }
    if (data.containsKey('sort_field')) {
      context.handle(
        _sortFieldMeta,
        sortField.isAcceptableOrUnknown(data['sort_field']!, _sortFieldMeta),
      );
    }
    if (data.containsKey('sort_descending')) {
      context.handle(
        _sortDescendingMeta,
        sortDescending.isAcceptableOrUnknown(
          data['sort_descending']!,
          _sortDescendingMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlaylistEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaylistEntity.fromRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      trackIds: $PlaylistsTable.$convertertrackIds.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}track_ids'],
        )!,
      ),
      createdAt: $PlaylistsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      isFavorites: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorites'],
      )!,
      isRecentlyPlayed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_recently_played'],
      )!,
      recentlyPlayed: $PlaylistsTable.$converterrecentlyPlayed.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}recently_played'],
        )!,
      ),
      lastPlayedAt: $PlaylistsTable.$converterlastPlayedAtn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}last_played_at'],
        ),
      ),
      sortField: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sort_field'],
      ),
      sortDescending: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sort_descending'],
      ),
    );
  }

  @override
  $PlaylistsTable createAlias(String alias) {
    return $PlaylistsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $convertertrackIds =
      const StringListConverter();
  static TypeConverter<DateTime, int> $convertercreatedAt =
      const EpochMicrosConverter();
  static TypeConverter<List<RecentlyPlayedEntry>, String>
  $converterrecentlyPlayed = const RecentlyPlayedListConverter();
  static TypeConverter<DateTime, int> $converterlastPlayedAt =
      const EpochMicrosConverter();
  static TypeConverter<DateTime?, int?> $converterlastPlayedAtn =
      NullAwareTypeConverter.wrap($converterlastPlayedAt);
}

class PlaylistsCompanion extends UpdateCompanion<PlaylistEntity> {
  final Value<int> id;
  final Value<String> name;
  final Value<List<String>> trackIds;
  final Value<DateTime> createdAt;
  final Value<bool> isFavorites;
  final Value<bool> isRecentlyPlayed;
  final Value<List<RecentlyPlayedEntry>> recentlyPlayed;
  final Value<DateTime?> lastPlayedAt;
  final Value<String?> sortField;
  final Value<bool?> sortDescending;
  const PlaylistsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.trackIds = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.isFavorites = const Value.absent(),
    this.isRecentlyPlayed = const Value.absent(),
    this.recentlyPlayed = const Value.absent(),
    this.lastPlayedAt = const Value.absent(),
    this.sortField = const Value.absent(),
    this.sortDescending = const Value.absent(),
  });
  PlaylistsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required List<String> trackIds,
    required DateTime createdAt,
    required bool isFavorites,
    required bool isRecentlyPlayed,
    required List<RecentlyPlayedEntry> recentlyPlayed,
    this.lastPlayedAt = const Value.absent(),
    this.sortField = const Value.absent(),
    this.sortDescending = const Value.absent(),
  }) : name = Value(name),
       trackIds = Value(trackIds),
       createdAt = Value(createdAt),
       isFavorites = Value(isFavorites),
       isRecentlyPlayed = Value(isRecentlyPlayed),
       recentlyPlayed = Value(recentlyPlayed);
  static Insertable<PlaylistEntity> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? trackIds,
    Expression<int>? createdAt,
    Expression<bool>? isFavorites,
    Expression<bool>? isRecentlyPlayed,
    Expression<String>? recentlyPlayed,
    Expression<int>? lastPlayedAt,
    Expression<String>? sortField,
    Expression<bool>? sortDescending,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (trackIds != null) 'track_ids': trackIds,
      if (createdAt != null) 'created_at': createdAt,
      if (isFavorites != null) 'is_favorites': isFavorites,
      if (isRecentlyPlayed != null) 'is_recently_played': isRecentlyPlayed,
      if (recentlyPlayed != null) 'recently_played': recentlyPlayed,
      if (lastPlayedAt != null) 'last_played_at': lastPlayedAt,
      if (sortField != null) 'sort_field': sortField,
      if (sortDescending != null) 'sort_descending': sortDescending,
    });
  }

  PlaylistsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<List<String>>? trackIds,
    Value<DateTime>? createdAt,
    Value<bool>? isFavorites,
    Value<bool>? isRecentlyPlayed,
    Value<List<RecentlyPlayedEntry>>? recentlyPlayed,
    Value<DateTime?>? lastPlayedAt,
    Value<String?>? sortField,
    Value<bool?>? sortDescending,
  }) {
    return PlaylistsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      trackIds: trackIds ?? this.trackIds,
      createdAt: createdAt ?? this.createdAt,
      isFavorites: isFavorites ?? this.isFavorites,
      isRecentlyPlayed: isRecentlyPlayed ?? this.isRecentlyPlayed,
      recentlyPlayed: recentlyPlayed ?? this.recentlyPlayed,
      lastPlayedAt: lastPlayedAt ?? this.lastPlayedAt,
      sortField: sortField ?? this.sortField,
      sortDescending: sortDescending ?? this.sortDescending,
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
    if (trackIds.present) {
      map['track_ids'] = Variable<String>(
        $PlaylistsTable.$convertertrackIds.toSql(trackIds.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $PlaylistsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (isFavorites.present) {
      map['is_favorites'] = Variable<bool>(isFavorites.value);
    }
    if (isRecentlyPlayed.present) {
      map['is_recently_played'] = Variable<bool>(isRecentlyPlayed.value);
    }
    if (recentlyPlayed.present) {
      map['recently_played'] = Variable<String>(
        $PlaylistsTable.$converterrecentlyPlayed.toSql(recentlyPlayed.value),
      );
    }
    if (lastPlayedAt.present) {
      map['last_played_at'] = Variable<int>(
        $PlaylistsTable.$converterlastPlayedAtn.toSql(lastPlayedAt.value),
      );
    }
    if (sortField.present) {
      map['sort_field'] = Variable<String>(sortField.value);
    }
    if (sortDescending.present) {
      map['sort_descending'] = Variable<bool>(sortDescending.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('trackIds: $trackIds, ')
          ..write('createdAt: $createdAt, ')
          ..write('isFavorites: $isFavorites, ')
          ..write('isRecentlyPlayed: $isRecentlyPlayed, ')
          ..write('recentlyPlayed: $recentlyPlayed, ')
          ..write('lastPlayedAt: $lastPlayedAt, ')
          ..write('sortField: $sortField, ')
          ..write('sortDescending: $sortDescending')
          ..write(')'))
        .toString();
  }
}

class $BookmarksTable extends Bookmarks
    with TableInfo<$BookmarksTable, BookmarkEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BookmarksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<String> trackId = GeneratedColumn<String>(
    'track_id',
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
  static const VerificationMeta _positionMsMeta = const VerificationMeta(
    'positionMs',
  );
  @override
  late final GeneratedColumn<int> positionMs = GeneratedColumn<int>(
    'position_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($BookmarksTable.$convertercreatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uuid,
    trackId,
    title,
    positionMs,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bookmarks';
  @override
  VerificationContext validateIntegrity(
    Insertable<BookmarkEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('position_ms')) {
      context.handle(
        _positionMsMeta,
        positionMs.isAcceptableOrUnknown(data['position_ms']!, _positionMsMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMsMeta);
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
  BookmarkEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BookmarkEntity.fromRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      positionMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position_ms'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: $BookmarksTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
    );
  }

  @override
  $BookmarksTable createAlias(String alias) {
    return $BookmarksTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $convertercreatedAt =
      const EpochMicrosConverter();
}

class BookmarksCompanion extends UpdateCompanion<BookmarkEntity> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<String> trackId;
  final Value<String> title;
  final Value<int> positionMs;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  const BookmarksCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.trackId = const Value.absent(),
    this.title = const Value.absent(),
    this.positionMs = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BookmarksCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required String trackId,
    required String title,
    required int positionMs,
    this.note = const Value.absent(),
    required DateTime createdAt,
  }) : uuid = Value(uuid),
       trackId = Value(trackId),
       title = Value(title),
       positionMs = Value(positionMs),
       createdAt = Value(createdAt);
  static Insertable<BookmarkEntity> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<String>? trackId,
    Expression<String>? title,
    Expression<int>? positionMs,
    Expression<String>? note,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (trackId != null) 'track_id': trackId,
      if (title != null) 'title': title,
      if (positionMs != null) 'position_ms': positionMs,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BookmarksCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<String>? trackId,
    Value<String>? title,
    Value<int>? positionMs,
    Value<String?>? note,
    Value<DateTime>? createdAt,
  }) {
    return BookmarksCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      trackId: trackId ?? this.trackId,
      title: title ?? this.title,
      positionMs: positionMs ?? this.positionMs,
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
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (trackId.present) {
      map['track_id'] = Variable<String>(trackId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (positionMs.present) {
      map['position_ms'] = Variable<int>(positionMs.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $BookmarksTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BookmarksCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('trackId: $trackId, ')
          ..write('title: $title, ')
          ..write('positionMs: $positionMs, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $DailyTrackStatsTable extends DailyTrackStats
    with TableInfo<$DailyTrackStatsTable, DailyTrackStatEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyTrackStatsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<String> trackId = GeneratedColumn<String>(
    'track_id',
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
  static const VerificationMeta _playCountMeta = const VerificationMeta(
    'playCount',
  );
  @override
  late final GeneratedColumn<int> playCount = GeneratedColumn<int>(
    'play_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _listenMsMeta = const VerificationMeta(
    'listenMs',
  );
  @override
  late final GeneratedColumn<int> listenMs = GeneratedColumn<int>(
    'listen_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    day,
    trackId,
    title,
    playCount,
    listenMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_track_stats';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyTrackStatEntity> instance, {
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
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('play_count')) {
      context.handle(
        _playCountMeta,
        playCount.isAcceptableOrUnknown(data['play_count']!, _playCountMeta),
      );
    } else if (isInserting) {
      context.missing(_playCountMeta);
    }
    if (data.containsKey('listen_ms')) {
      context.handle(
        _listenMsMeta,
        listenMs.isAcceptableOrUnknown(data['listen_ms']!, _listenMsMeta),
      );
    } else if (isInserting) {
      context.missing(_listenMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {day, trackId},
  ];
  @override
  DailyTrackStatEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyTrackStatEntity.fromRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      playCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}play_count'],
      )!,
      listenMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listen_ms'],
      )!,
    );
  }

  @override
  $DailyTrackStatsTable createAlias(String alias) {
    return $DailyTrackStatsTable(attachedDatabase, alias);
  }
}

class DailyTrackStatsCompanion extends UpdateCompanion<DailyTrackStatEntity> {
  final Value<int> id;
  final Value<String> day;
  final Value<String> trackId;
  final Value<String> title;
  final Value<int> playCount;
  final Value<int> listenMs;
  const DailyTrackStatsCompanion({
    this.id = const Value.absent(),
    this.day = const Value.absent(),
    this.trackId = const Value.absent(),
    this.title = const Value.absent(),
    this.playCount = const Value.absent(),
    this.listenMs = const Value.absent(),
  });
  DailyTrackStatsCompanion.insert({
    this.id = const Value.absent(),
    required String day,
    required String trackId,
    required String title,
    required int playCount,
    required int listenMs,
  }) : day = Value(day),
       trackId = Value(trackId),
       title = Value(title),
       playCount = Value(playCount),
       listenMs = Value(listenMs);
  static Insertable<DailyTrackStatEntity> custom({
    Expression<int>? id,
    Expression<String>? day,
    Expression<String>? trackId,
    Expression<String>? title,
    Expression<int>? playCount,
    Expression<int>? listenMs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (day != null) 'day': day,
      if (trackId != null) 'track_id': trackId,
      if (title != null) 'title': title,
      if (playCount != null) 'play_count': playCount,
      if (listenMs != null) 'listen_ms': listenMs,
    });
  }

  DailyTrackStatsCompanion copyWith({
    Value<int>? id,
    Value<String>? day,
    Value<String>? trackId,
    Value<String>? title,
    Value<int>? playCount,
    Value<int>? listenMs,
  }) {
    return DailyTrackStatsCompanion(
      id: id ?? this.id,
      day: day ?? this.day,
      trackId: trackId ?? this.trackId,
      title: title ?? this.title,
      playCount: playCount ?? this.playCount,
      listenMs: listenMs ?? this.listenMs,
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
    if (trackId.present) {
      map['track_id'] = Variable<String>(trackId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (playCount.present) {
      map['play_count'] = Variable<int>(playCount.value);
    }
    if (listenMs.present) {
      map['listen_ms'] = Variable<int>(listenMs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyTrackStatsCompanion(')
          ..write('id: $id, ')
          ..write('day: $day, ')
          ..write('trackId: $trackId, ')
          ..write('title: $title, ')
          ..write('playCount: $playCount, ')
          ..write('listenMs: $listenMs')
          ..write(')'))
        .toString();
  }
}

class $PeriodStatsTable extends PeriodStats
    with TableInfo<$PeriodStatsTable, PeriodStatEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeriodStatsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _periodMeta = const VerificationMeta('period');
  @override
  late final GeneratedColumn<String> period = GeneratedColumn<String>(
    'period',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _playCountMeta = const VerificationMeta(
    'playCount',
  );
  @override
  late final GeneratedColumn<int> playCount = GeneratedColumn<int>(
    'play_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _listenMsMeta = const VerificationMeta(
    'listenMs',
  );
  @override
  late final GeneratedColumn<int> listenMs = GeneratedColumn<int>(
    'listen_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, period, playCount, listenMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'period_stats';
  @override
  VerificationContext validateIntegrity(
    Insertable<PeriodStatEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('period')) {
      context.handle(
        _periodMeta,
        period.isAcceptableOrUnknown(data['period']!, _periodMeta),
      );
    } else if (isInserting) {
      context.missing(_periodMeta);
    }
    if (data.containsKey('play_count')) {
      context.handle(
        _playCountMeta,
        playCount.isAcceptableOrUnknown(data['play_count']!, _playCountMeta),
      );
    } else if (isInserting) {
      context.missing(_playCountMeta);
    }
    if (data.containsKey('listen_ms')) {
      context.handle(
        _listenMsMeta,
        listenMs.isAcceptableOrUnknown(data['listen_ms']!, _listenMsMeta),
      );
    } else if (isInserting) {
      context.missing(_listenMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PeriodStatEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PeriodStatEntity.fromRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      period: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period'],
      )!,
      playCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}play_count'],
      )!,
      listenMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listen_ms'],
      )!,
    );
  }

  @override
  $PeriodStatsTable createAlias(String alias) {
    return $PeriodStatsTable(attachedDatabase, alias);
  }
}

class PeriodStatsCompanion extends UpdateCompanion<PeriodStatEntity> {
  final Value<int> id;
  final Value<String> period;
  final Value<int> playCount;
  final Value<int> listenMs;
  const PeriodStatsCompanion({
    this.id = const Value.absent(),
    this.period = const Value.absent(),
    this.playCount = const Value.absent(),
    this.listenMs = const Value.absent(),
  });
  PeriodStatsCompanion.insert({
    this.id = const Value.absent(),
    required String period,
    required int playCount,
    required int listenMs,
  }) : period = Value(period),
       playCount = Value(playCount),
       listenMs = Value(listenMs);
  static Insertable<PeriodStatEntity> custom({
    Expression<int>? id,
    Expression<String>? period,
    Expression<int>? playCount,
    Expression<int>? listenMs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (period != null) 'period': period,
      if (playCount != null) 'play_count': playCount,
      if (listenMs != null) 'listen_ms': listenMs,
    });
  }

  PeriodStatsCompanion copyWith({
    Value<int>? id,
    Value<String>? period,
    Value<int>? playCount,
    Value<int>? listenMs,
  }) {
    return PeriodStatsCompanion(
      id: id ?? this.id,
      period: period ?? this.period,
      playCount: playCount ?? this.playCount,
      listenMs: listenMs ?? this.listenMs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (period.present) {
      map['period'] = Variable<String>(period.value);
    }
    if (playCount.present) {
      map['play_count'] = Variable<int>(playCount.value);
    }
    if (listenMs.present) {
      map['listen_ms'] = Variable<int>(listenMs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeriodStatsCompanion(')
          ..write('id: $id, ')
          ..write('period: $period, ')
          ..write('playCount: $playCount, ')
          ..write('listenMs: $listenMs')
          ..write(')'))
        .toString();
  }
}

class $LegacyTrackCoversTable extends LegacyTrackCovers
    with TableInfo<$LegacyTrackCoversTable, LegacyTrackCover> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LegacyTrackCoversTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<String> trackId = GeneratedColumn<String>(
    'track_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, trackId, imagePath, colorValue];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'legacy_track_covers';
  @override
  VerificationContext validateIntegrity(
    Insertable<LegacyTrackCover> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    } else if (isInserting) {
      context.missing(_imagePathMeta);
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LegacyTrackCover map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LegacyTrackCover(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_id'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      )!,
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      ),
    );
  }

  @override
  $LegacyTrackCoversTable createAlias(String alias) {
    return $LegacyTrackCoversTable(attachedDatabase, alias);
  }
}

class LegacyTrackCover extends DataClass
    implements Insertable<LegacyTrackCover> {
  final int id;
  final String trackId;
  final String imagePath;
  final int? colorValue;
  const LegacyTrackCover({
    required this.id,
    required this.trackId,
    required this.imagePath,
    this.colorValue,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['track_id'] = Variable<String>(trackId);
    map['image_path'] = Variable<String>(imagePath);
    if (!nullToAbsent || colorValue != null) {
      map['color_value'] = Variable<int>(colorValue);
    }
    return map;
  }

  LegacyTrackCoversCompanion toCompanion(bool nullToAbsent) {
    return LegacyTrackCoversCompanion(
      id: Value(id),
      trackId: Value(trackId),
      imagePath: Value(imagePath),
      colorValue: colorValue == null && nullToAbsent
          ? const Value.absent()
          : Value(colorValue),
    );
  }

  factory LegacyTrackCover.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LegacyTrackCover(
      id: serializer.fromJson<int>(json['id']),
      trackId: serializer.fromJson<String>(json['trackId']),
      imagePath: serializer.fromJson<String>(json['imagePath']),
      colorValue: serializer.fromJson<int?>(json['colorValue']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'trackId': serializer.toJson<String>(trackId),
      'imagePath': serializer.toJson<String>(imagePath),
      'colorValue': serializer.toJson<int?>(colorValue),
    };
  }

  LegacyTrackCover copyWith({
    int? id,
    String? trackId,
    String? imagePath,
    Value<int?> colorValue = const Value.absent(),
  }) => LegacyTrackCover(
    id: id ?? this.id,
    trackId: trackId ?? this.trackId,
    imagePath: imagePath ?? this.imagePath,
    colorValue: colorValue.present ? colorValue.value : this.colorValue,
  );
  LegacyTrackCover copyWithCompanion(LegacyTrackCoversCompanion data) {
    return LegacyTrackCover(
      id: data.id.present ? data.id.value : this.id,
      trackId: data.trackId.present ? data.trackId.value : this.trackId,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LegacyTrackCover(')
          ..write('id: $id, ')
          ..write('trackId: $trackId, ')
          ..write('imagePath: $imagePath, ')
          ..write('colorValue: $colorValue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, trackId, imagePath, colorValue);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LegacyTrackCover &&
          other.id == this.id &&
          other.trackId == this.trackId &&
          other.imagePath == this.imagePath &&
          other.colorValue == this.colorValue);
}

class LegacyTrackCoversCompanion extends UpdateCompanion<LegacyTrackCover> {
  final Value<int> id;
  final Value<String> trackId;
  final Value<String> imagePath;
  final Value<int?> colorValue;
  const LegacyTrackCoversCompanion({
    this.id = const Value.absent(),
    this.trackId = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.colorValue = const Value.absent(),
  });
  LegacyTrackCoversCompanion.insert({
    this.id = const Value.absent(),
    required String trackId,
    required String imagePath,
    this.colorValue = const Value.absent(),
  }) : trackId = Value(trackId),
       imagePath = Value(imagePath);
  static Insertable<LegacyTrackCover> custom({
    Expression<int>? id,
    Expression<String>? trackId,
    Expression<String>? imagePath,
    Expression<int>? colorValue,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (trackId != null) 'track_id': trackId,
      if (imagePath != null) 'image_path': imagePath,
      if (colorValue != null) 'color_value': colorValue,
    });
  }

  LegacyTrackCoversCompanion copyWith({
    Value<int>? id,
    Value<String>? trackId,
    Value<String>? imagePath,
    Value<int?>? colorValue,
  }) {
    return LegacyTrackCoversCompanion(
      id: id ?? this.id,
      trackId: trackId ?? this.trackId,
      imagePath: imagePath ?? this.imagePath,
      colorValue: colorValue ?? this.colorValue,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (trackId.present) {
      map['track_id'] = Variable<String>(trackId.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LegacyTrackCoversCompanion(')
          ..write('id: $id, ')
          ..write('trackId: $trackId, ')
          ..write('imagePath: $imagePath, ')
          ..write('colorValue: $colorValue')
          ..write(')'))
        .toString();
  }
}

class $LegacyTrackFingerprintsTable extends LegacyTrackFingerprints
    with TableInfo<$LegacyTrackFingerprintsTable, LegacyTrackFingerprint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LegacyTrackFingerprintsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hashMeta = const VerificationMeta('hash');
  @override
  late final GeneratedColumn<String> hash = GeneratedColumn<String>(
    'hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, path, hash];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'legacy_track_fingerprints';
  @override
  VerificationContext validateIntegrity(
    Insertable<LegacyTrackFingerprint> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('hash')) {
      context.handle(
        _hashMeta,
        hash.isAcceptableOrUnknown(data['hash']!, _hashMeta),
      );
    } else if (isInserting) {
      context.missing(_hashMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LegacyTrackFingerprint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LegacyTrackFingerprint(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
      hash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hash'],
      )!,
    );
  }

  @override
  $LegacyTrackFingerprintsTable createAlias(String alias) {
    return $LegacyTrackFingerprintsTable(attachedDatabase, alias);
  }
}

class LegacyTrackFingerprint extends DataClass
    implements Insertable<LegacyTrackFingerprint> {
  final int id;
  final String path;
  final String hash;
  const LegacyTrackFingerprint({
    required this.id,
    required this.path,
    required this.hash,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['path'] = Variable<String>(path);
    map['hash'] = Variable<String>(hash);
    return map;
  }

  LegacyTrackFingerprintsCompanion toCompanion(bool nullToAbsent) {
    return LegacyTrackFingerprintsCompanion(
      id: Value(id),
      path: Value(path),
      hash: Value(hash),
    );
  }

  factory LegacyTrackFingerprint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LegacyTrackFingerprint(
      id: serializer.fromJson<int>(json['id']),
      path: serializer.fromJson<String>(json['path']),
      hash: serializer.fromJson<String>(json['hash']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'path': serializer.toJson<String>(path),
      'hash': serializer.toJson<String>(hash),
    };
  }

  LegacyTrackFingerprint copyWith({int? id, String? path, String? hash}) =>
      LegacyTrackFingerprint(
        id: id ?? this.id,
        path: path ?? this.path,
        hash: hash ?? this.hash,
      );
  LegacyTrackFingerprint copyWithCompanion(
    LegacyTrackFingerprintsCompanion data,
  ) {
    return LegacyTrackFingerprint(
      id: data.id.present ? data.id.value : this.id,
      path: data.path.present ? data.path.value : this.path,
      hash: data.hash.present ? data.hash.value : this.hash,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LegacyTrackFingerprint(')
          ..write('id: $id, ')
          ..write('path: $path, ')
          ..write('hash: $hash')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, path, hash);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LegacyTrackFingerprint &&
          other.id == this.id &&
          other.path == this.path &&
          other.hash == this.hash);
}

class LegacyTrackFingerprintsCompanion
    extends UpdateCompanion<LegacyTrackFingerprint> {
  final Value<int> id;
  final Value<String> path;
  final Value<String> hash;
  const LegacyTrackFingerprintsCompanion({
    this.id = const Value.absent(),
    this.path = const Value.absent(),
    this.hash = const Value.absent(),
  });
  LegacyTrackFingerprintsCompanion.insert({
    this.id = const Value.absent(),
    required String path,
    required String hash,
  }) : path = Value(path),
       hash = Value(hash);
  static Insertable<LegacyTrackFingerprint> custom({
    Expression<int>? id,
    Expression<String>? path,
    Expression<String>? hash,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (path != null) 'path': path,
      if (hash != null) 'hash': hash,
    });
  }

  LegacyTrackFingerprintsCompanion copyWith({
    Value<int>? id,
    Value<String>? path,
    Value<String>? hash,
  }) {
    return LegacyTrackFingerprintsCompanion(
      id: id ?? this.id,
      path: path ?? this.path,
      hash: hash ?? this.hash,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (hash.present) {
      map['hash'] = Variable<String>(hash.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LegacyTrackFingerprintsCompanion(')
          ..write('id: $id, ')
          ..write('path: $path, ')
          ..write('hash: $hash')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TracksTable tracks = $TracksTable(this);
  late final $TrackLyricsTable trackLyrics = $TrackLyricsTable(this);
  late final $PlaylistsTable playlists = $PlaylistsTable(this);
  late final $BookmarksTable bookmarks = $BookmarksTable(this);
  late final $DailyTrackStatsTable dailyTrackStats = $DailyTrackStatsTable(
    this,
  );
  late final $PeriodStatsTable periodStats = $PeriodStatsTable(this);
  late final $LegacyTrackCoversTable legacyTrackCovers =
      $LegacyTrackCoversTable(this);
  late final $LegacyTrackFingerprintsTable legacyTrackFingerprints =
      $LegacyTrackFingerprintsTable(this);
  late final Index tracksTrackId = Index(
    'tracks_track_id',
    'CREATE INDEX tracks_track_id ON tracks (track_id)',
  );
  late final Index bookmarksUuid = Index(
    'bookmarks_uuid',
    'CREATE INDEX bookmarks_uuid ON bookmarks (uuid)',
  );
  late final Index bookmarksTrackId = Index(
    'bookmarks_track_id',
    'CREATE INDEX bookmarks_track_id ON bookmarks (track_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    tracks,
    trackLyrics,
    playlists,
    bookmarks,
    dailyTrackStats,
    periodStats,
    legacyTrackCovers,
    legacyTrackFingerprints,
    tracksTrackId,
    bookmarksUuid,
    bookmarksTrackId,
  ];
}

typedef $$TracksTableCreateCompanionBuilder =
    TracksCompanion Function({
      Value<int> id,
      required String path,
      required String trackId,
      required int sizeBytes,
      required int modifiedMs,
      Value<String?> title,
      Value<String?> artist,
      Value<String?> album,
      Value<int?> albumId,
      Value<int?> durationMs,
      Value<String?> coverImagePath,
      Value<int?> coverColorValue,
      Value<String?> lyricsSha256,
      required DateTime addedAt,
      required DateTime updatedAt,
    });
typedef $$TracksTableUpdateCompanionBuilder =
    TracksCompanion Function({
      Value<int> id,
      Value<String> path,
      Value<String> trackId,
      Value<int> sizeBytes,
      Value<int> modifiedMs,
      Value<String?> title,
      Value<String?> artist,
      Value<String?> album,
      Value<int?> albumId,
      Value<int?> durationMs,
      Value<String?> coverImagePath,
      Value<int?> coverColorValue,
      Value<String?> lyricsSha256,
      Value<DateTime> addedAt,
      Value<DateTime> updatedAt,
    });

class $$TracksTableFilterComposer
    extends Composer<_$AppDatabase, $TracksTable> {
  $$TracksTableFilterComposer({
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

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trackId => $composableBuilder(
    column: $table.trackId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get modifiedMs => $composableBuilder(
    column: $table.modifiedMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artist => $composableBuilder(
    column: $table.artist,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get album => $composableBuilder(
    column: $table.album,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get albumId => $composableBuilder(
    column: $table.albumId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverImagePath => $composableBuilder(
    column: $table.coverImagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get coverColorValue => $composableBuilder(
    column: $table.coverColorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lyricsSha256 => $composableBuilder(
    column: $table.lyricsSha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get addedAt =>
      $composableBuilder(
        column: $table.addedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$TracksTableOrderingComposer
    extends Composer<_$AppDatabase, $TracksTable> {
  $$TracksTableOrderingComposer({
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

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trackId => $composableBuilder(
    column: $table.trackId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get modifiedMs => $composableBuilder(
    column: $table.modifiedMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artist => $composableBuilder(
    column: $table.artist,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get album => $composableBuilder(
    column: $table.album,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get albumId => $composableBuilder(
    column: $table.albumId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverImagePath => $composableBuilder(
    column: $table.coverImagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get coverColorValue => $composableBuilder(
    column: $table.coverColorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lyricsSha256 => $composableBuilder(
    column: $table.lyricsSha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TracksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TracksTable> {
  $$TracksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<String> get trackId =>
      $composableBuilder(column: $table.trackId, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<int> get modifiedMs => $composableBuilder(
    column: $table.modifiedMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get artist =>
      $composableBuilder(column: $table.artist, builder: (column) => column);

  GeneratedColumn<String> get album =>
      $composableBuilder(column: $table.album, builder: (column) => column);

  GeneratedColumn<int> get albumId =>
      $composableBuilder(column: $table.albumId, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coverImagePath => $composableBuilder(
    column: $table.coverImagePath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get coverColorValue => $composableBuilder(
    column: $table.coverColorValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lyricsSha256 => $composableBuilder(
    column: $table.lyricsSha256,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$TracksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TracksTable,
          TrackEntity,
          $$TracksTableFilterComposer,
          $$TracksTableOrderingComposer,
          $$TracksTableAnnotationComposer,
          $$TracksTableCreateCompanionBuilder,
          $$TracksTableUpdateCompanionBuilder,
          (
            TrackEntity,
            BaseReferences<_$AppDatabase, $TracksTable, TrackEntity>,
          ),
          TrackEntity,
          PrefetchHooks Function()
        > {
  $$TracksTableTableManager(_$AppDatabase db, $TracksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TracksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TracksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TracksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<String> trackId = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<int> modifiedMs = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> artist = const Value.absent(),
                Value<String?> album = const Value.absent(),
                Value<int?> albumId = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<String?> coverImagePath = const Value.absent(),
                Value<int?> coverColorValue = const Value.absent(),
                Value<String?> lyricsSha256 = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TracksCompanion(
                id: id,
                path: path,
                trackId: trackId,
                sizeBytes: sizeBytes,
                modifiedMs: modifiedMs,
                title: title,
                artist: artist,
                album: album,
                albumId: albumId,
                durationMs: durationMs,
                coverImagePath: coverImagePath,
                coverColorValue: coverColorValue,
                lyricsSha256: lyricsSha256,
                addedAt: addedAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String path,
                required String trackId,
                required int sizeBytes,
                required int modifiedMs,
                Value<String?> title = const Value.absent(),
                Value<String?> artist = const Value.absent(),
                Value<String?> album = const Value.absent(),
                Value<int?> albumId = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<String?> coverImagePath = const Value.absent(),
                Value<int?> coverColorValue = const Value.absent(),
                Value<String?> lyricsSha256 = const Value.absent(),
                required DateTime addedAt,
                required DateTime updatedAt,
              }) => TracksCompanion.insert(
                id: id,
                path: path,
                trackId: trackId,
                sizeBytes: sizeBytes,
                modifiedMs: modifiedMs,
                title: title,
                artist: artist,
                album: album,
                albumId: albumId,
                durationMs: durationMs,
                coverImagePath: coverImagePath,
                coverColorValue: coverColorValue,
                lyricsSha256: lyricsSha256,
                addedAt: addedAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TracksTable, TrackEntity>(table),
                  BaseReferences<_$AppDatabase, $TracksTable, TrackEntity>(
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

typedef $$TracksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TracksTable,
      TrackEntity,
      $$TracksTableFilterComposer,
      $$TracksTableOrderingComposer,
      $$TracksTableAnnotationComposer,
      $$TracksTableCreateCompanionBuilder,
      $$TracksTableUpdateCompanionBuilder,
      (TrackEntity, BaseReferences<_$AppDatabase, $TracksTable, TrackEntity>),
      TrackEntity,
      PrefetchHooks Function()
    >;
typedef $$TrackLyricsTableCreateCompanionBuilder =
    TrackLyricsCompanion Function({
      Value<int> id,
      required String trackId,
      required String title,
      required LyricsFormat format,
      required LyricsSource source,
      required LyricsKind kind,
      required String content,
      Value<String?> jobId,
      required DateTime addedAt,
    });
typedef $$TrackLyricsTableUpdateCompanionBuilder =
    TrackLyricsCompanion Function({
      Value<int> id,
      Value<String> trackId,
      Value<String> title,
      Value<LyricsFormat> format,
      Value<LyricsSource> source,
      Value<LyricsKind> kind,
      Value<String> content,
      Value<String?> jobId,
      Value<DateTime> addedAt,
    });

class $$TrackLyricsTableFilterComposer
    extends Composer<_$AppDatabase, $TrackLyricsTable> {
  $$TrackLyricsTableFilterComposer({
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

  ColumnFilters<String> get trackId => $composableBuilder(
    column: $table.trackId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LyricsFormat, LyricsFormat, int> get format =>
      $composableBuilder(
        column: $table.format,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<LyricsSource, LyricsSource, int> get source =>
      $composableBuilder(
        column: $table.source,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<LyricsKind, LyricsKind, int> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jobId => $composableBuilder(
    column: $table.jobId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get addedAt =>
      $composableBuilder(
        column: $table.addedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$TrackLyricsTableOrderingComposer
    extends Composer<_$AppDatabase, $TrackLyricsTable> {
  $$TrackLyricsTableOrderingComposer({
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

  ColumnOrderings<String> get trackId => $composableBuilder(
    column: $table.trackId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get format => $composableBuilder(
    column: $table.format,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jobId => $composableBuilder(
    column: $table.jobId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrackLyricsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrackLyricsTable> {
  $$TrackLyricsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get trackId =>
      $composableBuilder(column: $table.trackId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LyricsFormat, int> get format =>
      $composableBuilder(column: $table.format, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LyricsSource, int> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LyricsKind, int> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get jobId =>
      $composableBuilder(column: $table.jobId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);
}

class $$TrackLyricsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrackLyricsTable,
          LyricsEntity,
          $$TrackLyricsTableFilterComposer,
          $$TrackLyricsTableOrderingComposer,
          $$TrackLyricsTableAnnotationComposer,
          $$TrackLyricsTableCreateCompanionBuilder,
          $$TrackLyricsTableUpdateCompanionBuilder,
          (
            LyricsEntity,
            BaseReferences<_$AppDatabase, $TrackLyricsTable, LyricsEntity>,
          ),
          LyricsEntity,
          PrefetchHooks Function()
        > {
  $$TrackLyricsTableTableManager(_$AppDatabase db, $TrackLyricsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrackLyricsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrackLyricsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrackLyricsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> trackId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<LyricsFormat> format = const Value.absent(),
                Value<LyricsSource> source = const Value.absent(),
                Value<LyricsKind> kind = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String?> jobId = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
              }) => TrackLyricsCompanion(
                id: id,
                trackId: trackId,
                title: title,
                format: format,
                source: source,
                kind: kind,
                content: content,
                jobId: jobId,
                addedAt: addedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String trackId,
                required String title,
                required LyricsFormat format,
                required LyricsSource source,
                required LyricsKind kind,
                required String content,
                Value<String?> jobId = const Value.absent(),
                required DateTime addedAt,
              }) => TrackLyricsCompanion.insert(
                id: id,
                trackId: trackId,
                title: title,
                format: format,
                source: source,
                kind: kind,
                content: content,
                jobId: jobId,
                addedAt: addedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrackLyricsTable, LyricsEntity>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TrackLyricsTable,
                    LyricsEntity
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TrackLyricsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrackLyricsTable,
      LyricsEntity,
      $$TrackLyricsTableFilterComposer,
      $$TrackLyricsTableOrderingComposer,
      $$TrackLyricsTableAnnotationComposer,
      $$TrackLyricsTableCreateCompanionBuilder,
      $$TrackLyricsTableUpdateCompanionBuilder,
      (
        LyricsEntity,
        BaseReferences<_$AppDatabase, $TrackLyricsTable, LyricsEntity>,
      ),
      LyricsEntity,
      PrefetchHooks Function()
    >;
typedef $$PlaylistsTableCreateCompanionBuilder =
    PlaylistsCompanion Function({
      Value<int> id,
      required String name,
      required List<String> trackIds,
      required DateTime createdAt,
      required bool isFavorites,
      required bool isRecentlyPlayed,
      required List<RecentlyPlayedEntry> recentlyPlayed,
      Value<DateTime?> lastPlayedAt,
      Value<String?> sortField,
      Value<bool?> sortDescending,
    });
typedef $$PlaylistsTableUpdateCompanionBuilder =
    PlaylistsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<List<String>> trackIds,
      Value<DateTime> createdAt,
      Value<bool> isFavorites,
      Value<bool> isRecentlyPlayed,
      Value<List<RecentlyPlayedEntry>> recentlyPlayed,
      Value<DateTime?> lastPlayedAt,
      Value<String?> sortField,
      Value<bool?> sortDescending,
    });

class $$PlaylistsTableFilterComposer
    extends Composer<_$AppDatabase, $PlaylistsTable> {
  $$PlaylistsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get trackIds => $composableBuilder(
    column: $table.trackIds,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<bool> get isFavorites => $composableBuilder(
    column: $table.isFavorites,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRecentlyPlayed => $composableBuilder(
    column: $table.isRecentlyPlayed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    List<RecentlyPlayedEntry>,
    List<RecentlyPlayedEntry>,
    String
  >
  get recentlyPlayed => $composableBuilder(
    column: $table.recentlyPlayed,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, int> get lastPlayedAt =>
      $composableBuilder(
        column: $table.lastPlayedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get sortField => $composableBuilder(
    column: $table.sortField,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sortDescending => $composableBuilder(
    column: $table.sortDescending,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlaylistsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaylistsTable> {
  $$PlaylistsTableOrderingComposer({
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

  ColumnOrderings<String> get trackIds => $composableBuilder(
    column: $table.trackIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorites => $composableBuilder(
    column: $table.isFavorites,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRecentlyPlayed => $composableBuilder(
    column: $table.isRecentlyPlayed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recentlyPlayed => $composableBuilder(
    column: $table.recentlyPlayed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastPlayedAt => $composableBuilder(
    column: $table.lastPlayedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sortField => $composableBuilder(
    column: $table.sortField,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sortDescending => $composableBuilder(
    column: $table.sortDescending,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlaylistsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaylistsTable> {
  $$PlaylistsTableAnnotationComposer({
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

  GeneratedColumnWithTypeConverter<List<String>, String> get trackIds =>
      $composableBuilder(column: $table.trackIds, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get isFavorites => $composableBuilder(
    column: $table.isFavorites,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRecentlyPlayed => $composableBuilder(
    column: $table.isRecentlyPlayed,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<RecentlyPlayedEntry>, String>
  get recentlyPlayed => $composableBuilder(
    column: $table.recentlyPlayed,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime?, int> get lastPlayedAt =>
      $composableBuilder(
        column: $table.lastPlayedAt,
        builder: (column) => column,
      );

  GeneratedColumn<String> get sortField =>
      $composableBuilder(column: $table.sortField, builder: (column) => column);

  GeneratedColumn<bool> get sortDescending => $composableBuilder(
    column: $table.sortDescending,
    builder: (column) => column,
  );
}

class $$PlaylistsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlaylistsTable,
          PlaylistEntity,
          $$PlaylistsTableFilterComposer,
          $$PlaylistsTableOrderingComposer,
          $$PlaylistsTableAnnotationComposer,
          $$PlaylistsTableCreateCompanionBuilder,
          $$PlaylistsTableUpdateCompanionBuilder,
          (
            PlaylistEntity,
            BaseReferences<_$AppDatabase, $PlaylistsTable, PlaylistEntity>,
          ),
          PlaylistEntity,
          PrefetchHooks Function()
        > {
  $$PlaylistsTableTableManager(_$AppDatabase db, $PlaylistsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaylistsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlaylistsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlaylistsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<List<String>> trackIds = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> isFavorites = const Value.absent(),
                Value<bool> isRecentlyPlayed = const Value.absent(),
                Value<List<RecentlyPlayedEntry>> recentlyPlayed =
                    const Value.absent(),
                Value<DateTime?> lastPlayedAt = const Value.absent(),
                Value<String?> sortField = const Value.absent(),
                Value<bool?> sortDescending = const Value.absent(),
              }) => PlaylistsCompanion(
                id: id,
                name: name,
                trackIds: trackIds,
                createdAt: createdAt,
                isFavorites: isFavorites,
                isRecentlyPlayed: isRecentlyPlayed,
                recentlyPlayed: recentlyPlayed,
                lastPlayedAt: lastPlayedAt,
                sortField: sortField,
                sortDescending: sortDescending,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required List<String> trackIds,
                required DateTime createdAt,
                required bool isFavorites,
                required bool isRecentlyPlayed,
                required List<RecentlyPlayedEntry> recentlyPlayed,
                Value<DateTime?> lastPlayedAt = const Value.absent(),
                Value<String?> sortField = const Value.absent(),
                Value<bool?> sortDescending = const Value.absent(),
              }) => PlaylistsCompanion.insert(
                id: id,
                name: name,
                trackIds: trackIds,
                createdAt: createdAt,
                isFavorites: isFavorites,
                isRecentlyPlayed: isRecentlyPlayed,
                recentlyPlayed: recentlyPlayed,
                lastPlayedAt: lastPlayedAt,
                sortField: sortField,
                sortDescending: sortDescending,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlaylistsTable, PlaylistEntity>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PlaylistsTable,
                    PlaylistEntity
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlaylistsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlaylistsTable,
      PlaylistEntity,
      $$PlaylistsTableFilterComposer,
      $$PlaylistsTableOrderingComposer,
      $$PlaylistsTableAnnotationComposer,
      $$PlaylistsTableCreateCompanionBuilder,
      $$PlaylistsTableUpdateCompanionBuilder,
      (
        PlaylistEntity,
        BaseReferences<_$AppDatabase, $PlaylistsTable, PlaylistEntity>,
      ),
      PlaylistEntity,
      PrefetchHooks Function()
    >;
typedef $$BookmarksTableCreateCompanionBuilder =
    BookmarksCompanion Function({
      Value<int> id,
      required String uuid,
      required String trackId,
      required String title,
      required int positionMs,
      Value<String?> note,
      required DateTime createdAt,
    });
typedef $$BookmarksTableUpdateCompanionBuilder =
    BookmarksCompanion Function({
      Value<int> id,
      Value<String> uuid,
      Value<String> trackId,
      Value<String> title,
      Value<int> positionMs,
      Value<String?> note,
      Value<DateTime> createdAt,
    });

class $$BookmarksTableFilterComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableFilterComposer({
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

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trackId => $composableBuilder(
    column: $table.trackId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get positionMs => $composableBuilder(
    column: $table.positionMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$BookmarksTableOrderingComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableOrderingComposer({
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

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trackId => $composableBuilder(
    column: $table.trackId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get positionMs => $composableBuilder(
    column: $table.positionMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BookmarksTableAnnotationComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get trackId =>
      $composableBuilder(column: $table.trackId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get positionMs => $composableBuilder(
    column: $table.positionMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BookmarksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BookmarksTable,
          BookmarkEntity,
          $$BookmarksTableFilterComposer,
          $$BookmarksTableOrderingComposer,
          $$BookmarksTableAnnotationComposer,
          $$BookmarksTableCreateCompanionBuilder,
          $$BookmarksTableUpdateCompanionBuilder,
          (
            BookmarkEntity,
            BaseReferences<_$AppDatabase, $BookmarksTable, BookmarkEntity>,
          ),
          BookmarkEntity,
          PrefetchHooks Function()
        > {
  $$BookmarksTableTableManager(_$AppDatabase db, $BookmarksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BookmarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BookmarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BookmarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<String> trackId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> positionMs = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BookmarksCompanion(
                id: id,
                uuid: uuid,
                trackId: trackId,
                title: title,
                positionMs: positionMs,
                note: note,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required String trackId,
                required String title,
                required int positionMs,
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
              }) => BookmarksCompanion.insert(
                id: id,
                uuid: uuid,
                trackId: trackId,
                title: title,
                positionMs: positionMs,
                note: note,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BookmarksTable, BookmarkEntity>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $BookmarksTable,
                    BookmarkEntity
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BookmarksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BookmarksTable,
      BookmarkEntity,
      $$BookmarksTableFilterComposer,
      $$BookmarksTableOrderingComposer,
      $$BookmarksTableAnnotationComposer,
      $$BookmarksTableCreateCompanionBuilder,
      $$BookmarksTableUpdateCompanionBuilder,
      (
        BookmarkEntity,
        BaseReferences<_$AppDatabase, $BookmarksTable, BookmarkEntity>,
      ),
      BookmarkEntity,
      PrefetchHooks Function()
    >;
typedef $$DailyTrackStatsTableCreateCompanionBuilder =
    DailyTrackStatsCompanion Function({
      Value<int> id,
      required String day,
      required String trackId,
      required String title,
      required int playCount,
      required int listenMs,
    });
typedef $$DailyTrackStatsTableUpdateCompanionBuilder =
    DailyTrackStatsCompanion Function({
      Value<int> id,
      Value<String> day,
      Value<String> trackId,
      Value<String> title,
      Value<int> playCount,
      Value<int> listenMs,
    });

class $$DailyTrackStatsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyTrackStatsTable> {
  $$DailyTrackStatsTableFilterComposer({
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

  ColumnFilters<String> get trackId => $composableBuilder(
    column: $table.trackId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get playCount => $composableBuilder(
    column: $table.playCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get listenMs => $composableBuilder(
    column: $table.listenMs,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyTrackStatsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyTrackStatsTable> {
  $$DailyTrackStatsTableOrderingComposer({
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

  ColumnOrderings<String> get trackId => $composableBuilder(
    column: $table.trackId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get playCount => $composableBuilder(
    column: $table.playCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get listenMs => $composableBuilder(
    column: $table.listenMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyTrackStatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyTrackStatsTable> {
  $$DailyTrackStatsTableAnnotationComposer({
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

  GeneratedColumn<String> get trackId =>
      $composableBuilder(column: $table.trackId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get playCount =>
      $composableBuilder(column: $table.playCount, builder: (column) => column);

  GeneratedColumn<int> get listenMs =>
      $composableBuilder(column: $table.listenMs, builder: (column) => column);
}

class $$DailyTrackStatsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyTrackStatsTable,
          DailyTrackStatEntity,
          $$DailyTrackStatsTableFilterComposer,
          $$DailyTrackStatsTableOrderingComposer,
          $$DailyTrackStatsTableAnnotationComposer,
          $$DailyTrackStatsTableCreateCompanionBuilder,
          $$DailyTrackStatsTableUpdateCompanionBuilder,
          (
            DailyTrackStatEntity,
            BaseReferences<
              _$AppDatabase,
              $DailyTrackStatsTable,
              DailyTrackStatEntity
            >,
          ),
          DailyTrackStatEntity,
          PrefetchHooks Function()
        > {
  $$DailyTrackStatsTableTableManager(
    _$AppDatabase db,
    $DailyTrackStatsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyTrackStatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyTrackStatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyTrackStatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> day = const Value.absent(),
                Value<String> trackId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> playCount = const Value.absent(),
                Value<int> listenMs = const Value.absent(),
              }) => DailyTrackStatsCompanion(
                id: id,
                day: day,
                trackId: trackId,
                title: title,
                playCount: playCount,
                listenMs: listenMs,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String day,
                required String trackId,
                required String title,
                required int playCount,
                required int listenMs,
              }) => DailyTrackStatsCompanion.insert(
                id: id,
                day: day,
                trackId: trackId,
                title: title,
                playCount: playCount,
                listenMs: listenMs,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DailyTrackStatsTable, DailyTrackStatEntity>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $DailyTrackStatsTable,
                    DailyTrackStatEntity
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyTrackStatsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyTrackStatsTable,
      DailyTrackStatEntity,
      $$DailyTrackStatsTableFilterComposer,
      $$DailyTrackStatsTableOrderingComposer,
      $$DailyTrackStatsTableAnnotationComposer,
      $$DailyTrackStatsTableCreateCompanionBuilder,
      $$DailyTrackStatsTableUpdateCompanionBuilder,
      (
        DailyTrackStatEntity,
        BaseReferences<
          _$AppDatabase,
          $DailyTrackStatsTable,
          DailyTrackStatEntity
        >,
      ),
      DailyTrackStatEntity,
      PrefetchHooks Function()
    >;
typedef $$PeriodStatsTableCreateCompanionBuilder =
    PeriodStatsCompanion Function({
      Value<int> id,
      required String period,
      required int playCount,
      required int listenMs,
    });
typedef $$PeriodStatsTableUpdateCompanionBuilder =
    PeriodStatsCompanion Function({
      Value<int> id,
      Value<String> period,
      Value<int> playCount,
      Value<int> listenMs,
    });

class $$PeriodStatsTableFilterComposer
    extends Composer<_$AppDatabase, $PeriodStatsTable> {
  $$PeriodStatsTableFilterComposer({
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

  ColumnFilters<String> get period => $composableBuilder(
    column: $table.period,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get playCount => $composableBuilder(
    column: $table.playCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get listenMs => $composableBuilder(
    column: $table.listenMs,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PeriodStatsTableOrderingComposer
    extends Composer<_$AppDatabase, $PeriodStatsTable> {
  $$PeriodStatsTableOrderingComposer({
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

  ColumnOrderings<String> get period => $composableBuilder(
    column: $table.period,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get playCount => $composableBuilder(
    column: $table.playCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get listenMs => $composableBuilder(
    column: $table.listenMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PeriodStatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PeriodStatsTable> {
  $$PeriodStatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get period =>
      $composableBuilder(column: $table.period, builder: (column) => column);

  GeneratedColumn<int> get playCount =>
      $composableBuilder(column: $table.playCount, builder: (column) => column);

  GeneratedColumn<int> get listenMs =>
      $composableBuilder(column: $table.listenMs, builder: (column) => column);
}

class $$PeriodStatsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PeriodStatsTable,
          PeriodStatEntity,
          $$PeriodStatsTableFilterComposer,
          $$PeriodStatsTableOrderingComposer,
          $$PeriodStatsTableAnnotationComposer,
          $$PeriodStatsTableCreateCompanionBuilder,
          $$PeriodStatsTableUpdateCompanionBuilder,
          (
            PeriodStatEntity,
            BaseReferences<_$AppDatabase, $PeriodStatsTable, PeriodStatEntity>,
          ),
          PeriodStatEntity,
          PrefetchHooks Function()
        > {
  $$PeriodStatsTableTableManager(_$AppDatabase db, $PeriodStatsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PeriodStatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PeriodStatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PeriodStatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> period = const Value.absent(),
                Value<int> playCount = const Value.absent(),
                Value<int> listenMs = const Value.absent(),
              }) => PeriodStatsCompanion(
                id: id,
                period: period,
                playCount: playCount,
                listenMs: listenMs,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String period,
                required int playCount,
                required int listenMs,
              }) => PeriodStatsCompanion.insert(
                id: id,
                period: period,
                playCount: playCount,
                listenMs: listenMs,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PeriodStatsTable, PeriodStatEntity>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PeriodStatsTable,
                    PeriodStatEntity
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PeriodStatsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PeriodStatsTable,
      PeriodStatEntity,
      $$PeriodStatsTableFilterComposer,
      $$PeriodStatsTableOrderingComposer,
      $$PeriodStatsTableAnnotationComposer,
      $$PeriodStatsTableCreateCompanionBuilder,
      $$PeriodStatsTableUpdateCompanionBuilder,
      (
        PeriodStatEntity,
        BaseReferences<_$AppDatabase, $PeriodStatsTable, PeriodStatEntity>,
      ),
      PeriodStatEntity,
      PrefetchHooks Function()
    >;
typedef $$LegacyTrackCoversTableCreateCompanionBuilder =
    LegacyTrackCoversCompanion Function({
      Value<int> id,
      required String trackId,
      required String imagePath,
      Value<int?> colorValue,
    });
typedef $$LegacyTrackCoversTableUpdateCompanionBuilder =
    LegacyTrackCoversCompanion Function({
      Value<int> id,
      Value<String> trackId,
      Value<String> imagePath,
      Value<int?> colorValue,
    });

class $$LegacyTrackCoversTableFilterComposer
    extends Composer<_$AppDatabase, $LegacyTrackCoversTable> {
  $$LegacyTrackCoversTableFilterComposer({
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

  ColumnFilters<String> get trackId => $composableBuilder(
    column: $table.trackId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LegacyTrackCoversTableOrderingComposer
    extends Composer<_$AppDatabase, $LegacyTrackCoversTable> {
  $$LegacyTrackCoversTableOrderingComposer({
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

  ColumnOrderings<String> get trackId => $composableBuilder(
    column: $table.trackId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LegacyTrackCoversTableAnnotationComposer
    extends Composer<_$AppDatabase, $LegacyTrackCoversTable> {
  $$LegacyTrackCoversTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get trackId =>
      $composableBuilder(column: $table.trackId, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );
}

class $$LegacyTrackCoversTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LegacyTrackCoversTable,
          LegacyTrackCover,
          $$LegacyTrackCoversTableFilterComposer,
          $$LegacyTrackCoversTableOrderingComposer,
          $$LegacyTrackCoversTableAnnotationComposer,
          $$LegacyTrackCoversTableCreateCompanionBuilder,
          $$LegacyTrackCoversTableUpdateCompanionBuilder,
          (
            LegacyTrackCover,
            BaseReferences<
              _$AppDatabase,
              $LegacyTrackCoversTable,
              LegacyTrackCover
            >,
          ),
          LegacyTrackCover,
          PrefetchHooks Function()
        > {
  $$LegacyTrackCoversTableTableManager(
    _$AppDatabase db,
    $LegacyTrackCoversTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LegacyTrackCoversTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LegacyTrackCoversTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LegacyTrackCoversTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> trackId = const Value.absent(),
                Value<String> imagePath = const Value.absent(),
                Value<int?> colorValue = const Value.absent(),
              }) => LegacyTrackCoversCompanion(
                id: id,
                trackId: trackId,
                imagePath: imagePath,
                colorValue: colorValue,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String trackId,
                required String imagePath,
                Value<int?> colorValue = const Value.absent(),
              }) => LegacyTrackCoversCompanion.insert(
                id: id,
                trackId: trackId,
                imagePath: imagePath,
                colorValue: colorValue,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LegacyTrackCoversTable, LegacyTrackCover>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LegacyTrackCoversTable,
                    LegacyTrackCover
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LegacyTrackCoversTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LegacyTrackCoversTable,
      LegacyTrackCover,
      $$LegacyTrackCoversTableFilterComposer,
      $$LegacyTrackCoversTableOrderingComposer,
      $$LegacyTrackCoversTableAnnotationComposer,
      $$LegacyTrackCoversTableCreateCompanionBuilder,
      $$LegacyTrackCoversTableUpdateCompanionBuilder,
      (
        LegacyTrackCover,
        BaseReferences<
          _$AppDatabase,
          $LegacyTrackCoversTable,
          LegacyTrackCover
        >,
      ),
      LegacyTrackCover,
      PrefetchHooks Function()
    >;
typedef $$LegacyTrackFingerprintsTableCreateCompanionBuilder =
    LegacyTrackFingerprintsCompanion Function({
      Value<int> id,
      required String path,
      required String hash,
    });
typedef $$LegacyTrackFingerprintsTableUpdateCompanionBuilder =
    LegacyTrackFingerprintsCompanion Function({
      Value<int> id,
      Value<String> path,
      Value<String> hash,
    });

class $$LegacyTrackFingerprintsTableFilterComposer
    extends Composer<_$AppDatabase, $LegacyTrackFingerprintsTable> {
  $$LegacyTrackFingerprintsTableFilterComposer({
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

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hash => $composableBuilder(
    column: $table.hash,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LegacyTrackFingerprintsTableOrderingComposer
    extends Composer<_$AppDatabase, $LegacyTrackFingerprintsTable> {
  $$LegacyTrackFingerprintsTableOrderingComposer({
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

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hash => $composableBuilder(
    column: $table.hash,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LegacyTrackFingerprintsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LegacyTrackFingerprintsTable> {
  $$LegacyTrackFingerprintsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<String> get hash =>
      $composableBuilder(column: $table.hash, builder: (column) => column);
}

class $$LegacyTrackFingerprintsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LegacyTrackFingerprintsTable,
          LegacyTrackFingerprint,
          $$LegacyTrackFingerprintsTableFilterComposer,
          $$LegacyTrackFingerprintsTableOrderingComposer,
          $$LegacyTrackFingerprintsTableAnnotationComposer,
          $$LegacyTrackFingerprintsTableCreateCompanionBuilder,
          $$LegacyTrackFingerprintsTableUpdateCompanionBuilder,
          (
            LegacyTrackFingerprint,
            BaseReferences<
              _$AppDatabase,
              $LegacyTrackFingerprintsTable,
              LegacyTrackFingerprint
            >,
          ),
          LegacyTrackFingerprint,
          PrefetchHooks Function()
        > {
  $$LegacyTrackFingerprintsTableTableManager(
    _$AppDatabase db,
    $LegacyTrackFingerprintsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LegacyTrackFingerprintsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LegacyTrackFingerprintsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LegacyTrackFingerprintsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<String> hash = const Value.absent(),
              }) => LegacyTrackFingerprintsCompanion(
                id: id,
                path: path,
                hash: hash,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String path,
                required String hash,
              }) => LegacyTrackFingerprintsCompanion.insert(
                id: id,
                path: path,
                hash: hash,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $LegacyTrackFingerprintsTable,
                    LegacyTrackFingerprint
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LegacyTrackFingerprintsTable,
                    LegacyTrackFingerprint
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LegacyTrackFingerprintsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LegacyTrackFingerprintsTable,
      LegacyTrackFingerprint,
      $$LegacyTrackFingerprintsTableFilterComposer,
      $$LegacyTrackFingerprintsTableOrderingComposer,
      $$LegacyTrackFingerprintsTableAnnotationComposer,
      $$LegacyTrackFingerprintsTableCreateCompanionBuilder,
      $$LegacyTrackFingerprintsTableUpdateCompanionBuilder,
      (
        LegacyTrackFingerprint,
        BaseReferences<
          _$AppDatabase,
          $LegacyTrackFingerprintsTable,
          LegacyTrackFingerprint
        >,
      ),
      LegacyTrackFingerprint,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TracksTableTableManager get tracks =>
      $$TracksTableTableManager(_db, _db.tracks);
  $$TrackLyricsTableTableManager get trackLyrics =>
      $$TrackLyricsTableTableManager(_db, _db.trackLyrics);
  $$PlaylistsTableTableManager get playlists =>
      $$PlaylistsTableTableManager(_db, _db.playlists);
  $$BookmarksTableTableManager get bookmarks =>
      $$BookmarksTableTableManager(_db, _db.bookmarks);
  $$DailyTrackStatsTableTableManager get dailyTrackStats =>
      $$DailyTrackStatsTableTableManager(_db, _db.dailyTrackStats);
  $$PeriodStatsTableTableManager get periodStats =>
      $$PeriodStatsTableTableManager(_db, _db.periodStats);
  $$LegacyTrackCoversTableTableManager get legacyTrackCovers =>
      $$LegacyTrackCoversTableTableManager(_db, _db.legacyTrackCovers);
  $$LegacyTrackFingerprintsTableTableManager get legacyTrackFingerprints =>
      $$LegacyTrackFingerprintsTableTableManager(
        _db,
        _db.legacyTrackFingerprints,
      );
}
