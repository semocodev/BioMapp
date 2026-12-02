// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ObservationsTable extends Observations
    with TableInfo<$ObservationsTable, Observation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ObservationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _photoMeta = const VerificationMeta('photo');
  @override
  late final GeneratedColumn<Uint8List> photo = GeneratedColumn<Uint8List>(
    'photo',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userDescriptionMeta = const VerificationMeta(
    'userDescription',
  );
  @override
  late final GeneratedColumn<String> userDescription = GeneratedColumn<String>(
    'user_description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userLatinNameMeta = const VerificationMeta(
    'userLatinName',
  );
  @override
  late final GeneratedColumn<String> userLatinName = GeneratedColumn<String>(
    'user_latin_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DomainHint?, String> domainHint =
      GeneratedColumn<String>(
        'domain_hint',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DomainHint?>($ObservationsTable.$converterdomainHintn);
  @override
  late final GeneratedColumnWithTypeConverter<TaxonRank?, String> taxonRank =
      GeneratedColumn<String>(
        'taxon_rank',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<TaxonRank?>($ObservationsTable.$convertertaxonRankn);
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _confirmedSpeciesIdMeta =
      const VerificationMeta('confirmedSpeciesId');
  @override
  late final GeneratedColumn<int> confirmedSpeciesId = GeneratedColumn<int>(
    'confirmed_species_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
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
    photo,
    userDescription,
    userLatinName,
    domainHint,
    taxonRank,
    location,
    latitude,
    longitude,
    confirmedSpeciesId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'observations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Observation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('photo')) {
      context.handle(
        _photoMeta,
        photo.isAcceptableOrUnknown(data['photo']!, _photoMeta),
      );
    } else if (isInserting) {
      context.missing(_photoMeta);
    }
    if (data.containsKey('user_description')) {
      context.handle(
        _userDescriptionMeta,
        userDescription.isAcceptableOrUnknown(
          data['user_description']!,
          _userDescriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_userDescriptionMeta);
    }
    if (data.containsKey('user_latin_name')) {
      context.handle(
        _userLatinNameMeta,
        userLatinName.isAcceptableOrUnknown(
          data['user_latin_name']!,
          _userLatinNameMeta,
        ),
      );
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('confirmed_species_id')) {
      context.handle(
        _confirmedSpeciesIdMeta,
        confirmedSpeciesId.isAcceptableOrUnknown(
          data['confirmed_species_id']!,
          _confirmedSpeciesIdMeta,
        ),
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
  Observation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Observation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      photo: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}photo'],
      )!,
      userDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_description'],
      )!,
      userLatinName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_latin_name'],
      ),
      domainHint: $ObservationsTable.$converterdomainHintn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}domain_hint'],
        ),
      ),
      taxonRank: $ObservationsTable.$convertertaxonRankn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}taxon_rank'],
        ),
      ),
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      confirmedSpeciesId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}confirmed_species_id'],
      ),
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
  $ObservationsTable createAlias(String alias) {
    return $ObservationsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<DomainHint, String, String> $converterdomainHint =
      const EnumNameConverter<DomainHint>(DomainHint.values);
  static JsonTypeConverter2<DomainHint?, String?, String?>
  $converterdomainHintn = JsonTypeConverter2.asNullable($converterdomainHint);
  static JsonTypeConverter2<TaxonRank, String, String> $convertertaxonRank =
      const EnumNameConverter<TaxonRank>(TaxonRank.values);
  static JsonTypeConverter2<TaxonRank?, String?, String?> $convertertaxonRankn =
      JsonTypeConverter2.asNullable($convertertaxonRank);
}

class Observation extends DataClass implements Insertable<Observation> {
  final int id;
  final Uint8List photo;
  final String userDescription;
  final String? userLatinName;
  final DomainHint? domainHint;
  final TaxonRank? taxonRank;

  /// Free-text place label (e.g. "maceta norte", "Parque del Retiro").
  final String? location;

  /// GPS coordinates captured at observation time, independent of
  /// [location]'s free-text label — either or both may be set.
  final double? latitude;
  final double? longitude;

  /// Points at a row in [SpeciesSuggestions] once the user confirms one.
  /// Not declared as a foreign key: [SpeciesSuggestions] already references
  /// back to its owning observation, and drift doesn't support the
  /// resulting circular constraint. Always null in v1.
  final int? confirmedSpeciesId;

  /// The observation's own date (defaults to now, user-editable — e.g. when
  /// logging a sighting a day late).
  final DateTime createdAt;

