// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CharsTable extends Chars with TableInfo<$CharsTable, CharData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharsTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 255,
    ),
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
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _avatarMeta = const VerificationMeta('avatar');
  @override
  late final GeneratedColumn<String> avatar = GeneratedColumn<String>(
    'avatar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropMeta = const VerificationMeta('crop');
  @override
  late final GeneratedColumn<String> crop = GeneratedColumn<String>(
    'crop',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backgroundMeta = const VerificationMeta(
    'background',
  );
  @override
  late final GeneratedColumn<String> background = GeneratedColumn<String>(
    'background',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CharType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<CharType>($CharsTable.$convertertype);
  static const VerificationMeta _appearanceMeta = const VerificationMeta(
    'appearance',
  );
  @override
  late final GeneratedColumn<String> appearance = GeneratedColumn<String>(
    'appearance',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _personalityMeta = const VerificationMeta(
    'personality',
  );
  @override
  late final GeneratedColumn<String> personality = GeneratedColumn<String>(
    'personality',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _scenarioMeta = const VerificationMeta(
    'scenario',
  );
  @override
  late final GeneratedColumn<String> scenario = GeneratedColumn<String>(
    'scenario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _greetingMeta = const VerificationMeta(
    'greeting',
  );
  @override
  late final GeneratedColumn<String> greeting = GeneratedColumn<String>(
    'greeting',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _promptMeta = const VerificationMeta('prompt');
  @override
  late final GeneratedColumn<String> prompt = GeneratedColumn<String>(
    'prompt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _hiddenPromptMeta = const VerificationMeta(
    'hiddenPrompt',
  );
  @override
  late final GeneratedColumn<String> hiddenPrompt = GeneratedColumn<String>(
    'hidden_prompt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    title,
    avatar,
    crop,
    background,
    type,
    appearance,
    personality,
    scenario,
    greeting,
    prompt,
    notes,
    hiddenPrompt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chars';
  @override
  VerificationContext validateIntegrity(
    Insertable<CharData> instance, {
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
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('avatar')) {
      context.handle(
        _avatarMeta,
        avatar.isAcceptableOrUnknown(data['avatar']!, _avatarMeta),
      );
    }
    if (data.containsKey('crop')) {
      context.handle(
        _cropMeta,
        crop.isAcceptableOrUnknown(data['crop']!, _cropMeta),
      );
    }
    if (data.containsKey('background')) {
      context.handle(
        _backgroundMeta,
        background.isAcceptableOrUnknown(data['background']!, _backgroundMeta),
      );
    }
    if (data.containsKey('appearance')) {
      context.handle(
        _appearanceMeta,
        appearance.isAcceptableOrUnknown(data['appearance']!, _appearanceMeta),
      );
    }
    if (data.containsKey('personality')) {
      context.handle(
        _personalityMeta,
        personality.isAcceptableOrUnknown(
          data['personality']!,
          _personalityMeta,
        ),
      );
    }
    if (data.containsKey('scenario')) {
      context.handle(
        _scenarioMeta,
        scenario.isAcceptableOrUnknown(data['scenario']!, _scenarioMeta),
      );
    }
    if (data.containsKey('greeting')) {
      context.handle(
        _greetingMeta,
        greeting.isAcceptableOrUnknown(data['greeting']!, _greetingMeta),
      );
    }
    if (data.containsKey('prompt')) {
      context.handle(
        _promptMeta,
        prompt.isAcceptableOrUnknown(data['prompt']!, _promptMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('hidden_prompt')) {
      context.handle(
        _hiddenPromptMeta,
        hiddenPrompt.isAcceptableOrUnknown(
          data['hidden_prompt']!,
          _hiddenPromptMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CharData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CharData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      avatar: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar'],
      ),
      crop: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop'],
      ),
      background: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}background'],
      ),
      type: $CharsTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      appearance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}appearance'],
      )!,
      personality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}personality'],
      )!,
      scenario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scenario'],
      )!,
      greeting: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}greeting'],
      )!,
      prompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      hiddenPrompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hidden_prompt'],
      )!,
    );
  }

  @override
  $CharsTable createAlias(String alias) {
    return $CharsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<CharType, String, String> $convertertype =
      const EnumNameConverter<CharType>(CharType.values);
}

class CharData extends DataClass implements Insertable<CharData> {
  final int id;
  final String name;
  final String title;
  final String? avatar;
  final String? crop;
  final String? background;
  final CharType type;
  final String appearance;
  final String personality;
  final String scenario;
  final String greeting;
  final String prompt;
  final String notes;
  final String hiddenPrompt;
  const CharData({
    required this.id,
    required this.name,
    required this.title,
    this.avatar,
    this.crop,
    this.background,
    required this.type,
    required this.appearance,
    required this.personality,
    required this.scenario,
    required this.greeting,
    required this.prompt,
    required this.notes,
    required this.hiddenPrompt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || avatar != null) {
      map['avatar'] = Variable<String>(avatar);
    }
    if (!nullToAbsent || crop != null) {
      map['crop'] = Variable<String>(crop);
    }
    if (!nullToAbsent || background != null) {
      map['background'] = Variable<String>(background);
    }
    {
      map['type'] = Variable<String>($CharsTable.$convertertype.toSql(type));
    }
    map['appearance'] = Variable<String>(appearance);
    map['personality'] = Variable<String>(personality);
    map['scenario'] = Variable<String>(scenario);
    map['greeting'] = Variable<String>(greeting);
    map['prompt'] = Variable<String>(prompt);
    map['notes'] = Variable<String>(notes);
    map['hidden_prompt'] = Variable<String>(hiddenPrompt);
    return map;
  }

  CharsCompanion toCompanion(bool nullToAbsent) {
    return CharsCompanion(
      id: Value(id),
      name: Value(name),
      title: Value(title),
      avatar: avatar == null && nullToAbsent
          ? const Value.absent()
          : Value(avatar),
      crop: crop == null && nullToAbsent ? const Value.absent() : Value(crop),
      background: background == null && nullToAbsent
          ? const Value.absent()
          : Value(background),
      type: Value(type),
      appearance: Value(appearance),
      personality: Value(personality),
      scenario: Value(scenario),
      greeting: Value(greeting),
      prompt: Value(prompt),
      notes: Value(notes),
      hiddenPrompt: Value(hiddenPrompt),
    );
  }

  factory CharData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CharData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      title: serializer.fromJson<String>(json['title']),
      avatar: serializer.fromJson<String?>(json['avatar']),
      crop: serializer.fromJson<String?>(json['crop']),
      background: serializer.fromJson<String?>(json['background']),
      type: $CharsTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      appearance: serializer.fromJson<String>(json['appearance']),
      personality: serializer.fromJson<String>(json['personality']),
      scenario: serializer.fromJson<String>(json['scenario']),
      greeting: serializer.fromJson<String>(json['greeting']),
      prompt: serializer.fromJson<String>(json['prompt']),
      notes: serializer.fromJson<String>(json['notes']),
      hiddenPrompt: serializer.fromJson<String>(json['hiddenPrompt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'title': serializer.toJson<String>(title),
      'avatar': serializer.toJson<String?>(avatar),
      'crop': serializer.toJson<String?>(crop),
      'background': serializer.toJson<String?>(background),
      'type': serializer.toJson<String>(
        $CharsTable.$convertertype.toJson(type),
      ),
      'appearance': serializer.toJson<String>(appearance),
      'personality': serializer.toJson<String>(personality),
      'scenario': serializer.toJson<String>(scenario),
      'greeting': serializer.toJson<String>(greeting),
      'prompt': serializer.toJson<String>(prompt),
      'notes': serializer.toJson<String>(notes),
      'hiddenPrompt': serializer.toJson<String>(hiddenPrompt),
    };
  }

  CharData copyWith({
    int? id,
    String? name,
    String? title,
    Value<String?> avatar = const Value.absent(),
    Value<String?> crop = const Value.absent(),
    Value<String?> background = const Value.absent(),
    CharType? type,
    String? appearance,
    String? personality,
    String? scenario,
    String? greeting,
    String? prompt,
    String? notes,
    String? hiddenPrompt,
  }) => CharData(
    id: id ?? this.id,
    name: name ?? this.name,
    title: title ?? this.title,
    avatar: avatar.present ? avatar.value : this.avatar,
    crop: crop.present ? crop.value : this.crop,
    background: background.present ? background.value : this.background,
    type: type ?? this.type,
    appearance: appearance ?? this.appearance,
    personality: personality ?? this.personality,
    scenario: scenario ?? this.scenario,
    greeting: greeting ?? this.greeting,
    prompt: prompt ?? this.prompt,
    notes: notes ?? this.notes,
    hiddenPrompt: hiddenPrompt ?? this.hiddenPrompt,
  );
  CharData copyWithCompanion(CharsCompanion data) {
    return CharData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      title: data.title.present ? data.title.value : this.title,
      avatar: data.avatar.present ? data.avatar.value : this.avatar,
      crop: data.crop.present ? data.crop.value : this.crop,
      background: data.background.present
          ? data.background.value
          : this.background,
      type: data.type.present ? data.type.value : this.type,
      appearance: data.appearance.present
          ? data.appearance.value
          : this.appearance,
      personality: data.personality.present
          ? data.personality.value
          : this.personality,
      scenario: data.scenario.present ? data.scenario.value : this.scenario,
      greeting: data.greeting.present ? data.greeting.value : this.greeting,
      prompt: data.prompt.present ? data.prompt.value : this.prompt,
      notes: data.notes.present ? data.notes.value : this.notes,
      hiddenPrompt: data.hiddenPrompt.present
          ? data.hiddenPrompt.value
          : this.hiddenPrompt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CharData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('title: $title, ')
          ..write('avatar: $avatar, ')
          ..write('crop: $crop, ')
          ..write('background: $background, ')
          ..write('type: $type, ')
          ..write('appearance: $appearance, ')
          ..write('personality: $personality, ')
          ..write('scenario: $scenario, ')
          ..write('greeting: $greeting, ')
          ..write('prompt: $prompt, ')
          ..write('notes: $notes, ')
          ..write('hiddenPrompt: $hiddenPrompt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    title,
    avatar,
    crop,
    background,
    type,
    appearance,
    personality,
    scenario,
    greeting,
    prompt,
    notes,
    hiddenPrompt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CharData &&
          other.id == this.id &&
          other.name == this.name &&
          other.title == this.title &&
          other.avatar == this.avatar &&
          other.crop == this.crop &&
          other.background == this.background &&
          other.type == this.type &&
          other.appearance == this.appearance &&
          other.personality == this.personality &&
          other.scenario == this.scenario &&
          other.greeting == this.greeting &&
          other.prompt == this.prompt &&
          other.notes == this.notes &&
          other.hiddenPrompt == this.hiddenPrompt);
}

class CharsCompanion extends UpdateCompanion<CharData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> title;
  final Value<String?> avatar;
  final Value<String?> crop;
  final Value<String?> background;
  final Value<CharType> type;
  final Value<String> appearance;
  final Value<String> personality;
  final Value<String> scenario;
  final Value<String> greeting;
  final Value<String> prompt;
  final Value<String> notes;
  final Value<String> hiddenPrompt;
  const CharsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.title = const Value.absent(),
    this.avatar = const Value.absent(),
    this.crop = const Value.absent(),
    this.background = const Value.absent(),
    this.type = const Value.absent(),
    this.appearance = const Value.absent(),
    this.personality = const Value.absent(),
    this.scenario = const Value.absent(),
    this.greeting = const Value.absent(),
    this.prompt = const Value.absent(),
    this.notes = const Value.absent(),
    this.hiddenPrompt = const Value.absent(),
  });
  CharsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.title = const Value.absent(),
    this.avatar = const Value.absent(),
    this.crop = const Value.absent(),
    this.background = const Value.absent(),
    required CharType type,
    this.appearance = const Value.absent(),
    this.personality = const Value.absent(),
    this.scenario = const Value.absent(),
    this.greeting = const Value.absent(),
    this.prompt = const Value.absent(),
    this.notes = const Value.absent(),
    this.hiddenPrompt = const Value.absent(),
  }) : name = Value(name),
       type = Value(type);
  static Insertable<CharData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? title,
    Expression<String>? avatar,
    Expression<String>? crop,
    Expression<String>? background,
    Expression<String>? type,
    Expression<String>? appearance,
    Expression<String>? personality,
    Expression<String>? scenario,
    Expression<String>? greeting,
    Expression<String>? prompt,
    Expression<String>? notes,
    Expression<String>? hiddenPrompt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (title != null) 'title': title,
      if (avatar != null) 'avatar': avatar,
      if (crop != null) 'crop': crop,
      if (background != null) 'background': background,
      if (type != null) 'type': type,
      if (appearance != null) 'appearance': appearance,
      if (personality != null) 'personality': personality,
      if (scenario != null) 'scenario': scenario,
      if (greeting != null) 'greeting': greeting,
      if (prompt != null) 'prompt': prompt,
      if (notes != null) 'notes': notes,
      if (hiddenPrompt != null) 'hidden_prompt': hiddenPrompt,
    });
  }

  CharsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? title,
    Value<String?>? avatar,
    Value<String?>? crop,
    Value<String?>? background,
    Value<CharType>? type,
    Value<String>? appearance,
    Value<String>? personality,
    Value<String>? scenario,
    Value<String>? greeting,
    Value<String>? prompt,
    Value<String>? notes,
    Value<String>? hiddenPrompt,
  }) {
    return CharsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      title: title ?? this.title,
      avatar: avatar ?? this.avatar,
      crop: crop ?? this.crop,
      background: background ?? this.background,
      type: type ?? this.type,
      appearance: appearance ?? this.appearance,
      personality: personality ?? this.personality,
      scenario: scenario ?? this.scenario,
      greeting: greeting ?? this.greeting,
      prompt: prompt ?? this.prompt,
      notes: notes ?? this.notes,
      hiddenPrompt: hiddenPrompt ?? this.hiddenPrompt,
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
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (avatar.present) {
      map['avatar'] = Variable<String>(avatar.value);
    }
    if (crop.present) {
      map['crop'] = Variable<String>(crop.value);
    }
    if (background.present) {
      map['background'] = Variable<String>(background.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $CharsTable.$convertertype.toSql(type.value),
      );
    }
    if (appearance.present) {
      map['appearance'] = Variable<String>(appearance.value);
    }
    if (personality.present) {
      map['personality'] = Variable<String>(personality.value);
    }
    if (scenario.present) {
      map['scenario'] = Variable<String>(scenario.value);
    }
    if (greeting.present) {
      map['greeting'] = Variable<String>(greeting.value);
    }
    if (prompt.present) {
      map['prompt'] = Variable<String>(prompt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (hiddenPrompt.present) {
      map['hidden_prompt'] = Variable<String>(hiddenPrompt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('title: $title, ')
          ..write('avatar: $avatar, ')
          ..write('crop: $crop, ')
          ..write('background: $background, ')
          ..write('type: $type, ')
          ..write('appearance: $appearance, ')
          ..write('personality: $personality, ')
          ..write('scenario: $scenario, ')
          ..write('greeting: $greeting, ')
          ..write('prompt: $prompt, ')
          ..write('notes: $notes, ')
          ..write('hiddenPrompt: $hiddenPrompt')
          ..write(')'))
        .toString();
  }
}

class $LorebooksTable extends Lorebooks
    with TableInfo<$LorebooksTable, LorebookData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LorebooksTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 255,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aboutMeta = const VerificationMeta('about');
  @override
  late final GeneratedColumn<String> about = GeneratedColumn<String>(
    'about',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _coverMeta = const VerificationMeta('cover');
  @override
  late final GeneratedColumn<String> cover = GeneratedColumn<String>(
    'cover',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cropMeta = const VerificationMeta('crop');
  @override
  late final GeneratedColumn<String> crop = GeneratedColumn<String>(
    'crop',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, about, cover, crop];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lorebooks';
  @override
  VerificationContext validateIntegrity(
    Insertable<LorebookData> instance, {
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
    if (data.containsKey('about')) {
      context.handle(
        _aboutMeta,
        about.isAcceptableOrUnknown(data['about']!, _aboutMeta),
      );
    }
    if (data.containsKey('cover')) {
      context.handle(
        _coverMeta,
        cover.isAcceptableOrUnknown(data['cover']!, _coverMeta),
      );
    } else if (isInserting) {
      context.missing(_coverMeta);
    }
    if (data.containsKey('crop')) {
      context.handle(
        _cropMeta,
        crop.isAcceptableOrUnknown(data['crop']!, _cropMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LorebookData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LorebookData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      about: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}about'],
      )!,
      cover: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover'],
      )!,
      crop: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop'],
      ),
    );
  }

  @override
  $LorebooksTable createAlias(String alias) {
    return $LorebooksTable(attachedDatabase, alias);
  }
}

class LorebookData extends DataClass implements Insertable<LorebookData> {
  final int id;
  final String name;
  final String about;
  final String cover;
  final String? crop;
  const LorebookData({
    required this.id,
    required this.name,
    required this.about,
    required this.cover,
    this.crop,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['about'] = Variable<String>(about);
    map['cover'] = Variable<String>(cover);
    if (!nullToAbsent || crop != null) {
      map['crop'] = Variable<String>(crop);
    }
    return map;
  }

  LorebooksCompanion toCompanion(bool nullToAbsent) {
    return LorebooksCompanion(
      id: Value(id),
      name: Value(name),
      about: Value(about),
      cover: Value(cover),
      crop: crop == null && nullToAbsent ? const Value.absent() : Value(crop),
    );
  }

  factory LorebookData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LorebookData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      about: serializer.fromJson<String>(json['about']),
      cover: serializer.fromJson<String>(json['cover']),
      crop: serializer.fromJson<String?>(json['crop']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'about': serializer.toJson<String>(about),
      'cover': serializer.toJson<String>(cover),
      'crop': serializer.toJson<String?>(crop),
    };
  }

  LorebookData copyWith({
    int? id,
    String? name,
    String? about,
    String? cover,
    Value<String?> crop = const Value.absent(),
  }) => LorebookData(
    id: id ?? this.id,
    name: name ?? this.name,
    about: about ?? this.about,
    cover: cover ?? this.cover,
    crop: crop.present ? crop.value : this.crop,
  );
  LorebookData copyWithCompanion(LorebooksCompanion data) {
    return LorebookData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      about: data.about.present ? data.about.value : this.about,
      cover: data.cover.present ? data.cover.value : this.cover,
      crop: data.crop.present ? data.crop.value : this.crop,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LorebookData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('about: $about, ')
          ..write('cover: $cover, ')
          ..write('crop: $crop')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, about, cover, crop);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LorebookData &&
          other.id == this.id &&
          other.name == this.name &&
          other.about == this.about &&
          other.cover == this.cover &&
          other.crop == this.crop);
}

class LorebooksCompanion extends UpdateCompanion<LorebookData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> about;
  final Value<String> cover;
  final Value<String?> crop;
  const LorebooksCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.about = const Value.absent(),
    this.cover = const Value.absent(),
    this.crop = const Value.absent(),
  });
  LorebooksCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.about = const Value.absent(),
    required String cover,
    this.crop = const Value.absent(),
  }) : name = Value(name),
       cover = Value(cover);
  static Insertable<LorebookData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? about,
    Expression<String>? cover,
    Expression<String>? crop,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (about != null) 'about': about,
      if (cover != null) 'cover': cover,
      if (crop != null) 'crop': crop,
    });
  }

  LorebooksCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? about,
    Value<String>? cover,
    Value<String?>? crop,
  }) {
    return LorebooksCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      about: about ?? this.about,
      cover: cover ?? this.cover,
      crop: crop ?? this.crop,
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
    if (about.present) {
      map['about'] = Variable<String>(about.value);
    }
    if (cover.present) {
      map['cover'] = Variable<String>(cover.value);
    }
    if (crop.present) {
      map['crop'] = Variable<String>(crop.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LorebooksCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('about: $about, ')
          ..write('cover: $cover, ')
          ..write('crop: $crop')
          ..write(')'))
        .toString();
  }
}

class $CharLorebooksTable extends CharLorebooks
    with TableInfo<$CharLorebooksTable, CharLorebook> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharLorebooksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _charIdMeta = const VerificationMeta('charId');
  @override
  late final GeneratedColumn<int> charId = GeneratedColumn<int>(
    'char_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chars (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _lorebookIdMeta = const VerificationMeta(
    'lorebookId',
  );
  @override
  late final GeneratedColumn<int> lorebookId = GeneratedColumn<int>(
    'lorebook_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lorebooks (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [charId, lorebookId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'char_lorebooks';
  @override
  VerificationContext validateIntegrity(
    Insertable<CharLorebook> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('char_id')) {
      context.handle(
        _charIdMeta,
        charId.isAcceptableOrUnknown(data['char_id']!, _charIdMeta),
      );
    } else if (isInserting) {
      context.missing(_charIdMeta);
    }
    if (data.containsKey('lorebook_id')) {
      context.handle(
        _lorebookIdMeta,
        lorebookId.isAcceptableOrUnknown(data['lorebook_id']!, _lorebookIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lorebookIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {charId, lorebookId};
  @override
  CharLorebook map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CharLorebook(
      charId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}char_id'],
      )!,
      lorebookId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lorebook_id'],
      )!,
    );
  }

  @override
  $CharLorebooksTable createAlias(String alias) {
    return $CharLorebooksTable(attachedDatabase, alias);
  }
}

