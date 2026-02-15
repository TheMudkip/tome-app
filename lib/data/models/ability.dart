import 'package:equatable/equatable.dart';

// Core Ability Score model
class AbilityScore extends Equatable {
  final String name; // Strength, Dexterity, etc.
  final int baseValue;
  
  const AbilityScore({
    required this.name,
    required this.baseValue,
  });
  
  int get modifier => ((baseValue - 10) / 2).floor();
  int get score => baseValue;
  
  AbilityScore copyWith({int? baseValue}) {
    return AbilityScore(
      name: name,
      baseValue: baseValue ?? this.baseValue,
    );
  }
  
  Map<String, dynamic> toJson() => {
    'name': name,
    'baseValue': baseValue,
  };
  
  factory AbilityScore.fromJson(Map<String, dynamic> json) => AbilityScore(
    name: json['name'] as String,
    baseValue: json['baseValue'] as int,
  );
  
  @override
  List<Object?> get props => [name, baseValue];
}

// Proficiency entry (skills, saves, weapons, etc.)
class Proficiency extends Equatable {
  final String id;
  final String name;
  final String category; // 'skill', 'saving_throw', 'weapon', 'armor', 'tool', 'language'
  final String? type; // Specific type (e.g., 'simple', 'martial' for weapons)
  final int proficiencyLevel; // 0=none, 1=half, 2=proficient, 3=expertise
  
  const Proficiency({
    required this.id,
    required this.name,
    required this.category,
    this.type,
    this.proficiencyLevel = 0,
  });
  
  bool get isProficient => proficiencyLevel >= 2;
  bool get hasExpertise => proficiencyLevel == 3;
  
  Proficiency copyWith({int? proficiencyLevel}) {
    return Proficiency(
      id: id,
      name: name,
      category: category,
      type: type,
      proficiencyLevel: proficiencyLevel ?? this.proficiencyLevel,
    );
  }
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'type': type,
    'proficiencyLevel': proficiencyLevel,
  };
  
  factory Proficiency.fromJson(Map<String, dynamic> json) => Proficiency(
    id: json['id'] as String,
    name: json['name'] as String,
    category: json['category'] as String,
    type: json['type'] as String?,
    proficiencyLevel: json['proficiencyLevel'] as int? ?? 0,
  );
  
  @override
  List<Object?> get props => [id, name, category, type, proficiencyLevel];
}

// Feature/Ability model (class features, racial traits, feats)
class Feature extends Equatable {
  final String id;
  final String name;
  final String sourceId; // Class, Race, or custom ID
  final String sourceType; // 'class', 'race', 'background', 'feat', 'custom'
  final String? description;
  final int level;
  final List<String> prerequisiteIds; // Other features required
  final Map<String, dynamic> modifiers; // General modifiers (speed, AC, etc.)
  final List<FeatureOption> options; // Choices user needs to make
  
  const Feature({
    required this.id,
    required this.name,
    required this.sourceId,
    required this.sourceType,
    this.description,
    this.level = 1,
    this.prerequisiteIds = const [],
    this.modifiers = const {},
    this.options = const [],
  });
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'sourceId': sourceId,
    'sourceType': sourceType,
    'description': description,
    'level': level,
    'prerequisiteIds': prerequisiteIds,
    'modifiers': modifiers,
    'options': options.map((o) => o.toJson()).toList(),
  };
  
  factory Feature.fromJson(Map<String, dynamic> json) => Feature(
    id: json['id'] as String,
    name: json['name'] as String,
    sourceId: json['sourceId'] as String,
    sourceType: json['sourceType'] as String,
    description: json['description'] as String?,
    level: json['level'] as int? ?? 1,
    prerequisiteIds: (json['prerequisiteIds'] as List<dynamic>?)?.cast<String>() ?? [],
    modifiers: (json['modifiers'] as Map<String, dynamic>?) ?? {},
    options: (json['options'] as List<dynamic>?)
        ?.map((o) => FeatureOption.fromJson(o as Map<String, dynamic>))
        .toList() ?? [],
  );
  
  @override
  List<Object?> get props => [id, name, sourceId, sourceType, level];
}

// Feature option (user must choose one)
class FeatureOption extends Equatable {
  final String id;
  final String name;
  final String? description;
  final List<String> choices; // List of feature IDs user can choose
  
  const FeatureOption({
    required this.id,
    required this.name,
    this.description,
    required this.choices,
  });
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'choices': choices,
  };
  
  factory FeatureOption.fromJson(Map<String, dynamic> json) => FeatureOption(
    id: json['id'] as String,
    name: json['name'] as String,
    description: json['description'] as String?,
    choices: (json['choices'] as List<dynamic>).cast<String>(),
  );
  
  @override
  List<Object?> get props => [id, name, choices];
}