  /// Last time this row was written. Always set by the repository, never by
  /// the user.
  final DateTime updatedAt;
  const Observation({
    required this.id,
    required this.photo,
    required this.userDescription,
    this.userLatinName,
    this.domainHint,
    this.taxonRank,
    this.location,
    this.latitude,
    this.longitude,
    this.confirmedSpeciesId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['photo'] = Variable<Uint8List>(photo);
    map['user_description'] = Variable<String>(userDescription);
    if (!nullToAbsent || userLatinName != null) {
      map['user_latin_name'] = Variable<String>(userLatinName);
    }
    if (!nullToAbsent || domainHint != null) {
      map['domain_hint'] = Variable<String>(
        $ObservationsTable.$converterdomainHintn.toSql(domainHint),
      );
    }
    if (!nullToAbsent || taxonRank != null) {
      map['taxon_rank'] = Variable<String>(
        $ObservationsTable.$convertertaxonRankn.toSql(taxonRank),
      );
    }
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || confirmedSpeciesId != null) {
      map['confirmed_species_id'] = Variable<int>(confirmedSpeciesId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ObservationsCompanion toCompanion(bool nullToAbsent) {
    return ObservationsCompanion(
      id: Value(id),
      photo: Value(photo),
      userDescription: Value(userDescription),
      userLatinName: userLatinName == null && nullToAbsent
          ? const Value.absent()
          : Value(userLatinName),
      domainHint: domainHint == null && nullToAbsent
          ? const Value.absent()
          : Value(domainHint),
      taxonRank: taxonRank == null && nullToAbsent
          ? const Value.absent()
          : Value(taxonRank),
      location: location == null && nullToAbsent
          ? const Value.absent()
          : Value(location),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      confirmedSpeciesId: confirmedSpeciesId == null && nullToAbsent
          ? const Value.absent()
          : Value(confirmedSpeciesId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Observation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Observation(
      id: serializer.fromJson<int>(json['id']),
      photo: serializer.fromJson<Uint8List>(json['photo']),
      userDescription: serializer.fromJson<String>(json['userDescription']),
      userLatinName: serializer.fromJson<String?>(json['userLatinName']),
      domainHint: $ObservationsTable.$converterdomainHintn.fromJson(
        serializer.fromJson<String?>(json['domainHint']),
      ),
      taxonRank: $ObservationsTable.$convertertaxonRankn.fromJson(
        serializer.fromJson<String?>(json['taxonRank']),
      ),
      location: serializer.fromJson<String?>(json['location']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      confirmedSpeciesId: serializer.fromJson<int?>(json['confirmedSpeciesId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'photo': serializer.toJson<Uint8List>(photo),
      'userDescription': serializer.toJson<String>(userDescription),
      'userLatinName': serializer.toJson<String?>(userLatinName),
      'domainHint': serializer.toJson<String?>(
        $ObservationsTable.$converterdomainHintn.toJson(domainHint),
      ),
      'taxonRank': serializer.toJson<String?>(
        $ObservationsTable.$convertertaxonRankn.toJson(taxonRank),
      ),
      'location': serializer.toJson<String?>(location),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'confirmedSpeciesId': serializer.toJson<int?>(confirmedSpeciesId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Observation copyWith({
    int? id,
    Uint8List? photo,
    String? userDescription,
    Value<String?> userLatinName = const Value.absent(),
    Value<DomainHint?> domainHint = const Value.absent(),
    Value<TaxonRank?> taxonRank = const Value.absent(),
    Value<String?> location = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    Value<int?> confirmedSpeciesId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Observation(
    id: id ?? this.id,
    photo: photo ?? this.photo,
    userDescription: userDescription ?? this.userDescription,
    userLatinName: userLatinName.present
        ? userLatinName.value
        : this.userLatinName,
    domainHint: domainHint.present ? domainHint.value : this.domainHint,
    taxonRank: taxonRank.present ? taxonRank.value : this.taxonRank,
    location: location.present ? location.value : this.location,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    confirmedSpeciesId: confirmedSpeciesId.present
        ? confirmedSpeciesId.value
        : this.confirmedSpeciesId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Observation copyWithCompanion(ObservationsCompanion data) {
    return Observation(
      id: data.id.present ? data.id.value : this.id,
      photo: data.photo.present ? data.photo.value : this.photo,
      userDescription: data.userDescription.present
          ? data.userDescription.value
          : this.userDescription,
      userLatinName: data.userLatinName.present
          ? data.userLatinName.value
          : this.userLatinName,
      domainHint: data.domainHint.present
          ? data.domainHint.value
          : this.domainHint,
      taxonRank: data.taxonRank.present ? data.taxonRank.value : this.taxonRank,
      location: data.location.present ? data.location.value : this.location,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      confirmedSpeciesId: data.confirmedSpeciesId.present
          ? data.confirmedSpeciesId.value
          : this.confirmedSpeciesId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Observation(')
          ..write('id: $id, ')
          ..write('photo: $photo, ')
          ..write('userDescription: $userDescription, ')
          ..write('userLatinName: $userLatinName, ')
          ..write('domainHint: $domainHint, ')
          ..write('taxonRank: $taxonRank, ')
          ..write('location: $location, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('confirmedSpeciesId: $confirmedSpeciesId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    $driftBlobEquality.hash(photo),
    userDescription,
    userLatinName,
    domainHint,
    taxonRank,
    location,
    latitude,
    longitude,
    confirmedSpeciesId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Observation &&
          other.id == this.id &&
          $driftBlobEquality.equals(other.photo, this.photo) &&
          other.userDescription == this.userDescription &&
          other.userLatinName == this.userLatinName &&
          other.domainHint == this.domainHint &&
          other.taxonRank == this.taxonRank &&
          other.location == this.location &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.confirmedSpeciesId == this.confirmedSpeciesId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ObservationsCompanion extends UpdateCompanion<Observation> {
  final Value<int> id;
  final Value<Uint8List> photo;
  final Value<String> userDescription;
  final Value<String?> userLatinName;
  final Value<DomainHint?> domainHint;
  final Value<TaxonRank?> taxonRank;
  final Value<String?> location;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<int?> confirmedSpeciesId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ObservationsCompanion({
    this.id = const Value.absent(),
    this.photo = const Value.absent(),
    this.userDescription = const Value.absent(),
    this.userLatinName = const Value.absent(),
    this.domainHint = const Value.absent(),
    this.taxonRank = const Value.absent(),
    this.location = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.confirmedSpeciesId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ObservationsCompanion.insert({
    this.id = const Value.absent(),
    required Uint8List photo,
    required String userDescription,
    this.userLatinName = const Value.absent(),
    this.domainHint = const Value.absent(),
    this.taxonRank = const Value.absent(),
    this.location = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.confirmedSpeciesId = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : photo = Value(photo),
       userDescription = Value(userDescription),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Observation> custom({
    Expression<int>? id,
    Expression<Uint8List>? photo,
    Expression<String>? userDescription,
    Expression<String>? userLatinName,
    Expression<String>? domainHint,
    Expression<String>? taxonRank,
    Expression<String>? location,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<int>? confirmedSpeciesId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (photo != null) 'photo': photo,
      if (userDescription != null) 'user_description': userDescription,
      if (userLatinName != null) 'user_latin_name': userLatinName,
      if (domainHint != null) 'domain_hint': domainHint,
      if (taxonRank != null) 'taxon_rank': taxonRank,
      if (location != null) 'location': location,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (confirmedSpeciesId != null)
        'confirmed_species_id': confirmedSpeciesId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ObservationsCompanion copyWith({
    Value<int>? id,
    Value<Uint8List>? photo,
    Value<String>? userDescription,
    Value<String?>? userLatinName,
    Value<DomainHint?>? domainHint,
    Value<TaxonRank?>? taxonRank,
    Value<String?>? location,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<int?>? confirmedSpeciesId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ObservationsCompanion(
      id: id ?? this.id,
      photo: photo ?? this.photo,
      userDescription: userDescription ?? this.userDescription,
      userLatinName: userLatinName ?? this.userLatinName,
      domainHint: domainHint ?? this.domainHint,
      taxonRank: taxonRank ?? this.taxonRank,
      location: location ?? this.location,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      confirmedSpeciesId: confirmedSpeciesId ?? this.confirmedSpeciesId,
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
    if (photo.present) {
      map['photo'] = Variable<Uint8List>(photo.value);
    }
    if (userDescription.present) {
      map['user_description'] = Variable<String>(userDescription.value);
    }
    if (userLatinName.present) {
      map['user_latin_name'] = Variable<String>(userLatinName.value);
    }
    if (domainHint.present) {
      map['domain_hint'] = Variable<String>(
        $ObservationsTable.$converterdomainHintn.toSql(domainHint.value),
      );
    }
    if (taxonRank.present) {
      map['taxon_rank'] = Variable<String>(
        $ObservationsTable.$convertertaxonRankn.toSql(taxonRank.value),
      );
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (confirmedSpeciesId.present) {
      map['confirmed_species_id'] = Variable<int>(confirmedSpeciesId.value);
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
    return (StringBuffer('ObservationsCompanion(')
          ..write('id: $id, ')
          ..write('photo: $photo, ')
          ..write('userDescription: $userDescription, ')
          ..write('userLatinName: $userLatinName, ')
          ..write('domainHint: $domainHint, ')
          ..write('taxonRank: $taxonRank, ')
          ..write('location: $location, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('confirmedSpeciesId: $confirmedSpeciesId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SpeciesSuggestionsTable extends SpeciesSuggestions
    with TableInfo<$SpeciesSuggestionsTable, SpeciesSuggestion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpeciesSuggestionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _observationIdMeta = const VerificationMeta(
    'observationId',
  );
  @override
  late final GeneratedColumn<int> observationId = GeneratedColumn<int>(
    'observation_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES observations (id)',
    ),
  );
  static const VerificationMeta _scientificNameMeta = const VerificationMeta(
    'scientificName',
  );
  @override
  late final GeneratedColumn<String> scientificName = GeneratedColumn<String>(
    'scientific_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _commonNameMeta = const VerificationMeta(
    'commonName',
  );
  @override
  late final GeneratedColumn<String> commonName = GeneratedColumn<String>(
    'common_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _confidenceScoreMeta = const VerificationMeta(
    'confidenceScore',
  );
  @override
  late final GeneratedColumn<double> confidenceScore = GeneratedColumn<double>(
    'confidence_score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SuggestionSource, String> source =
      GeneratedColumn<String>(
        'source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SuggestionSource>(
        $SpeciesSuggestionsTable.$convertersource,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    observationId,
    scientificName,
    commonName,
    confidenceScore,
    source,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'species_suggestions';
  @override
  VerificationContext validateIntegrity(
    Insertable<SpeciesSuggestion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('observation_id')) {
      context.handle(
        _observationIdMeta,
        observationId.isAcceptableOrUnknown(
          data['observation_id']!,
          _observationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_observationIdMeta);
    }
    if (data.containsKey('scientific_name')) {
      context.handle(
        _scientificNameMeta,
        scientificName.isAcceptableOrUnknown(
          data['scientific_name']!,
          _scientificNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scientificNameMeta);
    }
    if (data.containsKey('common_name')) {
      context.handle(
        _commonNameMeta,
        commonName.isAcceptableOrUnknown(data['common_name']!, _commonNameMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpeciesSuggestion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpeciesSuggestion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      observationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}observation_id'],
      )!,
      scientificName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scientific_name'],
      )!,
      commonName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}common_name'],
      ),
      confidenceScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence_score'],
      ),
      source: $SpeciesSuggestionsTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source'],
        )!,
      ),
    );
  }

  @override
  $SpeciesSuggestionsTable createAlias(String alias) {
    return $SpeciesSuggestionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SuggestionSource, String, String> $convertersource =
      const EnumNameConverter<SuggestionSource>(SuggestionSource.values);
}

class SpeciesSuggestion extends DataClass
    implements Insertable<SpeciesSuggestion> {
  final int id;
  final int observationId;
  final String scientificName;
  final String? commonName;
  final double? confidenceScore;
  final SuggestionSource source;
  const SpeciesSuggestion({
    required this.id,
    required this.observationId,
    required this.scientificName,
    this.commonName,
    this.confidenceScore,
    required this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['observation_id'] = Variable<int>(observationId);
    map['scientific_name'] = Variable<String>(scientificName);
    if (!nullToAbsent || commonName != null) {
      map['common_name'] = Variable<String>(commonName);
    }
    if (!nullToAbsent || confidenceScore != null) {
      map['confidence_score'] = Variable<double>(confidenceScore);
    }
    {
      map['source'] = Variable<String>(
        $SpeciesSuggestionsTable.$convertersource.toSql(source),
      );
    }
    return map;
  }

  SpeciesSuggestionsCompanion toCompanion(bool nullToAbsent) {
    return SpeciesSuggestionsCompanion(
      id: Value(id),
      observationId: Value(observationId),
      scientificName: Value(scientificName),
      commonName: commonName == null && nullToAbsent
          ? const Value.absent()
          : Value(commonName),
      confidenceScore: confidenceScore == null && nullToAbsent
          ? const Value.absent()
          : Value(confidenceScore),
      source: Value(source),
    );
  }

  factory SpeciesSuggestion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpeciesSuggestion(
      id: serializer.fromJson<int>(json['id']),
      observationId: serializer.fromJson<int>(json['observationId']),
      scientificName: serializer.fromJson<String>(json['scientificName']),
      commonName: serializer.fromJson<String?>(json['commonName']),
      confidenceScore: serializer.fromJson<double?>(json['confidenceScore']),
      source: $SpeciesSuggestionsTable.$convertersource.fromJson(
        serializer.fromJson<String>(json['source']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'observationId': serializer.toJson<int>(observationId),
      'scientificName': serializer.toJson<String>(scientificName),
      'commonName': serializer.toJson<String?>(commonName),
      'confidenceScore': serializer.toJson<double?>(confidenceScore),
      'source': serializer.toJson<String>(
        $SpeciesSuggestionsTable.$convertersource.toJson(source),
      ),
    };
  }

  SpeciesSuggestion copyWith({
    int? id,
    int? observationId,
    String? scientificName,
    Value<String?> commonName = const Value.absent(),
    Value<double?> confidenceScore = const Value.absent(),
    SuggestionSource? source,
  }) => SpeciesSuggestion(
    id: id ?? this.id,
    observationId: observationId ?? this.observationId,
    scientificName: scientificName ?? this.scientificName,
    commonName: commonName.present ? commonName.value : this.commonName,
    confidenceScore: confidenceScore.present
        ? confidenceScore.value
        : this.confidenceScore,
    source: source ?? this.source,
  );
  SpeciesSuggestion copyWithCompanion(SpeciesSuggestionsCompanion data) {
    return SpeciesSuggestion(
      id: data.id.present ? data.id.value : this.id,
      observationId: data.observationId.present
          ? data.observationId.value
          : this.observationId,
      scientificName: data.scientificName.present
          ? data.scientificName.value
          : this.scientificName,
      commonName: data.commonName.present
          ? data.commonName.value
          : this.commonName,
      confidenceScore: data.confidenceScore.present
          ? data.confidenceScore.value
          : this.confidenceScore,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpeciesSuggestion(')
          ..write('id: $id, ')
          ..write('observationId: $observationId, ')
          ..write('scientificName: $scientificName, ')
          ..write('commonName: $commonName, ')
          ..write('confidenceScore: $confidenceScore, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    observationId,
    scientificName,
    commonName,
    confidenceScore,
    source,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeciesSuggestion &&
          other.id == this.id &&
          other.observationId == this.observationId &&
          other.scientificName == this.scientificName &&
          other.commonName == this.commonName &&
          other.confidenceScore == this.confidenceScore &&
          other.source == this.source);
}

class SpeciesSuggestionsCompanion extends UpdateCompanion<SpeciesSuggestion> {
  final Value<int> id;
  final Value<int> observationId;
  final Value<String> scientificName;
  final Value<String?> commonName;
  final Value<double?> confidenceScore;
  final Value<SuggestionSource> source;
  const SpeciesSuggestionsCompanion({
    this.id = const Value.absent(),
    this.observationId = const Value.absent(),
    this.scientificName = const Value.absent(),
    this.commonName = const Value.absent(),
    this.confidenceScore = const Value.absent(),
    this.source = const Value.absent(),
  });
  SpeciesSuggestionsCompanion.insert({
    this.id = const Value.absent(),
    required int observationId,
    required String scientificName,
    this.commonName = const Value.absent(),
    this.confidenceScore = const Value.absent(),
    required SuggestionSource source,
  }) : observationId = Value(observationId),
       scientificName = Value(scientificName),
       source = Value(source);
  static Insertable<SpeciesSuggestion> custom({
    Expression<int>? id,
    Expression<int>? observationId,
    Expression<String>? scientificName,
    Expression<String>? commonName,
    Expression<double>? confidenceScore,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (observationId != null) 'observation_id': observationId,
      if (scientificName != null) 'scientific_name': scientificName,
      if (commonName != null) 'common_name': commonName,
      if (confidenceScore != null) 'confidence_score': confidenceScore,
      if (source != null) 'source': source,
    });
  }

  SpeciesSuggestionsCompanion copyWith({
    Value<int>? id,
    Value<int>? observationId,
    Value<String>? scientificName,
    Value<String?>? commonName,
    Value<double?>? confidenceScore,
    Value<SuggestionSource>? source,
  }) {
    return SpeciesSuggestionsCompanion(
      id: id ?? this.id,
      observationId: observationId ?? this.observationId,
      scientificName: scientificName ?? this.scientificName,
      commonName: commonName ?? this.commonName,
      confidenceScore: confidenceScore ?? this.confidenceScore,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (observationId.present) {
      map['observation_id'] = Variable<int>(observationId.value);
    }
    if (scientificName.present) {
      map['scientific_name'] = Variable<String>(scientificName.value);
    }
    if (commonName.present) {
      map['common_name'] = Variable<String>(commonName.value);
    }
    if (confidenceScore.present) {
      map['confidence_score'] = Variable<double>(confidenceScore.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(
        $SpeciesSuggestionsTable.$convertersource.toSql(source.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpeciesSuggestionsCompanion(')
          ..write('id: $id, ')
          ..write('observationId: $observationId, ')
          ..write('scientificName: $scientificName, ')
          ..write('commonName: $commonName, ')
          ..write('confidenceScore: $confidenceScore, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ObservationsTable observations = $ObservationsTable(this);
  late final $SpeciesSuggestionsTable speciesSuggestions =
      $SpeciesSuggestionsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    observations,
    speciesSuggestions,
  ];
}

typedef $$ObservationsTableCreateCompanionBuilder =
    ObservationsCompanion Function({
      Value<int> id,
      required Uint8List photo,
      required String userDescription,
      Value<String?> userLatinName,
      Value<DomainHint?> domainHint,
      Value<TaxonRank?> taxonRank,
      Value<String?> location,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<int?> confirmedSpeciesId,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$ObservationsTableUpdateCompanionBuilder =
    ObservationsCompanion Function({
      Value<int> id,
      Value<Uint8List> photo,
      Value<String> userDescription,
      Value<String?> userLatinName,
      Value<DomainHint?> domainHint,
      Value<TaxonRank?> taxonRank,
      Value<String?> location,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<int?> confirmedSpeciesId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ObservationsTableReferences
    extends BaseReferences<_$AppDatabase, $ObservationsTable, Observation> {
  $$ObservationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SpeciesSuggestionsTable, List<SpeciesSuggestion>>
  _speciesSuggestionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.speciesSuggestions,
        aliasName: 'observations__id__species_suggestions__observation_id',
      );

  $$SpeciesSuggestionsTableProcessedTableManager get speciesSuggestionsRefs {
    final manager = $$SpeciesSuggestionsTableTableManager(
      $_db,
      $_db.speciesSuggestions,
    ).filter((f) => f.observationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _speciesSuggestionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ObservationsTableFilterComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableFilterComposer({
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

  ColumnFilters<Uint8List> get photo => $composableBuilder(
    column: $table.photo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userDescription => $composableBuilder(
    column: $table.userDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userLatinName => $composableBuilder(
    column: $table.userLatinName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DomainHint?, DomainHint, String>
  get domainHint => $composableBuilder(
    column: $table.domainHint,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<TaxonRank?, TaxonRank, String> get taxonRank =>
      $composableBuilder(
        column: $table.taxonRank,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get confirmedSpeciesId => $composableBuilder(
    column: $table.confirmedSpeciesId,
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

  Expression<bool> speciesSuggestionsRefs(
    Expression<bool> Function($$SpeciesSuggestionsTableFilterComposer f) f,
  ) {
    final $$SpeciesSuggestionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.speciesSuggestions,
      getReferencedColumn: (t) => t.observationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeciesSuggestionsTableFilterComposer(
            $db: $db,
            $table: $db.speciesSuggestions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ObservationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableOrderingComposer({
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

  ColumnOrderings<Uint8List> get photo => $composableBuilder(
    column: $table.photo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userDescription => $composableBuilder(
    column: $table.userDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userLatinName => $composableBuilder(
    column: $table.userLatinName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get domainHint => $composableBuilder(
    column: $table.domainHint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taxonRank => $composableBuilder(
    column: $table.taxonRank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get confirmedSpeciesId => $composableBuilder(
    column: $table.confirmedSpeciesId,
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
}

class $$ObservationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<Uint8List> get photo =>
      $composableBuilder(column: $table.photo, builder: (column) => column);

  GeneratedColumn<String> get userDescription => $composableBuilder(
    column: $table.userDescription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userLatinName => $composableBuilder(
    column: $table.userLatinName,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DomainHint?, String> get domainHint =>
      $composableBuilder(
        column: $table.domainHint,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<TaxonRank?, String> get taxonRank =>
      $composableBuilder(column: $table.taxonRank, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<int> get confirmedSpeciesId => $composableBuilder(
    column: $table.confirmedSpeciesId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> speciesSuggestionsRefs<T extends Object>(
    Expression<T> Function($$SpeciesSuggestionsTableAnnotationComposer a) f,
  ) {
    final $$SpeciesSuggestionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.speciesSuggestions,
          getReferencedColumn: (t) => t.observationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SpeciesSuggestionsTableAnnotationComposer(
                $db: $db,
                $table: $db.speciesSuggestions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ObservationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ObservationsTable,
          Observation,
          $$ObservationsTableFilterComposer,
          $$ObservationsTableOrderingComposer,
          $$ObservationsTableAnnotationComposer,
          $$ObservationsTableCreateCompanionBuilder,
          $$ObservationsTableUpdateCompanionBuilder,
          (Observation, $$ObservationsTableReferences),
          Observation,
          PrefetchHooks Function({bool speciesSuggestionsRefs})
        > {
  $$ObservationsTableTableManager(_$AppDatabase db, $ObservationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ObservationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ObservationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ObservationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<Uint8List> photo = const Value.absent(),
                Value<String> userDescription = const Value.absent(),
                Value<String?> userLatinName = const Value.absent(),
                Value<DomainHint?> domainHint = const Value.absent(),
                Value<TaxonRank?> taxonRank = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<int?> confirmedSpeciesId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ObservationsCompanion(
                id: id,
                photo: photo,
                userDescription: userDescription,
                userLatinName: userLatinName,
                domainHint: domainHint,
                taxonRank: taxonRank,
                location: location,
                latitude: latitude,
                longitude: longitude,
                confirmedSpeciesId: confirmedSpeciesId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required Uint8List photo,
                required String userDescription,
                Value<String?> userLatinName = const Value.absent(),
                Value<DomainHint?> domainHint = const Value.absent(),
                Value<TaxonRank?> taxonRank = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<int?> confirmedSpeciesId = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ObservationsCompanion.insert(
                id: id,
                photo: photo,
                userDescription: userDescription,
                userLatinName: userLatinName,
                domainHint: domainHint,
                taxonRank: taxonRank,
                location: location,
                latitude: latitude,
                longitude: longitude,
                confirmedSpeciesId: confirmedSpeciesId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ObservationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({speciesSuggestionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (speciesSuggestionsRefs) db.speciesSuggestions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (speciesSuggestionsRefs)
                    await $_getPrefetchedData<
                      Observation,
                      $ObservationsTable,
                      SpeciesSuggestion
                    >(
                      currentTable: table,
                      referencedTable: $$ObservationsTableReferences
                          ._speciesSuggestionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ObservationsTableReferences(
                            db,
                            table,
                            p0,
                          ).speciesSuggestionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.observationId == item.id,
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

typedef $$ObservationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ObservationsTable,
      Observation,
      $$ObservationsTableFilterComposer,
      $$ObservationsTableOrderingComposer,
      $$ObservationsTableAnnotationComposer,
      $$ObservationsTableCreateCompanionBuilder,
      $$ObservationsTableUpdateCompanionBuilder,
      (Observation, $$ObservationsTableReferences),
      Observation,
      PrefetchHooks Function({bool speciesSuggestionsRefs})
    >;
typedef $$SpeciesSuggestionsTableCreateCompanionBuilder =
    SpeciesSuggestionsCompanion Function({
      Value<int> id,
      required int observationId,
      required String scientificName,
      Value<String?> commonName,
      Value<double?> confidenceScore,
      required SuggestionSource source,
    });
typedef $$SpeciesSuggestionsTableUpdateCompanionBuilder =
    SpeciesSuggestionsCompanion Function({
      Value<int> id,
      Value<int> observationId,
      Value<String> scientificName,
      Value<String?> commonName,
      Value<double?> confidenceScore,
      Value<SuggestionSource> source,
    });

final class $$SpeciesSuggestionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SpeciesSuggestionsTable,
          SpeciesSuggestion
        > {
  $$SpeciesSuggestionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ObservationsTable _observationIdTable(_$AppDatabase db) => db
      .observations
      .createAlias('species_suggestions__observation_id__observations__id');

  $$ObservationsTableProcessedTableManager get observationId {
    final $_column = $_itemColumn<int>('observation_id')!;

    final manager = $$ObservationsTableTableManager(
      $_db,
      $_db.observations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_observationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SpeciesSuggestionsTableFilterComposer
    extends Composer<_$AppDatabase, $SpeciesSuggestionsTable> {
  $$SpeciesSuggestionsTableFilterComposer({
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

  ColumnFilters<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commonName => $composableBuilder(
    column: $table.commonName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidenceScore => $composableBuilder(
    column: $table.confidenceScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SuggestionSource, SuggestionSource, String>
  get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$ObservationsTableFilterComposer get observationId {
    final $$ObservationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.observationId,
      referencedTable: $db.observations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObservationsTableFilterComposer(
            $db: $db,
            $table: $db.observations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SpeciesSuggestionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SpeciesSuggestionsTable> {
  $$SpeciesSuggestionsTableOrderingComposer({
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

  ColumnOrderings<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commonName => $composableBuilder(
    column: $table.commonName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidenceScore => $composableBuilder(
    column: $table.confidenceScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  $$ObservationsTableOrderingComposer get observationId {
    final $$ObservationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.observationId,
      referencedTable: $db.observations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObservationsTableOrderingComposer(
            $db: $db,
            $table: $db.observations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SpeciesSuggestionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpeciesSuggestionsTable> {
  $$SpeciesSuggestionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get commonName => $composableBuilder(
    column: $table.commonName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get confidenceScore => $composableBuilder(
    column: $table.confidenceScore,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<SuggestionSource, String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  $$ObservationsTableAnnotationComposer get observationId {
    final $$ObservationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.observationId,
      referencedTable: $db.observations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObservationsTableAnnotationComposer(
            $db: $db,
            $table: $db.observations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SpeciesSuggestionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SpeciesSuggestionsTable,
          SpeciesSuggestion,
          $$SpeciesSuggestionsTableFilterComposer,
          $$SpeciesSuggestionsTableOrderingComposer,
          $$SpeciesSuggestionsTableAnnotationComposer,
          $$SpeciesSuggestionsTableCreateCompanionBuilder,
          $$SpeciesSuggestionsTableUpdateCompanionBuilder,
          (SpeciesSuggestion, $$SpeciesSuggestionsTableReferences),
          SpeciesSuggestion,
          PrefetchHooks Function({bool observationId})
        > {
  $$SpeciesSuggestionsTableTableManager(
    _$AppDatabase db,
    $SpeciesSuggestionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpeciesSuggestionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpeciesSuggestionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpeciesSuggestionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> observationId = const Value.absent(),
                Value<String> scientificName = const Value.absent(),
                Value<String?> commonName = const Value.absent(),
                Value<double?> confidenceScore = const Value.absent(),
                Value<SuggestionSource> source = const Value.absent(),
              }) => SpeciesSuggestionsCompanion(
                id: id,
                observationId: observationId,
                scientificName: scientificName,
                commonName: commonName,
                confidenceScore: confidenceScore,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int observationId,
                required String scientificName,
                Value<String?> commonName = const Value.absent(),
                Value<double?> confidenceScore = const Value.absent(),
                required SuggestionSource source,
              }) => SpeciesSuggestionsCompanion.insert(
                id: id,
                observationId: observationId,
                scientificName: scientificName,
                commonName: commonName,
                confidenceScore: confidenceScore,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SpeciesSuggestionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({observationId = false}) {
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
                    if (observationId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.observationId,
                                referencedTable:
                                    $$SpeciesSuggestionsTableReferences
                                        ._observationIdTable(db),
                                referencedColumn:
                                    $$SpeciesSuggestionsTableReferences
                                        ._observationIdTable(db)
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

typedef $$SpeciesSuggestionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SpeciesSuggestionsTable,
      SpeciesSuggestion,
      $$SpeciesSuggestionsTableFilterComposer,
      $$SpeciesSuggestionsTableOrderingComposer,
      $$SpeciesSuggestionsTableAnnotationComposer,
      $$SpeciesSuggestionsTableCreateCompanionBuilder,
      $$SpeciesSuggestionsTableUpdateCompanionBuilder,
      (SpeciesSuggestion, $$SpeciesSuggestionsTableReferences),
      SpeciesSuggestion,
      PrefetchHooks Function({bool observationId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ObservationsTableTableManager get observations =>
      $$ObservationsTableTableManager(_db, _db.observations);
  $$SpeciesSuggestionsTableTableManager get speciesSuggestions =>
      $$SpeciesSuggestionsTableTableManager(_db, _db.speciesSuggestions);
}
