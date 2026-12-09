// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_database.dart';

// ignore_for_file: type=lint
class $ClientNotesTable extends ClientNotes
    with TableInfo<$ClientNotesTable, ClientNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientNotesTable(this.attachedDatabase, [this._alias]);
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
      'title', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _contentMeta =
      const VerificationMeta('content');
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
      'content', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _clientIdMeta =
      const VerificationMeta('clientId');
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
      'client_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'REFERENCES clients(id)');
  @override
  List<GeneratedColumn> get $columns => [id, title, content, clientId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'client_notes';
  @override
  VerificationContext validateIntegrity(Insertable<ClientNote> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    }
    if (data.containsKey('client_id')) {
      context.handle(_clientIdMeta,
          clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta));
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClientNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClientNote(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title']),
      content: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content']),
      clientId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}client_id'])!,
    );
  }

  @override
  $ClientNotesTable createAlias(String alias) {
    return $ClientNotesTable(attachedDatabase, alias);
  }
}

class ClientNote extends DataClass implements Insertable<ClientNote> {
  final int id;
  final String? title;
  final String? content;
  final int clientId;
  const ClientNote(
      {required this.id, this.title, this.content, required this.clientId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    map['client_id'] = Variable<int>(clientId);
    return map;
  }

  ClientNotesCompanion toCompanion(bool nullToAbsent) {
    return ClientNotesCompanion(
      id: Value(id),
      title:
          title == null && nullToAbsent ? const Value.absent() : Value(title),
      content: content == null && nullToAbsent
          ? const Value.absent()
          : Value(content),
      clientId: Value(clientId),
    );
  }

  factory ClientNote.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClientNote(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String?>(json['title']),
      content: serializer.fromJson<String?>(json['content']),
      clientId: serializer.fromJson<int>(json['clientId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String?>(title),
      'content': serializer.toJson<String?>(content),
      'clientId': serializer.toJson<int>(clientId),
    };
  }

  ClientNote copyWith(
          {int? id,
          Value<String?> title = const Value.absent(),
          Value<String?> content = const Value.absent(),
          int? clientId}) =>
      ClientNote(
        id: id ?? this.id,
        title: title.present ? title.value : this.title,
        content: content.present ? content.value : this.content,
        clientId: clientId ?? this.clientId,
      );
  ClientNote copyWithCompanion(ClientNotesCompanion data) {
    return ClientNote(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      content: data.content.present ? data.content.value : this.content,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClientNote(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('clientId: $clientId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, content, clientId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientNote &&
          other.id == this.id &&
          other.title == this.title &&
          other.content == this.content &&
          other.clientId == this.clientId);
}

class ClientNotesCompanion extends UpdateCompanion<ClientNote> {
  final Value<int> id;
  final Value<String?> title;
  final Value<String?> content;
  final Value<int> clientId;
  const ClientNotesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.clientId = const Value.absent(),
  });
  ClientNotesCompanion.insert({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    required int clientId,
  }) : clientId = Value(clientId);
  static Insertable<ClientNote> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? content,
    Expression<int>? clientId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (content != null) 'content': content,
      if (clientId != null) 'client_id': clientId,
    });
  }

  ClientNotesCompanion copyWith(
      {Value<int>? id,
      Value<String?>? title,
      Value<String?>? content,
      Value<int>? clientId}) {
    return ClientNotesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      clientId: clientId ?? this.clientId,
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
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientNotesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('clientId: $clientId')
          ..write(')'))
        .toString();
  }
}

class $ClientsLawsuitesTable extends ClientsLawsuites
    with TableInfo<$ClientsLawsuitesTable, ClientLawsuite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientsLawsuitesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _clientIdMeta =
      const VerificationMeta('clientId');
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
      'client_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'REFERENCES clients(id)');
  static const VerificationMeta _lawsuiteIdMeta =
      const VerificationMeta('lawsuiteId');
  @override
  late final GeneratedColumn<int> lawsuiteId = GeneratedColumn<int>(
      'lawsuite_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'REFERENCES lawsuites(id)');
  @override
  List<GeneratedColumn> get $columns => [id, clientId, lawsuiteId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clients_lawsuites';
  @override
  VerificationContext validateIntegrity(Insertable<ClientLawsuite> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_id')) {
      context.handle(_clientIdMeta,
          clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta));
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('lawsuite_id')) {
      context.handle(
          _lawsuiteIdMeta,
          lawsuiteId.isAcceptableOrUnknown(
              data['lawsuite_id']!, _lawsuiteIdMeta));
    } else if (isInserting) {
      context.missing(_lawsuiteIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClientLawsuite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClientLawsuite(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      clientId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}client_id'])!,
      lawsuiteId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}lawsuite_id'])!,
    );
  }

  @override
  $ClientsLawsuitesTable createAlias(String alias) {
    return $ClientsLawsuitesTable(attachedDatabase, alias);
  }
}