class CharLorebook extends DataClass implements Insertable<CharLorebook> {
  final int charId;
  final int lorebookId;
  const CharLorebook({required this.charId, required this.lorebookId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['char_id'] = Variable<int>(charId);
    map['lorebook_id'] = Variable<int>(lorebookId);
    return map;
  }

  CharLorebooksCompanion toCompanion(bool nullToAbsent) {
    return CharLorebooksCompanion(
      charId: Value(charId),
      lorebookId: Value(lorebookId),
    );
  }

  factory CharLorebook.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CharLorebook(
      charId: serializer.fromJson<int>(json['charId']),
      lorebookId: serializer.fromJson<int>(json['lorebookId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'charId': serializer.toJson<int>(charId),
      'lorebookId': serializer.toJson<int>(lorebookId),
    };
  }

  CharLorebook copyWith({int? charId, int? lorebookId}) => CharLorebook(
    charId: charId ?? this.charId,
    lorebookId: lorebookId ?? this.lorebookId,
  );
  CharLorebook copyWithCompanion(CharLorebooksCompanion data) {
    return CharLorebook(
      charId: data.charId.present ? data.charId.value : this.charId,
      lorebookId: data.lorebookId.present
          ? data.lorebookId.value
          : this.lorebookId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CharLorebook(')
          ..write('charId: $charId, ')
          ..write('lorebookId: $lorebookId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(charId, lorebookId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CharLorebook &&
          other.charId == this.charId &&
          other.lorebookId == this.lorebookId);
}

class CharLorebooksCompanion extends UpdateCompanion<CharLorebook> {
  final Value<int> charId;
  final Value<int> lorebookId;
  final Value<int> rowid;
  const CharLorebooksCompanion({
    this.charId = const Value.absent(),
    this.lorebookId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CharLorebooksCompanion.insert({
    required int charId,
    required int lorebookId,
    this.rowid = const Value.absent(),
  }) : charId = Value(charId),
       lorebookId = Value(lorebookId);
  static Insertable<CharLorebook> custom({
    Expression<int>? charId,
    Expression<int>? lorebookId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (charId != null) 'char_id': charId,
      if (lorebookId != null) 'lorebook_id': lorebookId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CharLorebooksCompanion copyWith({
    Value<int>? charId,
    Value<int>? lorebookId,
    Value<int>? rowid,
  }) {
    return CharLorebooksCompanion(
      charId: charId ?? this.charId,
      lorebookId: lorebookId ?? this.lorebookId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (charId.present) {
      map['char_id'] = Variable<int>(charId.value);
    }
    if (lorebookId.present) {
      map['lorebook_id'] = Variable<int>(lorebookId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharLorebooksCompanion(')
          ..write('charId: $charId, ')
          ..write('lorebookId: $lorebookId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LoreEntriesTable extends LoreEntries
    with TableInfo<$LoreEntriesTable, LoreEntryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoreEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _lorebookIdMeta = const VerificationMeta(
    'lorebookId',
  );
  @override
  late final GeneratedColumn<int> lorebookId = GeneratedColumn<int>(
    'lorebook_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lorebooks (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 255,
    ),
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
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [id, lorebookId, title, content];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lore_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoreEntryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('lorebook_id')) {
      context.handle(
        _lorebookIdMeta,
        lorebookId.isAcceptableOrUnknown(data['lorebook_id']!, _lorebookIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lorebookIdMeta);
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
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LoreEntryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoreEntryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      lorebookId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lorebook_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
    );
  }

  @override
  $LoreEntriesTable createAlias(String alias) {
    return $LoreEntriesTable(attachedDatabase, alias);
  }
}

class LoreEntryData extends DataClass implements Insertable<LoreEntryData> {
  final int id;
  final int lorebookId;
  final String title;
  final String content;
  const LoreEntryData({
    required this.id,
    required this.lorebookId,
    required this.title,
    required this.content,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['lorebook_id'] = Variable<int>(lorebookId);
    map['title'] = Variable<String>(title);
    map['content'] = Variable<String>(content);
    return map;
  }

  LoreEntriesCompanion toCompanion(bool nullToAbsent) {
    return LoreEntriesCompanion(
      id: Value(id),
      lorebookId: Value(lorebookId),
      title: Value(title),
      content: Value(content),
    );
  }

  factory LoreEntryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoreEntryData(
      id: serializer.fromJson<int>(json['id']),
      lorebookId: serializer.fromJson<int>(json['lorebookId']),
      title: serializer.fromJson<String>(json['title']),
      content: serializer.fromJson<String>(json['content']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'lorebookId': serializer.toJson<int>(lorebookId),
      'title': serializer.toJson<String>(title),
      'content': serializer.toJson<String>(content),
    };
  }

  LoreEntryData copyWith({
    int? id,
    int? lorebookId,
    String? title,
    String? content,
  }) => LoreEntryData(
    id: id ?? this.id,
    lorebookId: lorebookId ?? this.lorebookId,
    title: title ?? this.title,
    content: content ?? this.content,
  );
  LoreEntryData copyWithCompanion(LoreEntriesCompanion data) {
    return LoreEntryData(
      id: data.id.present ? data.id.value : this.id,
      lorebookId: data.lorebookId.present
          ? data.lorebookId.value
          : this.lorebookId,
      title: data.title.present ? data.title.value : this.title,
      content: data.content.present ? data.content.value : this.content,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoreEntryData(')
          ..write('id: $id, ')
          ..write('lorebookId: $lorebookId, ')
          ..write('title: $title, ')
          ..write('content: $content')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, lorebookId, title, content);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoreEntryData &&
          other.id == this.id &&
          other.lorebookId == this.lorebookId &&
          other.title == this.title &&
          other.content == this.content);
}

class LoreEntriesCompanion extends UpdateCompanion<LoreEntryData> {
  final Value<int> id;
  final Value<int> lorebookId;
  final Value<String> title;
  final Value<String> content;
  const LoreEntriesCompanion({
    this.id = const Value.absent(),
    this.lorebookId = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
  });
  LoreEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int lorebookId,
    required String title,
    this.content = const Value.absent(),
  }) : lorebookId = Value(lorebookId),
       title = Value(title);
  static Insertable<LoreEntryData> custom({
    Expression<int>? id,
    Expression<int>? lorebookId,
    Expression<String>? title,
    Expression<String>? content,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lorebookId != null) 'lorebook_id': lorebookId,
      if (title != null) 'title': title,
      if (content != null) 'content': content,
    });
  }

  LoreEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? lorebookId,
    Value<String>? title,
    Value<String>? content,
  }) {
    return LoreEntriesCompanion(
      id: id ?? this.id,
      lorebookId: lorebookId ?? this.lorebookId,
      title: title ?? this.title,
      content: content ?? this.content,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (lorebookId.present) {
      map['lorebook_id'] = Variable<int>(lorebookId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoreEntriesCompanion(')
          ..write('id: $id, ')
          ..write('lorebookId: $lorebookId, ')
          ..write('title: $title, ')
          ..write('content: $content')
          ..write(')'))
        .toString();
  }
}

class $UserCardsTable extends UserCards
    with TableInfo<$UserCardsTable, UserCardData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserCardsTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 255,
    ),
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
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _avatarMeta = const VerificationMeta('avatar');
  @override
  late final GeneratedColumn<String> avatar = GeneratedColumn<String>(
    'avatar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropMeta = const VerificationMeta('crop');
  @override
  late final GeneratedColumn<String> crop = GeneratedColumn<String>(
    'crop',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _isRemovedMeta = const VerificationMeta(
    'isRemoved',
  );
  @override
  late final GeneratedColumn<bool> isRemoved = GeneratedColumn<bool>(
    'is_removed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_removed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    title,
    avatar,
    crop,
    description,
    isDefault,
    isRemoved,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserCardData> instance, {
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
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('avatar')) {
      context.handle(
        _avatarMeta,
        avatar.isAcceptableOrUnknown(data['avatar']!, _avatarMeta),
      );
    }
    if (data.containsKey('crop')) {
      context.handle(
        _cropMeta,
        crop.isAcceptableOrUnknown(data['crop']!, _cropMeta),
      );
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
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('is_removed')) {
      context.handle(
        _isRemovedMeta,
        isRemoved.isAcceptableOrUnknown(data['is_removed']!, _isRemovedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserCardData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserCardData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      avatar: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar'],
      ),
      crop: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
      isRemoved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_removed'],
      )!,
    );
  }

  @override
  $UserCardsTable createAlias(String alias) {
    return $UserCardsTable(attachedDatabase, alias);
  }
}

class UserCardData extends DataClass implements Insertable<UserCardData> {
  final int id;
  final String name;
  final String title;
  final String? avatar;
  final String? crop;
  final String description;
  final bool isDefault;
  final bool isRemoved;
  const UserCardData({
    required this.id,
    required this.name,
    required this.title,
    this.avatar,
    this.crop,
    required this.description,
    required this.isDefault,
    required this.isRemoved,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || avatar != null) {
      map['avatar'] = Variable<String>(avatar);
    }
    if (!nullToAbsent || crop != null) {
      map['crop'] = Variable<String>(crop);
    }
    map['description'] = Variable<String>(description);
    map['is_default'] = Variable<bool>(isDefault);
    map['is_removed'] = Variable<bool>(isRemoved);
    return map;
  }

  UserCardsCompanion toCompanion(bool nullToAbsent) {
    return UserCardsCompanion(
      id: Value(id),
      name: Value(name),
      title: Value(title),
      avatar: avatar == null && nullToAbsent
          ? const Value.absent()
          : Value(avatar),
      crop: crop == null && nullToAbsent ? const Value.absent() : Value(crop),
      description: Value(description),
      isDefault: Value(isDefault),
      isRemoved: Value(isRemoved),
    );
  }

  factory UserCardData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserCardData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      title: serializer.fromJson<String>(json['title']),
      avatar: serializer.fromJson<String?>(json['avatar']),
      crop: serializer.fromJson<String?>(json['crop']),
      description: serializer.fromJson<String>(json['description']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      isRemoved: serializer.fromJson<bool>(json['isRemoved']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'title': serializer.toJson<String>(title),
      'avatar': serializer.toJson<String?>(avatar),
      'crop': serializer.toJson<String?>(crop),
      'description': serializer.toJson<String>(description),
      'isDefault': serializer.toJson<bool>(isDefault),
      'isRemoved': serializer.toJson<bool>(isRemoved),
    };
  }

  UserCardData copyWith({
    int? id,
    String? name,
    String? title,
    Value<String?> avatar = const Value.absent(),
    Value<String?> crop = const Value.absent(),
    String? description,
    bool? isDefault,
    bool? isRemoved,
  }) => UserCardData(
    id: id ?? this.id,
    name: name ?? this.name,
    title: title ?? this.title,
    avatar: avatar.present ? avatar.value : this.avatar,
    crop: crop.present ? crop.value : this.crop,
    description: description ?? this.description,
    isDefault: isDefault ?? this.isDefault,
    isRemoved: isRemoved ?? this.isRemoved,
  );
  UserCardData copyWithCompanion(UserCardsCompanion data) {
    return UserCardData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      title: data.title.present ? data.title.value : this.title,
      avatar: data.avatar.present ? data.avatar.value : this.avatar,
      crop: data.crop.present ? data.crop.value : this.crop,
      description: data.description.present
          ? data.description.value
          : this.description,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      isRemoved: data.isRemoved.present ? data.isRemoved.value : this.isRemoved,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserCardData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('title: $title, ')
          ..write('avatar: $avatar, ')
          ..write('crop: $crop, ')
          ..write('description: $description, ')
          ..write('isDefault: $isDefault, ')
          ..write('isRemoved: $isRemoved')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    title,
    avatar,
    crop,
    description,
    isDefault,
    isRemoved,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserCardData &&
          other.id == this.id &&
          other.name == this.name &&
          other.title == this.title &&
          other.avatar == this.avatar &&
          other.crop == this.crop &&
          other.description == this.description &&
          other.isDefault == this.isDefault &&
          other.isRemoved == this.isRemoved);
}

class UserCardsCompanion extends UpdateCompanion<UserCardData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> title;
  final Value<String?> avatar;
  final Value<String?> crop;
  final Value<String> description;
  final Value<bool> isDefault;
  final Value<bool> isRemoved;
  const UserCardsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.title = const Value.absent(),
    this.avatar = const Value.absent(),
    this.crop = const Value.absent(),
    this.description = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.isRemoved = const Value.absent(),
  });
  UserCardsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.title = const Value.absent(),
    this.avatar = const Value.absent(),
    this.crop = const Value.absent(),
    this.description = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.isRemoved = const Value.absent(),
  }) : name = Value(name);
  static Insertable<UserCardData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? title,
    Expression<String>? avatar,
    Expression<String>? crop,
    Expression<String>? description,
    Expression<bool>? isDefault,
    Expression<bool>? isRemoved,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (title != null) 'title': title,
      if (avatar != null) 'avatar': avatar,
      if (crop != null) 'crop': crop,
      if (description != null) 'description': description,
      if (isDefault != null) 'is_default': isDefault,
      if (isRemoved != null) 'is_removed': isRemoved,
    });
  }

  UserCardsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? title,
    Value<String?>? avatar,
    Value<String?>? crop,
    Value<String>? description,
    Value<bool>? isDefault,
    Value<bool>? isRemoved,
  }) {
    return UserCardsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      title: title ?? this.title,
      avatar: avatar ?? this.avatar,
      crop: crop ?? this.crop,
      description: description ?? this.description,
      isDefault: isDefault ?? this.isDefault,
      isRemoved: isRemoved ?? this.isRemoved,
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
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (avatar.present) {
      map['avatar'] = Variable<String>(avatar.value);
    }
    if (crop.present) {
      map['crop'] = Variable<String>(crop.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (isRemoved.present) {
      map['is_removed'] = Variable<bool>(isRemoved.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserCardsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('title: $title, ')
          ..write('avatar: $avatar, ')
          ..write('crop: $crop, ')
          ..write('description: $description, ')
          ..write('isDefault: $isDefault, ')
          ..write('isRemoved: $isRemoved')
          ..write(')'))
        .toString();
  }
}

class $NovelsTable extends Novels with TableInfo<$NovelsTable, NovelData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NovelsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _avatarMeta = const VerificationMeta('avatar');
  @override
  late final GeneratedColumn<String> avatar = GeneratedColumn<String>(
    'avatar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropMeta = const VerificationMeta('crop');
  @override
  late final GeneratedColumn<String> crop = GeneratedColumn<String>(
    'crop',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backgroundMeta = const VerificationMeta(
    'background',
  );
  @override
  late final GeneratedColumn<String> background = GeneratedColumn<String>(
    'background',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _scenarioMeta = const VerificationMeta(
    'scenario',
  );
  @override
  late final GeneratedColumn<String> scenario = GeneratedColumn<String>(
    'scenario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _hiddenPromptMeta = const VerificationMeta(
    'hiddenPrompt',
  );
  @override
  late final GeneratedColumn<String> hiddenPrompt = GeneratedColumn<String>(
    'hidden_prompt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _instructionsMeta = const VerificationMeta(
    'instructions',
  );
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
    'instructions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    avatar,
    crop,
    background,
    description,
    scenario,
    hiddenPrompt,
    instructions,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'novels';
  @override
  VerificationContext validateIntegrity(
    Insertable<NovelData> instance, {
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
    }
    if (data.containsKey('avatar')) {
      context.handle(
        _avatarMeta,
        avatar.isAcceptableOrUnknown(data['avatar']!, _avatarMeta),
      );
    }
    if (data.containsKey('crop')) {
      context.handle(
        _cropMeta,
        crop.isAcceptableOrUnknown(data['crop']!, _cropMeta),
      );
    }
    if (data.containsKey('background')) {
      context.handle(
        _backgroundMeta,
        background.isAcceptableOrUnknown(data['background']!, _backgroundMeta),
      );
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
    if (data.containsKey('scenario')) {
      context.handle(
        _scenarioMeta,
        scenario.isAcceptableOrUnknown(data['scenario']!, _scenarioMeta),
      );
    }
    if (data.containsKey('hidden_prompt')) {
      context.handle(
        _hiddenPromptMeta,
        hiddenPrompt.isAcceptableOrUnknown(
          data['hidden_prompt']!,
          _hiddenPromptMeta,
        ),
      );
    }
    if (data.containsKey('instructions')) {
      context.handle(
        _instructionsMeta,
        instructions.isAcceptableOrUnknown(
          data['instructions']!,
          _instructionsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NovelData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NovelData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      avatar: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar'],
      ),
      crop: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop'],
      ),
      background: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}background'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      scenario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scenario'],
      )!,
      hiddenPrompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hidden_prompt'],
      )!,
      instructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instructions'],
      )!,
    );
  }

  @override
  $NovelsTable createAlias(String alias) {
    return $NovelsTable(attachedDatabase, alias);
  }
}

class NovelData extends DataClass implements Insertable<NovelData> {
  final int id;
  final String title;
  final String? avatar;
  final String? crop;
  final String? background;
  final String description;
  final String scenario;
  final String hiddenPrompt;
  final String instructions;
  const NovelData({
    required this.id,
    required this.title,
    this.avatar,
    this.crop,
    this.background,
    required this.description,
    required this.scenario,
    required this.hiddenPrompt,
    required this.instructions,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || avatar != null) {
      map['avatar'] = Variable<String>(avatar);
    }
    if (!nullToAbsent || crop != null) {
      map['crop'] = Variable<String>(crop);
    }
    if (!nullToAbsent || background != null) {
      map['background'] = Variable<String>(background);
    }
    map['description'] = Variable<String>(description);
    map['scenario'] = Variable<String>(scenario);
    map['hidden_prompt'] = Variable<String>(hiddenPrompt);
    map['instructions'] = Variable<String>(instructions);
    return map;
  }

  NovelsCompanion toCompanion(bool nullToAbsent) {
    return NovelsCompanion(
      id: Value(id),
      title: Value(title),
      avatar: avatar == null && nullToAbsent
          ? const Value.absent()
          : Value(avatar),
      crop: crop == null && nullToAbsent ? const Value.absent() : Value(crop),
      background: background == null && nullToAbsent
          ? const Value.absent()
          : Value(background),
      description: Value(description),
      scenario: Value(scenario),
      hiddenPrompt: Value(hiddenPrompt),
      instructions: Value(instructions),
    );
  }

  factory NovelData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NovelData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      avatar: serializer.fromJson<String?>(json['avatar']),
      crop: serializer.fromJson<String?>(json['crop']),
      background: serializer.fromJson<String?>(json['background']),
      description: serializer.fromJson<String>(json['description']),
      scenario: serializer.fromJson<String>(json['scenario']),
      hiddenPrompt: serializer.fromJson<String>(json['hiddenPrompt']),
      instructions: serializer.fromJson<String>(json['instructions']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'avatar': serializer.toJson<String?>(avatar),
      'crop': serializer.toJson<String?>(crop),
      'background': serializer.toJson<String?>(background),
      'description': serializer.toJson<String>(description),
      'scenario': serializer.toJson<String>(scenario),
      'hiddenPrompt': serializer.toJson<String>(hiddenPrompt),
      'instructions': serializer.toJson<String>(instructions),
    };
  }

  NovelData copyWith({
    int? id,
    String? title,
    Value<String?> avatar = const Value.absent(),
    Value<String?> crop = const Value.absent(),
    Value<String?> background = const Value.absent(),
    String? description,
    String? scenario,
    String? hiddenPrompt,
    String? instructions,
  }) => NovelData(
    id: id ?? this.id,
    title: title ?? this.title,
    avatar: avatar.present ? avatar.value : this.avatar,
    crop: crop.present ? crop.value : this.crop,
    background: background.present ? background.value : this.background,
    description: description ?? this.description,
    scenario: scenario ?? this.scenario,
    hiddenPrompt: hiddenPrompt ?? this.hiddenPrompt,
    instructions: instructions ?? this.instructions,
  );
  NovelData copyWithCompanion(NovelsCompanion data) {
    return NovelData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      avatar: data.avatar.present ? data.avatar.value : this.avatar,
      crop: data.crop.present ? data.crop.value : this.crop,
      background: data.background.present
          ? data.background.value
          : this.background,
      description: data.description.present
          ? data.description.value
          : this.description,
      scenario: data.scenario.present ? data.scenario.value : this.scenario,
      hiddenPrompt: data.hiddenPrompt.present
          ? data.hiddenPrompt.value
          : this.hiddenPrompt,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NovelData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('avatar: $avatar, ')
          ..write('crop: $crop, ')
          ..write('background: $background, ')
          ..write('description: $description, ')
          ..write('scenario: $scenario, ')
          ..write('hiddenPrompt: $hiddenPrompt, ')
          ..write('instructions: $instructions')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    avatar,
    crop,
    background,
    description,
    scenario,
    hiddenPrompt,
    instructions,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NovelData &&
          other.id == this.id &&
          other.title == this.title &&
          other.avatar == this.avatar &&
          other.crop == this.crop &&
          other.background == this.background &&
          other.description == this.description &&
          other.scenario == this.scenario &&
          other.hiddenPrompt == this.hiddenPrompt &&
          other.instructions == this.instructions);
}

class NovelsCompanion extends UpdateCompanion<NovelData> {
  final Value<int> id;
  final Value<String> title;
  final Value<String?> avatar;
  final Value<String?> crop;
  final Value<String?> background;
  final Value<String> description;
  final Value<String> scenario;
  final Value<String> hiddenPrompt;
  final Value<String> instructions;
  const NovelsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.avatar = const Value.absent(),
    this.crop = const Value.absent(),
    this.background = const Value.absent(),
    this.description = const Value.absent(),
    this.scenario = const Value.absent(),
    this.hiddenPrompt = const Value.absent(),
    this.instructions = const Value.absent(),
  });
  NovelsCompanion.insert({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.avatar = const Value.absent(),
    this.crop = const Value.absent(),
    this.background = const Value.absent(),
    this.description = const Value.absent(),
    this.scenario = const Value.absent(),
    this.hiddenPrompt = const Value.absent(),
    this.instructions = const Value.absent(),
  });
  static Insertable<NovelData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? avatar,
    Expression<String>? crop,
    Expression<String>? background,
    Expression<String>? description,
    Expression<String>? scenario,
    Expression<String>? hiddenPrompt,
    Expression<String>? instructions,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (avatar != null) 'avatar': avatar,
      if (crop != null) 'crop': crop,
      if (background != null) 'background': background,
      if (description != null) 'description': description,
      if (scenario != null) 'scenario': scenario,
      if (hiddenPrompt != null) 'hidden_prompt': hiddenPrompt,
      if (instructions != null) 'instructions': instructions,
    });
  }

  NovelsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String?>? avatar,
    Value<String?>? crop,
    Value<String?>? background,
    Value<String>? description,
    Value<String>? scenario,
    Value<String>? hiddenPrompt,
    Value<String>? instructions,
  }) {
    return NovelsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      avatar: avatar ?? this.avatar,
      crop: crop ?? this.crop,
      background: background ?? this.background,
      description: description ?? this.description,
      scenario: scenario ?? this.scenario,
      hiddenPrompt: hiddenPrompt ?? this.hiddenPrompt,
      instructions: instructions ?? this.instructions,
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
    if (avatar.present) {
      map['avatar'] = Variable<String>(avatar.value);
    }
    if (crop.present) {
      map['crop'] = Variable<String>(crop.value);
    }
    if (background.present) {
      map['background'] = Variable<String>(background.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (scenario.present) {
      map['scenario'] = Variable<String>(scenario.value);
    }
    if (hiddenPrompt.present) {
      map['hidden_prompt'] = Variable<String>(hiddenPrompt.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NovelsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('avatar: $avatar, ')
          ..write('crop: $crop, ')
          ..write('background: $background, ')
          ..write('description: $description, ')
          ..write('scenario: $scenario, ')
          ..write('hiddenPrompt: $hiddenPrompt, ')
          ..write('instructions: $instructions')
          ..write(')'))
        .toString();
  }
}

class $NovelLocationsTable extends NovelLocations
    with TableInfo<$NovelLocationsTable, NovelLocationData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NovelLocationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _novelIdMeta = const VerificationMeta(
    'novelId',
  );
  @override
  late final GeneratedColumn<int> novelId = GeneratedColumn<int>(
    'novel_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES novels (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _avatarMeta = const VerificationMeta('avatar');
  @override
  late final GeneratedColumn<String> avatar = GeneratedColumn<String>(
    'avatar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropMeta = const VerificationMeta('crop');
  @override
  late final GeneratedColumn<String> crop = GeneratedColumn<String>(
    'crop',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backgroundMeta = const VerificationMeta(
    'background',
  );
  @override
  late final GeneratedColumn<String> background = GeneratedColumn<String>(
    'background',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _greetingMeta = const VerificationMeta(
    'greeting',
  );
  @override
  late final GeneratedColumn<String> greeting = GeneratedColumn<String>(
    'greeting',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _scenarioMeta = const VerificationMeta(
    'scenario',
  );
  @override
  late final GeneratedColumn<String> scenario = GeneratedColumn<String>(
    'scenario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _hiddenPromptMeta = const VerificationMeta(
    'hiddenPrompt',
  );
  @override
  late final GeneratedColumn<String> hiddenPrompt = GeneratedColumn<String>(
    'hidden_prompt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _instructionsMeta = const VerificationMeta(
    'instructions',
  );
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
    'instructions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isPublicMeta = const VerificationMeta(
    'isPublic',
  );
  @override
  late final GeneratedColumn<bool> isPublic = GeneratedColumn<bool>(
    'is_public',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_public" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _publicKnowledgeMeta = const VerificationMeta(
    'publicKnowledge',
  );
  @override
  late final GeneratedColumn<String> publicKnowledge = GeneratedColumn<String>(
    'public_knowledge',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isInitialMeta = const VerificationMeta(
    'isInitial',
  );
  @override
  late final GeneratedColumn<bool> isInitial = GeneratedColumn<bool>(
    'is_initial',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_initial" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isSocialMeta = const VerificationMeta(
    'isSocial',
  );
  @override
  late final GeneratedColumn<bool> isSocial = GeneratedColumn<bool>(
    'is_social',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_social" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<int> parentId = GeneratedColumn<int>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES novel_locations (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<int> characterId = GeneratedColumn<int>(
    'character_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chars (id) ON DELETE SET NULL',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    novelId,
    title,
    avatar,
    crop,
    background,
    greeting,
    description,
    scenario,
    hiddenPrompt,
    instructions,
    isPublic,
    publicKnowledge,
    isInitial,
    isSocial,
    parentId,
    characterId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'novel_locations';
  @override
  VerificationContext validateIntegrity(
    Insertable<NovelLocationData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('novel_id')) {
      context.handle(
        _novelIdMeta,
        novelId.isAcceptableOrUnknown(data['novel_id']!, _novelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_novelIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('avatar')) {
      context.handle(
        _avatarMeta,
        avatar.isAcceptableOrUnknown(data['avatar']!, _avatarMeta),
      );
    }
    if (data.containsKey('crop')) {
      context.handle(
        _cropMeta,
        crop.isAcceptableOrUnknown(data['crop']!, _cropMeta),
      );
    }
    if (data.containsKey('background')) {
      context.handle(
        _backgroundMeta,
        background.isAcceptableOrUnknown(data['background']!, _backgroundMeta),
      );
    }
    if (data.containsKey('greeting')) {
      context.handle(
        _greetingMeta,
        greeting.isAcceptableOrUnknown(data['greeting']!, _greetingMeta),
      );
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
    if (data.containsKey('scenario')) {
      context.handle(
        _scenarioMeta,
        scenario.isAcceptableOrUnknown(data['scenario']!, _scenarioMeta),
      );
    }
    if (data.containsKey('hidden_prompt')) {
      context.handle(
        _hiddenPromptMeta,
        hiddenPrompt.isAcceptableOrUnknown(
          data['hidden_prompt']!,
          _hiddenPromptMeta,
        ),
      );
    }
    if (data.containsKey('instructions')) {
      context.handle(
        _instructionsMeta,
        instructions.isAcceptableOrUnknown(
          data['instructions']!,
          _instructionsMeta,
        ),
      );
    }
    if (data.containsKey('is_public')) {
      context.handle(
        _isPublicMeta,
        isPublic.isAcceptableOrUnknown(data['is_public']!, _isPublicMeta),
      );
    }
    if (data.containsKey('public_knowledge')) {
      context.handle(
        _publicKnowledgeMeta,
        publicKnowledge.isAcceptableOrUnknown(
          data['public_knowledge']!,
          _publicKnowledgeMeta,
        ),
      );
    }
    if (data.containsKey('is_initial')) {
      context.handle(
        _isInitialMeta,
        isInitial.isAcceptableOrUnknown(data['is_initial']!, _isInitialMeta),
      );
    }
    if (data.containsKey('is_social')) {
      context.handle(
        _isSocialMeta,
        isSocial.isAcceptableOrUnknown(data['is_social']!, _isSocialMeta),
      );
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NovelLocationData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NovelLocationData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      novelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}novel_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      avatar: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar'],
      ),
      crop: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop'],
      ),
      background: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}background'],
      ),
      greeting: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}greeting'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      scenario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scenario'],
      )!,
      hiddenPrompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hidden_prompt'],
      )!,
      instructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instructions'],
      )!,
      isPublic: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_public'],
      )!,
      publicKnowledge: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}public_knowledge'],
      )!,
      isInitial: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_initial'],
      )!,
      isSocial: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_social'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}parent_id'],
      ),
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}character_id'],
      ),
    );
  }

  @override
  $NovelLocationsTable createAlias(String alias) {
    return $NovelLocationsTable(attachedDatabase, alias);
  }
}

class NovelLocationData extends DataClass
    implements Insertable<NovelLocationData> {
  final int id;
  final int novelId;
  final String title;
  final String? avatar;
  final String? crop;
  final String? background;
  final String greeting;
  final String description;
  final String scenario;
  final String hiddenPrompt;
  final String instructions;
  final bool isPublic;
  final String publicKnowledge;
  final bool isInitial;
  final bool isSocial;
  final int? parentId;
  final int? characterId;
  const NovelLocationData({
    required this.id,
    required this.novelId,
    required this.title,
    this.avatar,
    this.crop,
    this.background,
    required this.greeting,
    required this.description,
    required this.scenario,
    required this.hiddenPrompt,
    required this.instructions,
    required this.isPublic,
    required this.publicKnowledge,
    required this.isInitial,
    required this.isSocial,
    this.parentId,
    this.characterId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['novel_id'] = Variable<int>(novelId);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || avatar != null) {
      map['avatar'] = Variable<String>(avatar);
    }
    if (!nullToAbsent || crop != null) {
      map['crop'] = Variable<String>(crop);
    }
    if (!nullToAbsent || background != null) {
      map['background'] = Variable<String>(background);
    }
    map['greeting'] = Variable<String>(greeting);
    map['description'] = Variable<String>(description);
    map['scenario'] = Variable<String>(scenario);
    map['hidden_prompt'] = Variable<String>(hiddenPrompt);
    map['instructions'] = Variable<String>(instructions);
    map['is_public'] = Variable<bool>(isPublic);
    map['public_knowledge'] = Variable<String>(publicKnowledge);
    map['is_initial'] = Variable<bool>(isInitial);
    map['is_social'] = Variable<bool>(isSocial);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<int>(parentId);
    }
    if (!nullToAbsent || characterId != null) {
      map['character_id'] = Variable<int>(characterId);
    }
    return map;
  }

  NovelLocationsCompanion toCompanion(bool nullToAbsent) {
    return NovelLocationsCompanion(
      id: Value(id),
      novelId: Value(novelId),
      title: Value(title),
      avatar: avatar == null && nullToAbsent
          ? const Value.absent()
          : Value(avatar),
      crop: crop == null && nullToAbsent ? const Value.absent() : Value(crop),
      background: background == null && nullToAbsent
          ? const Value.absent()
          : Value(background),
      greeting: Value(greeting),
      description: Value(description),
      scenario: Value(scenario),
      hiddenPrompt: Value(hiddenPrompt),
      instructions: Value(instructions),
      isPublic: Value(isPublic),
      publicKnowledge: Value(publicKnowledge),
      isInitial: Value(isInitial),
      isSocial: Value(isSocial),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      characterId: characterId == null && nullToAbsent
          ? const Value.absent()
          : Value(characterId),
    );
  }

  factory NovelLocationData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NovelLocationData(
      id: serializer.fromJson<int>(json['id']),
      novelId: serializer.fromJson<int>(json['novelId']),
      title: serializer.fromJson<String>(json['title']),
      avatar: serializer.fromJson<String?>(json['avatar']),
      crop: serializer.fromJson<String?>(json['crop']),
      background: serializer.fromJson<String?>(json['background']),
      greeting: serializer.fromJson<String>(json['greeting']),
      description: serializer.fromJson<String>(json['description']),
      scenario: serializer.fromJson<String>(json['scenario']),
      hiddenPrompt: serializer.fromJson<String>(json['hiddenPrompt']),
      instructions: serializer.fromJson<String>(json['instructions']),
      isPublic: serializer.fromJson<bool>(json['isPublic']),
      publicKnowledge: serializer.fromJson<String>(json['publicKnowledge']),
      isInitial: serializer.fromJson<bool>(json['isInitial']),
      isSocial: serializer.fromJson<bool>(json['isSocial']),
      parentId: serializer.fromJson<int?>(json['parentId']),
      characterId: serializer.fromJson<int?>(json['characterId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'novelId': serializer.toJson<int>(novelId),
      'title': serializer.toJson<String>(title),
      'avatar': serializer.toJson<String?>(avatar),
      'crop': serializer.toJson<String?>(crop),
      'background': serializer.toJson<String?>(background),
      'greeting': serializer.toJson<String>(greeting),
      'description': serializer.toJson<String>(description),
      'scenario': serializer.toJson<String>(scenario),
      'hiddenPrompt': serializer.toJson<String>(hiddenPrompt),
      'instructions': serializer.toJson<String>(instructions),
      'isPublic': serializer.toJson<bool>(isPublic),
      'publicKnowledge': serializer.toJson<String>(publicKnowledge),
      'isInitial': serializer.toJson<bool>(isInitial),
      'isSocial': serializer.toJson<bool>(isSocial),
      'parentId': serializer.toJson<int?>(parentId),
      'characterId': serializer.toJson<int?>(characterId),
    };
  }

  NovelLocationData copyWith({
    int? id,
    int? novelId,
    String? title,
    Value<String?> avatar = const Value.absent(),
    Value<String?> crop = const Value.absent(),
    Value<String?> background = const Value.absent(),
    String? greeting,
    String? description,
    String? scenario,
    String? hiddenPrompt,
    String? instructions,
    bool? isPublic,
    String? publicKnowledge,
    bool? isInitial,
    bool? isSocial,
    Value<int?> parentId = const Value.absent(),
    Value<int?> characterId = const Value.absent(),
  }) => NovelLocationData(
    id: id ?? this.id,
    novelId: novelId ?? this.novelId,
    title: title ?? this.title,
    avatar: avatar.present ? avatar.value : this.avatar,
    crop: crop.present ? crop.value : this.crop,
    background: background.present ? background.value : this.background,
    greeting: greeting ?? this.greeting,
    description: description ?? this.description,
    scenario: scenario ?? this.scenario,
    hiddenPrompt: hiddenPrompt ?? this.hiddenPrompt,
    instructions: instructions ?? this.instructions,
    isPublic: isPublic ?? this.isPublic,
    publicKnowledge: publicKnowledge ?? this.publicKnowledge,
    isInitial: isInitial ?? this.isInitial,
    isSocial: isSocial ?? this.isSocial,
    parentId: parentId.present ? parentId.value : this.parentId,
    characterId: characterId.present ? characterId.value : this.characterId,
  );
  NovelLocationData copyWithCompanion(NovelLocationsCompanion data) {
    return NovelLocationData(
      id: data.id.present ? data.id.value : this.id,
      novelId: data.novelId.present ? data.novelId.value : this.novelId,
      title: data.title.present ? data.title.value : this.title,
      avatar: data.avatar.present ? data.avatar.value : this.avatar,
      crop: data.crop.present ? data.crop.value : this.crop,
      background: data.background.present
          ? data.background.value
          : this.background,
      greeting: data.greeting.present ? data.greeting.value : this.greeting,
      description: data.description.present
          ? data.description.value
          : this.description,
      scenario: data.scenario.present ? data.scenario.value : this.scenario,
      hiddenPrompt: data.hiddenPrompt.present
          ? data.hiddenPrompt.value
          : this.hiddenPrompt,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
      isPublic: data.isPublic.present ? data.isPublic.value : this.isPublic,
      publicKnowledge: data.publicKnowledge.present
          ? data.publicKnowledge.value
          : this.publicKnowledge,
      isInitial: data.isInitial.present ? data.isInitial.value : this.isInitial,
      isSocial: data.isSocial.present ? data.isSocial.value : this.isSocial,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NovelLocationData(')
          ..write('id: $id, ')
          ..write('novelId: $novelId, ')
          ..write('title: $title, ')
          ..write('avatar: $avatar, ')
          ..write('crop: $crop, ')
          ..write('background: $background, ')
          ..write('greeting: $greeting, ')
          ..write('description: $description, ')
          ..write('scenario: $scenario, ')
          ..write('hiddenPrompt: $hiddenPrompt, ')
          ..write('instructions: $instructions, ')
          ..write('isPublic: $isPublic, ')
          ..write('publicKnowledge: $publicKnowledge, ')
          ..write('isInitial: $isInitial, ')
          ..write('isSocial: $isSocial, ')
          ..write('parentId: $parentId, ')
          ..write('characterId: $characterId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    novelId,
    title,
    avatar,
    crop,
    background,
    greeting,
    description,
    scenario,
    hiddenPrompt,
    instructions,
    isPublic,
    publicKnowledge,
    isInitial,
    isSocial,
    parentId,
    characterId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NovelLocationData &&
          other.id == this.id &&
          other.novelId == this.novelId &&
          other.title == this.title &&
          other.avatar == this.avatar &&
          other.crop == this.crop &&
          other.background == this.background &&
          other.greeting == this.greeting &&
          other.description == this.description &&
          other.scenario == this.scenario &&
          other.hiddenPrompt == this.hiddenPrompt &&
          other.instructions == this.instructions &&
          other.isPublic == this.isPublic &&
          other.publicKnowledge == this.publicKnowledge &&
          other.isInitial == this.isInitial &&
          other.isSocial == this.isSocial &&
          other.parentId == this.parentId &&
          other.characterId == this.characterId);
}

class NovelLocationsCompanion extends UpdateCompanion<NovelLocationData> {
  final Value<int> id;
  final Value<int> novelId;
  final Value<String> title;
  final Value<String?> avatar;
  final Value<String?> crop;
  final Value<String?> background;
  final Value<String> greeting;
  final Value<String> description;
  final Value<String> scenario;
  final Value<String> hiddenPrompt;
  final Value<String> instructions;
  final Value<bool> isPublic;
  final Value<String> publicKnowledge;
  final Value<bool> isInitial;
  final Value<bool> isSocial;
  final Value<int?> parentId;
  final Value<int?> characterId;
  const NovelLocationsCompanion({
    this.id = const Value.absent(),
    this.novelId = const Value.absent(),
    this.title = const Value.absent(),
    this.avatar = const Value.absent(),
    this.crop = const Value.absent(),
    this.background = const Value.absent(),
    this.greeting = const Value.absent(),
    this.description = const Value.absent(),
    this.scenario = const Value.absent(),
    this.hiddenPrompt = const Value.absent(),
    this.instructions = const Value.absent(),
    this.isPublic = const Value.absent(),
    this.publicKnowledge = const Value.absent(),
    this.isInitial = const Value.absent(),
    this.isSocial = const Value.absent(),
    this.parentId = const Value.absent(),
    this.characterId = const Value.absent(),
  });
  NovelLocationsCompanion.insert({
    this.id = const Value.absent(),
    required int novelId,
    this.title = const Value.absent(),
    this.avatar = const Value.absent(),
    this.crop = const Value.absent(),
    this.background = const Value.absent(),
    this.greeting = const Value.absent(),
    this.description = const Value.absent(),
    this.scenario = const Value.absent(),
    this.hiddenPrompt = const Value.absent(),
    this.instructions = const Value.absent(),
    this.isPublic = const Value.absent(),
    this.publicKnowledge = const Value.absent(),
    this.isInitial = const Value.absent(),
    this.isSocial = const Value.absent(),
    this.parentId = const Value.absent(),
    this.characterId = const Value.absent(),
  }) : novelId = Value(novelId);
  static Insertable<NovelLocationData> custom({
    Expression<int>? id,
    Expression<int>? novelId,
    Expression<String>? title,
    Expression<String>? avatar,
    Expression<String>? crop,
    Expression<String>? background,
    Expression<String>? greeting,
    Expression<String>? description,
    Expression<String>? scenario,
    Expression<String>? hiddenPrompt,
    Expression<String>? instructions,
    Expression<bool>? isPublic,
    Expression<String>? publicKnowledge,
    Expression<bool>? isInitial,
    Expression<bool>? isSocial,
    Expression<int>? parentId,
    Expression<int>? characterId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (novelId != null) 'novel_id': novelId,
      if (title != null) 'title': title,
      if (avatar != null) 'avatar': avatar,
      if (crop != null) 'crop': crop,
      if (background != null) 'background': background,
      if (greeting != null) 'greeting': greeting,
      if (description != null) 'description': description,
      if (scenario != null) 'scenario': scenario,
      if (hiddenPrompt != null) 'hidden_prompt': hiddenPrompt,
      if (instructions != null) 'instructions': instructions,
      if (isPublic != null) 'is_public': isPublic,
      if (publicKnowledge != null) 'public_knowledge': publicKnowledge,
      if (isInitial != null) 'is_initial': isInitial,
      if (isSocial != null) 'is_social': isSocial,
      if (parentId != null) 'parent_id': parentId,
      if (characterId != null) 'character_id': characterId,
    });
  }

  NovelLocationsCompanion copyWith({
    Value<int>? id,
    Value<int>? novelId,
    Value<String>? title,
    Value<String?>? avatar,
    Value<String?>? crop,
    Value<String?>? background,
    Value<String>? greeting,
    Value<String>? description,
    Value<String>? scenario,
    Value<String>? hiddenPrompt,
    Value<String>? instructions,
    Value<bool>? isPublic,
    Value<String>? publicKnowledge,
    Value<bool>? isInitial,
    Value<bool>? isSocial,
    Value<int?>? parentId,
    Value<int?>? characterId,
  }) {
    return NovelLocationsCompanion(
      id: id ?? this.id,
      novelId: novelId ?? this.novelId,
      title: title ?? this.title,
      avatar: avatar ?? this.avatar,
      crop: crop ?? this.crop,
      background: background ?? this.background,
      greeting: greeting ?? this.greeting,
      description: description ?? this.description,
      scenario: scenario ?? this.scenario,
      hiddenPrompt: hiddenPrompt ?? this.hiddenPrompt,
      instructions: instructions ?? this.instructions,
      isPublic: isPublic ?? this.isPublic,
      publicKnowledge: publicKnowledge ?? this.publicKnowledge,
      isInitial: isInitial ?? this.isInitial,
      isSocial: isSocial ?? this.isSocial,
      parentId: parentId ?? this.parentId,
      characterId: characterId ?? this.characterId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (novelId.present) {
      map['novel_id'] = Variable<int>(novelId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (avatar.present) {
      map['avatar'] = Variable<String>(avatar.value);
    }
    if (crop.present) {
      map['crop'] = Variable<String>(crop.value);
    }
    if (background.present) {
      map['background'] = Variable<String>(background.value);
    }
    if (greeting.present) {
      map['greeting'] = Variable<String>(greeting.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (scenario.present) {
      map['scenario'] = Variable<String>(scenario.value);
    }
    if (hiddenPrompt.present) {
      map['hidden_prompt'] = Variable<String>(hiddenPrompt.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (isPublic.present) {
      map['is_public'] = Variable<bool>(isPublic.value);
    }
    if (publicKnowledge.present) {
      map['public_knowledge'] = Variable<String>(publicKnowledge.value);
    }
    if (isInitial.present) {
      map['is_initial'] = Variable<bool>(isInitial.value);
    }
    if (isSocial.present) {
      map['is_social'] = Variable<bool>(isSocial.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<int>(parentId.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<int>(characterId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NovelLocationsCompanion(')
          ..write('id: $id, ')
          ..write('novelId: $novelId, ')
          ..write('title: $title, ')
          ..write('avatar: $avatar, ')
          ..write('crop: $crop, ')
          ..write('background: $background, ')
          ..write('greeting: $greeting, ')
          ..write('description: $description, ')
          ..write('scenario: $scenario, ')
          ..write('hiddenPrompt: $hiddenPrompt, ')
          ..write('instructions: $instructions, ')
          ..write('isPublic: $isPublic, ')
          ..write('publicKnowledge: $publicKnowledge, ')
          ..write('isInitial: $isInitial, ')
          ..write('isSocial: $isSocial, ')
          ..write('parentId: $parentId, ')
          ..write('characterId: $characterId')
          ..write(')'))
        .toString();
  }
}

class $NovelSessionsTable extends NovelSessions
    with TableInfo<$NovelSessionsTable, NovelSessionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NovelSessionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _novelIdMeta = const VerificationMeta(
    'novelId',
  );
  @override
  late final GeneratedColumn<int> novelId = GeneratedColumn<int>(
    'novel_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES novels (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _rumorsMeta = const VerificationMeta('rumors');
  @override
  late final GeneratedColumn<String> rumors = GeneratedColumn<String>(
    'rumors',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _userCardIdMeta = const VerificationMeta(
    'userCardId',
  );
  @override
  late final GeneratedColumn<int> userCardId = GeneratedColumn<int>(
    'user_card_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES user_cards (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _currentLocationIdMeta = const VerificationMeta(
    'currentLocationId',
  );
  @override
  late final GeneratedColumn<int> currentLocationId = GeneratedColumn<int>(
    'current_location_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES novel_locations (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _invitedCharIdMeta = const VerificationMeta(
    'invitedCharId',
  );
  @override
  late final GeneratedColumn<int> invitedCharId = GeneratedColumn<int>(
    'invited_char_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chars (id) ON DELETE SET NULL',
    ),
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
  static const VerificationMeta _locationEnterAtMeta = const VerificationMeta(
    'locationEnterAt',
  );
  @override
  late final GeneratedColumn<DateTime> locationEnterAt =
      GeneratedColumn<DateTime>(
        'location_enter_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    novelId,
    title,
    rumors,
    userCardId,
    currentLocationId,
    invitedCharId,
    createdAt,
    locationEnterAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'novel_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<NovelSessionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('novel_id')) {
      context.handle(
        _novelIdMeta,
        novelId.isAcceptableOrUnknown(data['novel_id']!, _novelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_novelIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('rumors')) {
      context.handle(
        _rumorsMeta,
        rumors.isAcceptableOrUnknown(data['rumors']!, _rumorsMeta),
      );
    }
    if (data.containsKey('user_card_id')) {
      context.handle(
        _userCardIdMeta,
        userCardId.isAcceptableOrUnknown(
          data['user_card_id']!,
          _userCardIdMeta,
        ),
      );
    }
    if (data.containsKey('current_location_id')) {
      context.handle(
        _currentLocationIdMeta,
        currentLocationId.isAcceptableOrUnknown(
          data['current_location_id']!,
          _currentLocationIdMeta,
        ),
      );
    }
    if (data.containsKey('invited_char_id')) {
      context.handle(
        _invitedCharIdMeta,
        invitedCharId.isAcceptableOrUnknown(
          data['invited_char_id']!,
          _invitedCharIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('location_enter_at')) {
      context.handle(
        _locationEnterAtMeta,
        locationEnterAt.isAcceptableOrUnknown(
          data['location_enter_at']!,
          _locationEnterAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NovelSessionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NovelSessionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      novelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}novel_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      rumors: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rumors'],
      )!,
      userCardId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_card_id'],
      ),
      currentLocationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_location_id'],
      ),
      invitedCharId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}invited_char_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      locationEnterAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}location_enter_at'],
      ),
    );
  }

  @override
  $NovelSessionsTable createAlias(String alias) {
    return $NovelSessionsTable(attachedDatabase, alias);
  }
}

class NovelSessionData extends DataClass
    implements Insertable<NovelSessionData> {
  final int id;
  final int novelId;
  final String title;
  final String rumors;
  final int? userCardId;
  final int? currentLocationId;
  final int? invitedCharId;
  final DateTime createdAt;
  final DateTime? locationEnterAt;
  const NovelSessionData({
    required this.id,
    required this.novelId,
    required this.title,
    required this.rumors,
    this.userCardId,
    this.currentLocationId,
    this.invitedCharId,
    required this.createdAt,
    this.locationEnterAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['novel_id'] = Variable<int>(novelId);
    map['title'] = Variable<String>(title);
    map['rumors'] = Variable<String>(rumors);
    if (!nullToAbsent || userCardId != null) {
      map['user_card_id'] = Variable<int>(userCardId);
    }
    if (!nullToAbsent || currentLocationId != null) {
      map['current_location_id'] = Variable<int>(currentLocationId);
    }
    if (!nullToAbsent || invitedCharId != null) {
      map['invited_char_id'] = Variable<int>(invitedCharId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || locationEnterAt != null) {
      map['location_enter_at'] = Variable<DateTime>(locationEnterAt);
    }
    return map;
  }

  NovelSessionsCompanion toCompanion(bool nullToAbsent) {
    return NovelSessionsCompanion(
      id: Value(id),
      novelId: Value(novelId),
      title: Value(title),
      rumors: Value(rumors),
      userCardId: userCardId == null && nullToAbsent
          ? const Value.absent()
          : Value(userCardId),
      currentLocationId: currentLocationId == null && nullToAbsent
          ? const Value.absent()
          : Value(currentLocationId),
      invitedCharId: invitedCharId == null && nullToAbsent
          ? const Value.absent()
          : Value(invitedCharId),
      createdAt: Value(createdAt),
      locationEnterAt: locationEnterAt == null && nullToAbsent
          ? const Value.absent()
          : Value(locationEnterAt),
    );
  }

  factory NovelSessionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NovelSessionData(
      id: serializer.fromJson<int>(json['id']),
      novelId: serializer.fromJson<int>(json['novelId']),
      title: serializer.fromJson<String>(json['title']),
      rumors: serializer.fromJson<String>(json['rumors']),
      userCardId: serializer.fromJson<int?>(json['userCardId']),
      currentLocationId: serializer.fromJson<int?>(json['currentLocationId']),
      invitedCharId: serializer.fromJson<int?>(json['invitedCharId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      locationEnterAt: serializer.fromJson<DateTime?>(json['locationEnterAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'novelId': serializer.toJson<int>(novelId),
      'title': serializer.toJson<String>(title),
      'rumors': serializer.toJson<String>(rumors),
      'userCardId': serializer.toJson<int?>(userCardId),
      'currentLocationId': serializer.toJson<int?>(currentLocationId),
      'invitedCharId': serializer.toJson<int?>(invitedCharId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'locationEnterAt': serializer.toJson<DateTime?>(locationEnterAt),
    };
  }

  NovelSessionData copyWith({
    int? id,
    int? novelId,
    String? title,
    String? rumors,
    Value<int?> userCardId = const Value.absent(),
    Value<int?> currentLocationId = const Value.absent(),
    Value<int?> invitedCharId = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> locationEnterAt = const Value.absent(),
  }) => NovelSessionData(
    id: id ?? this.id,
    novelId: novelId ?? this.novelId,
    title: title ?? this.title,
    rumors: rumors ?? this.rumors,
    userCardId: userCardId.present ? userCardId.value : this.userCardId,
    currentLocationId: currentLocationId.present
        ? currentLocationId.value
        : this.currentLocationId,
    invitedCharId: invitedCharId.present
        ? invitedCharId.value
        : this.invitedCharId,
    createdAt: createdAt ?? this.createdAt,
    locationEnterAt: locationEnterAt.present
        ? locationEnterAt.value
        : this.locationEnterAt,
  );
  NovelSessionData copyWithCompanion(NovelSessionsCompanion data) {
    return NovelSessionData(
      id: data.id.present ? data.id.value : this.id,
      novelId: data.novelId.present ? data.novelId.value : this.novelId,
      title: data.title.present ? data.title.value : this.title,
      rumors: data.rumors.present ? data.rumors.value : this.rumors,
      userCardId: data.userCardId.present
          ? data.userCardId.value
          : this.userCardId,
      currentLocationId: data.currentLocationId.present
          ? data.currentLocationId.value
          : this.currentLocationId,
      invitedCharId: data.invitedCharId.present
          ? data.invitedCharId.value
          : this.invitedCharId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      locationEnterAt: data.locationEnterAt.present
          ? data.locationEnterAt.value
          : this.locationEnterAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NovelSessionData(')
          ..write('id: $id, ')
          ..write('novelId: $novelId, ')
          ..write('title: $title, ')
          ..write('rumors: $rumors, ')
          ..write('userCardId: $userCardId, ')
          ..write('currentLocationId: $currentLocationId, ')
          ..write('invitedCharId: $invitedCharId, ')
          ..write('createdAt: $createdAt, ')
          ..write('locationEnterAt: $locationEnterAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    novelId,
    title,
    rumors,
    userCardId,
    currentLocationId,
    invitedCharId,
    createdAt,
    locationEnterAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NovelSessionData &&
          other.id == this.id &&
          other.novelId == this.novelId &&
          other.title == this.title &&
          other.rumors == this.rumors &&
          other.userCardId == this.userCardId &&
          other.currentLocationId == this.currentLocationId &&
          other.invitedCharId == this.invitedCharId &&
          other.createdAt == this.createdAt &&
          other.locationEnterAt == this.locationEnterAt);
}

class NovelSessionsCompanion extends UpdateCompanion<NovelSessionData> {
  final Value<int> id;
  final Value<int> novelId;
  final Value<String> title;
  final Value<String> rumors;
  final Value<int?> userCardId;
  final Value<int?> currentLocationId;
  final Value<int?> invitedCharId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> locationEnterAt;
  const NovelSessionsCompanion({
    this.id = const Value.absent(),
    this.novelId = const Value.absent(),
    this.title = const Value.absent(),
    this.rumors = const Value.absent(),
    this.userCardId = const Value.absent(),
    this.currentLocationId = const Value.absent(),
    this.invitedCharId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.locationEnterAt = const Value.absent(),
  });
  NovelSessionsCompanion.insert({
    this.id = const Value.absent(),
    required int novelId,
    this.title = const Value.absent(),
    this.rumors = const Value.absent(),
    this.userCardId = const Value.absent(),
    this.currentLocationId = const Value.absent(),
    this.invitedCharId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.locationEnterAt = const Value.absent(),
  }) : novelId = Value(novelId);
  static Insertable<NovelSessionData> custom({
    Expression<int>? id,
    Expression<int>? novelId,
    Expression<String>? title,
    Expression<String>? rumors,
    Expression<int>? userCardId,
    Expression<int>? currentLocationId,
    Expression<int>? invitedCharId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? locationEnterAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (novelId != null) 'novel_id': novelId,
      if (title != null) 'title': title,
      if (rumors != null) 'rumors': rumors,
      if (userCardId != null) 'user_card_id': userCardId,
      if (currentLocationId != null) 'current_location_id': currentLocationId,
      if (invitedCharId != null) 'invited_char_id': invitedCharId,
      if (createdAt != null) 'created_at': createdAt,
      if (locationEnterAt != null) 'location_enter_at': locationEnterAt,
    });
  }

  NovelSessionsCompanion copyWith({
    Value<int>? id,
    Value<int>? novelId,
    Value<String>? title,
    Value<String>? rumors,
    Value<int?>? userCardId,
    Value<int?>? currentLocationId,
    Value<int?>? invitedCharId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? locationEnterAt,
  }) {
    return NovelSessionsCompanion(
      id: id ?? this.id,
      novelId: novelId ?? this.novelId,
      title: title ?? this.title,
      rumors: rumors ?? this.rumors,
      userCardId: userCardId ?? this.userCardId,
      currentLocationId: currentLocationId ?? this.currentLocationId,
      invitedCharId: invitedCharId ?? this.invitedCharId,
      createdAt: createdAt ?? this.createdAt,
      locationEnterAt: locationEnterAt ?? this.locationEnterAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (novelId.present) {
      map['novel_id'] = Variable<int>(novelId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (rumors.present) {
      map['rumors'] = Variable<String>(rumors.value);
    }
    if (userCardId.present) {
      map['user_card_id'] = Variable<int>(userCardId.value);
    }
    if (currentLocationId.present) {
      map['current_location_id'] = Variable<int>(currentLocationId.value);
    }
    if (invitedCharId.present) {
      map['invited_char_id'] = Variable<int>(invitedCharId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (locationEnterAt.present) {
      map['location_enter_at'] = Variable<DateTime>(locationEnterAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NovelSessionsCompanion(')
          ..write('id: $id, ')
          ..write('novelId: $novelId, ')
          ..write('title: $title, ')
          ..write('rumors: $rumors, ')
          ..write('userCardId: $userCardId, ')
          ..write('currentLocationId: $currentLocationId, ')
          ..write('invitedCharId: $invitedCharId, ')
          ..write('createdAt: $createdAt, ')
          ..write('locationEnterAt: $locationEnterAt')
          ..write(')'))
        .toString();
  }
}

class $NovelSessionNodesTable extends NovelSessionNodes
    with TableInfo<$NovelSessionNodesTable, NovelSessionNodeData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NovelSessionNodesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _novelSessionIdMeta = const VerificationMeta(
    'novelSessionId',
  );
  @override
  late final GeneratedColumn<int> novelSessionId = GeneratedColumn<int>(
    'novel_session_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES novel_sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _locationIdMeta = const VerificationMeta(
    'locationId',
  );
  @override
  late final GeneratedColumn<int> locationId = GeneratedColumn<int>(
    'location_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES novel_locations (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, novelSessionId, locationId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'novel_session_nodes';
  @override
  VerificationContext validateIntegrity(
    Insertable<NovelSessionNodeData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('novel_session_id')) {
      context.handle(
        _novelSessionIdMeta,
        novelSessionId.isAcceptableOrUnknown(
          data['novel_session_id']!,
          _novelSessionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_novelSessionIdMeta);
    }
    if (data.containsKey('location_id')) {
      context.handle(
        _locationIdMeta,
        locationId.isAcceptableOrUnknown(data['location_id']!, _locationIdMeta),
      );
    } else if (isInserting) {
      context.missing(_locationIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NovelSessionNodeData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NovelSessionNodeData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      novelSessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}novel_session_id'],
      )!,
      locationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}location_id'],
      )!,
    );
  }

  @override
  $NovelSessionNodesTable createAlias(String alias) {
    return $NovelSessionNodesTable(attachedDatabase, alias);
  }
}

class NovelSessionNodeData extends DataClass
    implements Insertable<NovelSessionNodeData> {
  final int id;
  final int novelSessionId;
  final int locationId;
  const NovelSessionNodeData({
    required this.id,
    required this.novelSessionId,
    required this.locationId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['novel_session_id'] = Variable<int>(novelSessionId);
    map['location_id'] = Variable<int>(locationId);
    return map;
  }

  NovelSessionNodesCompanion toCompanion(bool nullToAbsent) {
    return NovelSessionNodesCompanion(
      id: Value(id),
      novelSessionId: Value(novelSessionId),
      locationId: Value(locationId),
    );
  }

  factory NovelSessionNodeData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NovelSessionNodeData(
      id: serializer.fromJson<int>(json['id']),
      novelSessionId: serializer.fromJson<int>(json['novelSessionId']),
      locationId: serializer.fromJson<int>(json['locationId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'novelSessionId': serializer.toJson<int>(novelSessionId),
      'locationId': serializer.toJson<int>(locationId),
    };
  }

  NovelSessionNodeData copyWith({
    int? id,
    int? novelSessionId,
    int? locationId,
  }) => NovelSessionNodeData(
    id: id ?? this.id,
    novelSessionId: novelSessionId ?? this.novelSessionId,
    locationId: locationId ?? this.locationId,
  );
  NovelSessionNodeData copyWithCompanion(NovelSessionNodesCompanion data) {
    return NovelSessionNodeData(
      id: data.id.present ? data.id.value : this.id,
      novelSessionId: data.novelSessionId.present
          ? data.novelSessionId.value
          : this.novelSessionId,
      locationId: data.locationId.present
          ? data.locationId.value
          : this.locationId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NovelSessionNodeData(')
          ..write('id: $id, ')
          ..write('novelSessionId: $novelSessionId, ')
          ..write('locationId: $locationId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, novelSessionId, locationId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NovelSessionNodeData &&
          other.id == this.id &&
          other.novelSessionId == this.novelSessionId &&
          other.locationId == this.locationId);
}

class NovelSessionNodesCompanion extends UpdateCompanion<NovelSessionNodeData> {
  final Value<int> id;
  final Value<int> novelSessionId;
  final Value<int> locationId;
  const NovelSessionNodesCompanion({
    this.id = const Value.absent(),
    this.novelSessionId = const Value.absent(),
    this.locationId = const Value.absent(),
  });
  NovelSessionNodesCompanion.insert({
    this.id = const Value.absent(),
    required int novelSessionId,
    required int locationId,
  }) : novelSessionId = Value(novelSessionId),
       locationId = Value(locationId);
  static Insertable<NovelSessionNodeData> custom({
    Expression<int>? id,
    Expression<int>? novelSessionId,
    Expression<int>? locationId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (novelSessionId != null) 'novel_session_id': novelSessionId,
      if (locationId != null) 'location_id': locationId,
    });
  }

  NovelSessionNodesCompanion copyWith({
    Value<int>? id,
    Value<int>? novelSessionId,
    Value<int>? locationId,
  }) {
    return NovelSessionNodesCompanion(
      id: id ?? this.id,
      novelSessionId: novelSessionId ?? this.novelSessionId,
      locationId: locationId ?? this.locationId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (novelSessionId.present) {
      map['novel_session_id'] = Variable<int>(novelSessionId.value);
    }
    if (locationId.present) {
      map['location_id'] = Variable<int>(locationId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NovelSessionNodesCompanion(')
          ..write('id: $id, ')
          ..write('novelSessionId: $novelSessionId, ')
          ..write('locationId: $locationId')
          ..write(')'))
        .toString();
  }
}

class $ChatsTable extends Chats with TableInfo<$ChatsTable, ChatData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 255,
    ),
    type: DriftSqlType.string,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _charIdMeta = const VerificationMeta('charId');
  @override
  late final GeneratedColumn<int> charId = GeneratedColumn<int>(
    'char_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chars (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _userCardIdMeta = const VerificationMeta(
    'userCardId',
  );
  @override
  late final GeneratedColumn<int> userCardId = GeneratedColumn<int>(
    'user_card_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES user_cards (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _backgroundMeta = const VerificationMeta(
    'background',
  );
  @override
  late final GeneratedColumn<String> background = GeneratedColumn<String>(
    'background',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voiceMeta = const VerificationMeta('voice');
  @override
  late final GeneratedColumn<String> voice = GeneratedColumn<String>(
    'voice',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _novelSessionNodeIdMeta =
      const VerificationMeta('novelSessionNodeId');
  @override
  late final GeneratedColumn<int> novelSessionNodeId = GeneratedColumn<int>(
    'novel_session_node_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES novel_session_nodes (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    createdAt,
    charId,
    userCardId,
    background,
    voice,
    novelSessionNodeId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chats';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChatData> instance, {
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
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('char_id')) {
      context.handle(
        _charIdMeta,
        charId.isAcceptableOrUnknown(data['char_id']!, _charIdMeta),
      );
    } else if (isInserting) {
      context.missing(_charIdMeta);
    }
    if (data.containsKey('user_card_id')) {
      context.handle(
        _userCardIdMeta,
        userCardId.isAcceptableOrUnknown(
          data['user_card_id']!,
          _userCardIdMeta,
        ),
      );
    }
    if (data.containsKey('background')) {
      context.handle(
        _backgroundMeta,
        background.isAcceptableOrUnknown(data['background']!, _backgroundMeta),
      );
    }
    if (data.containsKey('voice')) {
      context.handle(
        _voiceMeta,
        voice.isAcceptableOrUnknown(data['voice']!, _voiceMeta),
      );
    }
    if (data.containsKey('novel_session_node_id')) {
      context.handle(
        _novelSessionNodeIdMeta,
        novelSessionNodeId.isAcceptableOrUnknown(
          data['novel_session_node_id']!,
          _novelSessionNodeIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChatData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      charId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}char_id'],
      )!,
      userCardId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_card_id'],
      ),
      background: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}background'],
      ),
      voice: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}voice'],
      ),
      novelSessionNodeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}novel_session_node_id'],
      ),
    );
  }

  @override
  $ChatsTable createAlias(String alias) {
    return $ChatsTable(attachedDatabase, alias);
  }
}

class ChatData extends DataClass implements Insertable<ChatData> {
  final int id;
  final String title;
  final DateTime createdAt;
  final int charId;
  final int? userCardId;
  final String? background;
  final String? voice;
  final int? novelSessionNodeId;
  const ChatData({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.charId,
    this.userCardId,
    this.background,
    this.voice,
    this.novelSessionNodeId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['char_id'] = Variable<int>(charId);
    if (!nullToAbsent || userCardId != null) {
      map['user_card_id'] = Variable<int>(userCardId);
    }
    if (!nullToAbsent || background != null) {
      map['background'] = Variable<String>(background);
    }
    if (!nullToAbsent || voice != null) {
      map['voice'] = Variable<String>(voice);
    }
    if (!nullToAbsent || novelSessionNodeId != null) {
      map['novel_session_node_id'] = Variable<int>(novelSessionNodeId);
    }
    return map;
  }

  ChatsCompanion toCompanion(bool nullToAbsent) {
    return ChatsCompanion(
      id: Value(id),
      title: Value(title),
      createdAt: Value(createdAt),
      charId: Value(charId),
      userCardId: userCardId == null && nullToAbsent
          ? const Value.absent()
          : Value(userCardId),
      background: background == null && nullToAbsent
          ? const Value.absent()
          : Value(background),
      voice: voice == null && nullToAbsent
          ? const Value.absent()
          : Value(voice),
      novelSessionNodeId: novelSessionNodeId == null && nullToAbsent
          ? const Value.absent()
          : Value(novelSessionNodeId),
    );
  }

  factory ChatData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      charId: serializer.fromJson<int>(json['charId']),
      userCardId: serializer.fromJson<int?>(json['userCardId']),
      background: serializer.fromJson<String?>(json['background']),
      voice: serializer.fromJson<String?>(json['voice']),
      novelSessionNodeId: serializer.fromJson<int?>(json['novelSessionNodeId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'charId': serializer.toJson<int>(charId),
      'userCardId': serializer.toJson<int?>(userCardId),
      'background': serializer.toJson<String?>(background),
      'voice': serializer.toJson<String?>(voice),
      'novelSessionNodeId': serializer.toJson<int?>(novelSessionNodeId),
    };
  }

  ChatData copyWith({
    int? id,
    String? title,
    DateTime? createdAt,
    int? charId,
    Value<int?> userCardId = const Value.absent(),
    Value<String?> background = const Value.absent(),
    Value<String?> voice = const Value.absent(),
    Value<int?> novelSessionNodeId = const Value.absent(),
  }) => ChatData(
    id: id ?? this.id,
    title: title ?? this.title,
    createdAt: createdAt ?? this.createdAt,
    charId: charId ?? this.charId,
    userCardId: userCardId.present ? userCardId.value : this.userCardId,
    background: background.present ? background.value : this.background,
    voice: voice.present ? voice.value : this.voice,
    novelSessionNodeId: novelSessionNodeId.present
        ? novelSessionNodeId.value
        : this.novelSessionNodeId,
  );
  ChatData copyWithCompanion(ChatsCompanion data) {
    return ChatData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      charId: data.charId.present ? data.charId.value : this.charId,
      userCardId: data.userCardId.present
          ? data.userCardId.value
          : this.userCardId,
      background: data.background.present
          ? data.background.value
          : this.background,
      voice: data.voice.present ? data.voice.value : this.voice,
      novelSessionNodeId: data.novelSessionNodeId.present
          ? data.novelSessionNodeId.value
          : this.novelSessionNodeId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('createdAt: $createdAt, ')
          ..write('charId: $charId, ')
          ..write('userCardId: $userCardId, ')
          ..write('background: $background, ')
          ..write('voice: $voice, ')
          ..write('novelSessionNodeId: $novelSessionNodeId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    createdAt,
    charId,
    userCardId,
    background,
    voice,
    novelSessionNodeId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatData &&
          other.id == this.id &&
          other.title == this.title &&
          other.createdAt == this.createdAt &&
          other.charId == this.charId &&
          other.userCardId == this.userCardId &&
          other.background == this.background &&
          other.voice == this.voice &&
          other.novelSessionNodeId == this.novelSessionNodeId);
}

class ChatsCompanion extends UpdateCompanion<ChatData> {
  final Value<int> id;
  final Value<String> title;
  final Value<DateTime> createdAt;
  final Value<int> charId;
  final Value<int?> userCardId;
  final Value<String?> background;
  final Value<String?> voice;
  final Value<int?> novelSessionNodeId;
  const ChatsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.charId = const Value.absent(),
    this.userCardId = const Value.absent(),
    this.background = const Value.absent(),
    this.voice = const Value.absent(),
    this.novelSessionNodeId = const Value.absent(),
  });
  ChatsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required DateTime createdAt,
    required int charId,
    this.userCardId = const Value.absent(),
    this.background = const Value.absent(),
    this.voice = const Value.absent(),
    this.novelSessionNodeId = const Value.absent(),
  }) : title = Value(title),
       createdAt = Value(createdAt),
       charId = Value(charId);
  static Insertable<ChatData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<DateTime>? createdAt,
    Expression<int>? charId,
    Expression<int>? userCardId,
    Expression<String>? background,
    Expression<String>? voice,
    Expression<int>? novelSessionNodeId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (createdAt != null) 'created_at': createdAt,
      if (charId != null) 'char_id': charId,
      if (userCardId != null) 'user_card_id': userCardId,
      if (background != null) 'background': background,
      if (voice != null) 'voice': voice,
      if (novelSessionNodeId != null)
        'novel_session_node_id': novelSessionNodeId,
    });
  }

  ChatsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<DateTime>? createdAt,
    Value<int>? charId,
    Value<int?>? userCardId,
    Value<String?>? background,
    Value<String?>? voice,
    Value<int?>? novelSessionNodeId,
  }) {
    return ChatsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      charId: charId ?? this.charId,
      userCardId: userCardId ?? this.userCardId,
      background: background ?? this.background,
      voice: voice ?? this.voice,
      novelSessionNodeId: novelSessionNodeId ?? this.novelSessionNodeId,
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
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (charId.present) {
      map['char_id'] = Variable<int>(charId.value);
    }
    if (userCardId.present) {
      map['user_card_id'] = Variable<int>(userCardId.value);
    }
    if (background.present) {
      map['background'] = Variable<String>(background.value);
    }
    if (voice.present) {
      map['voice'] = Variable<String>(voice.value);
    }
    if (novelSessionNodeId.present) {
      map['novel_session_node_id'] = Variable<int>(novelSessionNodeId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('createdAt: $createdAt, ')
          ..write('charId: $charId, ')
          ..write('userCardId: $userCardId, ')
          ..write('background: $background, ')
          ..write('voice: $voice, ')
          ..write('novelSessionNodeId: $novelSessionNodeId')
          ..write(')'))
        .toString();
  }
}

class $MessagesTable extends Messages
    with TableInfo<$MessagesTable, MessageData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MessagesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _chatIdMeta = const VerificationMeta('chatId');
  @override
  late final GeneratedColumn<int> chatId = GeneratedColumn<int>(
    'chat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chats (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<MessageRole, String> role =
      GeneratedColumn<String>(
        'role',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<MessageRole>($MessagesTable.$converterrole);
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
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<int> parentId = GeneratedColumn<int>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modelNameMeta = const VerificationMeta(
    'modelName',
  );
  @override
  late final GeneratedColumn<String> modelName = GeneratedColumn<String>(
    'model_name',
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
  static const VerificationMeta _extraMeta = const VerificationMeta('extra');
  @override
  late final GeneratedColumn<String> extra = GeneratedColumn<String>(
    'extra',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    chatId,
    role,
    content,
    createdAt,
    parentId,
    imagePath,
    modelName,
    isActive,
    extra,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('chat_id')) {
      context.handle(
        _chatIdMeta,
        chatId.isAcceptableOrUnknown(data['chat_id']!, _chatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chatIdMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('model_name')) {
      context.handle(
        _modelNameMeta,
        modelName.isAcceptableOrUnknown(data['model_name']!, _modelNameMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('extra')) {
      context.handle(
        _extraMeta,
        extra.isAcceptableOrUnknown(data['extra']!, _extraMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MessageData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      chatId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chat_id'],
      )!,
      role: $MessagesTable.$converterrole.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}role'],
        )!,
      ),
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}parent_id'],
      ),
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      modelName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_name'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      extra: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extra'],
      ),
    );
  }

  @override
  $MessagesTable createAlias(String alias) {
    return $MessagesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MessageRole, String, String> $converterrole =
      const EnumNameConverter<MessageRole>(MessageRole.values);
}

class MessageData extends DataClass implements Insertable<MessageData> {
  final int id;
  final int chatId;
  final MessageRole role;
  final String content;
  final DateTime createdAt;
  final int? parentId;
  final String? imagePath;
  final String modelName;
  final bool isActive;
  final String? extra;
  const MessageData({
    required this.id,
    required this.chatId,
    required this.role,
    required this.content,
    required this.createdAt,
    this.parentId,
    this.imagePath,
    required this.modelName,
    required this.isActive,
    this.extra,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['chat_id'] = Variable<int>(chatId);
    {
      map['role'] = Variable<String>($MessagesTable.$converterrole.toSql(role));
    }
    map['content'] = Variable<String>(content);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<int>(parentId);
    }
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    map['model_name'] = Variable<String>(modelName);
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || extra != null) {
      map['extra'] = Variable<String>(extra);
    }
    return map;
  }

  MessagesCompanion toCompanion(bool nullToAbsent) {
    return MessagesCompanion(
      id: Value(id),
      chatId: Value(chatId),
      role: Value(role),
      content: Value(content),
      createdAt: Value(createdAt),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      modelName: Value(modelName),
      isActive: Value(isActive),
      extra: extra == null && nullToAbsent
          ? const Value.absent()
          : Value(extra),
    );
  }

  factory MessageData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageData(
      id: serializer.fromJson<int>(json['id']),
      chatId: serializer.fromJson<int>(json['chatId']),
      role: $MessagesTable.$converterrole.fromJson(
        serializer.fromJson<String>(json['role']),
      ),
      content: serializer.fromJson<String>(json['content']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      parentId: serializer.fromJson<int?>(json['parentId']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      modelName: serializer.fromJson<String>(json['modelName']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      extra: serializer.fromJson<String?>(json['extra']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'chatId': serializer.toJson<int>(chatId),
      'role': serializer.toJson<String>(
        $MessagesTable.$converterrole.toJson(role),
      ),
      'content': serializer.toJson<String>(content),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'parentId': serializer.toJson<int?>(parentId),
      'imagePath': serializer.toJson<String?>(imagePath),
      'modelName': serializer.toJson<String>(modelName),
      'isActive': serializer.toJson<bool>(isActive),
      'extra': serializer.toJson<String?>(extra),
    };
  }

  MessageData copyWith({
    int? id,
    int? chatId,
    MessageRole? role,
    String? content,
    DateTime? createdAt,
    Value<int?> parentId = const Value.absent(),
    Value<String?> imagePath = const Value.absent(),
    String? modelName,
    bool? isActive,
    Value<String?> extra = const Value.absent(),
  }) => MessageData(
    id: id ?? this.id,
    chatId: chatId ?? this.chatId,
    role: role ?? this.role,
    content: content ?? this.content,
    createdAt: createdAt ?? this.createdAt,
    parentId: parentId.present ? parentId.value : this.parentId,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    modelName: modelName ?? this.modelName,
    isActive: isActive ?? this.isActive,
    extra: extra.present ? extra.value : this.extra,
  );
  MessageData copyWithCompanion(MessagesCompanion data) {
    return MessageData(
      id: data.id.present ? data.id.value : this.id,
      chatId: data.chatId.present ? data.chatId.value : this.chatId,
      role: data.role.present ? data.role.value : this.role,
      content: data.content.present ? data.content.value : this.content,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      modelName: data.modelName.present ? data.modelName.value : this.modelName,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      extra: data.extra.present ? data.extra.value : this.extra,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageData(')
          ..write('id: $id, ')
          ..write('chatId: $chatId, ')
          ..write('role: $role, ')
          ..write('content: $content, ')
          ..write('createdAt: $createdAt, ')
          ..write('parentId: $parentId, ')
          ..write('imagePath: $imagePath, ')
          ..write('modelName: $modelName, ')
          ..write('isActive: $isActive, ')
          ..write('extra: $extra')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    chatId,
    role,
    content,
    createdAt,
    parentId,
    imagePath,
    modelName,
    isActive,
    extra,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageData &&
          other.id == this.id &&
          other.chatId == this.chatId &&
          other.role == this.role &&
          other.content == this.content &&
          other.createdAt == this.createdAt &&
          other.parentId == this.parentId &&
          other.imagePath == this.imagePath &&
          other.modelName == this.modelName &&
          other.isActive == this.isActive &&
          other.extra == this.extra);
}

class MessagesCompanion extends UpdateCompanion<MessageData> {
  final Value<int> id;
  final Value<int> chatId;
  final Value<MessageRole> role;
  final Value<String> content;
  final Value<DateTime> createdAt;
  final Value<int?> parentId;
  final Value<String?> imagePath;
  final Value<String> modelName;
  final Value<bool> isActive;
  final Value<String?> extra;
  const MessagesCompanion({
    this.id = const Value.absent(),
    this.chatId = const Value.absent(),
    this.role = const Value.absent(),
    this.content = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.parentId = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.modelName = const Value.absent(),
    this.isActive = const Value.absent(),
    this.extra = const Value.absent(),
  });
  MessagesCompanion.insert({
    this.id = const Value.absent(),
    required int chatId,
    required MessageRole role,
    required String content,
    required DateTime createdAt,
    this.parentId = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.modelName = const Value.absent(),
    this.isActive = const Value.absent(),
    this.extra = const Value.absent(),
  }) : chatId = Value(chatId),
       role = Value(role),
       content = Value(content),
       createdAt = Value(createdAt);
  static Insertable<MessageData> custom({
    Expression<int>? id,
    Expression<int>? chatId,
    Expression<String>? role,
    Expression<String>? content,
    Expression<DateTime>? createdAt,
    Expression<int>? parentId,
    Expression<String>? imagePath,
    Expression<String>? modelName,
    Expression<bool>? isActive,
    Expression<String>? extra,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chatId != null) 'chat_id': chatId,
      if (role != null) 'role': role,
      if (content != null) 'content': content,
      if (createdAt != null) 'created_at': createdAt,
      if (parentId != null) 'parent_id': parentId,
      if (imagePath != null) 'image_path': imagePath,
      if (modelName != null) 'model_name': modelName,
      if (isActive != null) 'is_active': isActive,
      if (extra != null) 'extra': extra,
    });
  }

  MessagesCompanion copyWith({
    Value<int>? id,
    Value<int>? chatId,
    Value<MessageRole>? role,
    Value<String>? content,
    Value<DateTime>? createdAt,
    Value<int?>? parentId,
    Value<String?>? imagePath,
    Value<String>? modelName,
    Value<bool>? isActive,
    Value<String?>? extra,
  }) {
    return MessagesCompanion(
      id: id ?? this.id,
      chatId: chatId ?? this.chatId,
      role: role ?? this.role,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      parentId: parentId ?? this.parentId,
      imagePath: imagePath ?? this.imagePath,
      modelName: modelName ?? this.modelName,
      isActive: isActive ?? this.isActive,
      extra: extra ?? this.extra,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (chatId.present) {
      map['chat_id'] = Variable<int>(chatId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(
        $MessagesTable.$converterrole.toSql(role.value),
      );
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<int>(parentId.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (modelName.present) {
      map['model_name'] = Variable<String>(modelName.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (extra.present) {
      map['extra'] = Variable<String>(extra.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessagesCompanion(')
          ..write('id: $id, ')
          ..write('chatId: $chatId, ')
          ..write('role: $role, ')
          ..write('content: $content, ')
          ..write('createdAt: $createdAt, ')
          ..write('parentId: $parentId, ')
          ..write('imagePath: $imagePath, ')
          ..write('modelName: $modelName, ')
          ..write('isActive: $isActive, ')
          ..write('extra: $extra')
          ..write(')'))
        .toString();
  }
}

class $SummariesTable extends Summaries
    with TableInfo<$SummariesTable, SummaryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SummariesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _chatIdMeta = const VerificationMeta('chatId');
  @override
  late final GeneratedColumn<int> chatId = GeneratedColumn<int>(
    'chat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chats (id) ON DELETE CASCADE',
    ),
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
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _lastSummarizedMessageIdMeta =
      const VerificationMeta('lastSummarizedMessageId');
  @override
  late final GeneratedColumn<int> lastSummarizedMessageId =
      GeneratedColumn<int>(
        'last_summarized_message_id',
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
    chatId,
    content,
    lastSummarizedMessageId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'summaries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SummaryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('chat_id')) {
      context.handle(
        _chatIdMeta,
        chatId.isAcceptableOrUnknown(data['chat_id']!, _chatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chatIdMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    }
    if (data.containsKey('last_summarized_message_id')) {
      context.handle(
        _lastSummarizedMessageIdMeta,
        lastSummarizedMessageId.isAcceptableOrUnknown(
          data['last_summarized_message_id']!,
          _lastSummarizedMessageIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastSummarizedMessageIdMeta);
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
  SummaryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SummaryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      chatId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chat_id'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      lastSummarizedMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_summarized_message_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SummariesTable createAlias(String alias) {
    return $SummariesTable(attachedDatabase, alias);
  }
}

class SummaryData extends DataClass implements Insertable<SummaryData> {
  final int id;
  final int chatId;
  final String content;
  final int lastSummarizedMessageId;
  final DateTime createdAt;
  const SummaryData({
    required this.id,
    required this.chatId,
    required this.content,
    required this.lastSummarizedMessageId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['chat_id'] = Variable<int>(chatId);
    map['content'] = Variable<String>(content);
    map['last_summarized_message_id'] = Variable<int>(lastSummarizedMessageId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SummariesCompanion toCompanion(bool nullToAbsent) {
    return SummariesCompanion(
      id: Value(id),
      chatId: Value(chatId),
      content: Value(content),
      lastSummarizedMessageId: Value(lastSummarizedMessageId),
      createdAt: Value(createdAt),
    );
  }

  factory SummaryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SummaryData(
      id: serializer.fromJson<int>(json['id']),
      chatId: serializer.fromJson<int>(json['chatId']),
      content: serializer.fromJson<String>(json['content']),
      lastSummarizedMessageId: serializer.fromJson<int>(
        json['lastSummarizedMessageId'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'chatId': serializer.toJson<int>(chatId),
      'content': serializer.toJson<String>(content),
      'lastSummarizedMessageId': serializer.toJson<int>(
        lastSummarizedMessageId,
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SummaryData copyWith({
    int? id,
    int? chatId,
    String? content,
    int? lastSummarizedMessageId,
    DateTime? createdAt,
  }) => SummaryData(
    id: id ?? this.id,
    chatId: chatId ?? this.chatId,
    content: content ?? this.content,
    lastSummarizedMessageId:
        lastSummarizedMessageId ?? this.lastSummarizedMessageId,
    createdAt: createdAt ?? this.createdAt,
  );
  SummaryData copyWithCompanion(SummariesCompanion data) {
    return SummaryData(
      id: data.id.present ? data.id.value : this.id,
      chatId: data.chatId.present ? data.chatId.value : this.chatId,
      content: data.content.present ? data.content.value : this.content,
      lastSummarizedMessageId: data.lastSummarizedMessageId.present
          ? data.lastSummarizedMessageId.value
          : this.lastSummarizedMessageId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SummaryData(')
          ..write('id: $id, ')
          ..write('chatId: $chatId, ')
          ..write('content: $content, ')
          ..write('lastSummarizedMessageId: $lastSummarizedMessageId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, chatId, content, lastSummarizedMessageId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SummaryData &&
          other.id == this.id &&
          other.chatId == this.chatId &&
          other.content == this.content &&
          other.lastSummarizedMessageId == this.lastSummarizedMessageId &&
          other.createdAt == this.createdAt);
}

class SummariesCompanion extends UpdateCompanion<SummaryData> {
  final Value<int> id;
  final Value<int> chatId;
  final Value<String> content;
  final Value<int> lastSummarizedMessageId;
  final Value<DateTime> createdAt;
  const SummariesCompanion({
    this.id = const Value.absent(),
    this.chatId = const Value.absent(),
    this.content = const Value.absent(),
    this.lastSummarizedMessageId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SummariesCompanion.insert({
    this.id = const Value.absent(),
    required int chatId,
    this.content = const Value.absent(),
    required int lastSummarizedMessageId,
    this.createdAt = const Value.absent(),
  }) : chatId = Value(chatId),
       lastSummarizedMessageId = Value(lastSummarizedMessageId);
  static Insertable<SummaryData> custom({
    Expression<int>? id,
    Expression<int>? chatId,
    Expression<String>? content,
    Expression<int>? lastSummarizedMessageId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chatId != null) 'chat_id': chatId,
      if (content != null) 'content': content,
      if (lastSummarizedMessageId != null)
        'last_summarized_message_id': lastSummarizedMessageId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SummariesCompanion copyWith({
    Value<int>? id,
    Value<int>? chatId,
    Value<String>? content,
    Value<int>? lastSummarizedMessageId,
    Value<DateTime>? createdAt,
  }) {
    return SummariesCompanion(
      id: id ?? this.id,
      chatId: chatId ?? this.chatId,
      content: content ?? this.content,
      lastSummarizedMessageId:
          lastSummarizedMessageId ?? this.lastSummarizedMessageId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (chatId.present) {
      map['chat_id'] = Variable<int>(chatId.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (lastSummarizedMessageId.present) {
      map['last_summarized_message_id'] = Variable<int>(
        lastSummarizedMessageId.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SummariesCompanion(')
          ..write('id: $id, ')
          ..write('chatId: $chatId, ')
          ..write('content: $content, ')
          ..write('lastSummarizedMessageId: $lastSummarizedMessageId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ProvidersTable extends Providers
    with TableInfo<$ProvidersTable, ProviderData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProvidersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _additionalArgsMeta = const VerificationMeta(
    'additionalArgs',
  );
  @override
  late final GeneratedColumn<String> additionalArgs = GeneratedColumn<String>(
    'additional_args',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, url, additionalArgs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'providers';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProviderData> instance, {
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
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('additional_args')) {
      context.handle(
        _additionalArgsMeta,
        additionalArgs.isAcceptableOrUnknown(
          data['additional_args']!,
          _additionalArgsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProviderData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProviderData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      additionalArgs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}additional_args'],
      )!,
    );
  }

  @override
  $ProvidersTable createAlias(String alias) {
    return $ProvidersTable(attachedDatabase, alias);
  }
}

class ProviderData extends DataClass implements Insertable<ProviderData> {
  final int id;
  final String name;
  final String url;
  final String additionalArgs;
  const ProviderData({
    required this.id,
    required this.name,
    required this.url,
    required this.additionalArgs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['url'] = Variable<String>(url);
    map['additional_args'] = Variable<String>(additionalArgs);
    return map;
  }

  ProvidersCompanion toCompanion(bool nullToAbsent) {
    return ProvidersCompanion(
      id: Value(id),
      name: Value(name),
      url: Value(url),
      additionalArgs: Value(additionalArgs),
    );
  }

  factory ProviderData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProviderData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      url: serializer.fromJson<String>(json['url']),
      additionalArgs: serializer.fromJson<String>(json['additionalArgs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'url': serializer.toJson<String>(url),
      'additionalArgs': serializer.toJson<String>(additionalArgs),
    };
  }

  ProviderData copyWith({
    int? id,
    String? name,
    String? url,
    String? additionalArgs,
  }) => ProviderData(
    id: id ?? this.id,
    name: name ?? this.name,
    url: url ?? this.url,
    additionalArgs: additionalArgs ?? this.additionalArgs,
  );
  ProviderData copyWithCompanion(ProvidersCompanion data) {
    return ProviderData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      url: data.url.present ? data.url.value : this.url,
      additionalArgs: data.additionalArgs.present
          ? data.additionalArgs.value
          : this.additionalArgs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProviderData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('url: $url, ')
          ..write('additionalArgs: $additionalArgs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, url, additionalArgs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProviderData &&
          other.id == this.id &&
          other.name == this.name &&
          other.url == this.url &&
          other.additionalArgs == this.additionalArgs);
}

class ProvidersCompanion extends UpdateCompanion<ProviderData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> url;
  final Value<String> additionalArgs;
  const ProvidersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.url = const Value.absent(),
    this.additionalArgs = const Value.absent(),
  });
  ProvidersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String url,
    this.additionalArgs = const Value.absent(),
  }) : name = Value(name),
       url = Value(url);
  static Insertable<ProviderData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? url,
    Expression<String>? additionalArgs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (url != null) 'url': url,
      if (additionalArgs != null) 'additional_args': additionalArgs,
    });
  }

  ProvidersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? url,
    Value<String>? additionalArgs,
  }) {
    return ProvidersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      url: url ?? this.url,
      additionalArgs: additionalArgs ?? this.additionalArgs,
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
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (additionalArgs.present) {
      map['additional_args'] = Variable<String>(additionalArgs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProvidersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('url: $url, ')
          ..write('additionalArgs: $additionalArgs')
          ..write(')'))
        .toString();
  }
}

class $SettingsTableTable extends SettingsTable
    with TableInfo<$SettingsTableTable, SettingsData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _modelNameMeta = const VerificationMeta(
    'modelName',
  );
  @override
  late final GeneratedColumn<String> modelName = GeneratedColumn<String>(
    'model_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _visionModelNameMeta = const VerificationMeta(
    'visionModelName',
  );
  @override
  late final GeneratedColumn<String> visionModelName = GeneratedColumn<String>(
    'vision_model_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _embeddingModelNameMeta =
      const VerificationMeta('embeddingModelName');
  @override
  late final GeneratedColumn<String> embeddingModelName =
      GeneratedColumn<String>(
        'embedding_model_name',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _embeddingEnabledMeta = const VerificationMeta(
    'embeddingEnabled',
  );
  @override
  late final GeneratedColumn<bool> embeddingEnabled = GeneratedColumn<bool>(
    'embedding_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("embedding_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _tokenizerPathMeta = const VerificationMeta(
    'tokenizerPath',
  );
  @override
  late final GeneratedColumn<String> tokenizerPath = GeneratedColumn<String>(
    'tokenizer_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxContextTokensMeta = const VerificationMeta(
    'maxContextTokens',
  );
  @override
  late final GeneratedColumn<int> maxContextTokens = GeneratedColumn<int>(
    'max_context_tokens',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _temperatureMeta = const VerificationMeta(
    'temperature',
  );
  @override
  late final GeneratedColumn<double> temperature = GeneratedColumn<double>(
    'temperature',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minPMeta = const VerificationMeta('minP');
  @override
  late final GeneratedColumn<double> minP = GeneratedColumn<double>(
    'min_p',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _topPMeta = const VerificationMeta('topP');
  @override
  late final GeneratedColumn<double> topP = GeneratedColumn<double>(
    'top_p',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repeatPenaltyMeta = const VerificationMeta(
    'repeatPenalty',
  );
  @override
  late final GeneratedColumn<double> repeatPenalty = GeneratedColumn<double>(
    'repeat_penalty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _globalSystemPromptMeta =
      const VerificationMeta('globalSystemPrompt');
  @override
  late final GeneratedColumn<String> globalSystemPrompt =
      GeneratedColumn<String>(
        'global_system_prompt',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _templateMeta = const VerificationMeta(
    'template',
  );
  @override
  late final GeneratedColumn<String> template = GeneratedColumn<String>(
    'template',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _providerIdMeta = const VerificationMeta(
    'providerId',
  );
  @override
  late final GeneratedColumn<int> providerId = GeneratedColumn<int>(
    'provider_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES providers (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    modelName,
    visionModelName,
    embeddingModelName,
    embeddingEnabled,
    tokenizerPath,
    maxContextTokens,
    temperature,
    minP,
    topP,
    repeatPenalty,
    globalSystemPrompt,
    template,
    providerId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingsData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('model_name')) {
      context.handle(
        _modelNameMeta,
        modelName.isAcceptableOrUnknown(data['model_name']!, _modelNameMeta),
      );
    } else if (isInserting) {
      context.missing(_modelNameMeta);
    }
    if (data.containsKey('vision_model_name')) {
      context.handle(
        _visionModelNameMeta,
        visionModelName.isAcceptableOrUnknown(
          data['vision_model_name']!,
          _visionModelNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_visionModelNameMeta);
    }
    if (data.containsKey('embedding_model_name')) {
      context.handle(
        _embeddingModelNameMeta,
        embeddingModelName.isAcceptableOrUnknown(
          data['embedding_model_name']!,
          _embeddingModelNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_embeddingModelNameMeta);
    }
    if (data.containsKey('embedding_enabled')) {
      context.handle(
        _embeddingEnabledMeta,
        embeddingEnabled.isAcceptableOrUnknown(
          data['embedding_enabled']!,
          _embeddingEnabledMeta,
        ),
      );
    }
    if (data.containsKey('tokenizer_path')) {
      context.handle(
        _tokenizerPathMeta,
        tokenizerPath.isAcceptableOrUnknown(
          data['tokenizer_path']!,
          _tokenizerPathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tokenizerPathMeta);
    }
    if (data.containsKey('max_context_tokens')) {
      context.handle(
        _maxContextTokensMeta,
        maxContextTokens.isAcceptableOrUnknown(
          data['max_context_tokens']!,
          _maxContextTokensMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maxContextTokensMeta);
    }
    if (data.containsKey('temperature')) {
      context.handle(
        _temperatureMeta,
        temperature.isAcceptableOrUnknown(
          data['temperature']!,
          _temperatureMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_temperatureMeta);
    }
    if (data.containsKey('min_p')) {
      context.handle(
        _minPMeta,
        minP.isAcceptableOrUnknown(data['min_p']!, _minPMeta),
      );
    } else if (isInserting) {
      context.missing(_minPMeta);
    }
    if (data.containsKey('top_p')) {
      context.handle(
        _topPMeta,
        topP.isAcceptableOrUnknown(data['top_p']!, _topPMeta),
      );
    } else if (isInserting) {
      context.missing(_topPMeta);
    }
    if (data.containsKey('repeat_penalty')) {
      context.handle(
        _repeatPenaltyMeta,
        repeatPenalty.isAcceptableOrUnknown(
          data['repeat_penalty']!,
          _repeatPenaltyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_repeatPenaltyMeta);
    }
    if (data.containsKey('global_system_prompt')) {
      context.handle(
        _globalSystemPromptMeta,
        globalSystemPrompt.isAcceptableOrUnknown(
          data['global_system_prompt']!,
          _globalSystemPromptMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_globalSystemPromptMeta);
    }
    if (data.containsKey('template')) {
      context.handle(
        _templateMeta,
        template.isAcceptableOrUnknown(data['template']!, _templateMeta),
      );
    } else if (isInserting) {
      context.missing(_templateMeta);
    }
    if (data.containsKey('provider_id')) {
      context.handle(
        _providerIdMeta,
        providerId.isAcceptableOrUnknown(data['provider_id']!, _providerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_providerIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettingsData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingsData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      modelName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_name'],
      )!,
      visionModelName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vision_model_name'],
      )!,
      embeddingModelName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}embedding_model_name'],
      )!,
      embeddingEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}embedding_enabled'],
      )!,
      tokenizerPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tokenizer_path'],
      )!,
      maxContextTokens: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_context_tokens'],
      )!,
      temperature: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temperature'],
      )!,
      minP: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}min_p'],
      )!,
      topP: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}top_p'],
      )!,
      repeatPenalty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}repeat_penalty'],
      )!,
      globalSystemPrompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}global_system_prompt'],
      )!,
      template: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template'],
      )!,
      providerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}provider_id'],
      )!,
    );
  }

  @override
  $SettingsTableTable createAlias(String alias) {
    return $SettingsTableTable(attachedDatabase, alias);
  }
}

class SettingsData extends DataClass implements Insertable<SettingsData> {
  final int id;
  final String modelName;
  final String visionModelName;
  final String embeddingModelName;
  final bool embeddingEnabled;
  final String tokenizerPath;
  final int maxContextTokens;
  final double temperature;
  final double minP;
  final double topP;
  final double repeatPenalty;
  final String globalSystemPrompt;
  final String template;
  final int providerId;
  const SettingsData({
    required this.id,
    required this.modelName,
    required this.visionModelName,
    required this.embeddingModelName,
    required this.embeddingEnabled,
    required this.tokenizerPath,
    required this.maxContextTokens,
    required this.temperature,
    required this.minP,
    required this.topP,
    required this.repeatPenalty,
    required this.globalSystemPrompt,
    required this.template,
    required this.providerId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['model_name'] = Variable<String>(modelName);
    map['vision_model_name'] = Variable<String>(visionModelName);
    map['embedding_model_name'] = Variable<String>(embeddingModelName);
    map['embedding_enabled'] = Variable<bool>(embeddingEnabled);
    map['tokenizer_path'] = Variable<String>(tokenizerPath);
    map['max_context_tokens'] = Variable<int>(maxContextTokens);
    map['temperature'] = Variable<double>(temperature);
    map['min_p'] = Variable<double>(minP);
    map['top_p'] = Variable<double>(topP);
    map['repeat_penalty'] = Variable<double>(repeatPenalty);
    map['global_system_prompt'] = Variable<String>(globalSystemPrompt);
    map['template'] = Variable<String>(template);
    map['provider_id'] = Variable<int>(providerId);
    return map;
  }

  SettingsTableCompanion toCompanion(bool nullToAbsent) {
    return SettingsTableCompanion(
      id: Value(id),
      modelName: Value(modelName),
      visionModelName: Value(visionModelName),
      embeddingModelName: Value(embeddingModelName),
      embeddingEnabled: Value(embeddingEnabled),
      tokenizerPath: Value(tokenizerPath),
      maxContextTokens: Value(maxContextTokens),
      temperature: Value(temperature),
      minP: Value(minP),
      topP: Value(topP),
      repeatPenalty: Value(repeatPenalty),
      globalSystemPrompt: Value(globalSystemPrompt),
      template: Value(template),
      providerId: Value(providerId),
    );
  }

  factory SettingsData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingsData(
      id: serializer.fromJson<int>(json['id']),
      modelName: serializer.fromJson<String>(json['modelName']),
      visionModelName: serializer.fromJson<String>(json['visionModelName']),
      embeddingModelName: serializer.fromJson<String>(
        json['embeddingModelName'],
      ),
      embeddingEnabled: serializer.fromJson<bool>(json['embeddingEnabled']),
      tokenizerPath: serializer.fromJson<String>(json['tokenizerPath']),
      maxContextTokens: serializer.fromJson<int>(json['maxContextTokens']),
      temperature: serializer.fromJson<double>(json['temperature']),
      minP: serializer.fromJson<double>(json['minP']),
      topP: serializer.fromJson<double>(json['topP']),
      repeatPenalty: serializer.fromJson<double>(json['repeatPenalty']),
      globalSystemPrompt: serializer.fromJson<String>(
        json['globalSystemPrompt'],
      ),
      template: serializer.fromJson<String>(json['template']),
      providerId: serializer.fromJson<int>(json['providerId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'modelName': serializer.toJson<String>(modelName),
      'visionModelName': serializer.toJson<String>(visionModelName),
      'embeddingModelName': serializer.toJson<String>(embeddingModelName),
      'embeddingEnabled': serializer.toJson<bool>(embeddingEnabled),
      'tokenizerPath': serializer.toJson<String>(tokenizerPath),
      'maxContextTokens': serializer.toJson<int>(maxContextTokens),
      'temperature': serializer.toJson<double>(temperature),
      'minP': serializer.toJson<double>(minP),
      'topP': serializer.toJson<double>(topP),
      'repeatPenalty': serializer.toJson<double>(repeatPenalty),
      'globalSystemPrompt': serializer.toJson<String>(globalSystemPrompt),
      'template': serializer.toJson<String>(template),
      'providerId': serializer.toJson<int>(providerId),
    };
  }

  SettingsData copyWith({
    int? id,
    String? modelName,
    String? visionModelName,
    String? embeddingModelName,
    bool? embeddingEnabled,
    String? tokenizerPath,
    int? maxContextTokens,
    double? temperature,
    double? minP,
    double? topP,
    double? repeatPenalty,
    String? globalSystemPrompt,
    String? template,
    int? providerId,
  }) => SettingsData(
    id: id ?? this.id,
    modelName: modelName ?? this.modelName,
    visionModelName: visionModelName ?? this.visionModelName,
    embeddingModelName: embeddingModelName ?? this.embeddingModelName,
    embeddingEnabled: embeddingEnabled ?? this.embeddingEnabled,
    tokenizerPath: tokenizerPath ?? this.tokenizerPath,
    maxContextTokens: maxContextTokens ?? this.maxContextTokens,
    temperature: temperature ?? this.temperature,
    minP: minP ?? this.minP,
    topP: topP ?? this.topP,
    repeatPenalty: repeatPenalty ?? this.repeatPenalty,
    globalSystemPrompt: globalSystemPrompt ?? this.globalSystemPrompt,
    template: template ?? this.template,
    providerId: providerId ?? this.providerId,
  );
  SettingsData copyWithCompanion(SettingsTableCompanion data) {
    return SettingsData(
      id: data.id.present ? data.id.value : this.id,
      modelName: data.modelName.present ? data.modelName.value : this.modelName,
      visionModelName: data.visionModelName.present
          ? data.visionModelName.value
          : this.visionModelName,
      embeddingModelName: data.embeddingModelName.present
          ? data.embeddingModelName.value
          : this.embeddingModelName,
      embeddingEnabled: data.embeddingEnabled.present
          ? data.embeddingEnabled.value
          : this.embeddingEnabled,
      tokenizerPath: data.tokenizerPath.present
          ? data.tokenizerPath.value
          : this.tokenizerPath,
      maxContextTokens: data.maxContextTokens.present
          ? data.maxContextTokens.value
          : this.maxContextTokens,
      temperature: data.temperature.present
          ? data.temperature.value
          : this.temperature,
      minP: data.minP.present ? data.minP.value : this.minP,
      topP: data.topP.present ? data.topP.value : this.topP,
      repeatPenalty: data.repeatPenalty.present
          ? data.repeatPenalty.value
          : this.repeatPenalty,
      globalSystemPrompt: data.globalSystemPrompt.present
          ? data.globalSystemPrompt.value
          : this.globalSystemPrompt,
      template: data.template.present ? data.template.value : this.template,
      providerId: data.providerId.present
          ? data.providerId.value
          : this.providerId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingsData(')
          ..write('id: $id, ')
          ..write('modelName: $modelName, ')
          ..write('visionModelName: $visionModelName, ')
          ..write('embeddingModelName: $embeddingModelName, ')
          ..write('embeddingEnabled: $embeddingEnabled, ')
          ..write('tokenizerPath: $tokenizerPath, ')
          ..write('maxContextTokens: $maxContextTokens, ')
          ..write('temperature: $temperature, ')
          ..write('minP: $minP, ')
          ..write('topP: $topP, ')
          ..write('repeatPenalty: $repeatPenalty, ')
          ..write('globalSystemPrompt: $globalSystemPrompt, ')
          ..write('template: $template, ')
          ..write('providerId: $providerId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    modelName,
    visionModelName,
    embeddingModelName,
    embeddingEnabled,
    tokenizerPath,
    maxContextTokens,
    temperature,
    minP,
    topP,
    repeatPenalty,
    globalSystemPrompt,
    template,
    providerId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingsData &&
          other.id == this.id &&
          other.modelName == this.modelName &&
          other.visionModelName == this.visionModelName &&
          other.embeddingModelName == this.embeddingModelName &&
          other.embeddingEnabled == this.embeddingEnabled &&
          other.tokenizerPath == this.tokenizerPath &&
          other.maxContextTokens == this.maxContextTokens &&
          other.temperature == this.temperature &&
          other.minP == this.minP &&
          other.topP == this.topP &&
          other.repeatPenalty == this.repeatPenalty &&
          other.globalSystemPrompt == this.globalSystemPrompt &&
          other.template == this.template &&
          other.providerId == this.providerId);
}

class SettingsTableCompanion extends UpdateCompanion<SettingsData> {
  final Value<int> id;
  final Value<String> modelName;
  final Value<String> visionModelName;
  final Value<String> embeddingModelName;
  final Value<bool> embeddingEnabled;
  final Value<String> tokenizerPath;
  final Value<int> maxContextTokens;
  final Value<double> temperature;
  final Value<double> minP;
  final Value<double> topP;
  final Value<double> repeatPenalty;
  final Value<String> globalSystemPrompt;
  final Value<String> template;
  final Value<int> providerId;
  const SettingsTableCompanion({
    this.id = const Value.absent(),
    this.modelName = const Value.absent(),
    this.visionModelName = const Value.absent(),
    this.embeddingModelName = const Value.absent(),
    this.embeddingEnabled = const Value.absent(),
    this.tokenizerPath = const Value.absent(),
    this.maxContextTokens = const Value.absent(),
    this.temperature = const Value.absent(),
    this.minP = const Value.absent(),
    this.topP = const Value.absent(),
    this.repeatPenalty = const Value.absent(),
    this.globalSystemPrompt = const Value.absent(),
    this.template = const Value.absent(),
    this.providerId = const Value.absent(),
  });
  SettingsTableCompanion.insert({
    this.id = const Value.absent(),
    required String modelName,
    required String visionModelName,
    required String embeddingModelName,
    this.embeddingEnabled = const Value.absent(),
    required String tokenizerPath,
    required int maxContextTokens,
    required double temperature,
    required double minP,
    required double topP,
    required double repeatPenalty,
    required String globalSystemPrompt,
    required String template,
    required int providerId,
  }) : modelName = Value(modelName),
       visionModelName = Value(visionModelName),
       embeddingModelName = Value(embeddingModelName),
       tokenizerPath = Value(tokenizerPath),
       maxContextTokens = Value(maxContextTokens),
       temperature = Value(temperature),
       minP = Value(minP),
       topP = Value(topP),
       repeatPenalty = Value(repeatPenalty),
       globalSystemPrompt = Value(globalSystemPrompt),
       template = Value(template),
       providerId = Value(providerId);
  static Insertable<SettingsData> custom({
    Expression<int>? id,
    Expression<String>? modelName,
    Expression<String>? visionModelName,
    Expression<String>? embeddingModelName,
    Expression<bool>? embeddingEnabled,
    Expression<String>? tokenizerPath,
    Expression<int>? maxContextTokens,
    Expression<double>? temperature,
    Expression<double>? minP,
    Expression<double>? topP,
    Expression<double>? repeatPenalty,
    Expression<String>? globalSystemPrompt,
    Expression<String>? template,
    Expression<int>? providerId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (modelName != null) 'model_name': modelName,
      if (visionModelName != null) 'vision_model_name': visionModelName,
      if (embeddingModelName != null)
        'embedding_model_name': embeddingModelName,
      if (embeddingEnabled != null) 'embedding_enabled': embeddingEnabled,
      if (tokenizerPath != null) 'tokenizer_path': tokenizerPath,
      if (maxContextTokens != null) 'max_context_tokens': maxContextTokens,
      if (temperature != null) 'temperature': temperature,
      if (minP != null) 'min_p': minP,
      if (topP != null) 'top_p': topP,
      if (repeatPenalty != null) 'repeat_penalty': repeatPenalty,
      if (globalSystemPrompt != null)
        'global_system_prompt': globalSystemPrompt,
      if (template != null) 'template': template,
      if (providerId != null) 'provider_id': providerId,
    });
  }

  SettingsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? modelName,
    Value<String>? visionModelName,
    Value<String>? embeddingModelName,
    Value<bool>? embeddingEnabled,
    Value<String>? tokenizerPath,
    Value<int>? maxContextTokens,
    Value<double>? temperature,
    Value<double>? minP,
    Value<double>? topP,
    Value<double>? repeatPenalty,
    Value<String>? globalSystemPrompt,
    Value<String>? template,
    Value<int>? providerId,
  }) {
    return SettingsTableCompanion(
      id: id ?? this.id,
      modelName: modelName ?? this.modelName,
      visionModelName: visionModelName ?? this.visionModelName,
      embeddingModelName: embeddingModelName ?? this.embeddingModelName,
      embeddingEnabled: embeddingEnabled ?? this.embeddingEnabled,
      tokenizerPath: tokenizerPath ?? this.tokenizerPath,
      maxContextTokens: maxContextTokens ?? this.maxContextTokens,
      temperature: temperature ?? this.temperature,
      minP: minP ?? this.minP,
      topP: topP ?? this.topP,
      repeatPenalty: repeatPenalty ?? this.repeatPenalty,
      globalSystemPrompt: globalSystemPrompt ?? this.globalSystemPrompt,
      template: template ?? this.template,
      providerId: providerId ?? this.providerId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (modelName.present) {
      map['model_name'] = Variable<String>(modelName.value);
    }
    if (visionModelName.present) {
      map['vision_model_name'] = Variable<String>(visionModelName.value);
    }
    if (embeddingModelName.present) {
      map['embedding_model_name'] = Variable<String>(embeddingModelName.value);
    }
    if (embeddingEnabled.present) {
      map['embedding_enabled'] = Variable<bool>(embeddingEnabled.value);
    }
    if (tokenizerPath.present) {
      map['tokenizer_path'] = Variable<String>(tokenizerPath.value);
    }
    if (maxContextTokens.present) {
      map['max_context_tokens'] = Variable<int>(maxContextTokens.value);
    }
    if (temperature.present) {
      map['temperature'] = Variable<double>(temperature.value);
    }
    if (minP.present) {
      map['min_p'] = Variable<double>(minP.value);
    }
    if (topP.present) {
      map['top_p'] = Variable<double>(topP.value);
    }
    if (repeatPenalty.present) {
      map['repeat_penalty'] = Variable<double>(repeatPenalty.value);
    }
    if (globalSystemPrompt.present) {
      map['global_system_prompt'] = Variable<String>(globalSystemPrompt.value);
    }
    if (template.present) {
      map['template'] = Variable<String>(template.value);
    }
    if (providerId.present) {
      map['provider_id'] = Variable<int>(providerId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('modelName: $modelName, ')
          ..write('visionModelName: $visionModelName, ')
          ..write('embeddingModelName: $embeddingModelName, ')
          ..write('embeddingEnabled: $embeddingEnabled, ')
          ..write('tokenizerPath: $tokenizerPath, ')
          ..write('maxContextTokens: $maxContextTokens, ')
          ..write('temperature: $temperature, ')
          ..write('minP: $minP, ')
          ..write('topP: $topP, ')
          ..write('repeatPenalty: $repeatPenalty, ')
          ..write('globalSystemPrompt: $globalSystemPrompt, ')
          ..write('template: $template, ')
          ..write('providerId: $providerId')
          ..write(')'))
        .toString();
  }
}

class $ModelsTable extends Models with TableInfo<$ModelsTable, ModelData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModelsTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<ModelType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ModelType>($ModelsTable.$convertertype);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _providerIdMeta = const VerificationMeta(
    'providerId',
  );
  @override
  late final GeneratedColumn<int> providerId = GeneratedColumn<int>(
    'provider_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES providers (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _handInputNameMeta = const VerificationMeta(
    'handInputName',
  );
  @override
  late final GeneratedColumn<bool> handInputName = GeneratedColumn<bool>(
    'hand_input_name',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hand_input_name" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [type, name, providerId, handInputName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'models';
  @override
  VerificationContext validateIntegrity(
    Insertable<ModelData> instance, {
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
    if (data.containsKey('provider_id')) {
      context.handle(
        _providerIdMeta,
        providerId.isAcceptableOrUnknown(data['provider_id']!, _providerIdMeta),
      );
    }
    if (data.containsKey('hand_input_name')) {
      context.handle(
        _handInputNameMeta,
        handInputName.isAcceptableOrUnknown(
          data['hand_input_name']!,
          _handInputNameMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {type};
  @override
  ModelData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ModelData(
      type: $ModelsTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      providerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}provider_id'],
      ),
      handInputName: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hand_input_name'],
      )!,
    );
  }

  @override
  $ModelsTable createAlias(String alias) {
    return $ModelsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ModelType, String, String> $convertertype =
      const EnumNameConverter<ModelType>(ModelType.values);
}

class ModelData extends DataClass implements Insertable<ModelData> {
  final ModelType type;
  final String name;
  final int? providerId;
  final bool handInputName;
  const ModelData({
    required this.type,
    required this.name,
    this.providerId,
    required this.handInputName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['type'] = Variable<String>($ModelsTable.$convertertype.toSql(type));
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || providerId != null) {
      map['provider_id'] = Variable<int>(providerId);
    }
    map['hand_input_name'] = Variable<bool>(handInputName);
    return map;
  }

  ModelsCompanion toCompanion(bool nullToAbsent) {
    return ModelsCompanion(
      type: Value(type),
      name: Value(name),
      providerId: providerId == null && nullToAbsent
          ? const Value.absent()
          : Value(providerId),
      handInputName: Value(handInputName),
    );
  }

  factory ModelData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ModelData(
      type: $ModelsTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      name: serializer.fromJson<String>(json['name']),
      providerId: serializer.fromJson<int?>(json['providerId']),
      handInputName: serializer.fromJson<bool>(json['handInputName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'type': serializer.toJson<String>(
        $ModelsTable.$convertertype.toJson(type),
      ),
      'name': serializer.toJson<String>(name),
      'providerId': serializer.toJson<int?>(providerId),
      'handInputName': serializer.toJson<bool>(handInputName),
    };
  }

  ModelData copyWith({
    ModelType? type,
    String? name,
    Value<int?> providerId = const Value.absent(),
    bool? handInputName,
  }) => ModelData(
    type: type ?? this.type,
    name: name ?? this.name,
    providerId: providerId.present ? providerId.value : this.providerId,
    handInputName: handInputName ?? this.handInputName,
  );
  ModelData copyWithCompanion(ModelsCompanion data) {
    return ModelData(
      type: data.type.present ? data.type.value : this.type,
      name: data.name.present ? data.name.value : this.name,
      providerId: data.providerId.present
          ? data.providerId.value
          : this.providerId,
      handInputName: data.handInputName.present
          ? data.handInputName.value
          : this.handInputName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ModelData(')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('providerId: $providerId, ')
          ..write('handInputName: $handInputName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(type, name, providerId, handInputName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ModelData &&
          other.type == this.type &&
          other.name == this.name &&
          other.providerId == this.providerId &&
          other.handInputName == this.handInputName);
}

class ModelsCompanion extends UpdateCompanion<ModelData> {
  final Value<ModelType> type;
  final Value<String> name;
  final Value<int?> providerId;
  final Value<bool> handInputName;
  final Value<int> rowid;
  const ModelsCompanion({
    this.type = const Value.absent(),
    this.name = const Value.absent(),
    this.providerId = const Value.absent(),
    this.handInputName = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ModelsCompanion.insert({
    required ModelType type,
    required String name,
    this.providerId = const Value.absent(),
    this.handInputName = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : type = Value(type),
       name = Value(name);
  static Insertable<ModelData> custom({
    Expression<String>? type,
    Expression<String>? name,
    Expression<int>? providerId,
    Expression<bool>? handInputName,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (type != null) 'type': type,
      if (name != null) 'name': name,
      if (providerId != null) 'provider_id': providerId,
      if (handInputName != null) 'hand_input_name': handInputName,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ModelsCompanion copyWith({
    Value<ModelType>? type,
    Value<String>? name,
    Value<int?>? providerId,
    Value<bool>? handInputName,
    Value<int>? rowid,
  }) {
    return ModelsCompanion(
      type: type ?? this.type,
      name: name ?? this.name,
      providerId: providerId ?? this.providerId,
      handInputName: handInputName ?? this.handInputName,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (type.present) {
      map['type'] = Variable<String>(
        $ModelsTable.$convertertype.toSql(type.value),
      );
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (providerId.present) {
      map['provider_id'] = Variable<int>(providerId.value);
    }
    if (handInputName.present) {
      map['hand_input_name'] = Variable<bool>(handInputName.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModelsCompanion(')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('providerId: $providerId, ')
          ..write('handInputName: $handInputName, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StatisticsTable extends Statistics
    with TableInfo<$StatisticsTable, StatisticsData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StatisticsTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<StatEventType, String> eventType =
      GeneratedColumn<String>(
        'event_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<StatEventType>($StatisticsTable.$convertereventType);
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [eventType, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'statistics';
  @override
  VerificationContext validateIntegrity(
    Insertable<StatisticsData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {eventType};
  @override
  StatisticsData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StatisticsData(
      eventType: $StatisticsTable.$convertereventType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}event_type'],
        )!,
      ),
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $StatisticsTable createAlias(String alias) {
    return $StatisticsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<StatEventType, String, String> $convertereventType =
      const EnumNameConverter<StatEventType>(StatEventType.values);
}

class StatisticsData extends DataClass implements Insertable<StatisticsData> {
  final StatEventType eventType;
  final String payload;
  final DateTime updatedAt;
  const StatisticsData({
    required this.eventType,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['event_type'] = Variable<String>(
        $StatisticsTable.$convertereventType.toSql(eventType),
      );
    }
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  StatisticsCompanion toCompanion(bool nullToAbsent) {
    return StatisticsCompanion(
      eventType: Value(eventType),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory StatisticsData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StatisticsData(
      eventType: $StatisticsTable.$convertereventType.fromJson(
        serializer.fromJson<String>(json['eventType']),
      ),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'eventType': serializer.toJson<String>(
        $StatisticsTable.$convertereventType.toJson(eventType),
      ),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  StatisticsData copyWith({
    StatEventType? eventType,
    String? payload,
    DateTime? updatedAt,
  }) => StatisticsData(
    eventType: eventType ?? this.eventType,
    payload: payload ?? this.payload,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  StatisticsData copyWithCompanion(StatisticsCompanion data) {
    return StatisticsData(
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StatisticsData(')
          ..write('eventType: $eventType, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(eventType, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StatisticsData &&
          other.eventType == this.eventType &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class StatisticsCompanion extends UpdateCompanion<StatisticsData> {
  final Value<StatEventType> eventType;
  final Value<String> payload;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const StatisticsCompanion({
    this.eventType = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StatisticsCompanion.insert({
    required StatEventType eventType,
    required String payload,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : eventType = Value(eventType),
       payload = Value(payload);
  static Insertable<StatisticsData> custom({
    Expression<String>? eventType,
    Expression<String>? payload,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (eventType != null) 'event_type': eventType,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StatisticsCompanion copyWith({
    Value<StatEventType>? eventType,
    Value<String>? payload,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return StatisticsCompanion(
      eventType: eventType ?? this.eventType,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (eventType.present) {
      map['event_type'] = Variable<String>(
        $StatisticsTable.$convertereventType.toSql(eventType.value),
      );
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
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
    return (StringBuffer('StatisticsCompanion(')
          ..write('eventType: $eventType, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NovelLorebooksTable extends NovelLorebooks
    with TableInfo<$NovelLorebooksTable, NovelLorebook> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NovelLorebooksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _novelIdMeta = const VerificationMeta(
    'novelId',
  );
  @override
  late final GeneratedColumn<int> novelId = GeneratedColumn<int>(
    'novel_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES novels (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _lorebookIdMeta = const VerificationMeta(
    'lorebookId',
  );
  @override
  late final GeneratedColumn<int> lorebookId = GeneratedColumn<int>(
    'lorebook_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lorebooks (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [novelId, lorebookId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'novel_lorebooks';
  @override
  VerificationContext validateIntegrity(
    Insertable<NovelLorebook> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('novel_id')) {
      context.handle(
        _novelIdMeta,
        novelId.isAcceptableOrUnknown(data['novel_id']!, _novelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_novelIdMeta);
    }
    if (data.containsKey('lorebook_id')) {
      context.handle(
        _lorebookIdMeta,
        lorebookId.isAcceptableOrUnknown(data['lorebook_id']!, _lorebookIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lorebookIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {novelId, lorebookId};
  @override
  NovelLorebook map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NovelLorebook(
      novelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}novel_id'],
      )!,
      lorebookId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lorebook_id'],
      )!,
    );
  }

  @override
  $NovelLorebooksTable createAlias(String alias) {
    return $NovelLorebooksTable(attachedDatabase, alias);
  }
}

class NovelLorebook extends DataClass implements Insertable<NovelLorebook> {
  final int novelId;
  final int lorebookId;
  const NovelLorebook({required this.novelId, required this.lorebookId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['novel_id'] = Variable<int>(novelId);
    map['lorebook_id'] = Variable<int>(lorebookId);
    return map;
  }

  NovelLorebooksCompanion toCompanion(bool nullToAbsent) {
    return NovelLorebooksCompanion(
      novelId: Value(novelId),
      lorebookId: Value(lorebookId),
    );
  }

  factory NovelLorebook.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NovelLorebook(
      novelId: serializer.fromJson<int>(json['novelId']),
      lorebookId: serializer.fromJson<int>(json['lorebookId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'novelId': serializer.toJson<int>(novelId),
      'lorebookId': serializer.toJson<int>(lorebookId),
    };
  }

  NovelLorebook copyWith({int? novelId, int? lorebookId}) => NovelLorebook(
    novelId: novelId ?? this.novelId,
    lorebookId: lorebookId ?? this.lorebookId,
  );
  NovelLorebook copyWithCompanion(NovelLorebooksCompanion data) {
    return NovelLorebook(
      novelId: data.novelId.present ? data.novelId.value : this.novelId,
      lorebookId: data.lorebookId.present
          ? data.lorebookId.value
          : this.lorebookId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NovelLorebook(')
          ..write('novelId: $novelId, ')
          ..write('lorebookId: $lorebookId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(novelId, lorebookId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NovelLorebook &&
          other.novelId == this.novelId &&
          other.lorebookId == this.lorebookId);
}

class NovelLorebooksCompanion extends UpdateCompanion<NovelLorebook> {
  final Value<int> novelId;
  final Value<int> lorebookId;
  final Value<int> rowid;
  const NovelLorebooksCompanion({
    this.novelId = const Value.absent(),
    this.lorebookId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NovelLorebooksCompanion.insert({
    required int novelId,
    required int lorebookId,
    this.rowid = const Value.absent(),
  }) : novelId = Value(novelId),
       lorebookId = Value(lorebookId);
  static Insertable<NovelLorebook> custom({
    Expression<int>? novelId,
    Expression<int>? lorebookId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (novelId != null) 'novel_id': novelId,
      if (lorebookId != null) 'lorebook_id': lorebookId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NovelLorebooksCompanion copyWith({
    Value<int>? novelId,
    Value<int>? lorebookId,
    Value<int>? rowid,
  }) {
    return NovelLorebooksCompanion(
      novelId: novelId ?? this.novelId,
      lorebookId: lorebookId ?? this.lorebookId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (novelId.present) {
      map['novel_id'] = Variable<int>(novelId.value);
    }
    if (lorebookId.present) {
      map['lorebook_id'] = Variable<int>(lorebookId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NovelLorebooksCompanion(')
          ..write('novelId: $novelId, ')
          ..write('lorebookId: $lorebookId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CharMediasTable extends CharMedias
    with TableInfo<$CharMediasTable, CharMediaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharMediasTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _charIdMeta = const VerificationMeta('charId');
  @override
  late final GeneratedColumn<int> charId = GeneratedColumn<int>(
    'char_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chars (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<MediaType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<MediaType>($CharMediasTable.$convertertype);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [id, charId, type, name, path];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'char_medias';
  @override
  VerificationContext validateIntegrity(
    Insertable<CharMediaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('char_id')) {
      context.handle(
        _charIdMeta,
        charId.isAcceptableOrUnknown(data['char_id']!, _charIdMeta),
      );
    } else if (isInserting) {
      context.missing(_charIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CharMediaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CharMediaData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      charId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}char_id'],
      )!,
      type: $CharMediasTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
    );
  }

  @override
  $CharMediasTable createAlias(String alias) {
    return $CharMediasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MediaType, String, String> $convertertype =
      const EnumNameConverter<MediaType>(MediaType.values);
}

class CharMediaData extends DataClass implements Insertable<CharMediaData> {
  final int id;
  final int charId;
  final MediaType type;
  final String name;
  final String path;
  const CharMediaData({
    required this.id,
    required this.charId,
    required this.type,
    required this.name,
    required this.path,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['char_id'] = Variable<int>(charId);
    {
      map['type'] = Variable<String>(
        $CharMediasTable.$convertertype.toSql(type),
      );
    }
    map['name'] = Variable<String>(name);
    map['path'] = Variable<String>(path);
    return map;
  }

  CharMediasCompanion toCompanion(bool nullToAbsent) {
    return CharMediasCompanion(
      id: Value(id),
      charId: Value(charId),
      type: Value(type),
      name: Value(name),
      path: Value(path),
    );
  }

  factory CharMediaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CharMediaData(
      id: serializer.fromJson<int>(json['id']),
      charId: serializer.fromJson<int>(json['charId']),
      type: $CharMediasTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      name: serializer.fromJson<String>(json['name']),
      path: serializer.fromJson<String>(json['path']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'charId': serializer.toJson<int>(charId),
      'type': serializer.toJson<String>(
        $CharMediasTable.$convertertype.toJson(type),
      ),
      'name': serializer.toJson<String>(name),
      'path': serializer.toJson<String>(path),
    };
  }

  CharMediaData copyWith({
    int? id,
    int? charId,
    MediaType? type,
    String? name,
    String? path,
  }) => CharMediaData(
    id: id ?? this.id,
    charId: charId ?? this.charId,
    type: type ?? this.type,
    name: name ?? this.name,
    path: path ?? this.path,
  );
  CharMediaData copyWithCompanion(CharMediasCompanion data) {
    return CharMediaData(
      id: data.id.present ? data.id.value : this.id,
      charId: data.charId.present ? data.charId.value : this.charId,
      type: data.type.present ? data.type.value : this.type,
      name: data.name.present ? data.name.value : this.name,
      path: data.path.present ? data.path.value : this.path,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CharMediaData(')
          ..write('id: $id, ')
          ..write('charId: $charId, ')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('path: $path')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, charId, type, name, path);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CharMediaData &&
          other.id == this.id &&
          other.charId == this.charId &&
          other.type == this.type &&
          other.name == this.name &&
          other.path == this.path);
}

class CharMediasCompanion extends UpdateCompanion<CharMediaData> {
  final Value<int> id;
  final Value<int> charId;
  final Value<MediaType> type;
  final Value<String> name;
  final Value<String> path;
  const CharMediasCompanion({
    this.id = const Value.absent(),
    this.charId = const Value.absent(),
    this.type = const Value.absent(),
    this.name = const Value.absent(),
    this.path = const Value.absent(),
  });
  CharMediasCompanion.insert({
    this.id = const Value.absent(),
    required int charId,
    required MediaType type,
    required String name,
    required String path,
  }) : charId = Value(charId),
       type = Value(type),
       name = Value(name),
       path = Value(path);
  static Insertable<CharMediaData> custom({
    Expression<int>? id,
    Expression<int>? charId,
    Expression<String>? type,
    Expression<String>? name,
    Expression<String>? path,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (charId != null) 'char_id': charId,
      if (type != null) 'type': type,
      if (name != null) 'name': name,
      if (path != null) 'path': path,
    });
  }

  CharMediasCompanion copyWith({
    Value<int>? id,
    Value<int>? charId,
    Value<MediaType>? type,
    Value<String>? name,
    Value<String>? path,
  }) {
    return CharMediasCompanion(
      id: id ?? this.id,
      charId: charId ?? this.charId,
      type: type ?? this.type,
      name: name ?? this.name,
      path: path ?? this.path,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (charId.present) {
      map['char_id'] = Variable<int>(charId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $CharMediasTable.$convertertype.toSql(type.value),
      );
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharMediasCompanion(')
          ..write('id: $id, ')
          ..write('charId: $charId, ')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('path: $path')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CharsTable chars = $CharsTable(this);
  late final $LorebooksTable lorebooks = $LorebooksTable(this);
  late final $CharLorebooksTable charLorebooks = $CharLorebooksTable(this);
  late final $LoreEntriesTable loreEntries = $LoreEntriesTable(this);
  late final $UserCardsTable userCards = $UserCardsTable(this);
  late final $NovelsTable novels = $NovelsTable(this);
  late final $NovelLocationsTable novelLocations = $NovelLocationsTable(this);
  late final $NovelSessionsTable novelSessions = $NovelSessionsTable(this);
  late final $NovelSessionNodesTable novelSessionNodes =
      $NovelSessionNodesTable(this);
  late final $ChatsTable chats = $ChatsTable(this);
  late final $MessagesTable messages = $MessagesTable(this);
  late final $SummariesTable summaries = $SummariesTable(this);
  late final $ProvidersTable providers = $ProvidersTable(this);
  late final $SettingsTableTable settingsTable = $SettingsTableTable(this);
  late final $ModelsTable models = $ModelsTable(this);
  late final $StatisticsTable statistics = $StatisticsTable(this);
  late final $NovelLorebooksTable novelLorebooks = $NovelLorebooksTable(this);
  late final $CharMediasTable charMedias = $CharMediasTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    chars,
    lorebooks,
    charLorebooks,
    loreEntries,
    userCards,
    novels,
    novelLocations,
    novelSessions,
    novelSessionNodes,
    chats,
    messages,
    summaries,
    providers,
    settingsTable,
    models,
    statistics,
    novelLorebooks,
    charMedias,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chars',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('char_lorebooks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'lorebooks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('char_lorebooks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'lorebooks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('lore_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'novels',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('novel_locations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'novel_locations',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('novel_locations', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chars',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('novel_locations', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'novels',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('novel_sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'user_cards',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('novel_sessions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'novel_locations',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('novel_sessions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chars',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('novel_sessions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'novel_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('novel_session_nodes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'novel_locations',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('novel_session_nodes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chars',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('chats', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'user_cards',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('chats', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'novel_session_nodes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('chats', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('messages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('summaries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'providers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('models', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'novels',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('novel_lorebooks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'lorebooks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('novel_lorebooks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chars',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('char_medias', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$CharsTableCreateCompanionBuilder =
    CharsCompanion Function({
      Value<int> id,
      required String name,
      Value<String> title,
      Value<String?> avatar,
      Value<String?> crop,
      Value<String?> background,
      required CharType type,
      Value<String> appearance,
      Value<String> personality,
      Value<String> scenario,
      Value<String> greeting,
      Value<String> prompt,
      Value<String> notes,
      Value<String> hiddenPrompt,
    });
typedef $$CharsTableUpdateCompanionBuilder =
    CharsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> title,
      Value<String?> avatar,
      Value<String?> crop,
      Value<String?> background,
      Value<CharType> type,
      Value<String> appearance,
      Value<String> personality,
      Value<String> scenario,
      Value<String> greeting,
      Value<String> prompt,
      Value<String> notes,
      Value<String> hiddenPrompt,
    });

final class $$CharsTableReferences
    extends BaseReferences<_$AppDatabase, $CharsTable, CharData> {
  $$CharsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CharLorebooksTable, List<CharLorebook>>
  _charLorebooksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.charLorebooks,
    aliasName: 'chars__id__char_lorebooks__char_id',
  );

  $$CharLorebooksTableProcessedTableManager get charLorebooksRefs {
    final manager = $$CharLorebooksTableTableManager(
      $_db,
      $_db.charLorebooks,
    ).filter((f) => f.charId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_charLorebooksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NovelLocationsTable, List<NovelLocationData>>
  _novelLocationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.novelLocations,
    aliasName: 'chars__id__novel_locations__character_id',
  );

  $$NovelLocationsTableProcessedTableManager get novelLocationsRefs {
    final manager = $$NovelLocationsTableTableManager(
      $_db,
      $_db.novelLocations,
    ).filter((f) => f.characterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_novelLocationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NovelSessionsTable, List<NovelSessionData>>
  _novelSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.novelSessions,
    aliasName: 'chars__id__novel_sessions__invited_char_id',
  );

  $$NovelSessionsTableProcessedTableManager get novelSessionsRefs {
    final manager = $$NovelSessionsTableTableManager(
      $_db,
      $_db.novelSessions,
    ).filter((f) => f.invitedCharId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_novelSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ChatsTable, List<ChatData>> _chatsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.chats,
    aliasName: 'chars__id__chats__char_id',
  );

  $$ChatsTableProcessedTableManager get chatsRefs {
    final manager = $$ChatsTableTableManager(
      $_db,
      $_db.chats,
    ).filter((f) => f.charId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_chatsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CharMediasTable, List<CharMediaData>>
  _charMediasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.charMedias,
    aliasName: 'chars__id__char_medias__char_id',
  );

  $$CharMediasTableProcessedTableManager get charMediasRefs {
    final manager = $$CharMediasTableTableManager(
      $_db,
      $_db.charMedias,
    ).filter((f) => f.charId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_charMediasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CharsTableFilterComposer extends Composer<_$AppDatabase, $CharsTable> {
  $$CharsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get crop => $composableBuilder(
    column: $table.crop,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CharType, CharType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get appearance => $composableBuilder(
    column: $table.appearance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get personality => $composableBuilder(
    column: $table.personality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scenario => $composableBuilder(
    column: $table.scenario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get greeting => $composableBuilder(
    column: $table.greeting,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hiddenPrompt => $composableBuilder(
    column: $table.hiddenPrompt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> charLorebooksRefs(
    Expression<bool> Function($$CharLorebooksTableFilterComposer f) f,
  ) {
    final $$CharLorebooksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.charLorebooks,
      getReferencedColumn: (t) => t.charId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharLorebooksTableFilterComposer(
            $db: $db,
            $table: $db.charLorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> novelLocationsRefs(
    Expression<bool> Function($$NovelLocationsTableFilterComposer f) f,
  ) {
    final $$NovelLocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelLocations,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLocationsTableFilterComposer(
            $db: $db,
            $table: $db.novelLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> novelSessionsRefs(
    Expression<bool> Function($$NovelSessionsTableFilterComposer f) f,
  ) {
    final $$NovelSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelSessions,
      getReferencedColumn: (t) => t.invitedCharId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionsTableFilterComposer(
            $db: $db,
            $table: $db.novelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> chatsRefs(
    Expression<bool> Function($$ChatsTableFilterComposer f) f,
  ) {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.charId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> charMediasRefs(
    Expression<bool> Function($$CharMediasTableFilterComposer f) f,
  ) {
    final $$CharMediasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.charMedias,
      getReferencedColumn: (t) => t.charId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharMediasTableFilterComposer(
            $db: $db,
            $table: $db.charMedias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CharsTableOrderingComposer
    extends Composer<_$AppDatabase, $CharsTable> {
  $$CharsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get crop => $composableBuilder(
    column: $table.crop,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get appearance => $composableBuilder(
    column: $table.appearance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get personality => $composableBuilder(
    column: $table.personality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scenario => $composableBuilder(
    column: $table.scenario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get greeting => $composableBuilder(
    column: $table.greeting,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hiddenPrompt => $composableBuilder(
    column: $table.hiddenPrompt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CharsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharsTable> {
  $$CharsTableAnnotationComposer({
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

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get avatar =>
      $composableBuilder(column: $table.avatar, builder: (column) => column);

  GeneratedColumn<String> get crop =>
      $composableBuilder(column: $table.crop, builder: (column) => column);

  GeneratedColumn<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<CharType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get appearance => $composableBuilder(
    column: $table.appearance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get personality => $composableBuilder(
    column: $table.personality,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scenario =>
      $composableBuilder(column: $table.scenario, builder: (column) => column);

  GeneratedColumn<String> get greeting =>
      $composableBuilder(column: $table.greeting, builder: (column) => column);

  GeneratedColumn<String> get prompt =>
      $composableBuilder(column: $table.prompt, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get hiddenPrompt => $composableBuilder(
    column: $table.hiddenPrompt,
    builder: (column) => column,
  );

  Expression<T> charLorebooksRefs<T extends Object>(
    Expression<T> Function($$CharLorebooksTableAnnotationComposer a) f,
  ) {
    final $$CharLorebooksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.charLorebooks,
      getReferencedColumn: (t) => t.charId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharLorebooksTableAnnotationComposer(
            $db: $db,
            $table: $db.charLorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> novelLocationsRefs<T extends Object>(
    Expression<T> Function($$NovelLocationsTableAnnotationComposer a) f,
  ) {
    final $$NovelLocationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelLocations,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLocationsTableAnnotationComposer(
            $db: $db,
            $table: $db.novelLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> novelSessionsRefs<T extends Object>(
    Expression<T> Function($$NovelSessionsTableAnnotationComposer a) f,
  ) {
    final $$NovelSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelSessions,
      getReferencedColumn: (t) => t.invitedCharId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.novelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> chatsRefs<T extends Object>(
    Expression<T> Function($$ChatsTableAnnotationComposer a) f,
  ) {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.charId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> charMediasRefs<T extends Object>(
    Expression<T> Function($$CharMediasTableAnnotationComposer a) f,
  ) {
    final $$CharMediasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.charMedias,
      getReferencedColumn: (t) => t.charId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharMediasTableAnnotationComposer(
            $db: $db,
            $table: $db.charMedias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CharsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharsTable,
          CharData,
          $$CharsTableFilterComposer,
          $$CharsTableOrderingComposer,
          $$CharsTableAnnotationComposer,
          $$CharsTableCreateCompanionBuilder,
          $$CharsTableUpdateCompanionBuilder,
          (CharData, $$CharsTableReferences),
          CharData,
          PrefetchHooks Function({
            bool charLorebooksRefs,
            bool novelLocationsRefs,
            bool novelSessionsRefs,
            bool chatsRefs,
            bool charMediasRefs,
          })
        > {
  $$CharsTableTableManager(_$AppDatabase db, $CharsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> avatar = const Value.absent(),
                Value<String?> crop = const Value.absent(),
                Value<String?> background = const Value.absent(),
                Value<CharType> type = const Value.absent(),
                Value<String> appearance = const Value.absent(),
                Value<String> personality = const Value.absent(),
                Value<String> scenario = const Value.absent(),
                Value<String> greeting = const Value.absent(),
                Value<String> prompt = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> hiddenPrompt = const Value.absent(),
              }) => CharsCompanion(
                id: id,
                name: name,
                title: title,
                avatar: avatar,
                crop: crop,
                background: background,
                type: type,
                appearance: appearance,
                personality: personality,
                scenario: scenario,
                greeting: greeting,
                prompt: prompt,
                notes: notes,
                hiddenPrompt: hiddenPrompt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> title = const Value.absent(),
                Value<String?> avatar = const Value.absent(),
                Value<String?> crop = const Value.absent(),
                Value<String?> background = const Value.absent(),
                required CharType type,
                Value<String> appearance = const Value.absent(),
                Value<String> personality = const Value.absent(),
                Value<String> scenario = const Value.absent(),
                Value<String> greeting = const Value.absent(),
                Value<String> prompt = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> hiddenPrompt = const Value.absent(),
              }) => CharsCompanion.insert(
                id: id,
                name: name,
                title: title,
                avatar: avatar,
                crop: crop,
                background: background,
                type: type,
                appearance: appearance,
                personality: personality,
                scenario: scenario,
                greeting: greeting,
                prompt: prompt,
                notes: notes,
                hiddenPrompt: hiddenPrompt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CharsTable, CharData>(table),
                  $$CharsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                charLorebooksRefs = false,
                novelLocationsRefs = false,
                novelSessionsRefs = false,
                chatsRefs = false,
                charMediasRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (charLorebooksRefs) db.charLorebooks,
                    if (novelLocationsRefs) db.novelLocations,
                    if (novelSessionsRefs) db.novelSessions,
                    if (chatsRefs) db.chats,
                    if (charMediasRefs) db.charMedias,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (charLorebooksRefs)
                        await $_getPrefetchedDataByColumns<
                          CharData,
                          $CharsTable,
                          CharLorebook,
                          $CharLorebooksTable
                        >(
                          currentTable: table,
                          referencedTable: $$CharsTableReferences
                              ._charLorebooksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharsTableReferences(
                                db,
                                table,
                                p0,
                              ).charLorebooksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'char_id',
                          typedResults: items,
                        ),
                      if (novelLocationsRefs)
                        await $_getPrefetchedDataByColumns<
                          CharData,
                          $CharsTable,
                          NovelLocationData,
                          $NovelLocationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CharsTableReferences
                              ._novelLocationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharsTableReferences(
                                db,
                                table,
                                p0,
                              ).novelLocationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'character_id',
                          typedResults: items,
                        ),
                      if (novelSessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          CharData,
                          $CharsTable,
                          NovelSessionData,
                          $NovelSessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CharsTableReferences
                              ._novelSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharsTableReferences(
                                db,
                                table,
                                p0,
                              ).novelSessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'invited_char_id',
                          typedResults: items,
                        ),
                      if (chatsRefs)
                        await $_getPrefetchedDataByColumns<
                          CharData,
                          $CharsTable,
                          ChatData,
                          $ChatsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CharsTableReferences
                              ._chatsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharsTableReferences(db, table, p0).chatsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'char_id',
                          typedResults: items,
                        ),
                      if (charMediasRefs)
                        await $_getPrefetchedDataByColumns<
                          CharData,
                          $CharsTable,
                          CharMediaData,
                          $CharMediasTable
                        >(
                          currentTable: table,
                          referencedTable: $$CharsTableReferences
                              ._charMediasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharsTableReferences(
                                db,
                                table,
                                p0,
                              ).charMediasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'char_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CharsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharsTable,
      CharData,
      $$CharsTableFilterComposer,
      $$CharsTableOrderingComposer,
      $$CharsTableAnnotationComposer,
      $$CharsTableCreateCompanionBuilder,
      $$CharsTableUpdateCompanionBuilder,
      (CharData, $$CharsTableReferences),
      CharData,
      PrefetchHooks Function({
        bool charLorebooksRefs,
        bool novelLocationsRefs,
        bool novelSessionsRefs,
        bool chatsRefs,
        bool charMediasRefs,
      })
    >;
typedef $$LorebooksTableCreateCompanionBuilder =
    LorebooksCompanion Function({
      Value<int> id,
      required String name,
      Value<String> about,
      required String cover,
      Value<String?> crop,
    });
typedef $$LorebooksTableUpdateCompanionBuilder =
    LorebooksCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> about,
      Value<String> cover,
      Value<String?> crop,
    });

final class $$LorebooksTableReferences
    extends BaseReferences<_$AppDatabase, $LorebooksTable, LorebookData> {
  $$LorebooksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CharLorebooksTable, List<CharLorebook>>
  _charLorebooksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.charLorebooks,
    aliasName: 'lorebooks__id__char_lorebooks__lorebook_id',
  );

  $$CharLorebooksTableProcessedTableManager get charLorebooksRefs {
    final manager = $$CharLorebooksTableTableManager(
      $_db,
      $_db.charLorebooks,
    ).filter((f) => f.lorebookId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_charLorebooksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LoreEntriesTable, List<LoreEntryData>>
  _loreEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.loreEntries,
    aliasName: 'lorebooks__id__lore_entries__lorebook_id',
  );

  $$LoreEntriesTableProcessedTableManager get loreEntriesRefs {
    final manager = $$LoreEntriesTableTableManager(
      $_db,
      $_db.loreEntries,
    ).filter((f) => f.lorebookId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_loreEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NovelLorebooksTable, List<NovelLorebook>>
  _novelLorebooksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.novelLorebooks,
    aliasName: 'lorebooks__id__novel_lorebooks__lorebook_id',
  );

  $$NovelLorebooksTableProcessedTableManager get novelLorebooksRefs {
    final manager = $$NovelLorebooksTableTableManager(
      $_db,
      $_db.novelLorebooks,
    ).filter((f) => f.lorebookId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_novelLorebooksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LorebooksTableFilterComposer
    extends Composer<_$AppDatabase, $LorebooksTable> {
  $$LorebooksTableFilterComposer({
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

  ColumnFilters<String> get about => $composableBuilder(
    column: $table.about,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cover => $composableBuilder(
    column: $table.cover,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get crop => $composableBuilder(
    column: $table.crop,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> charLorebooksRefs(
    Expression<bool> Function($$CharLorebooksTableFilterComposer f) f,
  ) {
    final $$CharLorebooksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.charLorebooks,
      getReferencedColumn: (t) => t.lorebookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharLorebooksTableFilterComposer(
            $db: $db,
            $table: $db.charLorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> loreEntriesRefs(
    Expression<bool> Function($$LoreEntriesTableFilterComposer f) f,
  ) {
    final $$LoreEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loreEntries,
      getReferencedColumn: (t) => t.lorebookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoreEntriesTableFilterComposer(
            $db: $db,
            $table: $db.loreEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> novelLorebooksRefs(
    Expression<bool> Function($$NovelLorebooksTableFilterComposer f) f,
  ) {
    final $$NovelLorebooksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelLorebooks,
      getReferencedColumn: (t) => t.lorebookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLorebooksTableFilterComposer(
            $db: $db,
            $table: $db.novelLorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LorebooksTableOrderingComposer
    extends Composer<_$AppDatabase, $LorebooksTable> {
  $$LorebooksTableOrderingComposer({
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

  ColumnOrderings<String> get about => $composableBuilder(
    column: $table.about,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cover => $composableBuilder(
    column: $table.cover,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get crop => $composableBuilder(
    column: $table.crop,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LorebooksTableAnnotationComposer
    extends Composer<_$AppDatabase, $LorebooksTable> {
  $$LorebooksTableAnnotationComposer({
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

  GeneratedColumn<String> get about =>
      $composableBuilder(column: $table.about, builder: (column) => column);

  GeneratedColumn<String> get cover =>
      $composableBuilder(column: $table.cover, builder: (column) => column);

  GeneratedColumn<String> get crop =>
      $composableBuilder(column: $table.crop, builder: (column) => column);

  Expression<T> charLorebooksRefs<T extends Object>(
    Expression<T> Function($$CharLorebooksTableAnnotationComposer a) f,
  ) {
    final $$CharLorebooksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.charLorebooks,
      getReferencedColumn: (t) => t.lorebookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharLorebooksTableAnnotationComposer(
            $db: $db,
            $table: $db.charLorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> loreEntriesRefs<T extends Object>(
    Expression<T> Function($$LoreEntriesTableAnnotationComposer a) f,
  ) {
    final $$LoreEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loreEntries,
      getReferencedColumn: (t) => t.lorebookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoreEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.loreEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> novelLorebooksRefs<T extends Object>(
    Expression<T> Function($$NovelLorebooksTableAnnotationComposer a) f,
  ) {
    final $$NovelLorebooksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelLorebooks,
      getReferencedColumn: (t) => t.lorebookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLorebooksTableAnnotationComposer(
            $db: $db,
            $table: $db.novelLorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LorebooksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LorebooksTable,
          LorebookData,
          $$LorebooksTableFilterComposer,
          $$LorebooksTableOrderingComposer,
          $$LorebooksTableAnnotationComposer,
          $$LorebooksTableCreateCompanionBuilder,
          $$LorebooksTableUpdateCompanionBuilder,
          (LorebookData, $$LorebooksTableReferences),
          LorebookData,
          PrefetchHooks Function({
            bool charLorebooksRefs,
            bool loreEntriesRefs,
            bool novelLorebooksRefs,
          })
        > {
  $$LorebooksTableTableManager(_$AppDatabase db, $LorebooksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LorebooksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LorebooksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LorebooksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> about = const Value.absent(),
                Value<String> cover = const Value.absent(),
                Value<String?> crop = const Value.absent(),
              }) => LorebooksCompanion(
                id: id,
                name: name,
                about: about,
                cover: cover,
                crop: crop,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> about = const Value.absent(),
                required String cover,
                Value<String?> crop = const Value.absent(),
              }) => LorebooksCompanion.insert(
                id: id,
                name: name,
                about: about,
                cover: cover,
                crop: crop,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LorebooksTable, LorebookData>(table),
                  $$LorebooksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                charLorebooksRefs = false,
                loreEntriesRefs = false,
                novelLorebooksRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (charLorebooksRefs) db.charLorebooks,
                    if (loreEntriesRefs) db.loreEntries,
                    if (novelLorebooksRefs) db.novelLorebooks,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (charLorebooksRefs)
                        await $_getPrefetchedDataByColumns<
                          LorebookData,
                          $LorebooksTable,
                          CharLorebook,
                          $CharLorebooksTable
                        >(
                          currentTable: table,
                          referencedTable: $$LorebooksTableReferences
                              ._charLorebooksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LorebooksTableReferences(
                                db,
                                table,
                                p0,
                              ).charLorebooksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'lorebook_id',
                          typedResults: items,
                        ),
                      if (loreEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          LorebookData,
                          $LorebooksTable,
                          LoreEntryData,
                          $LoreEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$LorebooksTableReferences
                              ._loreEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LorebooksTableReferences(
                                db,
                                table,
                                p0,
                              ).loreEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'lorebook_id',
                          typedResults: items,
                        ),
                      if (novelLorebooksRefs)
                        await $_getPrefetchedDataByColumns<
                          LorebookData,
                          $LorebooksTable,
                          NovelLorebook,
                          $NovelLorebooksTable
                        >(
                          currentTable: table,
                          referencedTable: $$LorebooksTableReferences
                              ._novelLorebooksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LorebooksTableReferences(
                                db,
                                table,
                                p0,
                              ).novelLorebooksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'lorebook_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LorebooksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LorebooksTable,
      LorebookData,
      $$LorebooksTableFilterComposer,
      $$LorebooksTableOrderingComposer,
      $$LorebooksTableAnnotationComposer,
      $$LorebooksTableCreateCompanionBuilder,
      $$LorebooksTableUpdateCompanionBuilder,
      (LorebookData, $$LorebooksTableReferences),
      LorebookData,
      PrefetchHooks Function({
        bool charLorebooksRefs,
        bool loreEntriesRefs,
        bool novelLorebooksRefs,
      })
    >;
typedef $$CharLorebooksTableCreateCompanionBuilder =
    CharLorebooksCompanion Function({
      required int charId,
      required int lorebookId,
      Value<int> rowid,
    });
typedef $$CharLorebooksTableUpdateCompanionBuilder =
    CharLorebooksCompanion Function({
      Value<int> charId,
      Value<int> lorebookId,
      Value<int> rowid,
    });

final class $$CharLorebooksTableReferences
    extends BaseReferences<_$AppDatabase, $CharLorebooksTable, CharLorebook> {
  $$CharLorebooksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CharsTable _charIdTable(_$AppDatabase db) =>
      db.chars.createAlias('char_lorebooks__char_id__chars__id');

  $$CharsTableProcessedTableManager get charId {
    final $_column = $_itemColumn<int>('char_id')!;

    final manager = $$CharsTableTableManager(
      $_db,
      $_db.chars,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_charIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LorebooksTable _lorebookIdTable(_$AppDatabase db) =>
      db.lorebooks.createAlias('char_lorebooks__lorebook_id__lorebooks__id');

  $$LorebooksTableProcessedTableManager get lorebookId {
    final $_column = $_itemColumn<int>('lorebook_id')!;

    final manager = $$LorebooksTableTableManager(
      $_db,
      $_db.lorebooks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lorebookIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CharLorebooksTableFilterComposer
    extends Composer<_$AppDatabase, $CharLorebooksTable> {
  $$CharLorebooksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$CharsTableFilterComposer get charId {
    final $$CharsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.charId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableFilterComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LorebooksTableFilterComposer get lorebookId {
    final $$LorebooksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lorebookId,
      referencedTable: $db.lorebooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LorebooksTableFilterComposer(
            $db: $db,
            $table: $db.lorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharLorebooksTableOrderingComposer
    extends Composer<_$AppDatabase, $CharLorebooksTable> {
  $$CharLorebooksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$CharsTableOrderingComposer get charId {
    final $$CharsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.charId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableOrderingComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LorebooksTableOrderingComposer get lorebookId {
    final $$LorebooksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lorebookId,
      referencedTable: $db.lorebooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LorebooksTableOrderingComposer(
            $db: $db,
            $table: $db.lorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharLorebooksTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharLorebooksTable> {
  $$CharLorebooksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$CharsTableAnnotationComposer get charId {
    final $$CharsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.charId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableAnnotationComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LorebooksTableAnnotationComposer get lorebookId {
    final $$LorebooksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lorebookId,
      referencedTable: $db.lorebooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LorebooksTableAnnotationComposer(
            $db: $db,
            $table: $db.lorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharLorebooksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharLorebooksTable,
          CharLorebook,
          $$CharLorebooksTableFilterComposer,
          $$CharLorebooksTableOrderingComposer,
          $$CharLorebooksTableAnnotationComposer,
          $$CharLorebooksTableCreateCompanionBuilder,
          $$CharLorebooksTableUpdateCompanionBuilder,
          (CharLorebook, $$CharLorebooksTableReferences),
          CharLorebook,
          PrefetchHooks Function({bool charId, bool lorebookId})
        > {
  $$CharLorebooksTableTableManager(_$AppDatabase db, $CharLorebooksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharLorebooksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharLorebooksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharLorebooksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> charId = const Value.absent(),
                Value<int> lorebookId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CharLorebooksCompanion(
                charId: charId,
                lorebookId: lorebookId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int charId,
                required int lorebookId,
                Value<int> rowid = const Value.absent(),
              }) => CharLorebooksCompanion.insert(
                charId: charId,
                lorebookId: lorebookId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CharLorebooksTable, CharLorebook>(table),
                  $$CharLorebooksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({charId = false, lorebookId = false}) {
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
                    if (charId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.charId,
                                referencedTable: $$CharLorebooksTableReferences
                                    ._charIdTable(db),
                                referencedColumn: $$CharLorebooksTableReferences
                                    ._charIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (lorebookId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.lorebookId,
                                referencedTable: $$CharLorebooksTableReferences
                                    ._lorebookIdTable(db),
                                referencedColumn: $$CharLorebooksTableReferences
                                    ._lorebookIdTable(db)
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

typedef $$CharLorebooksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharLorebooksTable,
      CharLorebook,
      $$CharLorebooksTableFilterComposer,
      $$CharLorebooksTableOrderingComposer,
      $$CharLorebooksTableAnnotationComposer,
      $$CharLorebooksTableCreateCompanionBuilder,
      $$CharLorebooksTableUpdateCompanionBuilder,
      (CharLorebook, $$CharLorebooksTableReferences),
      CharLorebook,
      PrefetchHooks Function({bool charId, bool lorebookId})
    >;
typedef $$LoreEntriesTableCreateCompanionBuilder =
    LoreEntriesCompanion Function({
      Value<int> id,
      required int lorebookId,
      required String title,
      Value<String> content,
    });
typedef $$LoreEntriesTableUpdateCompanionBuilder =
    LoreEntriesCompanion Function({
      Value<int> id,
      Value<int> lorebookId,
      Value<String> title,
      Value<String> content,
    });

final class $$LoreEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $LoreEntriesTable, LoreEntryData> {
  $$LoreEntriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LorebooksTable _lorebookIdTable(_$AppDatabase db) =>
      db.lorebooks.createAlias('lore_entries__lorebook_id__lorebooks__id');

  $$LorebooksTableProcessedTableManager get lorebookId {
    final $_column = $_itemColumn<int>('lorebook_id')!;

    final manager = $$LorebooksTableTableManager(
      $_db,
      $_db.lorebooks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lorebookIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LoreEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $LoreEntriesTable> {
  $$LoreEntriesTableFilterComposer({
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

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  $$LorebooksTableFilterComposer get lorebookId {
    final $$LorebooksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lorebookId,
      referencedTable: $db.lorebooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LorebooksTableFilterComposer(
            $db: $db,
            $table: $db.lorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoreEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $LoreEntriesTable> {
  $$LoreEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  $$LorebooksTableOrderingComposer get lorebookId {
    final $$LorebooksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lorebookId,
      referencedTable: $db.lorebooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LorebooksTableOrderingComposer(
            $db: $db,
            $table: $db.lorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoreEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoreEntriesTable> {
  $$LoreEntriesTableAnnotationComposer({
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

  $$LorebooksTableAnnotationComposer get lorebookId {
    final $$LorebooksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lorebookId,
      referencedTable: $db.lorebooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LorebooksTableAnnotationComposer(
            $db: $db,
            $table: $db.lorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoreEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoreEntriesTable,
          LoreEntryData,
          $$LoreEntriesTableFilterComposer,
          $$LoreEntriesTableOrderingComposer,
          $$LoreEntriesTableAnnotationComposer,
          $$LoreEntriesTableCreateCompanionBuilder,
          $$LoreEntriesTableUpdateCompanionBuilder,
          (LoreEntryData, $$LoreEntriesTableReferences),
          LoreEntryData,
          PrefetchHooks Function({bool lorebookId})
        > {
  $$LoreEntriesTableTableManager(_$AppDatabase db, $LoreEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoreEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoreEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoreEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> lorebookId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> content = const Value.absent(),
              }) => LoreEntriesCompanion(
                id: id,
                lorebookId: lorebookId,
                title: title,
                content: content,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int lorebookId,
                required String title,
                Value<String> content = const Value.absent(),
              }) => LoreEntriesCompanion.insert(
                id: id,
                lorebookId: lorebookId,
                title: title,
                content: content,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LoreEntriesTable, LoreEntryData>(table),
                  $$LoreEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lorebookId = false}) {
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
                    if (lorebookId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.lorebookId,
                                referencedTable: $$LoreEntriesTableReferences
                                    ._lorebookIdTable(db),
                                referencedColumn: $$LoreEntriesTableReferences
                                    ._lorebookIdTable(db)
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

typedef $$LoreEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoreEntriesTable,
      LoreEntryData,
      $$LoreEntriesTableFilterComposer,
      $$LoreEntriesTableOrderingComposer,
      $$LoreEntriesTableAnnotationComposer,
      $$LoreEntriesTableCreateCompanionBuilder,
      $$LoreEntriesTableUpdateCompanionBuilder,
      (LoreEntryData, $$LoreEntriesTableReferences),
      LoreEntryData,
      PrefetchHooks Function({bool lorebookId})
    >;
typedef $$UserCardsTableCreateCompanionBuilder =
    UserCardsCompanion Function({
      Value<int> id,
      required String name,
      Value<String> title,
      Value<String?> avatar,
      Value<String?> crop,
      Value<String> description,
      Value<bool> isDefault,
      Value<bool> isRemoved,
    });
typedef $$UserCardsTableUpdateCompanionBuilder =
    UserCardsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> title,
      Value<String?> avatar,
      Value<String?> crop,
      Value<String> description,
      Value<bool> isDefault,
      Value<bool> isRemoved,
    });

final class $$UserCardsTableReferences
    extends BaseReferences<_$AppDatabase, $UserCardsTable, UserCardData> {
  $$UserCardsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$NovelSessionsTable, List<NovelSessionData>>
  _novelSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.novelSessions,
    aliasName: 'user_cards__id__novel_sessions__user_card_id',
  );

  $$NovelSessionsTableProcessedTableManager get novelSessionsRefs {
    final manager = $$NovelSessionsTableTableManager(
      $_db,
      $_db.novelSessions,
    ).filter((f) => f.userCardId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_novelSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ChatsTable, List<ChatData>> _chatsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.chats,
    aliasName: 'user_cards__id__chats__user_card_id',
  );

  $$ChatsTableProcessedTableManager get chatsRefs {
    final manager = $$ChatsTableTableManager(
      $_db,
      $_db.chats,
    ).filter((f) => f.userCardId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_chatsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UserCardsTableFilterComposer
    extends Composer<_$AppDatabase, $UserCardsTable> {
  $$UserCardsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get crop => $composableBuilder(
    column: $table.crop,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRemoved => $composableBuilder(
    column: $table.isRemoved,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> novelSessionsRefs(
    Expression<bool> Function($$NovelSessionsTableFilterComposer f) f,
  ) {
    final $$NovelSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelSessions,
      getReferencedColumn: (t) => t.userCardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionsTableFilterComposer(
            $db: $db,
            $table: $db.novelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> chatsRefs(
    Expression<bool> Function($$ChatsTableFilterComposer f) f,
  ) {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.userCardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UserCardsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserCardsTable> {
  $$UserCardsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get crop => $composableBuilder(
    column: $table.crop,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRemoved => $composableBuilder(
    column: $table.isRemoved,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserCardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserCardsTable> {
  $$UserCardsTableAnnotationComposer({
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

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get avatar =>
      $composableBuilder(column: $table.avatar, builder: (column) => column);

  GeneratedColumn<String> get crop =>
      $composableBuilder(column: $table.crop, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<bool> get isRemoved =>
      $composableBuilder(column: $table.isRemoved, builder: (column) => column);

  Expression<T> novelSessionsRefs<T extends Object>(
    Expression<T> Function($$NovelSessionsTableAnnotationComposer a) f,
  ) {
    final $$NovelSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelSessions,
      getReferencedColumn: (t) => t.userCardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.novelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> chatsRefs<T extends Object>(
    Expression<T> Function($$ChatsTableAnnotationComposer a) f,
  ) {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.userCardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UserCardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserCardsTable,
          UserCardData,
          $$UserCardsTableFilterComposer,
          $$UserCardsTableOrderingComposer,
          $$UserCardsTableAnnotationComposer,
          $$UserCardsTableCreateCompanionBuilder,
          $$UserCardsTableUpdateCompanionBuilder,
          (UserCardData, $$UserCardsTableReferences),
          UserCardData,
          PrefetchHooks Function({bool novelSessionsRefs, bool chatsRefs})
        > {
  $$UserCardsTableTableManager(_$AppDatabase db, $UserCardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserCardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> avatar = const Value.absent(),
                Value<String?> crop = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<bool> isRemoved = const Value.absent(),
              }) => UserCardsCompanion(
                id: id,
                name: name,
                title: title,
                avatar: avatar,
                crop: crop,
                description: description,
                isDefault: isDefault,
                isRemoved: isRemoved,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> title = const Value.absent(),
                Value<String?> avatar = const Value.absent(),
                Value<String?> crop = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<bool> isRemoved = const Value.absent(),
              }) => UserCardsCompanion.insert(
                id: id,
                name: name,
                title: title,
                avatar: avatar,
                crop: crop,
                description: description,
                isDefault: isDefault,
                isRemoved: isRemoved,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserCardsTable, UserCardData>(table),
                  $$UserCardsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({novelSessionsRefs = false, chatsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (novelSessionsRefs) db.novelSessions,
                    if (chatsRefs) db.chats,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (novelSessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          UserCardData,
                          $UserCardsTable,
                          NovelSessionData,
                          $NovelSessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UserCardsTableReferences
                              ._novelSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UserCardsTableReferences(
                                db,
                                table,
                                p0,
                              ).novelSessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_card_id',
                          typedResults: items,
                        ),
                      if (chatsRefs)
                        await $_getPrefetchedDataByColumns<
                          UserCardData,
                          $UserCardsTable,
                          ChatData,
                          $ChatsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UserCardsTableReferences
                              ._chatsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UserCardsTableReferences(
                                db,
                                table,
                                p0,
                              ).chatsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_card_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$UserCardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserCardsTable,
      UserCardData,
      $$UserCardsTableFilterComposer,
      $$UserCardsTableOrderingComposer,
      $$UserCardsTableAnnotationComposer,
      $$UserCardsTableCreateCompanionBuilder,
      $$UserCardsTableUpdateCompanionBuilder,
      (UserCardData, $$UserCardsTableReferences),
      UserCardData,
      PrefetchHooks Function({bool novelSessionsRefs, bool chatsRefs})
    >;
typedef $$NovelsTableCreateCompanionBuilder =
    NovelsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String?> avatar,
      Value<String?> crop,
      Value<String?> background,
      Value<String> description,
      Value<String> scenario,
      Value<String> hiddenPrompt,
      Value<String> instructions,
    });
typedef $$NovelsTableUpdateCompanionBuilder =
    NovelsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String?> avatar,
      Value<String?> crop,
      Value<String?> background,
      Value<String> description,
      Value<String> scenario,
      Value<String> hiddenPrompt,
      Value<String> instructions,
    });

final class $$NovelsTableReferences
    extends BaseReferences<_$AppDatabase, $NovelsTable, NovelData> {
  $$NovelsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$NovelLocationsTable, List<NovelLocationData>>
  _novelLocationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.novelLocations,
    aliasName: 'novels__id__novel_locations__novel_id',
  );

  $$NovelLocationsTableProcessedTableManager get novelLocationsRefs {
    final manager = $$NovelLocationsTableTableManager(
      $_db,
      $_db.novelLocations,
    ).filter((f) => f.novelId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_novelLocationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NovelSessionsTable, List<NovelSessionData>>
  _novelSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.novelSessions,
    aliasName: 'novels__id__novel_sessions__novel_id',
  );

  $$NovelSessionsTableProcessedTableManager get novelSessionsRefs {
    final manager = $$NovelSessionsTableTableManager(
      $_db,
      $_db.novelSessions,
    ).filter((f) => f.novelId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_novelSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NovelLorebooksTable, List<NovelLorebook>>
  _novelLorebooksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.novelLorebooks,
    aliasName: 'novels__id__novel_lorebooks__novel_id',
  );

  $$NovelLorebooksTableProcessedTableManager get novelLorebooksRefs {
    final manager = $$NovelLorebooksTableTableManager(
      $_db,
      $_db.novelLorebooks,
    ).filter((f) => f.novelId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_novelLorebooksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$NovelsTableFilterComposer
    extends Composer<_$AppDatabase, $NovelsTable> {
  $$NovelsTableFilterComposer({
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

  ColumnFilters<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get crop => $composableBuilder(
    column: $table.crop,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scenario => $composableBuilder(
    column: $table.scenario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hiddenPrompt => $composableBuilder(
    column: $table.hiddenPrompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> novelLocationsRefs(
    Expression<bool> Function($$NovelLocationsTableFilterComposer f) f,
  ) {
    final $$NovelLocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelLocations,
      getReferencedColumn: (t) => t.novelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLocationsTableFilterComposer(
            $db: $db,
            $table: $db.novelLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> novelSessionsRefs(
    Expression<bool> Function($$NovelSessionsTableFilterComposer f) f,
  ) {
    final $$NovelSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelSessions,
      getReferencedColumn: (t) => t.novelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionsTableFilterComposer(
            $db: $db,
            $table: $db.novelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> novelLorebooksRefs(
    Expression<bool> Function($$NovelLorebooksTableFilterComposer f) f,
  ) {
    final $$NovelLorebooksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelLorebooks,
      getReferencedColumn: (t) => t.novelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLorebooksTableFilterComposer(
            $db: $db,
            $table: $db.novelLorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NovelsTableOrderingComposer
    extends Composer<_$AppDatabase, $NovelsTable> {
  $$NovelsTableOrderingComposer({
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

  ColumnOrderings<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get crop => $composableBuilder(
    column: $table.crop,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scenario => $composableBuilder(
    column: $table.scenario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hiddenPrompt => $composableBuilder(
    column: $table.hiddenPrompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NovelsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NovelsTable> {
  $$NovelsTableAnnotationComposer({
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

  GeneratedColumn<String> get avatar =>
      $composableBuilder(column: $table.avatar, builder: (column) => column);

  GeneratedColumn<String> get crop =>
      $composableBuilder(column: $table.crop, builder: (column) => column);

  GeneratedColumn<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scenario =>
      $composableBuilder(column: $table.scenario, builder: (column) => column);

  GeneratedColumn<String> get hiddenPrompt => $composableBuilder(
    column: $table.hiddenPrompt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => column,
  );

  Expression<T> novelLocationsRefs<T extends Object>(
    Expression<T> Function($$NovelLocationsTableAnnotationComposer a) f,
  ) {
    final $$NovelLocationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelLocations,
      getReferencedColumn: (t) => t.novelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLocationsTableAnnotationComposer(
            $db: $db,
            $table: $db.novelLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> novelSessionsRefs<T extends Object>(
    Expression<T> Function($$NovelSessionsTableAnnotationComposer a) f,
  ) {
    final $$NovelSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelSessions,
      getReferencedColumn: (t) => t.novelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.novelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> novelLorebooksRefs<T extends Object>(
    Expression<T> Function($$NovelLorebooksTableAnnotationComposer a) f,
  ) {
    final $$NovelLorebooksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelLorebooks,
      getReferencedColumn: (t) => t.novelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLorebooksTableAnnotationComposer(
            $db: $db,
            $table: $db.novelLorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NovelsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NovelsTable,
          NovelData,
          $$NovelsTableFilterComposer,
          $$NovelsTableOrderingComposer,
          $$NovelsTableAnnotationComposer,
          $$NovelsTableCreateCompanionBuilder,
          $$NovelsTableUpdateCompanionBuilder,
          (NovelData, $$NovelsTableReferences),
          NovelData,
          PrefetchHooks Function({
            bool novelLocationsRefs,
            bool novelSessionsRefs,
            bool novelLorebooksRefs,
          })
        > {
  $$NovelsTableTableManager(_$AppDatabase db, $NovelsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NovelsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NovelsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NovelsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> avatar = const Value.absent(),
                Value<String?> crop = const Value.absent(),
                Value<String?> background = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> scenario = const Value.absent(),
                Value<String> hiddenPrompt = const Value.absent(),
                Value<String> instructions = const Value.absent(),
              }) => NovelsCompanion(
                id: id,
                title: title,
                avatar: avatar,
                crop: crop,
                background: background,
                description: description,
                scenario: scenario,
                hiddenPrompt: hiddenPrompt,
                instructions: instructions,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> avatar = const Value.absent(),
                Value<String?> crop = const Value.absent(),
                Value<String?> background = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> scenario = const Value.absent(),
                Value<String> hiddenPrompt = const Value.absent(),
                Value<String> instructions = const Value.absent(),
              }) => NovelsCompanion.insert(
                id: id,
                title: title,
                avatar: avatar,
                crop: crop,
                background: background,
                description: description,
                scenario: scenario,
                hiddenPrompt: hiddenPrompt,
                instructions: instructions,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NovelsTable, NovelData>(table),
                  $$NovelsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                novelLocationsRefs = false,
                novelSessionsRefs = false,
                novelLorebooksRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (novelLocationsRefs) db.novelLocations,
                    if (novelSessionsRefs) db.novelSessions,
                    if (novelLorebooksRefs) db.novelLorebooks,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (novelLocationsRefs)
                        await $_getPrefetchedDataByColumns<
                          NovelData,
                          $NovelsTable,
                          NovelLocationData,
                          $NovelLocationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$NovelsTableReferences
                              ._novelLocationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NovelsTableReferences(
                                db,
                                table,
                                p0,
                              ).novelLocationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'novel_id',
                          typedResults: items,
                        ),
                      if (novelSessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          NovelData,
                          $NovelsTable,
                          NovelSessionData,
                          $NovelSessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$NovelsTableReferences
                              ._novelSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NovelsTableReferences(
                                db,
                                table,
                                p0,
                              ).novelSessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'novel_id',
                          typedResults: items,
                        ),
                      if (novelLorebooksRefs)
                        await $_getPrefetchedDataByColumns<
                          NovelData,
                          $NovelsTable,
                          NovelLorebook,
                          $NovelLorebooksTable
                        >(
                          currentTable: table,
                          referencedTable: $$NovelsTableReferences
                              ._novelLorebooksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NovelsTableReferences(
                                db,
                                table,
                                p0,
                              ).novelLorebooksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'novel_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$NovelsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NovelsTable,
      NovelData,
      $$NovelsTableFilterComposer,
      $$NovelsTableOrderingComposer,
      $$NovelsTableAnnotationComposer,
      $$NovelsTableCreateCompanionBuilder,
      $$NovelsTableUpdateCompanionBuilder,
      (NovelData, $$NovelsTableReferences),
      NovelData,
      PrefetchHooks Function({
        bool novelLocationsRefs,
        bool novelSessionsRefs,
        bool novelLorebooksRefs,
      })
    >;
typedef $$NovelLocationsTableCreateCompanionBuilder =
    NovelLocationsCompanion Function({
      Value<int> id,
      required int novelId,
      Value<String> title,
      Value<String?> avatar,
      Value<String?> crop,
      Value<String?> background,
      Value<String> greeting,
      Value<String> description,
      Value<String> scenario,
      Value<String> hiddenPrompt,
      Value<String> instructions,
      Value<bool> isPublic,
      Value<String> publicKnowledge,
      Value<bool> isInitial,
      Value<bool> isSocial,
      Value<int?> parentId,
      Value<int?> characterId,
    });
typedef $$NovelLocationsTableUpdateCompanionBuilder =
    NovelLocationsCompanion Function({
      Value<int> id,
      Value<int> novelId,
      Value<String> title,
      Value<String?> avatar,
      Value<String?> crop,
      Value<String?> background,
      Value<String> greeting,
      Value<String> description,
      Value<String> scenario,
      Value<String> hiddenPrompt,
      Value<String> instructions,
      Value<bool> isPublic,
      Value<String> publicKnowledge,
      Value<bool> isInitial,
      Value<bool> isSocial,
      Value<int?> parentId,
      Value<int?> characterId,
    });

final class $$NovelLocationsTableReferences
    extends
        BaseReferences<_$AppDatabase, $NovelLocationsTable, NovelLocationData> {
  $$NovelLocationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $NovelsTable _novelIdTable(_$AppDatabase db) =>
      db.novels.createAlias('novel_locations__novel_id__novels__id');

  $$NovelsTableProcessedTableManager get novelId {
    final $_column = $_itemColumn<int>('novel_id')!;

    final manager = $$NovelsTableTableManager(
      $_db,
      $_db.novels,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_novelIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $NovelLocationsTable _parentIdTable(_$AppDatabase db) => db
      .novelLocations
      .createAlias('novel_locations__parent_id__novel_locations__id');

  $$NovelLocationsTableProcessedTableManager? get parentId {
    final $_column = $_itemColumn<int>('parent_id');
    if ($_column == null) return null;
    final manager = $$NovelLocationsTableTableManager(
      $_db,
      $_db.novelLocations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_parentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CharsTable _characterIdTable(_$AppDatabase db) =>
      db.chars.createAlias('novel_locations__character_id__chars__id');

  $$CharsTableProcessedTableManager? get characterId {
    final $_column = $_itemColumn<int>('character_id');
    if ($_column == null) return null;
    final manager = $$CharsTableTableManager(
      $_db,
      $_db.chars,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_characterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$NovelSessionsTable, List<NovelSessionData>>
  _novelSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.novelSessions,
    aliasName: 'novel_locations__id__novel_sessions__current_location_id',
  );

  $$NovelSessionsTableProcessedTableManager get novelSessionsRefs {
    final manager = $$NovelSessionsTableTableManager(
      $_db,
      $_db.novelSessions,
    ).filter((f) => f.currentLocationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_novelSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $NovelSessionNodesTable,
    List<NovelSessionNodeData>
  >
  _novelSessionNodesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.novelSessionNodes,
        aliasName: 'novel_locations__id__novel_session_nodes__location_id',
      );

  $$NovelSessionNodesTableProcessedTableManager get novelSessionNodesRefs {
    final manager = $$NovelSessionNodesTableTableManager(
      $_db,
      $_db.novelSessionNodes,
    ).filter((f) => f.locationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _novelSessionNodesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$NovelLocationsTableFilterComposer
    extends Composer<_$AppDatabase, $NovelLocationsTable> {
  $$NovelLocationsTableFilterComposer({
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

  ColumnFilters<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get crop => $composableBuilder(
    column: $table.crop,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get greeting => $composableBuilder(
    column: $table.greeting,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scenario => $composableBuilder(
    column: $table.scenario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hiddenPrompt => $composableBuilder(
    column: $table.hiddenPrompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPublic => $composableBuilder(
    column: $table.isPublic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get publicKnowledge => $composableBuilder(
    column: $table.publicKnowledge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isInitial => $composableBuilder(
    column: $table.isInitial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSocial => $composableBuilder(
    column: $table.isSocial,
    builder: (column) => ColumnFilters(column),
  );

  $$NovelsTableFilterComposer get novelId {
    final $$NovelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelId,
      referencedTable: $db.novels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelsTableFilterComposer(
            $db: $db,
            $table: $db.novels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NovelLocationsTableFilterComposer get parentId {
    final $$NovelLocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parentId,
      referencedTable: $db.novelLocations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLocationsTableFilterComposer(
            $db: $db,
            $table: $db.novelLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharsTableFilterComposer get characterId {
    final $$CharsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableFilterComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> novelSessionsRefs(
    Expression<bool> Function($$NovelSessionsTableFilterComposer f) f,
  ) {
    final $$NovelSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelSessions,
      getReferencedColumn: (t) => t.currentLocationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionsTableFilterComposer(
            $db: $db,
            $table: $db.novelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> novelSessionNodesRefs(
    Expression<bool> Function($$NovelSessionNodesTableFilterComposer f) f,
  ) {
    final $$NovelSessionNodesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelSessionNodes,
      getReferencedColumn: (t) => t.locationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionNodesTableFilterComposer(
            $db: $db,
            $table: $db.novelSessionNodes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NovelLocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $NovelLocationsTable> {
  $$NovelLocationsTableOrderingComposer({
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

  ColumnOrderings<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get crop => $composableBuilder(
    column: $table.crop,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get greeting => $composableBuilder(
    column: $table.greeting,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scenario => $composableBuilder(
    column: $table.scenario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hiddenPrompt => $composableBuilder(
    column: $table.hiddenPrompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPublic => $composableBuilder(
    column: $table.isPublic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get publicKnowledge => $composableBuilder(
    column: $table.publicKnowledge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isInitial => $composableBuilder(
    column: $table.isInitial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSocial => $composableBuilder(
    column: $table.isSocial,
    builder: (column) => ColumnOrderings(column),
  );

  $$NovelsTableOrderingComposer get novelId {
    final $$NovelsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelId,
      referencedTable: $db.novels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelsTableOrderingComposer(
            $db: $db,
            $table: $db.novels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NovelLocationsTableOrderingComposer get parentId {
    final $$NovelLocationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parentId,
      referencedTable: $db.novelLocations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLocationsTableOrderingComposer(
            $db: $db,
            $table: $db.novelLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharsTableOrderingComposer get characterId {
    final $$CharsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableOrderingComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NovelLocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NovelLocationsTable> {
  $$NovelLocationsTableAnnotationComposer({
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

  GeneratedColumn<String> get avatar =>
      $composableBuilder(column: $table.avatar, builder: (column) => column);

  GeneratedColumn<String> get crop =>
      $composableBuilder(column: $table.crop, builder: (column) => column);

  GeneratedColumn<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => column,
  );

  GeneratedColumn<String> get greeting =>
      $composableBuilder(column: $table.greeting, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scenario =>
      $composableBuilder(column: $table.scenario, builder: (column) => column);

  GeneratedColumn<String> get hiddenPrompt => $composableBuilder(
    column: $table.hiddenPrompt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPublic =>
      $composableBuilder(column: $table.isPublic, builder: (column) => column);

  GeneratedColumn<String> get publicKnowledge => $composableBuilder(
    column: $table.publicKnowledge,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isInitial =>
      $composableBuilder(column: $table.isInitial, builder: (column) => column);

  GeneratedColumn<bool> get isSocial =>
      $composableBuilder(column: $table.isSocial, builder: (column) => column);

  $$NovelsTableAnnotationComposer get novelId {
    final $$NovelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelId,
      referencedTable: $db.novels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelsTableAnnotationComposer(
            $db: $db,
            $table: $db.novels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NovelLocationsTableAnnotationComposer get parentId {
    final $$NovelLocationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parentId,
      referencedTable: $db.novelLocations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLocationsTableAnnotationComposer(
            $db: $db,
            $table: $db.novelLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharsTableAnnotationComposer get characterId {
    final $$CharsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableAnnotationComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> novelSessionsRefs<T extends Object>(
    Expression<T> Function($$NovelSessionsTableAnnotationComposer a) f,
  ) {
    final $$NovelSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelSessions,
      getReferencedColumn: (t) => t.currentLocationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.novelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> novelSessionNodesRefs<T extends Object>(
    Expression<T> Function($$NovelSessionNodesTableAnnotationComposer a) f,
  ) {
    final $$NovelSessionNodesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.novelSessionNodes,
          getReferencedColumn: (t) => t.locationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NovelSessionNodesTableAnnotationComposer(
                $db: $db,
                $table: $db.novelSessionNodes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$NovelLocationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NovelLocationsTable,
          NovelLocationData,
          $$NovelLocationsTableFilterComposer,
          $$NovelLocationsTableOrderingComposer,
          $$NovelLocationsTableAnnotationComposer,
          $$NovelLocationsTableCreateCompanionBuilder,
          $$NovelLocationsTableUpdateCompanionBuilder,
          (NovelLocationData, $$NovelLocationsTableReferences),
          NovelLocationData,
          PrefetchHooks Function({
            bool novelId,
            bool parentId,
            bool characterId,
            bool novelSessionsRefs,
            bool novelSessionNodesRefs,
          })
        > {
  $$NovelLocationsTableTableManager(
    _$AppDatabase db,
    $NovelLocationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NovelLocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NovelLocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NovelLocationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> novelId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> avatar = const Value.absent(),
                Value<String?> crop = const Value.absent(),
                Value<String?> background = const Value.absent(),
                Value<String> greeting = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> scenario = const Value.absent(),
                Value<String> hiddenPrompt = const Value.absent(),
                Value<String> instructions = const Value.absent(),
                Value<bool> isPublic = const Value.absent(),
                Value<String> publicKnowledge = const Value.absent(),
                Value<bool> isInitial = const Value.absent(),
                Value<bool> isSocial = const Value.absent(),
                Value<int?> parentId = const Value.absent(),
                Value<int?> characterId = const Value.absent(),
              }) => NovelLocationsCompanion(
                id: id,
                novelId: novelId,
                title: title,
                avatar: avatar,
                crop: crop,
                background: background,
                greeting: greeting,
                description: description,
                scenario: scenario,
                hiddenPrompt: hiddenPrompt,
                instructions: instructions,
                isPublic: isPublic,
                publicKnowledge: publicKnowledge,
                isInitial: isInitial,
                isSocial: isSocial,
                parentId: parentId,
                characterId: characterId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int novelId,
                Value<String> title = const Value.absent(),
                Value<String?> avatar = const Value.absent(),
                Value<String?> crop = const Value.absent(),
                Value<String?> background = const Value.absent(),
                Value<String> greeting = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> scenario = const Value.absent(),
                Value<String> hiddenPrompt = const Value.absent(),
                Value<String> instructions = const Value.absent(),
                Value<bool> isPublic = const Value.absent(),
                Value<String> publicKnowledge = const Value.absent(),
                Value<bool> isInitial = const Value.absent(),
                Value<bool> isSocial = const Value.absent(),
                Value<int?> parentId = const Value.absent(),
                Value<int?> characterId = const Value.absent(),
              }) => NovelLocationsCompanion.insert(
                id: id,
                novelId: novelId,
                title: title,
                avatar: avatar,
                crop: crop,
                background: background,
                greeting: greeting,
                description: description,
                scenario: scenario,
                hiddenPrompt: hiddenPrompt,
                instructions: instructions,
                isPublic: isPublic,
                publicKnowledge: publicKnowledge,
                isInitial: isInitial,
                isSocial: isSocial,
                parentId: parentId,
                characterId: characterId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NovelLocationsTable, NovelLocationData>(table),
                  $$NovelLocationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                novelId = false,
                parentId = false,
                characterId = false,
                novelSessionsRefs = false,
                novelSessionNodesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (novelSessionsRefs) db.novelSessions,
                    if (novelSessionNodesRefs) db.novelSessionNodes,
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
                        if (novelId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.novelId,
                                    referencedTable:
                                        $$NovelLocationsTableReferences
                                            ._novelIdTable(db),
                                    referencedColumn:
                                        $$NovelLocationsTableReferences
                                            ._novelIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (parentId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.parentId,
                                    referencedTable:
                                        $$NovelLocationsTableReferences
                                            ._parentIdTable(db),
                                    referencedColumn:
                                        $$NovelLocationsTableReferences
                                            ._parentIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (characterId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.characterId,
                                    referencedTable:
                                        $$NovelLocationsTableReferences
                                            ._characterIdTable(db),
                                    referencedColumn:
                                        $$NovelLocationsTableReferences
                                            ._characterIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (novelSessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          NovelLocationData,
                          $NovelLocationsTable,
                          NovelSessionData,
                          $NovelSessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$NovelLocationsTableReferences
                              ._novelSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NovelLocationsTableReferences(
                                db,
                                table,
                                p0,
                              ).novelSessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'current_location_id',
                          typedResults: items,
                        ),
                      if (novelSessionNodesRefs)
                        await $_getPrefetchedDataByColumns<
                          NovelLocationData,
                          $NovelLocationsTable,
                          NovelSessionNodeData,
                          $NovelSessionNodesTable
                        >(
                          currentTable: table,
                          referencedTable: $$NovelLocationsTableReferences
                              ._novelSessionNodesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NovelLocationsTableReferences(
                                db,
                                table,
                                p0,
                              ).novelSessionNodesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'location_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$NovelLocationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NovelLocationsTable,
      NovelLocationData,
      $$NovelLocationsTableFilterComposer,
      $$NovelLocationsTableOrderingComposer,
      $$NovelLocationsTableAnnotationComposer,
      $$NovelLocationsTableCreateCompanionBuilder,
      $$NovelLocationsTableUpdateCompanionBuilder,
      (NovelLocationData, $$NovelLocationsTableReferences),
      NovelLocationData,
      PrefetchHooks Function({
        bool novelId,
        bool parentId,
        bool characterId,
        bool novelSessionsRefs,
        bool novelSessionNodesRefs,
      })
    >;
typedef $$NovelSessionsTableCreateCompanionBuilder =
    NovelSessionsCompanion Function({
      Value<int> id,
      required int novelId,
      Value<String> title,
      Value<String> rumors,
      Value<int?> userCardId,
      Value<int?> currentLocationId,
      Value<int?> invitedCharId,
      Value<DateTime> createdAt,
      Value<DateTime?> locationEnterAt,
    });
typedef $$NovelSessionsTableUpdateCompanionBuilder =
    NovelSessionsCompanion Function({
      Value<int> id,
      Value<int> novelId,
      Value<String> title,
      Value<String> rumors,
      Value<int?> userCardId,
      Value<int?> currentLocationId,
      Value<int?> invitedCharId,
      Value<DateTime> createdAt,
      Value<DateTime?> locationEnterAt,
    });

final class $$NovelSessionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $NovelSessionsTable, NovelSessionData> {
  $$NovelSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $NovelsTable _novelIdTable(_$AppDatabase db) =>
      db.novels.createAlias('novel_sessions__novel_id__novels__id');

  $$NovelsTableProcessedTableManager get novelId {
    final $_column = $_itemColumn<int>('novel_id')!;

    final manager = $$NovelsTableTableManager(
      $_db,
      $_db.novels,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_novelIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UserCardsTable _userCardIdTable(_$AppDatabase db) =>
      db.userCards.createAlias('novel_sessions__user_card_id__user_cards__id');

  $$UserCardsTableProcessedTableManager? get userCardId {
    final $_column = $_itemColumn<int>('user_card_id');
    if ($_column == null) return null;
    final manager = $$UserCardsTableTableManager(
      $_db,
      $_db.userCards,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userCardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $NovelLocationsTable _currentLocationIdTable(_$AppDatabase db) => db
      .novelLocations
      .createAlias('novel_sessions__current_location_id__novel_locations__id');

  $$NovelLocationsTableProcessedTableManager? get currentLocationId {
    final $_column = $_itemColumn<int>('current_location_id');
    if ($_column == null) return null;
    final manager = $$NovelLocationsTableTableManager(
      $_db,
      $_db.novelLocations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_currentLocationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CharsTable _invitedCharIdTable(_$AppDatabase db) =>
      db.chars.createAlias('novel_sessions__invited_char_id__chars__id');

  $$CharsTableProcessedTableManager? get invitedCharId {
    final $_column = $_itemColumn<int>('invited_char_id');
    if ($_column == null) return null;
    final manager = $$CharsTableTableManager(
      $_db,
      $_db.chars,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_invitedCharIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $NovelSessionNodesTable,
    List<NovelSessionNodeData>
  >
  _novelSessionNodesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.novelSessionNodes,
        aliasName: 'novel_sessions__id__novel_session_nodes__novel_session_id',
      );

  $$NovelSessionNodesTableProcessedTableManager get novelSessionNodesRefs {
    final manager = $$NovelSessionNodesTableTableManager(
      $_db,
      $_db.novelSessionNodes,
    ).filter((f) => f.novelSessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _novelSessionNodesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$NovelSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $NovelSessionsTable> {
  $$NovelSessionsTableFilterComposer({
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

  ColumnFilters<String> get rumors => $composableBuilder(
    column: $table.rumors,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get locationEnterAt => $composableBuilder(
    column: $table.locationEnterAt,
    builder: (column) => ColumnFilters(column),
  );

  $$NovelsTableFilterComposer get novelId {
    final $$NovelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelId,
      referencedTable: $db.novels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelsTableFilterComposer(
            $db: $db,
            $table: $db.novels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UserCardsTableFilterComposer get userCardId {
    final $$UserCardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userCardId,
      referencedTable: $db.userCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserCardsTableFilterComposer(
            $db: $db,
            $table: $db.userCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NovelLocationsTableFilterComposer get currentLocationId {
    final $$NovelLocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.currentLocationId,
      referencedTable: $db.novelLocations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLocationsTableFilterComposer(
            $db: $db,
            $table: $db.novelLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharsTableFilterComposer get invitedCharId {
    final $$CharsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.invitedCharId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableFilterComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> novelSessionNodesRefs(
    Expression<bool> Function($$NovelSessionNodesTableFilterComposer f) f,
  ) {
    final $$NovelSessionNodesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.novelSessionNodes,
      getReferencedColumn: (t) => t.novelSessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionNodesTableFilterComposer(
            $db: $db,
            $table: $db.novelSessionNodes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NovelSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $NovelSessionsTable> {
  $$NovelSessionsTableOrderingComposer({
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

  ColumnOrderings<String> get rumors => $composableBuilder(
    column: $table.rumors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get locationEnterAt => $composableBuilder(
    column: $table.locationEnterAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$NovelsTableOrderingComposer get novelId {
    final $$NovelsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelId,
      referencedTable: $db.novels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelsTableOrderingComposer(
            $db: $db,
            $table: $db.novels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UserCardsTableOrderingComposer get userCardId {
    final $$UserCardsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userCardId,
      referencedTable: $db.userCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserCardsTableOrderingComposer(
            $db: $db,
            $table: $db.userCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NovelLocationsTableOrderingComposer get currentLocationId {
    final $$NovelLocationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.currentLocationId,
      referencedTable: $db.novelLocations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLocationsTableOrderingComposer(
            $db: $db,
            $table: $db.novelLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharsTableOrderingComposer get invitedCharId {
    final $$CharsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.invitedCharId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableOrderingComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NovelSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NovelSessionsTable> {
  $$NovelSessionsTableAnnotationComposer({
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

  GeneratedColumn<String> get rumors =>
      $composableBuilder(column: $table.rumors, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get locationEnterAt => $composableBuilder(
    column: $table.locationEnterAt,
    builder: (column) => column,
  );

  $$NovelsTableAnnotationComposer get novelId {
    final $$NovelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelId,
      referencedTable: $db.novels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelsTableAnnotationComposer(
            $db: $db,
            $table: $db.novels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UserCardsTableAnnotationComposer get userCardId {
    final $$UserCardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userCardId,
      referencedTable: $db.userCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserCardsTableAnnotationComposer(
            $db: $db,
            $table: $db.userCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NovelLocationsTableAnnotationComposer get currentLocationId {
    final $$NovelLocationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.currentLocationId,
      referencedTable: $db.novelLocations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLocationsTableAnnotationComposer(
            $db: $db,
            $table: $db.novelLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharsTableAnnotationComposer get invitedCharId {
    final $$CharsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.invitedCharId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableAnnotationComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> novelSessionNodesRefs<T extends Object>(
    Expression<T> Function($$NovelSessionNodesTableAnnotationComposer a) f,
  ) {
    final $$NovelSessionNodesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.novelSessionNodes,
          getReferencedColumn: (t) => t.novelSessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NovelSessionNodesTableAnnotationComposer(
                $db: $db,
                $table: $db.novelSessionNodes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$NovelSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NovelSessionsTable,
          NovelSessionData,
          $$NovelSessionsTableFilterComposer,
          $$NovelSessionsTableOrderingComposer,
          $$NovelSessionsTableAnnotationComposer,
          $$NovelSessionsTableCreateCompanionBuilder,
          $$NovelSessionsTableUpdateCompanionBuilder,
          (NovelSessionData, $$NovelSessionsTableReferences),
          NovelSessionData,
          PrefetchHooks Function({
            bool novelId,
            bool userCardId,
            bool currentLocationId,
            bool invitedCharId,
            bool novelSessionNodesRefs,
          })
        > {
  $$NovelSessionsTableTableManager(_$AppDatabase db, $NovelSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NovelSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NovelSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NovelSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> novelId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> rumors = const Value.absent(),
                Value<int?> userCardId = const Value.absent(),
                Value<int?> currentLocationId = const Value.absent(),
                Value<int?> invitedCharId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> locationEnterAt = const Value.absent(),
              }) => NovelSessionsCompanion(
                id: id,
                novelId: novelId,
                title: title,
                rumors: rumors,
                userCardId: userCardId,
                currentLocationId: currentLocationId,
                invitedCharId: invitedCharId,
                createdAt: createdAt,
                locationEnterAt: locationEnterAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int novelId,
                Value<String> title = const Value.absent(),
                Value<String> rumors = const Value.absent(),
                Value<int?> userCardId = const Value.absent(),
                Value<int?> currentLocationId = const Value.absent(),
                Value<int?> invitedCharId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> locationEnterAt = const Value.absent(),
              }) => NovelSessionsCompanion.insert(
                id: id,
                novelId: novelId,
                title: title,
                rumors: rumors,
                userCardId: userCardId,
                currentLocationId: currentLocationId,
                invitedCharId: invitedCharId,
                createdAt: createdAt,
                locationEnterAt: locationEnterAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NovelSessionsTable, NovelSessionData>(table),
                  $$NovelSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                novelId = false,
                userCardId = false,
                currentLocationId = false,
                invitedCharId = false,
                novelSessionNodesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (novelSessionNodesRefs) db.novelSessionNodes,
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
                        if (novelId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.novelId,
                                    referencedTable:
                                        $$NovelSessionsTableReferences
                                            ._novelIdTable(db),
                                    referencedColumn:
                                        $$NovelSessionsTableReferences
                                            ._novelIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (userCardId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.userCardId,
                                    referencedTable:
                                        $$NovelSessionsTableReferences
                                            ._userCardIdTable(db),
                                    referencedColumn:
                                        $$NovelSessionsTableReferences
                                            ._userCardIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (currentLocationId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.currentLocationId,
                                    referencedTable:
                                        $$NovelSessionsTableReferences
                                            ._currentLocationIdTable(db),
                                    referencedColumn:
                                        $$NovelSessionsTableReferences
                                            ._currentLocationIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (invitedCharId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.invitedCharId,
                                    referencedTable:
                                        $$NovelSessionsTableReferences
                                            ._invitedCharIdTable(db),
                                    referencedColumn:
                                        $$NovelSessionsTableReferences
                                            ._invitedCharIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (novelSessionNodesRefs)
                        await $_getPrefetchedDataByColumns<
                          NovelSessionData,
                          $NovelSessionsTable,
                          NovelSessionNodeData,
                          $NovelSessionNodesTable
                        >(
                          currentTable: table,
                          referencedTable: $$NovelSessionsTableReferences
                              ._novelSessionNodesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NovelSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).novelSessionNodesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'novel_session_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$NovelSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NovelSessionsTable,
      NovelSessionData,
      $$NovelSessionsTableFilterComposer,
      $$NovelSessionsTableOrderingComposer,
      $$NovelSessionsTableAnnotationComposer,
      $$NovelSessionsTableCreateCompanionBuilder,
      $$NovelSessionsTableUpdateCompanionBuilder,
      (NovelSessionData, $$NovelSessionsTableReferences),
      NovelSessionData,
      PrefetchHooks Function({
        bool novelId,
        bool userCardId,
        bool currentLocationId,
        bool invitedCharId,
        bool novelSessionNodesRefs,
      })
    >;
typedef $$NovelSessionNodesTableCreateCompanionBuilder =
    NovelSessionNodesCompanion Function({
      Value<int> id,
      required int novelSessionId,
      required int locationId,
    });
typedef $$NovelSessionNodesTableUpdateCompanionBuilder =
    NovelSessionNodesCompanion Function({
      Value<int> id,
      Value<int> novelSessionId,
      Value<int> locationId,
    });

final class $$NovelSessionNodesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $NovelSessionNodesTable,
          NovelSessionNodeData
        > {
  $$NovelSessionNodesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $NovelSessionsTable _novelSessionIdTable(_$AppDatabase db) => db
      .novelSessions
      .createAlias('novel_session_nodes__novel_session_id__novel_sessions__id');

  $$NovelSessionsTableProcessedTableManager get novelSessionId {
    final $_column = $_itemColumn<int>('novel_session_id')!;

    final manager = $$NovelSessionsTableTableManager(
      $_db,
      $_db.novelSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_novelSessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $NovelLocationsTable _locationIdTable(_$AppDatabase db) => db
      .novelLocations
      .createAlias('novel_session_nodes__location_id__novel_locations__id');

  $$NovelLocationsTableProcessedTableManager get locationId {
    final $_column = $_itemColumn<int>('location_id')!;

    final manager = $$NovelLocationsTableTableManager(
      $_db,
      $_db.novelLocations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_locationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ChatsTable, List<ChatData>> _chatsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.chats,
    aliasName: 'novel_session_nodes__id__chats__novel_session_node_id',
  );

  $$ChatsTableProcessedTableManager get chatsRefs {
    final manager = $$ChatsTableTableManager($_db, $_db.chats).filter(
      (f) => f.novelSessionNodeId.id.sqlEquals($_itemColumn<int>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_chatsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$NovelSessionNodesTableFilterComposer
    extends Composer<_$AppDatabase, $NovelSessionNodesTable> {
  $$NovelSessionNodesTableFilterComposer({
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

  $$NovelSessionsTableFilterComposer get novelSessionId {
    final $$NovelSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelSessionId,
      referencedTable: $db.novelSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionsTableFilterComposer(
            $db: $db,
            $table: $db.novelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NovelLocationsTableFilterComposer get locationId {
    final $$NovelLocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.locationId,
      referencedTable: $db.novelLocations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLocationsTableFilterComposer(
            $db: $db,
            $table: $db.novelLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> chatsRefs(
    Expression<bool> Function($$ChatsTableFilterComposer f) f,
  ) {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.novelSessionNodeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NovelSessionNodesTableOrderingComposer
    extends Composer<_$AppDatabase, $NovelSessionNodesTable> {
  $$NovelSessionNodesTableOrderingComposer({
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

  $$NovelSessionsTableOrderingComposer get novelSessionId {
    final $$NovelSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelSessionId,
      referencedTable: $db.novelSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.novelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NovelLocationsTableOrderingComposer get locationId {
    final $$NovelLocationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.locationId,
      referencedTable: $db.novelLocations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLocationsTableOrderingComposer(
            $db: $db,
            $table: $db.novelLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NovelSessionNodesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NovelSessionNodesTable> {
  $$NovelSessionNodesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  $$NovelSessionsTableAnnotationComposer get novelSessionId {
    final $$NovelSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelSessionId,
      referencedTable: $db.novelSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.novelSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NovelLocationsTableAnnotationComposer get locationId {
    final $$NovelLocationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.locationId,
      referencedTable: $db.novelLocations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelLocationsTableAnnotationComposer(
            $db: $db,
            $table: $db.novelLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> chatsRefs<T extends Object>(
    Expression<T> Function($$ChatsTableAnnotationComposer a) f,
  ) {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.novelSessionNodeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NovelSessionNodesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NovelSessionNodesTable,
          NovelSessionNodeData,
          $$NovelSessionNodesTableFilterComposer,
          $$NovelSessionNodesTableOrderingComposer,
          $$NovelSessionNodesTableAnnotationComposer,
          $$NovelSessionNodesTableCreateCompanionBuilder,
          $$NovelSessionNodesTableUpdateCompanionBuilder,
          (NovelSessionNodeData, $$NovelSessionNodesTableReferences),
          NovelSessionNodeData,
          PrefetchHooks Function({
            bool novelSessionId,
            bool locationId,
            bool chatsRefs,
          })
        > {
  $$NovelSessionNodesTableTableManager(
    _$AppDatabase db,
    $NovelSessionNodesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NovelSessionNodesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NovelSessionNodesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NovelSessionNodesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> novelSessionId = const Value.absent(),
                Value<int> locationId = const Value.absent(),
              }) => NovelSessionNodesCompanion(
                id: id,
                novelSessionId: novelSessionId,
                locationId: locationId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int novelSessionId,
                required int locationId,
              }) => NovelSessionNodesCompanion.insert(
                id: id,
                novelSessionId: novelSessionId,
                locationId: locationId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NovelSessionNodesTable, NovelSessionNodeData>(
                    table,
                  ),
                  $$NovelSessionNodesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                novelSessionId = false,
                locationId = false,
                chatsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (chatsRefs) db.chats],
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
                        if (novelSessionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.novelSessionId,
                                    referencedTable:
                                        $$NovelSessionNodesTableReferences
                                            ._novelSessionIdTable(db),
                                    referencedColumn:
                                        $$NovelSessionNodesTableReferences
                                            ._novelSessionIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (locationId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.locationId,
                                    referencedTable:
                                        $$NovelSessionNodesTableReferences
                                            ._locationIdTable(db),
                                    referencedColumn:
                                        $$NovelSessionNodesTableReferences
                                            ._locationIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (chatsRefs)
                        await $_getPrefetchedDataByColumns<
                          NovelSessionNodeData,
                          $NovelSessionNodesTable,
                          ChatData,
                          $ChatsTable
                        >(
                          currentTable: table,
                          referencedTable: $$NovelSessionNodesTableReferences
                              ._chatsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NovelSessionNodesTableReferences(
                                db,
                                table,
                                p0,
                              ).chatsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'novel_session_node_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$NovelSessionNodesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NovelSessionNodesTable,
      NovelSessionNodeData,
      $$NovelSessionNodesTableFilterComposer,
      $$NovelSessionNodesTableOrderingComposer,
      $$NovelSessionNodesTableAnnotationComposer,
      $$NovelSessionNodesTableCreateCompanionBuilder,
      $$NovelSessionNodesTableUpdateCompanionBuilder,
      (NovelSessionNodeData, $$NovelSessionNodesTableReferences),
      NovelSessionNodeData,
      PrefetchHooks Function({
        bool novelSessionId,
        bool locationId,
        bool chatsRefs,
      })
    >;
typedef $$ChatsTableCreateCompanionBuilder =
    ChatsCompanion Function({
      Value<int> id,
      required String title,
      required DateTime createdAt,
      required int charId,
      Value<int?> userCardId,
      Value<String?> background,
      Value<String?> voice,
      Value<int?> novelSessionNodeId,
    });
typedef $$ChatsTableUpdateCompanionBuilder =
    ChatsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<DateTime> createdAt,
      Value<int> charId,
      Value<int?> userCardId,
      Value<String?> background,
      Value<String?> voice,
      Value<int?> novelSessionNodeId,
    });

final class $$ChatsTableReferences
    extends BaseReferences<_$AppDatabase, $ChatsTable, ChatData> {
  $$ChatsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CharsTable _charIdTable(_$AppDatabase db) =>
      db.chars.createAlias('chats__char_id__chars__id');

  $$CharsTableProcessedTableManager get charId {
    final $_column = $_itemColumn<int>('char_id')!;

    final manager = $$CharsTableTableManager(
      $_db,
      $_db.chars,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_charIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UserCardsTable _userCardIdTable(_$AppDatabase db) =>
      db.userCards.createAlias('chats__user_card_id__user_cards__id');

  $$UserCardsTableProcessedTableManager? get userCardId {
    final $_column = $_itemColumn<int>('user_card_id');
    if ($_column == null) return null;
    final manager = $$UserCardsTableTableManager(
      $_db,
      $_db.userCards,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userCardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $NovelSessionNodesTable _novelSessionNodeIdTable(_$AppDatabase db) =>
      db.novelSessionNodes.createAlias(
        'chats__novel_session_node_id__novel_session_nodes__id',
      );

  $$NovelSessionNodesTableProcessedTableManager? get novelSessionNodeId {
    final $_column = $_itemColumn<int>('novel_session_node_id');
    if ($_column == null) return null;
    final manager = $$NovelSessionNodesTableTableManager(
      $_db,
      $_db.novelSessionNodes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_novelSessionNodeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MessagesTable, List<MessageData>>
  _messagesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.messages,
    aliasName: 'chats__id__messages__chat_id',
  );

  $$MessagesTableProcessedTableManager get messagesRefs {
    final manager = $$MessagesTableTableManager(
      $_db,
      $_db.messages,
    ).filter((f) => f.chatId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_messagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SummariesTable, List<SummaryData>>
  _summariesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.summaries,
    aliasName: 'chats__id__summaries__chat_id',
  );

  $$SummariesTableProcessedTableManager get summariesRefs {
    final manager = $$SummariesTableTableManager(
      $_db,
      $_db.summaries,
    ).filter((f) => f.chatId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_summariesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChatsTableFilterComposer extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get voice => $composableBuilder(
    column: $table.voice,
    builder: (column) => ColumnFilters(column),
  );

  $$CharsTableFilterComposer get charId {
    final $$CharsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.charId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableFilterComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UserCardsTableFilterComposer get userCardId {
    final $$UserCardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userCardId,
      referencedTable: $db.userCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserCardsTableFilterComposer(
            $db: $db,
            $table: $db.userCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NovelSessionNodesTableFilterComposer get novelSessionNodeId {
    final $$NovelSessionNodesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelSessionNodeId,
      referencedTable: $db.novelSessionNodes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionNodesTableFilterComposer(
            $db: $db,
            $table: $db.novelSessionNodes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> messagesRefs(
    Expression<bool> Function($$MessagesTableFilterComposer f) f,
  ) {
    final $$MessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableFilterComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> summariesRefs(
    Expression<bool> Function($$SummariesTableFilterComposer f) f,
  ) {
    final $$SummariesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.summaries,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SummariesTableFilterComposer(
            $db: $db,
            $table: $db.summaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChatsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get voice => $composableBuilder(
    column: $table.voice,
    builder: (column) => ColumnOrderings(column),
  );

  $$CharsTableOrderingComposer get charId {
    final $$CharsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.charId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableOrderingComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UserCardsTableOrderingComposer get userCardId {
    final $$UserCardsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userCardId,
      referencedTable: $db.userCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserCardsTableOrderingComposer(
            $db: $db,
            $table: $db.userCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NovelSessionNodesTableOrderingComposer get novelSessionNodeId {
    final $$NovelSessionNodesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelSessionNodeId,
      referencedTable: $db.novelSessionNodes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelSessionNodesTableOrderingComposer(
            $db: $db,
            $table: $db.novelSessionNodes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => column,
  );

  GeneratedColumn<String> get voice =>
      $composableBuilder(column: $table.voice, builder: (column) => column);

  $$CharsTableAnnotationComposer get charId {
    final $$CharsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.charId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableAnnotationComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UserCardsTableAnnotationComposer get userCardId {
    final $$UserCardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userCardId,
      referencedTable: $db.userCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserCardsTableAnnotationComposer(
            $db: $db,
            $table: $db.userCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NovelSessionNodesTableAnnotationComposer get novelSessionNodeId {
    final $$NovelSessionNodesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.novelSessionNodeId,
          referencedTable: $db.novelSessionNodes,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NovelSessionNodesTableAnnotationComposer(
                $db: $db,
                $table: $db.novelSessionNodes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> messagesRefs<T extends Object>(
    Expression<T> Function($$MessagesTableAnnotationComposer a) f,
  ) {
    final $$MessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> summariesRefs<T extends Object>(
    Expression<T> Function($$SummariesTableAnnotationComposer a) f,
  ) {
    final $$SummariesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.summaries,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SummariesTableAnnotationComposer(
            $db: $db,
            $table: $db.summaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChatsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChatsTable,
          ChatData,
          $$ChatsTableFilterComposer,
          $$ChatsTableOrderingComposer,
          $$ChatsTableAnnotationComposer,
          $$ChatsTableCreateCompanionBuilder,
          $$ChatsTableUpdateCompanionBuilder,
          (ChatData, $$ChatsTableReferences),
          ChatData,
          PrefetchHooks Function({
            bool charId,
            bool userCardId,
            bool novelSessionNodeId,
            bool messagesRefs,
            bool summariesRefs,
          })
        > {
  $$ChatsTableTableManager(_$AppDatabase db, $ChatsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> charId = const Value.absent(),
                Value<int?> userCardId = const Value.absent(),
                Value<String?> background = const Value.absent(),
                Value<String?> voice = const Value.absent(),
                Value<int?> novelSessionNodeId = const Value.absent(),
              }) => ChatsCompanion(
                id: id,
                title: title,
                createdAt: createdAt,
                charId: charId,
                userCardId: userCardId,
                background: background,
                voice: voice,
                novelSessionNodeId: novelSessionNodeId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required DateTime createdAt,
                required int charId,
                Value<int?> userCardId = const Value.absent(),
                Value<String?> background = const Value.absent(),
                Value<String?> voice = const Value.absent(),
                Value<int?> novelSessionNodeId = const Value.absent(),
              }) => ChatsCompanion.insert(
                id: id,
                title: title,
                createdAt: createdAt,
                charId: charId,
                userCardId: userCardId,
                background: background,
                voice: voice,
                novelSessionNodeId: novelSessionNodeId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChatsTable, ChatData>(table),
                  $$ChatsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                charId = false,
                userCardId = false,
                novelSessionNodeId = false,
                messagesRefs = false,
                summariesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (messagesRefs) db.messages,
                    if (summariesRefs) db.summaries,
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
                        if (charId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.charId,
                                    referencedTable: $$ChatsTableReferences
                                        ._charIdTable(db),
                                    referencedColumn: $$ChatsTableReferences
                                        ._charIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (userCardId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.userCardId,
                                    referencedTable: $$ChatsTableReferences
                                        ._userCardIdTable(db),
                                    referencedColumn: $$ChatsTableReferences
                                        ._userCardIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (novelSessionNodeId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.novelSessionNodeId,
                                    referencedTable: $$ChatsTableReferences
                                        ._novelSessionNodeIdTable(db),
                                    referencedColumn: $$ChatsTableReferences
                                        ._novelSessionNodeIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (messagesRefs)
                        await $_getPrefetchedDataByColumns<
                          ChatData,
                          $ChatsTable,
                          MessageData,
                          $MessagesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChatsTableReferences
                              ._messagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChatsTableReferences(
                                db,
                                table,
                                p0,
                              ).messagesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'chat_id',
                          typedResults: items,
                        ),
                      if (summariesRefs)
                        await $_getPrefetchedDataByColumns<
                          ChatData,
                          $ChatsTable,
                          SummaryData,
                          $SummariesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChatsTableReferences
                              ._summariesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChatsTableReferences(
                                db,
                                table,
                                p0,
                              ).summariesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'chat_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ChatsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChatsTable,
      ChatData,
      $$ChatsTableFilterComposer,
      $$ChatsTableOrderingComposer,
      $$ChatsTableAnnotationComposer,
      $$ChatsTableCreateCompanionBuilder,
      $$ChatsTableUpdateCompanionBuilder,
      (ChatData, $$ChatsTableReferences),
      ChatData,
      PrefetchHooks Function({
        bool charId,
        bool userCardId,
        bool novelSessionNodeId,
        bool messagesRefs,
        bool summariesRefs,
      })
    >;
typedef $$MessagesTableCreateCompanionBuilder =
    MessagesCompanion Function({
      Value<int> id,
      required int chatId,
      required MessageRole role,
      required String content,
      required DateTime createdAt,
      Value<int?> parentId,
      Value<String?> imagePath,
      Value<String> modelName,
      Value<bool> isActive,
      Value<String?> extra,
    });
typedef $$MessagesTableUpdateCompanionBuilder =
    MessagesCompanion Function({
      Value<int> id,
      Value<int> chatId,
      Value<MessageRole> role,
      Value<String> content,
      Value<DateTime> createdAt,
      Value<int?> parentId,
      Value<String?> imagePath,
      Value<String> modelName,
      Value<bool> isActive,
      Value<String?> extra,
    });

final class $$MessagesTableReferences
    extends BaseReferences<_$AppDatabase, $MessagesTable, MessageData> {
  $$MessagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChatsTable _chatIdTable(_$AppDatabase db) =>
      db.chats.createAlias('messages__chat_id__chats__id');

  $$ChatsTableProcessedTableManager get chatId {
    final $_column = $_itemColumn<int>('chat_id')!;

    final manager = $$ChatsTableTableManager(
      $_db,
      $_db.chats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_chatIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MessagesTableFilterComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableFilterComposer({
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

  ColumnWithTypeConverterFilters<MessageRole, MessageRole, String> get role =>
      $composableBuilder(
        column: $table.role,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelName => $composableBuilder(
    column: $table.modelName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extra => $composableBuilder(
    column: $table.extra,
    builder: (column) => ColumnFilters(column),
  );

  $$ChatsTableFilterComposer get chatId {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableOrderingComposer({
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

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelName => $composableBuilder(
    column: $table.modelName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extra => $composableBuilder(
    column: $table.extra,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChatsTableOrderingComposer get chatId {
    final $$ChatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableOrderingComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MessageRole, String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<String> get modelName =>
      $composableBuilder(column: $table.modelName, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get extra =>
      $composableBuilder(column: $table.extra, builder: (column) => column);

  $$ChatsTableAnnotationComposer get chatId {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MessagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MessagesTable,
          MessageData,
          $$MessagesTableFilterComposer,
          $$MessagesTableOrderingComposer,
          $$MessagesTableAnnotationComposer,
          $$MessagesTableCreateCompanionBuilder,
          $$MessagesTableUpdateCompanionBuilder,
          (MessageData, $$MessagesTableReferences),
          MessageData,
          PrefetchHooks Function({bool chatId})
        > {
  $$MessagesTableTableManager(_$AppDatabase db, $MessagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> chatId = const Value.absent(),
                Value<MessageRole> role = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int?> parentId = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<String> modelName = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> extra = const Value.absent(),
              }) => MessagesCompanion(
                id: id,
                chatId: chatId,
                role: role,
                content: content,
                createdAt: createdAt,
                parentId: parentId,
                imagePath: imagePath,
                modelName: modelName,
                isActive: isActive,
                extra: extra,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int chatId,
                required MessageRole role,
                required String content,
                required DateTime createdAt,
                Value<int?> parentId = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<String> modelName = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> extra = const Value.absent(),
              }) => MessagesCompanion.insert(
                id: id,
                chatId: chatId,
                role: role,
                content: content,
                createdAt: createdAt,
                parentId: parentId,
                imagePath: imagePath,
                modelName: modelName,
                isActive: isActive,
                extra: extra,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MessagesTable, MessageData>(table),
                  $$MessagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({chatId = false}) {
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
                    if (chatId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.chatId,
                                referencedTable: $$MessagesTableReferences
                                    ._chatIdTable(db),
                                referencedColumn: $$MessagesTableReferences
                                    ._chatIdTable(db)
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

typedef $$MessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MessagesTable,
      MessageData,
      $$MessagesTableFilterComposer,
      $$MessagesTableOrderingComposer,
      $$MessagesTableAnnotationComposer,
      $$MessagesTableCreateCompanionBuilder,
      $$MessagesTableUpdateCompanionBuilder,
      (MessageData, $$MessagesTableReferences),
      MessageData,
      PrefetchHooks Function({bool chatId})
    >;
typedef $$SummariesTableCreateCompanionBuilder =
    SummariesCompanion Function({
      Value<int> id,
      required int chatId,
      Value<String> content,
      required int lastSummarizedMessageId,
      Value<DateTime> createdAt,
    });
typedef $$SummariesTableUpdateCompanionBuilder =
    SummariesCompanion Function({
      Value<int> id,
      Value<int> chatId,
      Value<String> content,
      Value<int> lastSummarizedMessageId,
      Value<DateTime> createdAt,
    });

final class $$SummariesTableReferences
    extends BaseReferences<_$AppDatabase, $SummariesTable, SummaryData> {
  $$SummariesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChatsTable _chatIdTable(_$AppDatabase db) =>
      db.chats.createAlias('summaries__chat_id__chats__id');

  $$ChatsTableProcessedTableManager get chatId {
    final $_column = $_itemColumn<int>('chat_id')!;

    final manager = $$ChatsTableTableManager(
      $_db,
      $_db.chats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_chatIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SummariesTableFilterComposer
    extends Composer<_$AppDatabase, $SummariesTable> {
  $$SummariesTableFilterComposer({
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

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSummarizedMessageId => $composableBuilder(
    column: $table.lastSummarizedMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ChatsTableFilterComposer get chatId {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SummariesTableOrderingComposer
    extends Composer<_$AppDatabase, $SummariesTable> {
  $$SummariesTableOrderingComposer({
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

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSummarizedMessageId => $composableBuilder(
    column: $table.lastSummarizedMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChatsTableOrderingComposer get chatId {
    final $$ChatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableOrderingComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SummariesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SummariesTable> {
  $$SummariesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<int> get lastSummarizedMessageId => $composableBuilder(
    column: $table.lastSummarizedMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ChatsTableAnnotationComposer get chatId {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SummariesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SummariesTable,
          SummaryData,
          $$SummariesTableFilterComposer,
          $$SummariesTableOrderingComposer,
          $$SummariesTableAnnotationComposer,
          $$SummariesTableCreateCompanionBuilder,
          $$SummariesTableUpdateCompanionBuilder,
          (SummaryData, $$SummariesTableReferences),
          SummaryData,
          PrefetchHooks Function({bool chatId})
        > {
  $$SummariesTableTableManager(_$AppDatabase db, $SummariesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SummariesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SummariesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SummariesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> chatId = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<int> lastSummarizedMessageId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SummariesCompanion(
                id: id,
                chatId: chatId,
                content: content,
                lastSummarizedMessageId: lastSummarizedMessageId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int chatId,
                Value<String> content = const Value.absent(),
                required int lastSummarizedMessageId,
                Value<DateTime> createdAt = const Value.absent(),
              }) => SummariesCompanion.insert(
                id: id,
                chatId: chatId,
                content: content,
                lastSummarizedMessageId: lastSummarizedMessageId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SummariesTable, SummaryData>(table),
                  $$SummariesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({chatId = false}) {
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
                    if (chatId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.chatId,
                                referencedTable: $$SummariesTableReferences
                                    ._chatIdTable(db),
                                referencedColumn: $$SummariesTableReferences
                                    ._chatIdTable(db)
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

typedef $$SummariesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SummariesTable,
      SummaryData,
      $$SummariesTableFilterComposer,
      $$SummariesTableOrderingComposer,
      $$SummariesTableAnnotationComposer,
      $$SummariesTableCreateCompanionBuilder,
      $$SummariesTableUpdateCompanionBuilder,
      (SummaryData, $$SummariesTableReferences),
      SummaryData,
      PrefetchHooks Function({bool chatId})
    >;
typedef $$ProvidersTableCreateCompanionBuilder =
    ProvidersCompanion Function({
      Value<int> id,
      required String name,
      required String url,
      Value<String> additionalArgs,
    });
typedef $$ProvidersTableUpdateCompanionBuilder =
    ProvidersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> url,
      Value<String> additionalArgs,
    });

final class $$ProvidersTableReferences
    extends BaseReferences<_$AppDatabase, $ProvidersTable, ProviderData> {
  $$ProvidersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SettingsTableTable, List<SettingsData>>
  _settingsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.settingsTable,
    aliasName: 'providers__id__settings_table__provider_id',
  );

  $$SettingsTableTableProcessedTableManager get settingsTableRefs {
    final manager = $$SettingsTableTableTableManager(
      $_db,
      $_db.settingsTable,
    ).filter((f) => f.providerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_settingsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ModelsTable, List<ModelData>> _modelsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.models,
    aliasName: 'providers__id__models__provider_id',
  );

  $$ModelsTableProcessedTableManager get modelsRefs {
    final manager = $$ModelsTableTableManager(
      $_db,
      $_db.models,
    ).filter((f) => f.providerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_modelsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProvidersTableFilterComposer
    extends Composer<_$AppDatabase, $ProvidersTable> {
  $$ProvidersTableFilterComposer({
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

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get additionalArgs => $composableBuilder(
    column: $table.additionalArgs,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> settingsTableRefs(
    Expression<bool> Function($$SettingsTableTableFilterComposer f) f,
  ) {
    final $$SettingsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.settingsTable,
      getReferencedColumn: (t) => t.providerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SettingsTableTableFilterComposer(
            $db: $db,
            $table: $db.settingsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> modelsRefs(
    Expression<bool> Function($$ModelsTableFilterComposer f) f,
  ) {
    final $$ModelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.models,
      getReferencedColumn: (t) => t.providerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModelsTableFilterComposer(
            $db: $db,
            $table: $db.models,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProvidersTableOrderingComposer
    extends Composer<_$AppDatabase, $ProvidersTable> {
  $$ProvidersTableOrderingComposer({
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

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get additionalArgs => $composableBuilder(
    column: $table.additionalArgs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProvidersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProvidersTable> {
  $$ProvidersTableAnnotationComposer({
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

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get additionalArgs => $composableBuilder(
    column: $table.additionalArgs,
    builder: (column) => column,
  );

  Expression<T> settingsTableRefs<T extends Object>(
    Expression<T> Function($$SettingsTableTableAnnotationComposer a) f,
  ) {
    final $$SettingsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.settingsTable,
      getReferencedColumn: (t) => t.providerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SettingsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.settingsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> modelsRefs<T extends Object>(
    Expression<T> Function($$ModelsTableAnnotationComposer a) f,
  ) {
    final $$ModelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.models,
      getReferencedColumn: (t) => t.providerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModelsTableAnnotationComposer(
            $db: $db,
            $table: $db.models,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProvidersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProvidersTable,
          ProviderData,
          $$ProvidersTableFilterComposer,
          $$ProvidersTableOrderingComposer,
          $$ProvidersTableAnnotationComposer,
          $$ProvidersTableCreateCompanionBuilder,
          $$ProvidersTableUpdateCompanionBuilder,
          (ProviderData, $$ProvidersTableReferences),
          ProviderData,
          PrefetchHooks Function({bool settingsTableRefs, bool modelsRefs})
        > {
  $$ProvidersTableTableManager(_$AppDatabase db, $ProvidersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProvidersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProvidersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProvidersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String> additionalArgs = const Value.absent(),
              }) => ProvidersCompanion(
                id: id,
                name: name,
                url: url,
                additionalArgs: additionalArgs,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String url,
                Value<String> additionalArgs = const Value.absent(),
              }) => ProvidersCompanion.insert(
                id: id,
                name: name,
                url: url,
                additionalArgs: additionalArgs,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProvidersTable, ProviderData>(table),
                  $$ProvidersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({settingsTableRefs = false, modelsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (settingsTableRefs) db.settingsTable,
                    if (modelsRefs) db.models,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (settingsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          ProviderData,
                          $ProvidersTable,
                          SettingsData,
                          $SettingsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProvidersTableReferences
                              ._settingsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProvidersTableReferences(
                                db,
                                table,
                                p0,
                              ).settingsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'provider_id',
                          typedResults: items,
                        ),
                      if (modelsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProviderData,
                          $ProvidersTable,
                          ModelData,
                          $ModelsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProvidersTableReferences
                              ._modelsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProvidersTableReferences(
                                db,
                                table,
                                p0,
                              ).modelsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'provider_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProvidersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProvidersTable,
      ProviderData,
      $$ProvidersTableFilterComposer,
      $$ProvidersTableOrderingComposer,
      $$ProvidersTableAnnotationComposer,
      $$ProvidersTableCreateCompanionBuilder,
      $$ProvidersTableUpdateCompanionBuilder,
      (ProviderData, $$ProvidersTableReferences),
      ProviderData,
      PrefetchHooks Function({bool settingsTableRefs, bool modelsRefs})
    >;
typedef $$SettingsTableTableCreateCompanionBuilder =
    SettingsTableCompanion Function({
      Value<int> id,
      required String modelName,
      required String visionModelName,
      required String embeddingModelName,
      Value<bool> embeddingEnabled,
      required String tokenizerPath,
      required int maxContextTokens,
      required double temperature,
      required double minP,
      required double topP,
      required double repeatPenalty,
      required String globalSystemPrompt,
      required String template,
      required int providerId,
    });
typedef $$SettingsTableTableUpdateCompanionBuilder =
    SettingsTableCompanion Function({
      Value<int> id,
      Value<String> modelName,
      Value<String> visionModelName,
      Value<String> embeddingModelName,
      Value<bool> embeddingEnabled,
      Value<String> tokenizerPath,
      Value<int> maxContextTokens,
      Value<double> temperature,
      Value<double> minP,
      Value<double> topP,
      Value<double> repeatPenalty,
      Value<String> globalSystemPrompt,
      Value<String> template,
      Value<int> providerId,
    });

final class $$SettingsTableTableReferences
    extends BaseReferences<_$AppDatabase, $SettingsTableTable, SettingsData> {
  $$SettingsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProvidersTable _providerIdTable(_$AppDatabase db) =>
      db.providers.createAlias('settings_table__provider_id__providers__id');

  $$ProvidersTableProcessedTableManager get providerId {
    final $_column = $_itemColumn<int>('provider_id')!;

    final manager = $$ProvidersTableTableManager(
      $_db,
      $_db.providers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_providerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableFilterComposer({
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

  ColumnFilters<String> get modelName => $composableBuilder(
    column: $table.modelName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get visionModelName => $composableBuilder(
    column: $table.visionModelName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get embeddingModelName => $composableBuilder(
    column: $table.embeddingModelName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get embeddingEnabled => $composableBuilder(
    column: $table.embeddingEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tokenizerPath => $composableBuilder(
    column: $table.tokenizerPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxContextTokens => $composableBuilder(
    column: $table.maxContextTokens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get minP => $composableBuilder(
    column: $table.minP,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get topP => $composableBuilder(
    column: $table.topP,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get repeatPenalty => $composableBuilder(
    column: $table.repeatPenalty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get globalSystemPrompt => $composableBuilder(
    column: $table.globalSystemPrompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get template => $composableBuilder(
    column: $table.template,
    builder: (column) => ColumnFilters(column),
  );

  $$ProvidersTableFilterComposer get providerId {
    final $$ProvidersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableFilterComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableOrderingComposer({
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

  ColumnOrderings<String> get modelName => $composableBuilder(
    column: $table.modelName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get visionModelName => $composableBuilder(
    column: $table.visionModelName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get embeddingModelName => $composableBuilder(
    column: $table.embeddingModelName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get embeddingEnabled => $composableBuilder(
    column: $table.embeddingEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tokenizerPath => $composableBuilder(
    column: $table.tokenizerPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxContextTokens => $composableBuilder(
    column: $table.maxContextTokens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get minP => $composableBuilder(
    column: $table.minP,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get topP => $composableBuilder(
    column: $table.topP,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get repeatPenalty => $composableBuilder(
    column: $table.repeatPenalty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get globalSystemPrompt => $composableBuilder(
    column: $table.globalSystemPrompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get template => $composableBuilder(
    column: $table.template,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProvidersTableOrderingComposer get providerId {
    final $$ProvidersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableOrderingComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get modelName =>
      $composableBuilder(column: $table.modelName, builder: (column) => column);

  GeneratedColumn<String> get visionModelName => $composableBuilder(
    column: $table.visionModelName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get embeddingModelName => $composableBuilder(
    column: $table.embeddingModelName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get embeddingEnabled => $composableBuilder(
    column: $table.embeddingEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tokenizerPath => $composableBuilder(
    column: $table.tokenizerPath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxContextTokens => $composableBuilder(
    column: $table.maxContextTokens,
    builder: (column) => column,
  );

  GeneratedColumn<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => column,
  );

  GeneratedColumn<double> get minP =>
      $composableBuilder(column: $table.minP, builder: (column) => column);

  GeneratedColumn<double> get topP =>
      $composableBuilder(column: $table.topP, builder: (column) => column);

  GeneratedColumn<double> get repeatPenalty => $composableBuilder(
    column: $table.repeatPenalty,
    builder: (column) => column,
  );

  GeneratedColumn<String> get globalSystemPrompt => $composableBuilder(
    column: $table.globalSystemPrompt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get template =>
      $composableBuilder(column: $table.template, builder: (column) => column);

  $$ProvidersTableAnnotationComposer get providerId {
    final $$ProvidersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableAnnotationComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTableTable,
          SettingsData,
          $$SettingsTableTableFilterComposer,
          $$SettingsTableTableOrderingComposer,
          $$SettingsTableTableAnnotationComposer,
          $$SettingsTableTableCreateCompanionBuilder,
          $$SettingsTableTableUpdateCompanionBuilder,
          (SettingsData, $$SettingsTableTableReferences),
          SettingsData,
          PrefetchHooks Function({bool providerId})
        > {
  $$SettingsTableTableTableManager(_$AppDatabase db, $SettingsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> modelName = const Value.absent(),
                Value<String> visionModelName = const Value.absent(),
                Value<String> embeddingModelName = const Value.absent(),
                Value<bool> embeddingEnabled = const Value.absent(),
                Value<String> tokenizerPath = const Value.absent(),
                Value<int> maxContextTokens = const Value.absent(),
                Value<double> temperature = const Value.absent(),
                Value<double> minP = const Value.absent(),
                Value<double> topP = const Value.absent(),
                Value<double> repeatPenalty = const Value.absent(),
                Value<String> globalSystemPrompt = const Value.absent(),
                Value<String> template = const Value.absent(),
                Value<int> providerId = const Value.absent(),
              }) => SettingsTableCompanion(
                id: id,
                modelName: modelName,
                visionModelName: visionModelName,
                embeddingModelName: embeddingModelName,
                embeddingEnabled: embeddingEnabled,
                tokenizerPath: tokenizerPath,
                maxContextTokens: maxContextTokens,
                temperature: temperature,
                minP: minP,
                topP: topP,
                repeatPenalty: repeatPenalty,
                globalSystemPrompt: globalSystemPrompt,
                template: template,
                providerId: providerId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String modelName,
                required String visionModelName,
                required String embeddingModelName,
                Value<bool> embeddingEnabled = const Value.absent(),
                required String tokenizerPath,
                required int maxContextTokens,
                required double temperature,
                required double minP,
                required double topP,
                required double repeatPenalty,
                required String globalSystemPrompt,
                required String template,
                required int providerId,
              }) => SettingsTableCompanion.insert(
                id: id,
                modelName: modelName,
                visionModelName: visionModelName,
                embeddingModelName: embeddingModelName,
                embeddingEnabled: embeddingEnabled,
                tokenizerPath: tokenizerPath,
                maxContextTokens: maxContextTokens,
                temperature: temperature,
                minP: minP,
                topP: topP,
                repeatPenalty: repeatPenalty,
                globalSystemPrompt: globalSystemPrompt,
                template: template,
                providerId: providerId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTableTable, SettingsData>(table),
                  $$SettingsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({providerId = false}) {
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
                    if (providerId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.providerId,
                                referencedTable: $$SettingsTableTableReferences
                                    ._providerIdTable(db),
                                referencedColumn: $$SettingsTableTableReferences
                                    ._providerIdTable(db)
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

typedef $$SettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTableTable,
      SettingsData,
      $$SettingsTableTableFilterComposer,
      $$SettingsTableTableOrderingComposer,
      $$SettingsTableTableAnnotationComposer,
      $$SettingsTableTableCreateCompanionBuilder,
      $$SettingsTableTableUpdateCompanionBuilder,
      (SettingsData, $$SettingsTableTableReferences),
      SettingsData,
      PrefetchHooks Function({bool providerId})
    >;
typedef $$ModelsTableCreateCompanionBuilder =
    ModelsCompanion Function({
      required ModelType type,
      required String name,
      Value<int?> providerId,
      Value<bool> handInputName,
      Value<int> rowid,
    });
typedef $$ModelsTableUpdateCompanionBuilder =
    ModelsCompanion Function({
      Value<ModelType> type,
      Value<String> name,
      Value<int?> providerId,
      Value<bool> handInputName,
      Value<int> rowid,
    });

final class $$ModelsTableReferences
    extends BaseReferences<_$AppDatabase, $ModelsTable, ModelData> {
  $$ModelsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProvidersTable _providerIdTable(_$AppDatabase db) =>
      db.providers.createAlias('models__provider_id__providers__id');

  $$ProvidersTableProcessedTableManager? get providerId {
    final $_column = $_itemColumn<int>('provider_id');
    if ($_column == null) return null;
    final manager = $$ProvidersTableTableManager(
      $_db,
      $_db.providers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_providerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ModelsTableFilterComposer
    extends Composer<_$AppDatabase, $ModelsTable> {
  $$ModelsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<ModelType, ModelType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get handInputName => $composableBuilder(
    column: $table.handInputName,
    builder: (column) => ColumnFilters(column),
  );

  $$ProvidersTableFilterComposer get providerId {
    final $$ProvidersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableFilterComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ModelsTableOrderingComposer
    extends Composer<_$AppDatabase, $ModelsTable> {
  $$ModelsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get handInputName => $composableBuilder(
    column: $table.handInputName,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProvidersTableOrderingComposer get providerId {
    final $$ProvidersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableOrderingComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ModelsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ModelsTable> {
  $$ModelsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<ModelType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get handInputName => $composableBuilder(
    column: $table.handInputName,
    builder: (column) => column,
  );

  $$ProvidersTableAnnotationComposer get providerId {
    final $$ProvidersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableAnnotationComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ModelsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ModelsTable,
          ModelData,
          $$ModelsTableFilterComposer,
          $$ModelsTableOrderingComposer,
          $$ModelsTableAnnotationComposer,
          $$ModelsTableCreateCompanionBuilder,
          $$ModelsTableUpdateCompanionBuilder,
          (ModelData, $$ModelsTableReferences),
          ModelData,
          PrefetchHooks Function({bool providerId})
        > {
  $$ModelsTableTableManager(_$AppDatabase db, $ModelsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ModelsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ModelsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ModelsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<ModelType> type = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> providerId = const Value.absent(),
                Value<bool> handInputName = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ModelsCompanion(
                type: type,
                name: name,
                providerId: providerId,
                handInputName: handInputName,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required ModelType type,
                required String name,
                Value<int?> providerId = const Value.absent(),
                Value<bool> handInputName = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ModelsCompanion.insert(
                type: type,
                name: name,
                providerId: providerId,
                handInputName: handInputName,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ModelsTable, ModelData>(table),
                  $$ModelsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({providerId = false}) {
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
                    if (providerId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.providerId,
                                referencedTable: $$ModelsTableReferences
                                    ._providerIdTable(db),
                                referencedColumn: $$ModelsTableReferences
                                    ._providerIdTable(db)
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

typedef $$ModelsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ModelsTable,
      ModelData,
      $$ModelsTableFilterComposer,
      $$ModelsTableOrderingComposer,
      $$ModelsTableAnnotationComposer,
      $$ModelsTableCreateCompanionBuilder,
      $$ModelsTableUpdateCompanionBuilder,
      (ModelData, $$ModelsTableReferences),
      ModelData,
      PrefetchHooks Function({bool providerId})
    >;
typedef $$StatisticsTableCreateCompanionBuilder =
    StatisticsCompanion Function({
      required StatEventType eventType,
      required String payload,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$StatisticsTableUpdateCompanionBuilder =
    StatisticsCompanion Function({
      Value<StatEventType> eventType,
      Value<String> payload,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$StatisticsTableFilterComposer
    extends Composer<_$AppDatabase, $StatisticsTable> {
  $$StatisticsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<StatEventType, StatEventType, String>
  get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StatisticsTableOrderingComposer
    extends Composer<_$AppDatabase, $StatisticsTable> {
  $$StatisticsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StatisticsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StatisticsTable> {
  $$StatisticsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<StatEventType, String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$StatisticsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StatisticsTable,
          StatisticsData,
          $$StatisticsTableFilterComposer,
          $$StatisticsTableOrderingComposer,
          $$StatisticsTableAnnotationComposer,
          $$StatisticsTableCreateCompanionBuilder,
          $$StatisticsTableUpdateCompanionBuilder,
          (
            StatisticsData,
            BaseReferences<_$AppDatabase, $StatisticsTable, StatisticsData>,
          ),
          StatisticsData,
          PrefetchHooks Function()
        > {
  $$StatisticsTableTableManager(_$AppDatabase db, $StatisticsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StatisticsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StatisticsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StatisticsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<StatEventType> eventType = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StatisticsCompanion(
                eventType: eventType,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required StatEventType eventType,
                required String payload,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StatisticsCompanion.insert(
                eventType: eventType,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StatisticsTable, StatisticsData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StatisticsTable,
                    StatisticsData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StatisticsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StatisticsTable,
      StatisticsData,
      $$StatisticsTableFilterComposer,
      $$StatisticsTableOrderingComposer,
      $$StatisticsTableAnnotationComposer,
      $$StatisticsTableCreateCompanionBuilder,
      $$StatisticsTableUpdateCompanionBuilder,
      (
        StatisticsData,
        BaseReferences<_$AppDatabase, $StatisticsTable, StatisticsData>,
      ),
      StatisticsData,
      PrefetchHooks Function()
    >;
typedef $$NovelLorebooksTableCreateCompanionBuilder =
    NovelLorebooksCompanion Function({
      required int novelId,
      required int lorebookId,
      Value<int> rowid,
    });
typedef $$NovelLorebooksTableUpdateCompanionBuilder =
    NovelLorebooksCompanion Function({
      Value<int> novelId,
      Value<int> lorebookId,
      Value<int> rowid,
    });

final class $$NovelLorebooksTableReferences
    extends BaseReferences<_$AppDatabase, $NovelLorebooksTable, NovelLorebook> {
  $$NovelLorebooksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $NovelsTable _novelIdTable(_$AppDatabase db) =>
      db.novels.createAlias('novel_lorebooks__novel_id__novels__id');

  $$NovelsTableProcessedTableManager get novelId {
    final $_column = $_itemColumn<int>('novel_id')!;

    final manager = $$NovelsTableTableManager(
      $_db,
      $_db.novels,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_novelIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LorebooksTable _lorebookIdTable(_$AppDatabase db) =>
      db.lorebooks.createAlias('novel_lorebooks__lorebook_id__lorebooks__id');

  $$LorebooksTableProcessedTableManager get lorebookId {
    final $_column = $_itemColumn<int>('lorebook_id')!;

    final manager = $$LorebooksTableTableManager(
      $_db,
      $_db.lorebooks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lorebookIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$NovelLorebooksTableFilterComposer
    extends Composer<_$AppDatabase, $NovelLorebooksTable> {
  $$NovelLorebooksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$NovelsTableFilterComposer get novelId {
    final $$NovelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelId,
      referencedTable: $db.novels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelsTableFilterComposer(
            $db: $db,
            $table: $db.novels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LorebooksTableFilterComposer get lorebookId {
    final $$LorebooksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lorebookId,
      referencedTable: $db.lorebooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LorebooksTableFilterComposer(
            $db: $db,
            $table: $db.lorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NovelLorebooksTableOrderingComposer
    extends Composer<_$AppDatabase, $NovelLorebooksTable> {
  $$NovelLorebooksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$NovelsTableOrderingComposer get novelId {
    final $$NovelsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelId,
      referencedTable: $db.novels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelsTableOrderingComposer(
            $db: $db,
            $table: $db.novels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LorebooksTableOrderingComposer get lorebookId {
    final $$LorebooksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lorebookId,
      referencedTable: $db.lorebooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LorebooksTableOrderingComposer(
            $db: $db,
            $table: $db.lorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NovelLorebooksTableAnnotationComposer
    extends Composer<_$AppDatabase, $NovelLorebooksTable> {
  $$NovelLorebooksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$NovelsTableAnnotationComposer get novelId {
    final $$NovelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.novelId,
      referencedTable: $db.novels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NovelsTableAnnotationComposer(
            $db: $db,
            $table: $db.novels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LorebooksTableAnnotationComposer get lorebookId {
    final $$LorebooksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lorebookId,
      referencedTable: $db.lorebooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LorebooksTableAnnotationComposer(
            $db: $db,
            $table: $db.lorebooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NovelLorebooksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NovelLorebooksTable,
          NovelLorebook,
          $$NovelLorebooksTableFilterComposer,
          $$NovelLorebooksTableOrderingComposer,
          $$NovelLorebooksTableAnnotationComposer,
          $$NovelLorebooksTableCreateCompanionBuilder,
          $$NovelLorebooksTableUpdateCompanionBuilder,
          (NovelLorebook, $$NovelLorebooksTableReferences),
          NovelLorebook,
          PrefetchHooks Function({bool novelId, bool lorebookId})
        > {
  $$NovelLorebooksTableTableManager(
    _$AppDatabase db,
    $NovelLorebooksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NovelLorebooksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NovelLorebooksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NovelLorebooksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> novelId = const Value.absent(),
                Value<int> lorebookId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NovelLorebooksCompanion(
                novelId: novelId,
                lorebookId: lorebookId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int novelId,
                required int lorebookId,
                Value<int> rowid = const Value.absent(),
              }) => NovelLorebooksCompanion.insert(
                novelId: novelId,
                lorebookId: lorebookId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NovelLorebooksTable, NovelLorebook>(table),
                  $$NovelLorebooksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({novelId = false, lorebookId = false}) {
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
                    if (novelId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.novelId,
                                referencedTable: $$NovelLorebooksTableReferences
                                    ._novelIdTable(db),
                                referencedColumn:
                                    $$NovelLorebooksTableReferences
                                        ._novelIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (lorebookId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.lorebookId,
                                referencedTable: $$NovelLorebooksTableReferences
                                    ._lorebookIdTable(db),
                                referencedColumn:
                                    $$NovelLorebooksTableReferences
                                        ._lorebookIdTable(db)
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

typedef $$NovelLorebooksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NovelLorebooksTable,
      NovelLorebook,
      $$NovelLorebooksTableFilterComposer,
      $$NovelLorebooksTableOrderingComposer,
      $$NovelLorebooksTableAnnotationComposer,
      $$NovelLorebooksTableCreateCompanionBuilder,
      $$NovelLorebooksTableUpdateCompanionBuilder,
      (NovelLorebook, $$NovelLorebooksTableReferences),
      NovelLorebook,
      PrefetchHooks Function({bool novelId, bool lorebookId})
    >;
typedef $$CharMediasTableCreateCompanionBuilder =
    CharMediasCompanion Function({
      Value<int> id,
      required int charId,
      required MediaType type,
      required String name,
      required String path,
    });
typedef $$CharMediasTableUpdateCompanionBuilder =
    CharMediasCompanion Function({
      Value<int> id,
      Value<int> charId,
      Value<MediaType> type,
      Value<String> name,
      Value<String> path,
    });

final class $$CharMediasTableReferences
    extends BaseReferences<_$AppDatabase, $CharMediasTable, CharMediaData> {
  $$CharMediasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CharsTable _charIdTable(_$AppDatabase db) =>
      db.chars.createAlias('char_medias__char_id__chars__id');

  $$CharsTableProcessedTableManager get charId {
    final $_column = $_itemColumn<int>('char_id')!;

    final manager = $$CharsTableTableManager(
      $_db,
      $_db.chars,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_charIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CharMediasTableFilterComposer
    extends Composer<_$AppDatabase, $CharMediasTable> {
  $$CharMediasTableFilterComposer({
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

  ColumnWithTypeConverterFilters<MediaType, MediaType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  $$CharsTableFilterComposer get charId {
    final $$CharsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.charId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableFilterComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharMediasTableOrderingComposer
    extends Composer<_$AppDatabase, $CharMediasTable> {
  $$CharMediasTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  $$CharsTableOrderingComposer get charId {
    final $$CharsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.charId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableOrderingComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharMediasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharMediasTable> {
  $$CharMediasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MediaType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  $$CharsTableAnnotationComposer get charId {
    final $$CharsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.charId,
      referencedTable: $db.chars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharsTableAnnotationComposer(
            $db: $db,
            $table: $db.chars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharMediasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharMediasTable,
          CharMediaData,
          $$CharMediasTableFilterComposer,
          $$CharMediasTableOrderingComposer,
          $$CharMediasTableAnnotationComposer,
          $$CharMediasTableCreateCompanionBuilder,
          $$CharMediasTableUpdateCompanionBuilder,
          (CharMediaData, $$CharMediasTableReferences),
          CharMediaData,
          PrefetchHooks Function({bool charId})
        > {
  $$CharMediasTableTableManager(_$AppDatabase db, $CharMediasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharMediasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharMediasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharMediasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> charId = const Value.absent(),
                Value<MediaType> type = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> path = const Value.absent(),
              }) => CharMediasCompanion(
                id: id,
                charId: charId,
                type: type,
                name: name,
                path: path,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int charId,
                required MediaType type,
                required String name,
                required String path,
              }) => CharMediasCompanion.insert(
                id: id,
                charId: charId,
                type: type,
                name: name,
                path: path,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CharMediasTable, CharMediaData>(table),
                  $$CharMediasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({charId = false}) {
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
                    if (charId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.charId,
                                referencedTable: $$CharMediasTableReferences
                                    ._charIdTable(db),
                                referencedColumn: $$CharMediasTableReferences
                                    ._charIdTable(db)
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

typedef $$CharMediasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharMediasTable,
      CharMediaData,
      $$CharMediasTableFilterComposer,
      $$CharMediasTableOrderingComposer,
      $$CharMediasTableAnnotationComposer,
      $$CharMediasTableCreateCompanionBuilder,
      $$CharMediasTableUpdateCompanionBuilder,
      (CharMediaData, $$CharMediasTableReferences),
      CharMediaData,
      PrefetchHooks Function({bool charId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CharsTableTableManager get chars =>
      $$CharsTableTableManager(_db, _db.chars);
  $$LorebooksTableTableManager get lorebooks =>
      $$LorebooksTableTableManager(_db, _db.lorebooks);
  $$CharLorebooksTableTableManager get charLorebooks =>
      $$CharLorebooksTableTableManager(_db, _db.charLorebooks);
  $$LoreEntriesTableTableManager get loreEntries =>
      $$LoreEntriesTableTableManager(_db, _db.loreEntries);
  $$UserCardsTableTableManager get userCards =>
      $$UserCardsTableTableManager(_db, _db.userCards);
  $$NovelsTableTableManager get novels =>
      $$NovelsTableTableManager(_db, _db.novels);
  $$NovelLocationsTableTableManager get novelLocations =>
      $$NovelLocationsTableTableManager(_db, _db.novelLocations);
  $$NovelSessionsTableTableManager get novelSessions =>
      $$NovelSessionsTableTableManager(_db, _db.novelSessions);
  $$NovelSessionNodesTableTableManager get novelSessionNodes =>
      $$NovelSessionNodesTableTableManager(_db, _db.novelSessionNodes);
  $$ChatsTableTableManager get chats =>
      $$ChatsTableTableManager(_db, _db.chats);
  $$MessagesTableTableManager get messages =>
      $$MessagesTableTableManager(_db, _db.messages);
  $$SummariesTableTableManager get summaries =>
      $$SummariesTableTableManager(_db, _db.summaries);
  $$ProvidersTableTableManager get providers =>
      $$ProvidersTableTableManager(_db, _db.providers);
  $$SettingsTableTableTableManager get settingsTable =>
      $$SettingsTableTableTableManager(_db, _db.settingsTable);
  $$ModelsTableTableManager get models =>
      $$ModelsTableTableManager(_db, _db.models);
  $$StatisticsTableTableManager get statistics =>
      $$StatisticsTableTableManager(_db, _db.statistics);
  $$NovelLorebooksTableTableManager get novelLorebooks =>
      $$NovelLorebooksTableTableManager(_db, _db.novelLorebooks);
  $$CharMediasTableTableManager get charMedias =>
      $$CharMediasTableTableManager(_db, _db.charMedias);
}