class ClientLawsuite extends DataClass implements Insertable<ClientLawsuite> {
  final int id;
  final int clientId;
  final int lawsuiteId;
  const ClientLawsuite(
      {required this.id, required this.clientId, required this.lawsuiteId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_id'] = Variable<int>(clientId);
    map['lawsuite_id'] = Variable<int>(lawsuiteId);
    return map;
  }

  ClientsLawsuitesCompanion toCompanion(bool nullToAbsent) {
    return ClientsLawsuitesCompanion(
      id: Value(id),
      clientId: Value(clientId),
      lawsuiteId: Value(lawsuiteId),
    );
  }

  factory ClientLawsuite.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClientLawsuite(
      id: serializer.fromJson<int>(json['id']),
      clientId: serializer.fromJson<int>(json['clientId']),
      lawsuiteId: serializer.fromJson<int>(json['lawsuiteId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientId': serializer.toJson<int>(clientId),
      'lawsuiteId': serializer.toJson<int>(lawsuiteId),
    };
  }

  ClientLawsuite copyWith({int? id, int? clientId, int? lawsuiteId}) =>
      ClientLawsuite(
        id: id ?? this.id,
        clientId: clientId ?? this.clientId,
        lawsuiteId: lawsuiteId ?? this.lawsuiteId,
      );
  ClientLawsuite copyWithCompanion(ClientsLawsuitesCompanion data) {
    return ClientLawsuite(
      id: data.id.present ? data.id.value : this.id,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      lawsuiteId:
          data.lawsuiteId.present ? data.lawsuiteId.value : this.lawsuiteId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClientLawsuite(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('lawsuiteId: $lawsuiteId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, clientId, lawsuiteId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientLawsuite &&
          other.id == this.id &&
          other.clientId == this.clientId &&
          other.lawsuiteId == this.lawsuiteId);
}

class ClientsLawsuitesCompanion extends UpdateCompanion<ClientLawsuite> {
  final Value<int> id;
  final Value<int> clientId;
  final Value<int> lawsuiteId;
  const ClientsLawsuitesCompanion({
    this.id = const Value.absent(),
    this.clientId = const Value.absent(),
    this.lawsuiteId = const Value.absent(),
  });
  ClientsLawsuitesCompanion.insert({
    this.id = const Value.absent(),
    required int clientId,
    required int lawsuiteId,
  })  : clientId = Value(clientId),
        lawsuiteId = Value(lawsuiteId);
  static Insertable<ClientLawsuite> custom({
    Expression<int>? id,
    Expression<int>? clientId,
    Expression<int>? lawsuiteId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientId != null) 'client_id': clientId,
      if (lawsuiteId != null) 'lawsuite_id': lawsuiteId,
    });
  }

  ClientsLawsuitesCompanion copyWith(
      {Value<int>? id, Value<int>? clientId, Value<int>? lawsuiteId}) {
    return ClientsLawsuitesCompanion(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      lawsuiteId: lawsuiteId ?? this.lawsuiteId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (lawsuiteId.present) {
      map['lawsuite_id'] = Variable<int>(lawsuiteId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientsLawsuitesCompanion(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('lawsuiteId: $lawsuiteId')
          ..write(')'))
        .toString();
  }
}

class $ClientsTable extends Clients with TableInfo<$ClientsTable, Client> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<ClientType, int> type =
      GeneratedColumn<int>('type', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<ClientType>($ClientsTable.$convertertype);
  static const VerificationMeta _idNumberMeta =
      const VerificationMeta('idNumber');
  @override
  late final GeneratedColumn<String> idNumber = GeneratedColumn<String>(
      'id_number', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _taxNumberMeta =
      const VerificationMeta('taxNumber');
  @override
  late final GeneratedColumn<int> taxNumber = GeneratedColumn<int>(
      'tax_number', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _civilStatusMeta =
      const VerificationMeta('civilStatus');
  @override
  late final GeneratedColumn<String> civilStatus = GeneratedColumn<String>(
      'civil_status', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _streetMeta = const VerificationMeta('street');
  @override
  late final GeneratedColumn<String> street = GeneratedColumn<String>(
      'street', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _zipCodeMeta =
      const VerificationMeta('zipCode');
  @override
  late final GeneratedColumn<String> zipCode = GeneratedColumn<String>(
      'zip_code', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
      'city', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        type,
        idNumber,
        taxNumber,
        civilStatus,
        street,
        zipCode,
        city,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clients';
  @override
  VerificationContext validateIntegrity(Insertable<Client> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('id_number')) {
      context.handle(_idNumberMeta,
          idNumber.isAcceptableOrUnknown(data['id_number']!, _idNumberMeta));
    }
    if (data.containsKey('tax_number')) {
      context.handle(_taxNumberMeta,
          taxNumber.isAcceptableOrUnknown(data['tax_number']!, _taxNumberMeta));
    }
    if (data.containsKey('civil_status')) {
      context.handle(
          _civilStatusMeta,
          civilStatus.isAcceptableOrUnknown(
              data['civil_status']!, _civilStatusMeta));
    }
    if (data.containsKey('street')) {
      context.handle(_streetMeta,
          street.isAcceptableOrUnknown(data['street']!, _streetMeta));
    }
    if (data.containsKey('zip_code')) {
      context.handle(_zipCodeMeta,
          zipCode.isAcceptableOrUnknown(data['zip_code']!, _zipCodeMeta));
    }
    if (data.containsKey('city')) {
      context.handle(
          _cityMeta, city.isAcceptableOrUnknown(data['city']!, _cityMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Client map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Client(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: $ClientsTable.$convertertype.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}type'])!),
      idNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id_number']),
      taxNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tax_number']),
      civilStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}civil_status']),
      street: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}street']),
      zipCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}zip_code']),
      city: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}city']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $ClientsTable createAlias(String alias) {
    return $ClientsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ClientType, int, int> $convertertype =
      const EnumIndexConverter<ClientType>(ClientType.values);
}

class Client extends DataClass implements Insertable<Client> {
  final int id;
  final String name;
  final ClientType type;
  final String? idNumber;
  final int? taxNumber;
  final String? civilStatus;
  final String? street;
  final String? zipCode;
  final String? city;
  final DateTime createdAt;
  const Client(
      {required this.id,
      required this.name,
      required this.type,
      this.idNumber,
      this.taxNumber,
      this.civilStatus,
      this.street,
      this.zipCode,
      this.city,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    {
      map['type'] = Variable<int>($ClientsTable.$convertertype.toSql(type));
    }
    if (!nullToAbsent || idNumber != null) {
      map['id_number'] = Variable<String>(idNumber);
    }
    if (!nullToAbsent || taxNumber != null) {
      map['tax_number'] = Variable<int>(taxNumber);
    }
    if (!nullToAbsent || civilStatus != null) {
      map['civil_status'] = Variable<String>(civilStatus);
    }
    if (!nullToAbsent || street != null) {
      map['street'] = Variable<String>(street);
    }
    if (!nullToAbsent || zipCode != null) {
      map['zip_code'] = Variable<String>(zipCode);
    }
    if (!nullToAbsent || city != null) {
      map['city'] = Variable<String>(city);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ClientsCompanion toCompanion(bool nullToAbsent) {
    return ClientsCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      idNumber: idNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(idNumber),
      taxNumber: taxNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(taxNumber),
      civilStatus: civilStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(civilStatus),
      street:
          street == null && nullToAbsent ? const Value.absent() : Value(street),
      zipCode: zipCode == null && nullToAbsent
          ? const Value.absent()
          : Value(zipCode),
      city: city == null && nullToAbsent ? const Value.absent() : Value(city),
      createdAt: Value(createdAt),
    );
  }

  factory Client.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Client(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: $ClientsTable.$convertertype
          .fromJson(serializer.fromJson<int>(json['type'])),
      idNumber: serializer.fromJson<String?>(json['idNumber']),
      taxNumber: serializer.fromJson<int?>(json['taxNumber']),
      civilStatus: serializer.fromJson<String?>(json['civilStatus']),
      street: serializer.fromJson<String?>(json['street']),
      zipCode: serializer.fromJson<String?>(json['zipCode']),
      city: serializer.fromJson<String?>(json['city']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<int>($ClientsTable.$convertertype.toJson(type)),
      'idNumber': serializer.toJson<String?>(idNumber),
      'taxNumber': serializer.toJson<int?>(taxNumber),
      'civilStatus': serializer.toJson<String?>(civilStatus),
      'street': serializer.toJson<String?>(street),
      'zipCode': serializer.toJson<String?>(zipCode),
      'city': serializer.toJson<String?>(city),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Client copyWith(
          {int? id,
          String? name,
          ClientType? type,
          Value<String?> idNumber = const Value.absent(),
          Value<int?> taxNumber = const Value.absent(),
          Value<String?> civilStatus = const Value.absent(),
          Value<String?> street = const Value.absent(),
          Value<String?> zipCode = const Value.absent(),
          Value<String?> city = const Value.absent(),
          DateTime? createdAt}) =>
      Client(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        idNumber: idNumber.present ? idNumber.value : this.idNumber,
        taxNumber: taxNumber.present ? taxNumber.value : this.taxNumber,
        civilStatus: civilStatus.present ? civilStatus.value : this.civilStatus,
        street: street.present ? street.value : this.street,
        zipCode: zipCode.present ? zipCode.value : this.zipCode,
        city: city.present ? city.value : this.city,
        createdAt: createdAt ?? this.createdAt,
      );
  Client copyWithCompanion(ClientsCompanion data) {
    return Client(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      idNumber: data.idNumber.present ? data.idNumber.value : this.idNumber,
      taxNumber: data.taxNumber.present ? data.taxNumber.value : this.taxNumber,
      civilStatus:
          data.civilStatus.present ? data.civilStatus.value : this.civilStatus,
      street: data.street.present ? data.street.value : this.street,
      zipCode: data.zipCode.present ? data.zipCode.value : this.zipCode,
      city: data.city.present ? data.city.value : this.city,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Client(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('idNumber: $idNumber, ')
          ..write('taxNumber: $taxNumber, ')
          ..write('civilStatus: $civilStatus, ')
          ..write('street: $street, ')
          ..write('zipCode: $zipCode, ')
          ..write('city: $city, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, type, idNumber, taxNumber,
      civilStatus, street, zipCode, city, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Client &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.idNumber == this.idNumber &&
          other.taxNumber == this.taxNumber &&
          other.civilStatus == this.civilStatus &&
          other.street == this.street &&
          other.zipCode == this.zipCode &&
          other.city == this.city &&
          other.createdAt == this.createdAt);
}

class ClientsCompanion extends UpdateCompanion<Client> {
  final Value<int> id;
  final Value<String> name;
  final Value<ClientType> type;
  final Value<String?> idNumber;
  final Value<int?> taxNumber;
  final Value<String?> civilStatus;
  final Value<String?> street;
  final Value<String?> zipCode;
  final Value<String?> city;
  final Value<DateTime> createdAt;
  const ClientsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.idNumber = const Value.absent(),
    this.taxNumber = const Value.absent(),
    this.civilStatus = const Value.absent(),
    this.street = const Value.absent(),
    this.zipCode = const Value.absent(),
    this.city = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ClientsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required ClientType type,
    this.idNumber = const Value.absent(),
    this.taxNumber = const Value.absent(),
    this.civilStatus = const Value.absent(),
    this.street = const Value.absent(),
    this.zipCode = const Value.absent(),
    this.city = const Value.absent(),
    required DateTime createdAt,
  })  : name = Value(name),
        type = Value(type),
        createdAt = Value(createdAt);
  static Insertable<Client> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? type,
    Expression<String>? idNumber,
    Expression<int>? taxNumber,
    Expression<String>? civilStatus,
    Expression<String>? street,
    Expression<String>? zipCode,
    Expression<String>? city,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (idNumber != null) 'id_number': idNumber,
      if (taxNumber != null) 'tax_number': taxNumber,
      if (civilStatus != null) 'civil_status': civilStatus,
      if (street != null) 'street': street,
      if (zipCode != null) 'zip_code': zipCode,
      if (city != null) 'city': city,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ClientsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<ClientType>? type,
      Value<String?>? idNumber,
      Value<int?>? taxNumber,
      Value<String?>? civilStatus,
      Value<String?>? street,
      Value<String?>? zipCode,
      Value<String?>? city,
      Value<DateTime>? createdAt}) {
    return ClientsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      idNumber: idNumber ?? this.idNumber,
      taxNumber: taxNumber ?? this.taxNumber,
      civilStatus: civilStatus ?? this.civilStatus,
      street: street ?? this.street,
      zipCode: zipCode ?? this.zipCode,
      city: city ?? this.city,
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
    if (type.present) {
      map['type'] =
          Variable<int>($ClientsTable.$convertertype.toSql(type.value));
    }
    if (idNumber.present) {
      map['id_number'] = Variable<String>(idNumber.value);
    }
    if (taxNumber.present) {
      map['tax_number'] = Variable<int>(taxNumber.value);
    }
    if (civilStatus.present) {
      map['civil_status'] = Variable<String>(civilStatus.value);
    }
    if (street.present) {
      map['street'] = Variable<String>(street.value);
    }
    if (zipCode.present) {
      map['zip_code'] = Variable<String>(zipCode.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('idNumber: $idNumber, ')
          ..write('taxNumber: $taxNumber, ')
          ..write('civilStatus: $civilStatus, ')
          ..write('street: $street, ')
          ..write('zipCode: $zipCode, ')
          ..write('city: $city, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ContactsTable extends Contacts with TableInfo<$ContactsTable, Contact> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContactsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  @override
  late final GeneratedColumnWithTypeConverter<ContactType, int> contactType =
      GeneratedColumn<int>('contact_type', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<ContactType>($ContactsTable.$convertercontactType);
  static const VerificationMeta _contactMeta =
      const VerificationMeta('contact');
  @override
  late final GeneratedColumn<String> contact = GeneratedColumn<String>(
      'contact', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _clientIdMeta =
      const VerificationMeta('clientId');
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
      'client_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'REFERENCES clients(id)');
  @override
  List<GeneratedColumn> get $columns => [id, contactType, contact, clientId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contacts';
  @override
  VerificationContext validateIntegrity(Insertable<Contact> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('contact')) {
      context.handle(_contactMeta,
          contact.isAcceptableOrUnknown(data['contact']!, _contactMeta));
    }
    if (data.containsKey('client_id')) {
      context.handle(_clientIdMeta,
          clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta));
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Contact map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Contact(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      contactType: $ContactsTable.$convertercontactType.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}contact_type'])!),
      contact: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contact']),
      clientId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}client_id'])!,
    );
  }

  @override
  $ContactsTable createAlias(String alias) {
    return $ContactsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ContactType, int, int> $convertercontactType =
      const EnumIndexConverter<ContactType>(ContactType.values);
}

class Contact extends DataClass implements Insertable<Contact> {
  final int id;
  final ContactType contactType;
  final String? contact;
  final int clientId;
  const Contact(
      {required this.id,
      required this.contactType,
      this.contact,
      required this.clientId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['contact_type'] = Variable<int>(
          $ContactsTable.$convertercontactType.toSql(contactType));
    }
    if (!nullToAbsent || contact != null) {
      map['contact'] = Variable<String>(contact);
    }
    map['client_id'] = Variable<int>(clientId);
    return map;
  }

  ContactsCompanion toCompanion(bool nullToAbsent) {
    return ContactsCompanion(
      id: Value(id),
      contactType: Value(contactType),
      contact: contact == null && nullToAbsent
          ? const Value.absent()
          : Value(contact),
      clientId: Value(clientId),
    );
  }

  factory Contact.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Contact(
      id: serializer.fromJson<int>(json['id']),
      contactType: $ContactsTable.$convertercontactType
          .fromJson(serializer.fromJson<int>(json['contactType'])),
      contact: serializer.fromJson<String?>(json['contact']),
      clientId: serializer.fromJson<int>(json['clientId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contactType': serializer.toJson<int>(
          $ContactsTable.$convertercontactType.toJson(contactType)),
      'contact': serializer.toJson<String?>(contact),
      'clientId': serializer.toJson<int>(clientId),
    };
  }

  Contact copyWith(
          {int? id,
          ContactType? contactType,
          Value<String?> contact = const Value.absent(),
          int? clientId}) =>
      Contact(
        id: id ?? this.id,
        contactType: contactType ?? this.contactType,
        contact: contact.present ? contact.value : this.contact,
        clientId: clientId ?? this.clientId,
      );
  Contact copyWithCompanion(ContactsCompanion data) {
    return Contact(
      id: data.id.present ? data.id.value : this.id,
      contactType:
          data.contactType.present ? data.contactType.value : this.contactType,
      contact: data.contact.present ? data.contact.value : this.contact,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Contact(')
          ..write('id: $id, ')
          ..write('contactType: $contactType, ')
          ..write('contact: $contact, ')
          ..write('clientId: $clientId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, contactType, contact, clientId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Contact &&
          other.id == this.id &&
          other.contactType == this.contactType &&
          other.contact == this.contact &&
          other.clientId == this.clientId);
}

class ContactsCompanion extends UpdateCompanion<Contact> {
  final Value<int> id;
  final Value<ContactType> contactType;
  final Value<String?> contact;
  final Value<int> clientId;
  const ContactsCompanion({
    this.id = const Value.absent(),
    this.contactType = const Value.absent(),
    this.contact = const Value.absent(),
    this.clientId = const Value.absent(),
  });
  ContactsCompanion.insert({
    this.id = const Value.absent(),
    required ContactType contactType,
    this.contact = const Value.absent(),
    required int clientId,
  })  : contactType = Value(contactType),
        clientId = Value(clientId);
  static Insertable<Contact> custom({
    Expression<int>? id,
    Expression<int>? contactType,
    Expression<String>? contact,
    Expression<int>? clientId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contactType != null) 'contact_type': contactType,
      if (contact != null) 'contact': contact,
      if (clientId != null) 'client_id': clientId,
    });
  }

  ContactsCompanion copyWith(
      {Value<int>? id,
      Value<ContactType>? contactType,
      Value<String?>? contact,
      Value<int>? clientId}) {
    return ContactsCompanion(
      id: id ?? this.id,
      contactType: contactType ?? this.contactType,
      contact: contact ?? this.contact,
      clientId: clientId ?? this.clientId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contactType.present) {
      map['contact_type'] = Variable<int>(
          $ContactsTable.$convertercontactType.toSql(contactType.value));
    }
    if (contact.present) {
      map['contact'] = Variable<String>(contact.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContactsCompanion(')
          ..write('id: $id, ')
          ..write('contactType: $contactType, ')
          ..write('contact: $contact, ')
          ..write('clientId: $clientId')
          ..write(')'))
        .toString();
  }
}

class $LawsuiteNotesTable extends LawsuiteNotes
    with TableInfo<$LawsuiteNotesTable, LawsuiteNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LawsuiteNotesTable(this.attachedDatabase, [this._alias]);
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
      'title', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _contentMeta =
      const VerificationMeta('content');
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
      'content', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lawsuiteIdMeta =
      const VerificationMeta('lawsuiteId');
  @override
  late final GeneratedColumn<int> lawsuiteId = GeneratedColumn<int>(
      'lawsuite_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'REFERENCES lawsuites(id)');
  @override
  List<GeneratedColumn> get $columns => [id, title, content, lawsuiteId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lawsuite_notes';
  @override
  VerificationContext validateIntegrity(Insertable<LawsuiteNote> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    }
    if (data.containsKey('lawsuite_id')) {
      context.handle(
          _lawsuiteIdMeta,
          lawsuiteId.isAcceptableOrUnknown(
              data['lawsuite_id']!, _lawsuiteIdMeta));
    } else if (isInserting) {
      context.missing(_lawsuiteIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LawsuiteNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LawsuiteNote(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title']),
      content: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content']),
      lawsuiteId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}lawsuite_id'])!,
    );
  }

  @override
  $LawsuiteNotesTable createAlias(String alias) {
    return $LawsuiteNotesTable(attachedDatabase, alias);
  }
}

class LawsuiteNote extends DataClass implements Insertable<LawsuiteNote> {
  final int id;
  final String? title;
  final String? content;
  final int lawsuiteId;
  const LawsuiteNote(
      {required this.id, this.title, this.content, required this.lawsuiteId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    map['lawsuite_id'] = Variable<int>(lawsuiteId);
    return map;
  }

  LawsuiteNotesCompanion toCompanion(bool nullToAbsent) {
    return LawsuiteNotesCompanion(
      id: Value(id),
      title:
          title == null && nullToAbsent ? const Value.absent() : Value(title),
      content: content == null && nullToAbsent
          ? const Value.absent()
          : Value(content),
      lawsuiteId: Value(lawsuiteId),
    );
  }

  factory LawsuiteNote.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LawsuiteNote(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String?>(json['title']),
      content: serializer.fromJson<String?>(json['content']),
      lawsuiteId: serializer.fromJson<int>(json['lawsuiteId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String?>(title),
      'content': serializer.toJson<String?>(content),
      'lawsuiteId': serializer.toJson<int>(lawsuiteId),
    };
  }

  LawsuiteNote copyWith(
          {int? id,
          Value<String?> title = const Value.absent(),
          Value<String?> content = const Value.absent(),
          int? lawsuiteId}) =>
      LawsuiteNote(
        id: id ?? this.id,
        title: title.present ? title.value : this.title,
        content: content.present ? content.value : this.content,
        lawsuiteId: lawsuiteId ?? this.lawsuiteId,
      );
  LawsuiteNote copyWithCompanion(LawsuiteNotesCompanion data) {
    return LawsuiteNote(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      content: data.content.present ? data.content.value : this.content,
      lawsuiteId:
          data.lawsuiteId.present ? data.lawsuiteId.value : this.lawsuiteId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LawsuiteNote(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('lawsuiteId: $lawsuiteId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, content, lawsuiteId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LawsuiteNote &&
          other.id == this.id &&
          other.title == this.title &&
          other.content == this.content &&
          other.lawsuiteId == this.lawsuiteId);
}

class LawsuiteNotesCompanion extends UpdateCompanion<LawsuiteNote> {
  final Value<int> id;
  final Value<String?> title;
  final Value<String?> content;
  final Value<int> lawsuiteId;
  const LawsuiteNotesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.lawsuiteId = const Value.absent(),
  });
  LawsuiteNotesCompanion.insert({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    required int lawsuiteId,
  }) : lawsuiteId = Value(lawsuiteId);
  static Insertable<LawsuiteNote> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? content,
    Expression<int>? lawsuiteId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (content != null) 'content': content,
      if (lawsuiteId != null) 'lawsuite_id': lawsuiteId,
    });
  }

  LawsuiteNotesCompanion copyWith(
      {Value<int>? id,
      Value<String?>? title,
      Value<String?>? content,
      Value<int>? lawsuiteId}) {
    return LawsuiteNotesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      lawsuiteId: lawsuiteId ?? this.lawsuiteId,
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
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (lawsuiteId.present) {
      map['lawsuite_id'] = Variable<int>(lawsuiteId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LawsuiteNotesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('lawsuiteId: $lawsuiteId')
          ..write(')'))
        .toString();
  }
}

class $LawsuitesTable extends Lawsuites
    with TableInfo<$LawsuitesTable, Lawsuite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LawsuitesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<LawsuiteState, int> state =
      GeneratedColumn<int>('state', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<LawsuiteState>($LawsuitesTable.$converterstate);
  static const VerificationMeta _againstMeta =
      const VerificationMeta('against');
  @override
  late final GeneratedColumn<String> against = GeneratedColumn<String>(
      'against', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _processNumberMeta =
      const VerificationMeta('processNumber');
  @override
  late final GeneratedColumn<String> processNumber = GeneratedColumn<String>(
      'process_number', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _districtMeta =
      const VerificationMeta('district');
  @override
  late final GeneratedColumn<String> district = GeneratedColumn<String>(
      'district', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _courtMeta = const VerificationMeta('court');
  @override
  late final GeneratedColumn<String> court = GeneratedColumn<String>(
      'court', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _judgementMeta =
      const VerificationMeta('judgement');
  @override
  late final GeneratedColumn<String> judgement = GeneratedColumn<String>(
      'judgement', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _formMeta = const VerificationMeta('form');
  @override
  late final GeneratedColumn<String> form = GeneratedColumn<String>(
      'form', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _legalSupportNumberMeta =
      const VerificationMeta('legalSupportNumber');
  @override
  late final GeneratedColumn<String> legalSupportNumber =
      GeneratedColumn<String>('legal_support_number', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        state,
        against,
        processNumber,
        district,
        court,
        judgement,
        form,
        legalSupportNumber,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lawsuites';
  @override
  VerificationContext validateIntegrity(Insertable<Lawsuite> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('against')) {
      context.handle(_againstMeta,
          against.isAcceptableOrUnknown(data['against']!, _againstMeta));
    }
    if (data.containsKey('process_number')) {
      context.handle(
          _processNumberMeta,
          processNumber.isAcceptableOrUnknown(
              data['process_number']!, _processNumberMeta));
    }
    if (data.containsKey('district')) {
      context.handle(_districtMeta,
          district.isAcceptableOrUnknown(data['district']!, _districtMeta));
    }
    if (data.containsKey('court')) {
      context.handle(
          _courtMeta, court.isAcceptableOrUnknown(data['court']!, _courtMeta));
    }
    if (data.containsKey('judgement')) {
      context.handle(_judgementMeta,
          judgement.isAcceptableOrUnknown(data['judgement']!, _judgementMeta));
    }
    if (data.containsKey('form')) {
      context.handle(
          _formMeta, form.isAcceptableOrUnknown(data['form']!, _formMeta));
    }
    if (data.containsKey('legal_support_number')) {
      context.handle(
          _legalSupportNumberMeta,
          legalSupportNumber.isAcceptableOrUnknown(
              data['legal_support_number']!, _legalSupportNumberMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Lawsuite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Lawsuite(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      state: $LawsuitesTable.$converterstate.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}state'])!),
      against: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}against']),
      processNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}process_number']),
      district: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}district']),
      court: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}court']),
      judgement: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}judgement']),
      form: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}form']),
      legalSupportNumber: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}legal_support_number']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $LawsuitesTable createAlias(String alias) {
    return $LawsuitesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<LawsuiteState, int, int> $converterstate =
      const EnumIndexConverter<LawsuiteState>(LawsuiteState.values);
}

class Lawsuite extends DataClass implements Insertable<Lawsuite> {
  final int id;
  final String name;
  final LawsuiteState state;
  final String? against;
  final String? processNumber;
  final String? district;
  final String? court;
  final String? judgement;
  final String? form;
  final String? legalSupportNumber;
  final DateTime createdAt;
  const Lawsuite(
      {required this.id,
      required this.name,
      required this.state,
      this.against,
      this.processNumber,
      this.district,
      this.court,
      this.judgement,
      this.form,
      this.legalSupportNumber,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    {
      map['state'] =
          Variable<int>($LawsuitesTable.$converterstate.toSql(state));
    }
    if (!nullToAbsent || against != null) {
      map['against'] = Variable<String>(against);
    }
    if (!nullToAbsent || processNumber != null) {
      map['process_number'] = Variable<String>(processNumber);
    }
    if (!nullToAbsent || district != null) {
      map['district'] = Variable<String>(district);
    }
    if (!nullToAbsent || court != null) {
      map['court'] = Variable<String>(court);
    }
    if (!nullToAbsent || judgement != null) {
      map['judgement'] = Variable<String>(judgement);
    }
    if (!nullToAbsent || form != null) {
      map['form'] = Variable<String>(form);
    }
    if (!nullToAbsent || legalSupportNumber != null) {
      map['legal_support_number'] = Variable<String>(legalSupportNumber);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LawsuitesCompanion toCompanion(bool nullToAbsent) {
    return LawsuitesCompanion(
      id: Value(id),
      name: Value(name),
      state: Value(state),
      against: against == null && nullToAbsent
          ? const Value.absent()
          : Value(against),
      processNumber: processNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(processNumber),
      district: district == null && nullToAbsent
          ? const Value.absent()
          : Value(district),
      court:
          court == null && nullToAbsent ? const Value.absent() : Value(court),
      judgement: judgement == null && nullToAbsent
          ? const Value.absent()
          : Value(judgement),
      form: form == null && nullToAbsent ? const Value.absent() : Value(form),
      legalSupportNumber: legalSupportNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(legalSupportNumber),
      createdAt: Value(createdAt),
    );
  }

  factory Lawsuite.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Lawsuite(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      state: $LawsuitesTable.$converterstate
          .fromJson(serializer.fromJson<int>(json['state'])),
      against: serializer.fromJson<String?>(json['against']),
      processNumber: serializer.fromJson<String?>(json['processNumber']),
      district: serializer.fromJson<String?>(json['district']),
      court: serializer.fromJson<String?>(json['court']),
      judgement: serializer.fromJson<String?>(json['judgement']),
      form: serializer.fromJson<String?>(json['form']),
      legalSupportNumber:
          serializer.fromJson<String?>(json['legalSupportNumber']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'state':
          serializer.toJson<int>($LawsuitesTable.$converterstate.toJson(state)),
      'against': serializer.toJson<String?>(against),
      'processNumber': serializer.toJson<String?>(processNumber),
      'district': serializer.toJson<String?>(district),
      'court': serializer.toJson<String?>(court),
      'judgement': serializer.toJson<String?>(judgement),
      'form': serializer.toJson<String?>(form),
      'legalSupportNumber': serializer.toJson<String?>(legalSupportNumber),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Lawsuite copyWith(
          {int? id,
          String? name,
          LawsuiteState? state,
          Value<String?> against = const Value.absent(),
          Value<String?> processNumber = const Value.absent(),
          Value<String?> district = const Value.absent(),
          Value<String?> court = const Value.absent(),
          Value<String?> judgement = const Value.absent(),
          Value<String?> form = const Value.absent(),
          Value<String?> legalSupportNumber = const Value.absent(),
          DateTime? createdAt}) =>
      Lawsuite(
        id: id ?? this.id,
        name: name ?? this.name,
        state: state ?? this.state,
        against: against.present ? against.value : this.against,
        processNumber:
            processNumber.present ? processNumber.value : this.processNumber,
        district: district.present ? district.value : this.district,
        court: court.present ? court.value : this.court,
        judgement: judgement.present ? judgement.value : this.judgement,
        form: form.present ? form.value : this.form,
        legalSupportNumber: legalSupportNumber.present
            ? legalSupportNumber.value
            : this.legalSupportNumber,
        createdAt: createdAt ?? this.createdAt,
      );
  Lawsuite copyWithCompanion(LawsuitesCompanion data) {
    return Lawsuite(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      state: data.state.present ? data.state.value : this.state,
      against: data.against.present ? data.against.value : this.against,
      processNumber: data.processNumber.present
          ? data.processNumber.value
          : this.processNumber,
      district: data.district.present ? data.district.value : this.district,
      court: data.court.present ? data.court.value : this.court,
      judgement: data.judgement.present ? data.judgement.value : this.judgement,
      form: data.form.present ? data.form.value : this.form,
      legalSupportNumber: data.legalSupportNumber.present
          ? data.legalSupportNumber.value
          : this.legalSupportNumber,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Lawsuite(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('state: $state, ')
          ..write('against: $against, ')
          ..write('processNumber: $processNumber, ')
          ..write('district: $district, ')
          ..write('court: $court, ')
          ..write('judgement: $judgement, ')
          ..write('form: $form, ')
          ..write('legalSupportNumber: $legalSupportNumber, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, state, against, processNumber,
      district, court, judgement, form, legalSupportNumber, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Lawsuite &&
          other.id == this.id &&
          other.name == this.name &&
          other.state == this.state &&
          other.against == this.against &&
          other.processNumber == this.processNumber &&
          other.district == this.district &&
          other.court == this.court &&
          other.judgement == this.judgement &&
          other.form == this.form &&
          other.legalSupportNumber == this.legalSupportNumber &&
          other.createdAt == this.createdAt);
}

class LawsuitesCompanion extends UpdateCompanion<Lawsuite> {
  final Value<int> id;
  final Value<String> name;
  final Value<LawsuiteState> state;
  final Value<String?> against;
  final Value<String?> processNumber;
  final Value<String?> district;
  final Value<String?> court;
  final Value<String?> judgement;
  final Value<String?> form;
  final Value<String?> legalSupportNumber;
  final Value<DateTime> createdAt;
  const LawsuitesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.state = const Value.absent(),
    this.against = const Value.absent(),
    this.processNumber = const Value.absent(),
    this.district = const Value.absent(),
    this.court = const Value.absent(),
    this.judgement = const Value.absent(),
    this.form = const Value.absent(),
    this.legalSupportNumber = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  LawsuitesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required LawsuiteState state,
    this.against = const Value.absent(),
    this.processNumber = const Value.absent(),
    this.district = const Value.absent(),
    this.court = const Value.absent(),
    this.judgement = const Value.absent(),
    this.form = const Value.absent(),
    this.legalSupportNumber = const Value.absent(),
    required DateTime createdAt,
  })  : name = Value(name),
        state = Value(state),
        createdAt = Value(createdAt);
  static Insertable<Lawsuite> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? state,
    Expression<String>? against,
    Expression<String>? processNumber,
    Expression<String>? district,
    Expression<String>? court,
    Expression<String>? judgement,
    Expression<String>? form,
    Expression<String>? legalSupportNumber,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (state != null) 'state': state,
      if (against != null) 'against': against,
      if (processNumber != null) 'process_number': processNumber,
      if (district != null) 'district': district,
      if (court != null) 'court': court,
      if (judgement != null) 'judgement': judgement,
      if (form != null) 'form': form,
      if (legalSupportNumber != null)
        'legal_support_number': legalSupportNumber,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  LawsuitesCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<LawsuiteState>? state,
      Value<String?>? against,
      Value<String?>? processNumber,
      Value<String?>? district,
      Value<String?>? court,
      Value<String?>? judgement,
      Value<String?>? form,
      Value<String?>? legalSupportNumber,
      Value<DateTime>? createdAt}) {
    return LawsuitesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      state: state ?? this.state,
      against: against ?? this.against,
      processNumber: processNumber ?? this.processNumber,
      district: district ?? this.district,
      court: court ?? this.court,
      judgement: judgement ?? this.judgement,
      form: form ?? this.form,
      legalSupportNumber: legalSupportNumber ?? this.legalSupportNumber,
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
    if (state.present) {
      map['state'] =
          Variable<int>($LawsuitesTable.$converterstate.toSql(state.value));
    }
    if (against.present) {
      map['against'] = Variable<String>(against.value);
    }
    if (processNumber.present) {
      map['process_number'] = Variable<String>(processNumber.value);
    }
    if (district.present) {
      map['district'] = Variable<String>(district.value);
    }
    if (court.present) {
      map['court'] = Variable<String>(court.value);
    }
    if (judgement.present) {
      map['judgement'] = Variable<String>(judgement.value);
    }
    if (form.present) {
      map['form'] = Variable<String>(form.value);
    }
    if (legalSupportNumber.present) {
      map['legal_support_number'] = Variable<String>(legalSupportNumber.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LawsuitesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('state: $state, ')
          ..write('against: $against, ')
          ..write('processNumber: $processNumber, ')
          ..write('district: $district, ')
          ..write('court: $court, ')
          ..write('judgement: $judgement, ')
          ..write('form: $form, ')
          ..write('legalSupportNumber: $legalSupportNumber, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(Insertable<Setting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final int id;
  final String name;
  final String value;
  const Setting({required this.id, required this.name, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      id: Value(id),
      name: Value(name),
      value: Value(value),
    );
  }

  factory Setting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'value': serializer.toJson<String>(value),
    };
  }

  Setting copyWith({int? id, String? name, String? value}) => Setting(
        id: id ?? this.id,
        name: name ?? this.name,
        value: value ?? this.value,
      );
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting &&
          other.id == this.id &&
          other.name == this.name &&
          other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> value;
  const SettingsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.value = const Value.absent(),
  });
  SettingsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String value,
  })  : name = Value(name),
        value = Value(value);
  static Insertable<Setting> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? value,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (value != null) 'value': value,
    });
  }

  SettingsCompanion copyWith(
      {Value<int>? id, Value<String>? name, Value<String>? value}) {
    return SettingsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      value: value ?? this.value,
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
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }
}

class $AlertsTable extends Alerts with TableInfo<$AlertsTable, Alert> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlertsTable(this.attachedDatabase, [this._alias]);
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
      'title', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _contentMeta =
      const VerificationMeta('content');
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
      'content', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<AlertType, int> type =
      GeneratedColumn<int>('type', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<AlertType>($AlertsTable.$convertertype);
  static const VerificationMeta _emittedMeta =
      const VerificationMeta('emitted');
  @override
  late final GeneratedColumn<bool> emitted = GeneratedColumn<bool>(
      'emitted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("emitted" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _emitAtMeta = const VerificationMeta('emitAt');
  @override
  late final GeneratedColumn<DateTime> emitAt = GeneratedColumn<DateTime>(
      'emit_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _metadataMeta =
      const VerificationMeta('metadata');
  @override
  late final GeneratedColumn<String> metadata = GeneratedColumn<String>(
      'metadata', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, title, content, type, emitted, emitAt, createdAt, metadata];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alerts';
  @override
  VerificationContext validateIntegrity(Insertable<Alert> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    }
    if (data.containsKey('emitted')) {
      context.handle(_emittedMeta,
          emitted.isAcceptableOrUnknown(data['emitted']!, _emittedMeta));
    }
    if (data.containsKey('emit_at')) {
      context.handle(_emitAtMeta,
          emitAt.isAcceptableOrUnknown(data['emit_at']!, _emitAtMeta));
    } else if (isInserting) {
      context.missing(_emitAtMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('metadata')) {
      context.handle(_metadataMeta,
          metadata.isAcceptableOrUnknown(data['metadata']!, _metadataMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Alert map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Alert(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title']),
      content: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content']),
      type: $AlertsTable.$convertertype.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}type'])!),
      emitted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}emitted'])!,
      emitAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}emit_at'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      metadata: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}metadata']),
    );
  }

  @override
  $AlertsTable createAlias(String alias) {
    return $AlertsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AlertType, int, int> $convertertype =
      const EnumIndexConverter<AlertType>(AlertType.values);
}

class Alert extends DataClass implements Insertable<Alert> {
  final int id;
  final String? title;
  final String? content;
  final AlertType type;
  final bool emitted;
  final DateTime emitAt;
  final DateTime createdAt;
  final String? metadata;
  const Alert(
      {required this.id,
      this.title,
      this.content,
      required this.type,
      required this.emitted,
      required this.emitAt,
      required this.createdAt,
      this.metadata});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    {
      map['type'] = Variable<int>($AlertsTable.$convertertype.toSql(type));
    }
    map['emitted'] = Variable<bool>(emitted);
    map['emit_at'] = Variable<DateTime>(emitAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || metadata != null) {
      map['metadata'] = Variable<String>(metadata);
    }
    return map;
  }

  AlertsCompanion toCompanion(bool nullToAbsent) {
    return AlertsCompanion(
      id: Value(id),
      title:
          title == null && nullToAbsent ? const Value.absent() : Value(title),
      content: content == null && nullToAbsent
          ? const Value.absent()
          : Value(content),
      type: Value(type),
      emitted: Value(emitted),
      emitAt: Value(emitAt),
      createdAt: Value(createdAt),
      metadata: metadata == null && nullToAbsent
          ? const Value.absent()
          : Value(metadata),
    );
  }

  factory Alert.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Alert(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String?>(json['title']),
      content: serializer.fromJson<String?>(json['content']),
      type: $AlertsTable.$convertertype
          .fromJson(serializer.fromJson<int>(json['type'])),
      emitted: serializer.fromJson<bool>(json['emitted']),
      emitAt: serializer.fromJson<DateTime>(json['emitAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      metadata: serializer.fromJson<String?>(json['metadata']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String?>(title),
      'content': serializer.toJson<String?>(content),
      'type': serializer.toJson<int>($AlertsTable.$convertertype.toJson(type)),
      'emitted': serializer.toJson<bool>(emitted),
      'emitAt': serializer.toJson<DateTime>(emitAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'metadata': serializer.toJson<String?>(metadata),
    };
  }

  Alert copyWith(
          {int? id,
          Value<String?> title = const Value.absent(),
          Value<String?> content = const Value.absent(),
          AlertType? type,
          bool? emitted,
          DateTime? emitAt,
          DateTime? createdAt,
          Value<String?> metadata = const Value.absent()}) =>
      Alert(
        id: id ?? this.id,
        title: title.present ? title.value : this.title,
        content: content.present ? content.value : this.content,
        type: type ?? this.type,
        emitted: emitted ?? this.emitted,
        emitAt: emitAt ?? this.emitAt,
        createdAt: createdAt ?? this.createdAt,
        metadata: metadata.present ? metadata.value : this.metadata,
      );
  Alert copyWithCompanion(AlertsCompanion data) {
    return Alert(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      content: data.content.present ? data.content.value : this.content,
      type: data.type.present ? data.type.value : this.type,
      emitted: data.emitted.present ? data.emitted.value : this.emitted,
      emitAt: data.emitAt.present ? data.emitAt.value : this.emitAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      metadata: data.metadata.present ? data.metadata.value : this.metadata,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Alert(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('type: $type, ')
          ..write('emitted: $emitted, ')
          ..write('emitAt: $emitAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('metadata: $metadata')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, title, content, type, emitted, emitAt, createdAt, metadata);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Alert &&
          other.id == this.id &&
          other.title == this.title &&
          other.content == this.content &&
          other.type == this.type &&
          other.emitted == this.emitted &&
          other.emitAt == this.emitAt &&
          other.createdAt == this.createdAt &&
          other.metadata == this.metadata);
}

class AlertsCompanion extends UpdateCompanion<Alert> {
  final Value<int> id;
  final Value<String?> title;
  final Value<String?> content;
  final Value<AlertType> type;
  final Value<bool> emitted;
  final Value<DateTime> emitAt;
  final Value<DateTime> createdAt;
  final Value<String?> metadata;
  const AlertsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.type = const Value.absent(),
    this.emitted = const Value.absent(),
    this.emitAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.metadata = const Value.absent(),
  });
  AlertsCompanion.insert({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    required AlertType type,
    this.emitted = const Value.absent(),
    required DateTime emitAt,
    required DateTime createdAt,
    this.metadata = const Value.absent(),
  })  : type = Value(type),
        emitAt = Value(emitAt),
        createdAt = Value(createdAt);
  static Insertable<Alert> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? content,
    Expression<int>? type,
    Expression<bool>? emitted,
    Expression<DateTime>? emitAt,
    Expression<DateTime>? createdAt,
    Expression<String>? metadata,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (content != null) 'content': content,
      if (type != null) 'type': type,
      if (emitted != null) 'emitted': emitted,
      if (emitAt != null) 'emit_at': emitAt,
      if (createdAt != null) 'created_at': createdAt,
      if (metadata != null) 'metadata': metadata,
    });
  }

  AlertsCompanion copyWith(
      {Value<int>? id,
      Value<String?>? title,
      Value<String?>? content,
      Value<AlertType>? type,
      Value<bool>? emitted,
      Value<DateTime>? emitAt,
      Value<DateTime>? createdAt,
      Value<String?>? metadata}) {
    return AlertsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      type: type ?? this.type,
      emitted: emitted ?? this.emitted,
      emitAt: emitAt ?? this.emitAt,
      createdAt: createdAt ?? this.createdAt,
      metadata: metadata ?? this.metadata,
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
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (type.present) {
      map['type'] =
          Variable<int>($AlertsTable.$convertertype.toSql(type.value));
    }
    if (emitted.present) {
      map['emitted'] = Variable<bool>(emitted.value);
    }
    if (emitAt.present) {
      map['emit_at'] = Variable<DateTime>(emitAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (metadata.present) {
      map['metadata'] = Variable<String>(metadata.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlertsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('type: $type, ')
          ..write('emitted: $emitted, ')
          ..write('emitAt: $emitAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('metadata: $metadata')
          ..write(')'))
        .toString();
  }
}

class $LawsuiteAgainstsTable extends LawsuiteAgainsts
    with TableInfo<$LawsuiteAgainstsTable, LawsuiteAgainst> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LawsuiteAgainstsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _againstMeta =
      const VerificationMeta('against');
  @override
  late final GeneratedColumn<String> against = GeneratedColumn<String>(
      'against', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _vatMeta = const VerificationMeta('vat');
  @override
  late final GeneratedColumn<String> vat = GeneratedColumn<String>(
      'vat', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lawsuiteIdMeta =
      const VerificationMeta('lawsuiteId');
  @override
  late final GeneratedColumn<int> lawsuiteId = GeneratedColumn<int>(
      'lawsuite_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'REFERENCES lawsuites(id)');
  @override
  List<GeneratedColumn> get $columns => [id, against, vat, address, lawsuiteId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lawsuite_againsts';
  @override
  VerificationContext validateIntegrity(Insertable<LawsuiteAgainst> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('against')) {
      context.handle(_againstMeta,
          against.isAcceptableOrUnknown(data['against']!, _againstMeta));
    }
    if (data.containsKey('vat')) {
      context.handle(
          _vatMeta, vat.isAcceptableOrUnknown(data['vat']!, _vatMeta));
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    }
    if (data.containsKey('lawsuite_id')) {
      context.handle(
          _lawsuiteIdMeta,
          lawsuiteId.isAcceptableOrUnknown(
              data['lawsuite_id']!, _lawsuiteIdMeta));
    } else if (isInserting) {
      context.missing(_lawsuiteIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LawsuiteAgainst map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LawsuiteAgainst(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      against: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}against']),
      vat: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}vat']),
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address']),
      lawsuiteId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}lawsuite_id'])!,
    );
  }

  @override
  $LawsuiteAgainstsTable createAlias(String alias) {
    return $LawsuiteAgainstsTable(attachedDatabase, alias);
  }
}

class LawsuiteAgainst extends DataClass implements Insertable<LawsuiteAgainst> {
  final int id;
  final String? against;
  final String? vat;
  final String? address;
  final int lawsuiteId;
  const LawsuiteAgainst(
      {required this.id,
      this.against,
      this.vat,
      this.address,
      required this.lawsuiteId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || against != null) {
      map['against'] = Variable<String>(against);
    }
    if (!nullToAbsent || vat != null) {
      map['vat'] = Variable<String>(vat);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    map['lawsuite_id'] = Variable<int>(lawsuiteId);
    return map;
  }

  LawsuiteAgainstsCompanion toCompanion(bool nullToAbsent) {
    return LawsuiteAgainstsCompanion(
      id: Value(id),
      against: against == null && nullToAbsent
          ? const Value.absent()
          : Value(against),
      vat: vat == null && nullToAbsent ? const Value.absent() : Value(vat),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      lawsuiteId: Value(lawsuiteId),
    );
  }

  factory LawsuiteAgainst.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LawsuiteAgainst(
      id: serializer.fromJson<int>(json['id']),
      against: serializer.fromJson<String?>(json['against']),
      vat: serializer.fromJson<String?>(json['vat']),
      address: serializer.fromJson<String?>(json['address']),
      lawsuiteId: serializer.fromJson<int>(json['lawsuiteId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'against': serializer.toJson<String?>(against),
      'vat': serializer.toJson<String?>(vat),
      'address': serializer.toJson<String?>(address),
      'lawsuiteId': serializer.toJson<int>(lawsuiteId),
    };
  }

  LawsuiteAgainst copyWith(
          {int? id,
          Value<String?> against = const Value.absent(),
          Value<String?> vat = const Value.absent(),
          Value<String?> address = const Value.absent(),
          int? lawsuiteId}) =>
      LawsuiteAgainst(
        id: id ?? this.id,
        against: against.present ? against.value : this.against,
        vat: vat.present ? vat.value : this.vat,
        address: address.present ? address.value : this.address,
        lawsuiteId: lawsuiteId ?? this.lawsuiteId,
      );
  LawsuiteAgainst copyWithCompanion(LawsuiteAgainstsCompanion data) {
    return LawsuiteAgainst(
      id: data.id.present ? data.id.value : this.id,
      against: data.against.present ? data.against.value : this.against,
      vat: data.vat.present ? data.vat.value : this.vat,
      address: data.address.present ? data.address.value : this.address,
      lawsuiteId:
          data.lawsuiteId.present ? data.lawsuiteId.value : this.lawsuiteId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LawsuiteAgainst(')
          ..write('id: $id, ')
          ..write('against: $against, ')
          ..write('vat: $vat, ')
          ..write('address: $address, ')
          ..write('lawsuiteId: $lawsuiteId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, against, vat, address, lawsuiteId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LawsuiteAgainst &&
          other.id == this.id &&
          other.against == this.against &&
          other.vat == this.vat &&
          other.address == this.address &&
          other.lawsuiteId == this.lawsuiteId);
}

class LawsuiteAgainstsCompanion extends UpdateCompanion<LawsuiteAgainst> {
  final Value<int> id;
  final Value<String?> against;
  final Value<String?> vat;
  final Value<String?> address;
  final Value<int> lawsuiteId;
  const LawsuiteAgainstsCompanion({
    this.id = const Value.absent(),
    this.against = const Value.absent(),
    this.vat = const Value.absent(),
    this.address = const Value.absent(),
    this.lawsuiteId = const Value.absent(),
  });
  LawsuiteAgainstsCompanion.insert({
    this.id = const Value.absent(),
    this.against = const Value.absent(),
    this.vat = const Value.absent(),
    this.address = const Value.absent(),
    required int lawsuiteId,
  }) : lawsuiteId = Value(lawsuiteId);
  static Insertable<LawsuiteAgainst> custom({
    Expression<int>? id,
    Expression<String>? against,
    Expression<String>? vat,
    Expression<String>? address,
    Expression<int>? lawsuiteId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (against != null) 'against': against,
      if (vat != null) 'vat': vat,
      if (address != null) 'address': address,
      if (lawsuiteId != null) 'lawsuite_id': lawsuiteId,
    });
  }

  LawsuiteAgainstsCompanion copyWith(
      {Value<int>? id,
      Value<String?>? against,
      Value<String?>? vat,
      Value<String?>? address,
      Value<int>? lawsuiteId}) {
    return LawsuiteAgainstsCompanion(
      id: id ?? this.id,
      against: against ?? this.against,
      vat: vat ?? this.vat,
      address: address ?? this.address,
      lawsuiteId: lawsuiteId ?? this.lawsuiteId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (against.present) {
      map['against'] = Variable<String>(against.value);
    }
    if (vat.present) {
      map['vat'] = Variable<String>(vat.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (lawsuiteId.present) {
      map['lawsuite_id'] = Variable<int>(lawsuiteId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LawsuiteAgainstsCompanion(')
          ..write('id: $id, ')
          ..write('against: $against, ')
          ..write('vat: $vat, ')
          ..write('address: $address, ')
          ..write('lawsuiteId: $lawsuiteId')
          ..write(')'))
        .toString();
  }
}

abstract class _$UserDatabase extends GeneratedDatabase {
  _$UserDatabase(QueryExecutor e) : super(e);
  $UserDatabaseManager get managers => $UserDatabaseManager(this);
  late final $ClientNotesTable clientNotes = $ClientNotesTable(this);
  late final $ClientsLawsuitesTable clientsLawsuites =
      $ClientsLawsuitesTable(this);
  late final $ClientsTable clients = $ClientsTable(this);
  late final $ContactsTable contacts = $ContactsTable(this);
  late final $LawsuiteNotesTable lawsuiteNotes = $LawsuiteNotesTable(this);
  late final $LawsuitesTable lawsuites = $LawsuitesTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $AlertsTable alerts = $AlertsTable(this);
  late final $LawsuiteAgainstsTable lawsuiteAgainsts =
      $LawsuiteAgainstsTable(this);
  late final ClientDao clientDao = ClientDao(this as UserDatabase);
  late final LawsuiteDao lawsuiteDao = LawsuiteDao(this as UserDatabase);
  late final AlertDao alertDao = AlertDao(this as UserDatabase);
  late final ClientLawsuiteDao clientLawsuiteDao =
      ClientLawsuiteDao(this as UserDatabase);
  late final SettingsDao settingsDao = SettingsDao(this as UserDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        clientNotes,
        clientsLawsuites,
        clients,
        contacts,
        lawsuiteNotes,
        lawsuites,
        settings,
        alerts,
        lawsuiteAgainsts
      ];
}

typedef $$ClientNotesTableCreateCompanionBuilder = ClientNotesCompanion
    Function({
  Value<int> id,
  Value<String?> title,
  Value<String?> content,
  required int clientId,
});
typedef $$ClientNotesTableUpdateCompanionBuilder = ClientNotesCompanion
    Function({
  Value<int> id,
  Value<String?> title,
  Value<String?> content,
  Value<int> clientId,
});

class $$ClientNotesTableFilterComposer
    extends Composer<_$UserDatabase, $ClientNotesTable> {
  $$ClientNotesTableFilterComposer({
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

  ColumnFilters<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get clientId => $composableBuilder(
      column: $table.clientId, builder: (column) => ColumnFilters(column));
}

class $$ClientNotesTableOrderingComposer
    extends Composer<_$UserDatabase, $ClientNotesTable> {
  $$ClientNotesTableOrderingComposer({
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

  ColumnOrderings<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get clientId => $composableBuilder(
      column: $table.clientId, builder: (column) => ColumnOrderings(column));
}

class $$ClientNotesTableAnnotationComposer
    extends Composer<_$UserDatabase, $ClientNotesTable> {
  $$ClientNotesTableAnnotationComposer({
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

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<int> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);
}

class $$ClientNotesTableTableManager extends RootTableManager<
    _$UserDatabase,
    $ClientNotesTable,
    ClientNote,
    $$ClientNotesTableFilterComposer,
    $$ClientNotesTableOrderingComposer,
    $$ClientNotesTableAnnotationComposer,
    $$ClientNotesTableCreateCompanionBuilder,
    $$ClientNotesTableUpdateCompanionBuilder,
    (ClientNote, BaseReferences<_$UserDatabase, $ClientNotesTable, ClientNote>),
    ClientNote,
    PrefetchHooks Function()> {
  $$ClientNotesTableTableManager(_$UserDatabase db, $ClientNotesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> title = const Value.absent(),
            Value<String?> content = const Value.absent(),
            Value<int> clientId = const Value.absent(),
          }) =>
              ClientNotesCompanion(
            id: id,
            title: title,
            content: content,
            clientId: clientId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> title = const Value.absent(),
            Value<String?> content = const Value.absent(),
            required int clientId,
          }) =>
              ClientNotesCompanion.insert(
            id: id,
            title: title,
            content: content,
            clientId: clientId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ClientNotesTable, ClientNote>(table),
                    BaseReferences<_$UserDatabase, $ClientNotesTable,
                        ClientNote>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ClientNotesTableProcessedTableManager = ProcessedTableManager<
    _$UserDatabase,
    $ClientNotesTable,
    ClientNote,
    $$ClientNotesTableFilterComposer,
    $$ClientNotesTableOrderingComposer,
    $$ClientNotesTableAnnotationComposer,
    $$ClientNotesTableCreateCompanionBuilder,
    $$ClientNotesTableUpdateCompanionBuilder,
    (ClientNote, BaseReferences<_$UserDatabase, $ClientNotesTable, ClientNote>),
    ClientNote,
    PrefetchHooks Function()>;
typedef $$ClientsLawsuitesTableCreateCompanionBuilder
    = ClientsLawsuitesCompanion Function({
  Value<int> id,
  required int clientId,
  required int lawsuiteId,
});
typedef $$ClientsLawsuitesTableUpdateCompanionBuilder
    = ClientsLawsuitesCompanion Function({
  Value<int> id,
  Value<int> clientId,
  Value<int> lawsuiteId,
});

class $$ClientsLawsuitesTableFilterComposer
    extends Composer<_$UserDatabase, $ClientsLawsuitesTable> {
  $$ClientsLawsuitesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get clientId => $composableBuilder(
      column: $table.clientId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lawsuiteId => $composableBuilder(
      column: $table.lawsuiteId, builder: (column) => ColumnFilters(column));
}

class $$ClientsLawsuitesTableOrderingComposer
    extends Composer<_$UserDatabase, $ClientsLawsuitesTable> {
  $$ClientsLawsuitesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get clientId => $composableBuilder(
      column: $table.clientId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lawsuiteId => $composableBuilder(
      column: $table.lawsuiteId, builder: (column) => ColumnOrderings(column));
}

class $$ClientsLawsuitesTableAnnotationComposer
    extends Composer<_$UserDatabase, $ClientsLawsuitesTable> {
  $$ClientsLawsuitesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);

  GeneratedColumn<int> get lawsuiteId => $composableBuilder(
      column: $table.lawsuiteId, builder: (column) => column);
}

class $$ClientsLawsuitesTableTableManager extends RootTableManager<
    _$UserDatabase,
    $ClientsLawsuitesTable,
    ClientLawsuite,
    $$ClientsLawsuitesTableFilterComposer,
    $$ClientsLawsuitesTableOrderingComposer,
    $$ClientsLawsuitesTableAnnotationComposer,
    $$ClientsLawsuitesTableCreateCompanionBuilder,
    $$ClientsLawsuitesTableUpdateCompanionBuilder,
    (
      ClientLawsuite,
      BaseReferences<_$UserDatabase, $ClientsLawsuitesTable, ClientLawsuite>
    ),
    ClientLawsuite,
    PrefetchHooks Function()> {
  $$ClientsLawsuitesTableTableManager(
      _$UserDatabase db, $ClientsLawsuitesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientsLawsuitesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientsLawsuitesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientsLawsuitesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> clientId = const Value.absent(),
            Value<int> lawsuiteId = const Value.absent(),
          }) =>
              ClientsLawsuitesCompanion(
            id: id,
            clientId: clientId,
            lawsuiteId: lawsuiteId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int clientId,
            required int lawsuiteId,
          }) =>
              ClientsLawsuitesCompanion.insert(
            id: id,
            clientId: clientId,
            lawsuiteId: lawsuiteId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ClientsLawsuitesTable, ClientLawsuite>(table),
                    BaseReferences<_$UserDatabase, $ClientsLawsuitesTable,
                        ClientLawsuite>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ClientsLawsuitesTableProcessedTableManager = ProcessedTableManager<
    _$UserDatabase,
    $ClientsLawsuitesTable,
    ClientLawsuite,
    $$ClientsLawsuitesTableFilterComposer,
    $$ClientsLawsuitesTableOrderingComposer,
    $$ClientsLawsuitesTableAnnotationComposer,
    $$ClientsLawsuitesTableCreateCompanionBuilder,
    $$ClientsLawsuitesTableUpdateCompanionBuilder,
    (
      ClientLawsuite,
      BaseReferences<_$UserDatabase, $ClientsLawsuitesTable, ClientLawsuite>
    ),
    ClientLawsuite,
    PrefetchHooks Function()>;
typedef $$ClientsTableCreateCompanionBuilder = ClientsCompanion Function({
  Value<int> id,
  required String name,
  required ClientType type,
  Value<String?> idNumber,
  Value<int?> taxNumber,
  Value<String?> civilStatus,
  Value<String?> street,
  Value<String?> zipCode,
  Value<String?> city,
  required DateTime createdAt,
});
typedef $$ClientsTableUpdateCompanionBuilder = ClientsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<ClientType> type,
  Value<String?> idNumber,
  Value<int?> taxNumber,
  Value<String?> civilStatus,
  Value<String?> street,
  Value<String?> zipCode,
  Value<String?> city,
  Value<DateTime> createdAt,
});

class $$ClientsTableFilterComposer
    extends Composer<_$UserDatabase, $ClientsTable> {
  $$ClientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<ClientType, ClientType, int> get type =>
      $composableBuilder(
          column: $table.type,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get idNumber => $composableBuilder(
      column: $table.idNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get taxNumber => $composableBuilder(
      column: $table.taxNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get civilStatus => $composableBuilder(
      column: $table.civilStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get street => $composableBuilder(
      column: $table.street, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get zipCode => $composableBuilder(
      column: $table.zipCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get city => $composableBuilder(
      column: $table.city, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$ClientsTableOrderingComposer
    extends Composer<_$UserDatabase, $ClientsTable> {
  $$ClientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idNumber => $composableBuilder(
      column: $table.idNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get taxNumber => $composableBuilder(
      column: $table.taxNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get civilStatus => $composableBuilder(
      column: $table.civilStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get street => $composableBuilder(
      column: $table.street, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get zipCode => $composableBuilder(
      column: $table.zipCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get city => $composableBuilder(
      column: $table.city, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$ClientsTableAnnotationComposer
    extends Composer<_$UserDatabase, $ClientsTable> {
  $$ClientsTableAnnotationComposer({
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

  GeneratedColumnWithTypeConverter<ClientType, int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get idNumber =>
      $composableBuilder(column: $table.idNumber, builder: (column) => column);

  GeneratedColumn<int> get taxNumber =>
      $composableBuilder(column: $table.taxNumber, builder: (column) => column);

  GeneratedColumn<String> get civilStatus => $composableBuilder(
      column: $table.civilStatus, builder: (column) => column);

  GeneratedColumn<String> get street =>
      $composableBuilder(column: $table.street, builder: (column) => column);

  GeneratedColumn<String> get zipCode =>
      $composableBuilder(column: $table.zipCode, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ClientsTableTableManager extends RootTableManager<
    _$UserDatabase,
    $ClientsTable,
    Client,
    $$ClientsTableFilterComposer,
    $$ClientsTableOrderingComposer,
    $$ClientsTableAnnotationComposer,
    $$ClientsTableCreateCompanionBuilder,
    $$ClientsTableUpdateCompanionBuilder,
    (Client, BaseReferences<_$UserDatabase, $ClientsTable, Client>),
    Client,
    PrefetchHooks Function()> {
  $$ClientsTableTableManager(_$UserDatabase db, $ClientsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<ClientType> type = const Value.absent(),
            Value<String?> idNumber = const Value.absent(),
            Value<int?> taxNumber = const Value.absent(),
            Value<String?> civilStatus = const Value.absent(),
            Value<String?> street = const Value.absent(),
            Value<String?> zipCode = const Value.absent(),
            Value<String?> city = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              ClientsCompanion(
            id: id,
            name: name,
            type: type,
            idNumber: idNumber,
            taxNumber: taxNumber,
            civilStatus: civilStatus,
            street: street,
            zipCode: zipCode,
            city: city,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required ClientType type,
            Value<String?> idNumber = const Value.absent(),
            Value<int?> taxNumber = const Value.absent(),
            Value<String?> civilStatus = const Value.absent(),
            Value<String?> street = const Value.absent(),
            Value<String?> zipCode = const Value.absent(),
            Value<String?> city = const Value.absent(),
            required DateTime createdAt,
          }) =>
              ClientsCompanion.insert(
            id: id,
            name: name,
            type: type,
            idNumber: idNumber,
            taxNumber: taxNumber,
            civilStatus: civilStatus,
            street: street,
            zipCode: zipCode,
            city: city,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ClientsTable, Client>(table),
                    BaseReferences<_$UserDatabase, $ClientsTable, Client>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ClientsTableProcessedTableManager = ProcessedTableManager<
    _$UserDatabase,
    $ClientsTable,
    Client,
    $$ClientsTableFilterComposer,
    $$ClientsTableOrderingComposer,
    $$ClientsTableAnnotationComposer,
    $$ClientsTableCreateCompanionBuilder,
    $$ClientsTableUpdateCompanionBuilder,
    (Client, BaseReferences<_$UserDatabase, $ClientsTable, Client>),
    Client,
    PrefetchHooks Function()>;
typedef $$ContactsTableCreateCompanionBuilder = ContactsCompanion Function({
  Value<int> id,
  required ContactType contactType,
  Value<String?> contact,
  required int clientId,
});
typedef $$ContactsTableUpdateCompanionBuilder = ContactsCompanion Function({
  Value<int> id,
  Value<ContactType> contactType,
  Value<String?> contact,
  Value<int> clientId,
});

class $$ContactsTableFilterComposer
    extends Composer<_$UserDatabase, $ContactsTable> {
  $$ContactsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<ContactType, ContactType, int>
      get contactType => $composableBuilder(
          column: $table.contactType,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get contact => $composableBuilder(
      column: $table.contact, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get clientId => $composableBuilder(
      column: $table.clientId, builder: (column) => ColumnFilters(column));
}

class $$ContactsTableOrderingComposer
    extends Composer<_$UserDatabase, $ContactsTable> {
  $$ContactsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get contactType => $composableBuilder(
      column: $table.contactType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contact => $composableBuilder(
      column: $table.contact, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get clientId => $composableBuilder(
      column: $table.clientId, builder: (column) => ColumnOrderings(column));
}

class $$ContactsTableAnnotationComposer
    extends Composer<_$UserDatabase, $ContactsTable> {
  $$ContactsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ContactType, int> get contactType =>
      $composableBuilder(
          column: $table.contactType, builder: (column) => column);

  GeneratedColumn<String> get contact =>
      $composableBuilder(column: $table.contact, builder: (column) => column);

  GeneratedColumn<int> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);
}

class $$ContactsTableTableManager extends RootTableManager<
    _$UserDatabase,
    $ContactsTable,
    Contact,
    $$ContactsTableFilterComposer,
    $$ContactsTableOrderingComposer,
    $$ContactsTableAnnotationComposer,
    $$ContactsTableCreateCompanionBuilder,
    $$ContactsTableUpdateCompanionBuilder,
    (Contact, BaseReferences<_$UserDatabase, $ContactsTable, Contact>),
    Contact,
    PrefetchHooks Function()> {
  $$ContactsTableTableManager(_$UserDatabase db, $ContactsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContactsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContactsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContactsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<ContactType> contactType = const Value.absent(),
            Value<String?> contact = const Value.absent(),
            Value<int> clientId = const Value.absent(),
          }) =>
              ContactsCompanion(
            id: id,
            contactType: contactType,
            contact: contact,
            clientId: clientId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required ContactType contactType,
            Value<String?> contact = const Value.absent(),
            required int clientId,
          }) =>
              ContactsCompanion.insert(
            id: id,
            contactType: contactType,
            contact: contact,
            clientId: clientId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ContactsTable, Contact>(table),
                    BaseReferences<_$UserDatabase, $ContactsTable, Contact>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ContactsTableProcessedTableManager = ProcessedTableManager<
    _$UserDatabase,
    $ContactsTable,
    Contact,
    $$ContactsTableFilterComposer,
    $$ContactsTableOrderingComposer,
    $$ContactsTableAnnotationComposer,
    $$ContactsTableCreateCompanionBuilder,
    $$ContactsTableUpdateCompanionBuilder,
    (Contact, BaseReferences<_$UserDatabase, $ContactsTable, Contact>),
    Contact,
    PrefetchHooks Function()>;
typedef $$LawsuiteNotesTableCreateCompanionBuilder = LawsuiteNotesCompanion
    Function({
  Value<int> id,
  Value<String?> title,
  Value<String?> content,
  required int lawsuiteId,
});
typedef $$LawsuiteNotesTableUpdateCompanionBuilder = LawsuiteNotesCompanion
    Function({
  Value<int> id,
  Value<String?> title,
  Value<String?> content,
  Value<int> lawsuiteId,
});

class $$LawsuiteNotesTableFilterComposer
    extends Composer<_$UserDatabase, $LawsuiteNotesTable> {
  $$LawsuiteNotesTableFilterComposer({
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

  ColumnFilters<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lawsuiteId => $composableBuilder(
      column: $table.lawsuiteId, builder: (column) => ColumnFilters(column));
}

class $$LawsuiteNotesTableOrderingComposer
    extends Composer<_$UserDatabase, $LawsuiteNotesTable> {
  $$LawsuiteNotesTableOrderingComposer({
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

  ColumnOrderings<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lawsuiteId => $composableBuilder(
      column: $table.lawsuiteId, builder: (column) => ColumnOrderings(column));
}

class $$LawsuiteNotesTableAnnotationComposer
    extends Composer<_$UserDatabase, $LawsuiteNotesTable> {
  $$LawsuiteNotesTableAnnotationComposer({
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

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<int> get lawsuiteId => $composableBuilder(
      column: $table.lawsuiteId, builder: (column) => column);
}

class $$LawsuiteNotesTableTableManager extends RootTableManager<
    _$UserDatabase,
    $LawsuiteNotesTable,
    LawsuiteNote,
    $$LawsuiteNotesTableFilterComposer,
    $$LawsuiteNotesTableOrderingComposer,
    $$LawsuiteNotesTableAnnotationComposer,
    $$LawsuiteNotesTableCreateCompanionBuilder,
    $$LawsuiteNotesTableUpdateCompanionBuilder,
    (
      LawsuiteNote,
      BaseReferences<_$UserDatabase, $LawsuiteNotesTable, LawsuiteNote>
    ),
    LawsuiteNote,
    PrefetchHooks Function()> {
  $$LawsuiteNotesTableTableManager(_$UserDatabase db, $LawsuiteNotesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LawsuiteNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LawsuiteNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LawsuiteNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> title = const Value.absent(),
            Value<String?> content = const Value.absent(),
            Value<int> lawsuiteId = const Value.absent(),
          }) =>
              LawsuiteNotesCompanion(
            id: id,
            title: title,
            content: content,
            lawsuiteId: lawsuiteId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> title = const Value.absent(),
            Value<String?> content = const Value.absent(),
            required int lawsuiteId,
          }) =>
              LawsuiteNotesCompanion.insert(
            id: id,
            title: title,
            content: content,
            lawsuiteId: lawsuiteId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LawsuiteNotesTable, LawsuiteNote>(table),
                    BaseReferences<_$UserDatabase, $LawsuiteNotesTable,
                        LawsuiteNote>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LawsuiteNotesTableProcessedTableManager = ProcessedTableManager<
    _$UserDatabase,
    $LawsuiteNotesTable,
    LawsuiteNote,
    $$LawsuiteNotesTableFilterComposer,
    $$LawsuiteNotesTableOrderingComposer,
    $$LawsuiteNotesTableAnnotationComposer,
    $$LawsuiteNotesTableCreateCompanionBuilder,
    $$LawsuiteNotesTableUpdateCompanionBuilder,
    (
      LawsuiteNote,
      BaseReferences<_$UserDatabase, $LawsuiteNotesTable, LawsuiteNote>
    ),
    LawsuiteNote,
    PrefetchHooks Function()>;
typedef $$LawsuitesTableCreateCompanionBuilder = LawsuitesCompanion Function({
  Value<int> id,
  required String name,
  required LawsuiteState state,
  Value<String?> against,
  Value<String?> processNumber,
  Value<String?> district,
  Value<String?> court,
  Value<String?> judgement,
  Value<String?> form,
  Value<String?> legalSupportNumber,
  required DateTime createdAt,
});
typedef $$LawsuitesTableUpdateCompanionBuilder = LawsuitesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<LawsuiteState> state,
  Value<String?> against,
  Value<String?> processNumber,
  Value<String?> district,
  Value<String?> court,
  Value<String?> judgement,
  Value<String?> form,
  Value<String?> legalSupportNumber,
  Value<DateTime> createdAt,
});

class $$LawsuitesTableFilterComposer
    extends Composer<_$UserDatabase, $LawsuitesTable> {
  $$LawsuitesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<LawsuiteState, LawsuiteState, int> get state =>
      $composableBuilder(
          column: $table.state,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get against => $composableBuilder(
      column: $table.against, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get processNumber => $composableBuilder(
      column: $table.processNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get district => $composableBuilder(
      column: $table.district, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get court => $composableBuilder(
      column: $table.court, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get judgement => $composableBuilder(
      column: $table.judgement, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get form => $composableBuilder(
      column: $table.form, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get legalSupportNumber => $composableBuilder(
      column: $table.legalSupportNumber,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$LawsuitesTableOrderingComposer
    extends Composer<_$UserDatabase, $LawsuitesTable> {
  $$LawsuitesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get against => $composableBuilder(
      column: $table.against, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get processNumber => $composableBuilder(
      column: $table.processNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get district => $composableBuilder(
      column: $table.district, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get court => $composableBuilder(
      column: $table.court, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get judgement => $composableBuilder(
      column: $table.judgement, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get form => $composableBuilder(
      column: $table.form, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get legalSupportNumber => $composableBuilder(
      column: $table.legalSupportNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$LawsuitesTableAnnotationComposer
    extends Composer<_$UserDatabase, $LawsuitesTable> {
  $$LawsuitesTableAnnotationComposer({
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

  GeneratedColumnWithTypeConverter<LawsuiteState, int> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get against =>
      $composableBuilder(column: $table.against, builder: (column) => column);

  GeneratedColumn<String> get processNumber => $composableBuilder(
      column: $table.processNumber, builder: (column) => column);

  GeneratedColumn<String> get district =>
      $composableBuilder(column: $table.district, builder: (column) => column);

  GeneratedColumn<String> get court =>
      $composableBuilder(column: $table.court, builder: (column) => column);

  GeneratedColumn<String> get judgement =>
      $composableBuilder(column: $table.judgement, builder: (column) => column);

  GeneratedColumn<String> get form =>
      $composableBuilder(column: $table.form, builder: (column) => column);

  GeneratedColumn<String> get legalSupportNumber => $composableBuilder(
      column: $table.legalSupportNumber, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LawsuitesTableTableManager extends RootTableManager<
    _$UserDatabase,
    $LawsuitesTable,
    Lawsuite,
    $$LawsuitesTableFilterComposer,
    $$LawsuitesTableOrderingComposer,
    $$LawsuitesTableAnnotationComposer,
    $$LawsuitesTableCreateCompanionBuilder,
    $$LawsuitesTableUpdateCompanionBuilder,
    (Lawsuite, BaseReferences<_$UserDatabase, $LawsuitesTable, Lawsuite>),
    Lawsuite,
    PrefetchHooks Function()> {
  $$LawsuitesTableTableManager(_$UserDatabase db, $LawsuitesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LawsuitesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LawsuitesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LawsuitesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<LawsuiteState> state = const Value.absent(),
            Value<String?> against = const Value.absent(),
            Value<String?> processNumber = const Value.absent(),
            Value<String?> district = const Value.absent(),
            Value<String?> court = const Value.absent(),
            Value<String?> judgement = const Value.absent(),
            Value<String?> form = const Value.absent(),
            Value<String?> legalSupportNumber = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              LawsuitesCompanion(
            id: id,
            name: name,
            state: state,
            against: against,
            processNumber: processNumber,
            district: district,
            court: court,
            judgement: judgement,
            form: form,
            legalSupportNumber: legalSupportNumber,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required LawsuiteState state,
            Value<String?> against = const Value.absent(),
            Value<String?> processNumber = const Value.absent(),
            Value<String?> district = const Value.absent(),
            Value<String?> court = const Value.absent(),
            Value<String?> judgement = const Value.absent(),
            Value<String?> form = const Value.absent(),
            Value<String?> legalSupportNumber = const Value.absent(),
            required DateTime createdAt,
          }) =>
              LawsuitesCompanion.insert(
            id: id,
            name: name,
            state: state,
            against: against,
            processNumber: processNumber,
            district: district,
            court: court,
            judgement: judgement,
            form: form,
            legalSupportNumber: legalSupportNumber,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LawsuitesTable, Lawsuite>(table),
                    BaseReferences<_$UserDatabase, $LawsuitesTable, Lawsuite>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LawsuitesTableProcessedTableManager = ProcessedTableManager<
    _$UserDatabase,
    $LawsuitesTable,
    Lawsuite,
    $$LawsuitesTableFilterComposer,
    $$LawsuitesTableOrderingComposer,
    $$LawsuitesTableAnnotationComposer,
    $$LawsuitesTableCreateCompanionBuilder,
    $$LawsuitesTableUpdateCompanionBuilder,
    (Lawsuite, BaseReferences<_$UserDatabase, $LawsuitesTable, Lawsuite>),
    Lawsuite,
    PrefetchHooks Function()>;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  Value<int> id,
  required String name,
  required String value,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> value,
});

class $$SettingsTableFilterComposer
    extends Composer<_$UserDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));
}

class $$SettingsTableOrderingComposer
    extends Composer<_$UserDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$UserDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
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

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager extends RootTableManager<
    _$UserDatabase,
    $SettingsTable,
    Setting,
    $$SettingsTableFilterComposer,
    $$SettingsTableOrderingComposer,
    $$SettingsTableAnnotationComposer,
    $$SettingsTableCreateCompanionBuilder,
    $$SettingsTableUpdateCompanionBuilder,
    (Setting, BaseReferences<_$UserDatabase, $SettingsTable, Setting>),
    Setting,
    PrefetchHooks Function()> {
  $$SettingsTableTableManager(_$UserDatabase db, $SettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> value = const Value.absent(),
          }) =>
              SettingsCompanion(
            id: id,
            name: name,
            value: value,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String value,
          }) =>
              SettingsCompanion.insert(
            id: id,
            name: name,
            value: value,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$SettingsTable, Setting>(table),
                    BaseReferences<_$UserDatabase, $SettingsTable, Setting>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SettingsTableProcessedTableManager = ProcessedTableManager<
    _$UserDatabase,
    $SettingsTable,
    Setting,
    $$SettingsTableFilterComposer,
    $$SettingsTableOrderingComposer,
    $$SettingsTableAnnotationComposer,
    $$SettingsTableCreateCompanionBuilder,
    $$SettingsTableUpdateCompanionBuilder,
    (Setting, BaseReferences<_$UserDatabase, $SettingsTable, Setting>),
    Setting,
    PrefetchHooks Function()>;
typedef $$AlertsTableCreateCompanionBuilder = AlertsCompanion Function({
  Value<int> id,
  Value<String?> title,
  Value<String?> content,
  required AlertType type,
  Value<bool> emitted,
  required DateTime emitAt,
  required DateTime createdAt,
  Value<String?> metadata,
});
typedef $$AlertsTableUpdateCompanionBuilder = AlertsCompanion Function({
  Value<int> id,
  Value<String?> title,
  Value<String?> content,
  Value<AlertType> type,
  Value<bool> emitted,
  Value<DateTime> emitAt,
  Value<DateTime> createdAt,
  Value<String?> metadata,
});

class $$AlertsTableFilterComposer
    extends Composer<_$UserDatabase, $AlertsTable> {
  $$AlertsTableFilterComposer({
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

  ColumnFilters<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<AlertType, AlertType, int> get type =>
      $composableBuilder(
          column: $table.type,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<bool> get emitted => $composableBuilder(
      column: $table.emitted, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get emitAt => $composableBuilder(
      column: $table.emitAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get metadata => $composableBuilder(
      column: $table.metadata, builder: (column) => ColumnFilters(column));
}

class $$AlertsTableOrderingComposer
    extends Composer<_$UserDatabase, $AlertsTable> {
  $$AlertsTableOrderingComposer({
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

  ColumnOrderings<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get emitted => $composableBuilder(
      column: $table.emitted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get emitAt => $composableBuilder(
      column: $table.emitAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get metadata => $composableBuilder(
      column: $table.metadata, builder: (column) => ColumnOrderings(column));
}

class $$AlertsTableAnnotationComposer
    extends Composer<_$UserDatabase, $AlertsTable> {
  $$AlertsTableAnnotationComposer({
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

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AlertType, int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<bool> get emitted =>
      $composableBuilder(column: $table.emitted, builder: (column) => column);

  GeneratedColumn<DateTime> get emitAt =>
      $composableBuilder(column: $table.emitAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get metadata =>
      $composableBuilder(column: $table.metadata, builder: (column) => column);
}

class $$AlertsTableTableManager extends RootTableManager<
    _$UserDatabase,
    $AlertsTable,
    Alert,
    $$AlertsTableFilterComposer,
    $$AlertsTableOrderingComposer,
    $$AlertsTableAnnotationComposer,
    $$AlertsTableCreateCompanionBuilder,
    $$AlertsTableUpdateCompanionBuilder,
    (Alert, BaseReferences<_$UserDatabase, $AlertsTable, Alert>),
    Alert,
    PrefetchHooks Function()> {
  $$AlertsTableTableManager(_$UserDatabase db, $AlertsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlertsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlertsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlertsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> title = const Value.absent(),
            Value<String?> content = const Value.absent(),
            Value<AlertType> type = const Value.absent(),
            Value<bool> emitted = const Value.absent(),
            Value<DateTime> emitAt = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<String?> metadata = const Value.absent(),
          }) =>
              AlertsCompanion(
            id: id,
            title: title,
            content: content,
            type: type,
            emitted: emitted,
            emitAt: emitAt,
            createdAt: createdAt,
            metadata: metadata,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> title = const Value.absent(),
            Value<String?> content = const Value.absent(),
            required AlertType type,
            Value<bool> emitted = const Value.absent(),
            required DateTime emitAt,
            required DateTime createdAt,
            Value<String?> metadata = const Value.absent(),
          }) =>
              AlertsCompanion.insert(
            id: id,
            title: title,
            content: content,
            type: type,
            emitted: emitted,
            emitAt: emitAt,
            createdAt: createdAt,
            metadata: metadata,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$AlertsTable, Alert>(table),
                    BaseReferences<_$UserDatabase, $AlertsTable, Alert>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AlertsTableProcessedTableManager = ProcessedTableManager<
    _$UserDatabase,
    $AlertsTable,
    Alert,
    $$AlertsTableFilterComposer,
    $$AlertsTableOrderingComposer,
    $$AlertsTableAnnotationComposer,
    $$AlertsTableCreateCompanionBuilder,
    $$AlertsTableUpdateCompanionBuilder,
    (Alert, BaseReferences<_$UserDatabase, $AlertsTable, Alert>),
    Alert,
    PrefetchHooks Function()>;
typedef $$LawsuiteAgainstsTableCreateCompanionBuilder
    = LawsuiteAgainstsCompanion Function({
  Value<int> id,
  Value<String?> against,
  Value<String?> vat,
  Value<String?> address,
  required int lawsuiteId,
});
typedef $$LawsuiteAgainstsTableUpdateCompanionBuilder
    = LawsuiteAgainstsCompanion Function({
  Value<int> id,
  Value<String?> against,
  Value<String?> vat,
  Value<String?> address,
  Value<int> lawsuiteId,
});

class $$LawsuiteAgainstsTableFilterComposer
    extends Composer<_$UserDatabase, $LawsuiteAgainstsTable> {
  $$LawsuiteAgainstsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get against => $composableBuilder(
      column: $table.against, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get vat => $composableBuilder(
      column: $table.vat, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lawsuiteId => $composableBuilder(
      column: $table.lawsuiteId, builder: (column) => ColumnFilters(column));
}

class $$LawsuiteAgainstsTableOrderingComposer
    extends Composer<_$UserDatabase, $LawsuiteAgainstsTable> {
  $$LawsuiteAgainstsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get against => $composableBuilder(
      column: $table.against, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get vat => $composableBuilder(
      column: $table.vat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lawsuiteId => $composableBuilder(
      column: $table.lawsuiteId, builder: (column) => ColumnOrderings(column));
}

class $$LawsuiteAgainstsTableAnnotationComposer
    extends Composer<_$UserDatabase, $LawsuiteAgainstsTable> {
  $$LawsuiteAgainstsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get against =>
      $composableBuilder(column: $table.against, builder: (column) => column);

  GeneratedColumn<String> get vat =>
      $composableBuilder(column: $table.vat, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<int> get lawsuiteId => $composableBuilder(
      column: $table.lawsuiteId, builder: (column) => column);
}

class $$LawsuiteAgainstsTableTableManager extends RootTableManager<
    _$UserDatabase,
    $LawsuiteAgainstsTable,
    LawsuiteAgainst,
    $$LawsuiteAgainstsTableFilterComposer,
    $$LawsuiteAgainstsTableOrderingComposer,
    $$LawsuiteAgainstsTableAnnotationComposer,
    $$LawsuiteAgainstsTableCreateCompanionBuilder,
    $$LawsuiteAgainstsTableUpdateCompanionBuilder,
    (
      LawsuiteAgainst,
      BaseReferences<_$UserDatabase, $LawsuiteAgainstsTable, LawsuiteAgainst>
    ),
    LawsuiteAgainst,
    PrefetchHooks Function()> {
  $$LawsuiteAgainstsTableTableManager(
      _$UserDatabase db, $LawsuiteAgainstsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LawsuiteAgainstsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LawsuiteAgainstsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LawsuiteAgainstsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> against = const Value.absent(),
            Value<String?> vat = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<int> lawsuiteId = const Value.absent(),
          }) =>
              LawsuiteAgainstsCompanion(
            id: id,
            against: against,
            vat: vat,
            address: address,
            lawsuiteId: lawsuiteId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> against = const Value.absent(),
            Value<String?> vat = const Value.absent(),
            Value<String?> address = const Value.absent(),
            required int lawsuiteId,
          }) =>
              LawsuiteAgainstsCompanion.insert(
            id: id,
            against: against,
            vat: vat,
            address: address,
            lawsuiteId: lawsuiteId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LawsuiteAgainstsTable, LawsuiteAgainst>(table),
                    BaseReferences<_$UserDatabase, $LawsuiteAgainstsTable,
                        LawsuiteAgainst>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LawsuiteAgainstsTableProcessedTableManager = ProcessedTableManager<
    _$UserDatabase,
    $LawsuiteAgainstsTable,
    LawsuiteAgainst,
    $$LawsuiteAgainstsTableFilterComposer,
    $$LawsuiteAgainstsTableOrderingComposer,
    $$LawsuiteAgainstsTableAnnotationComposer,
    $$LawsuiteAgainstsTableCreateCompanionBuilder,
    $$LawsuiteAgainstsTableUpdateCompanionBuilder,
    (
      LawsuiteAgainst,
      BaseReferences<_$UserDatabase, $LawsuiteAgainstsTable, LawsuiteAgainst>
    ),
    LawsuiteAgainst,
    PrefetchHooks Function()>;

class $UserDatabaseManager {
  final _$UserDatabase _db;
  $UserDatabaseManager(this._db);
  $$ClientNotesTableTableManager get clientNotes =>
      $$ClientNotesTableTableManager(_db, _db.clientNotes);
  $$ClientsLawsuitesTableTableManager get clientsLawsuites =>
      $$ClientsLawsuitesTableTableManager(_db, _db.clientsLawsuites);
  $$ClientsTableTableManager get clients =>
      $$ClientsTableTableManager(_db, _db.clients);
  $$ContactsTableTableManager get contacts =>
      $$ContactsTableTableManager(_db, _db.contacts);
  $$LawsuiteNotesTableTableManager get lawsuiteNotes =>
      $$LawsuiteNotesTableTableManager(_db, _db.lawsuiteNotes);
  $$LawsuitesTableTableManager get lawsuites =>
      $$LawsuitesTableTableManager(_db, _db.lawsuites);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$AlertsTableTableManager get alerts =>
      $$AlertsTableTableManager(_db, _db.alerts);
  $$LawsuiteAgainstsTableTableManager get lawsuiteAgainsts =>
      $$LawsuiteAgainstsTableTableManager(_db, _db.lawsuiteAgainsts);
}
