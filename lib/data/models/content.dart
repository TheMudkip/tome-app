import 'package:equatable/equatable.dart';

// SRD Race model
class Race extends Equatable {
  final String id;
  final String name;
  final String? description;
  final int abilityScoreIncrease; // Map to specific abilities
  final Map<String, int> abilityBonuses;
  final int baseSpeed;
  final int? flySpeed;
  final List<String> sizeCategories; // Small, Medium, Large
  final List<String> languages;
  final List<String> traitIds;
  final Map<String, dynamic> otherTraits; // darkvision, resistances, etc.
  
  const Race({
    required this.id,
    required this.name,
    this.description,
    this.abilityScoreIncrease = 0,
    this.abilityBonuses = const {},
    this.baseSpeed = 30,
    this.flySpeed,
    this.sizeCategories = const ['Medium'],
    this.languages = const ['Common'],
    this.traitIds = const [],
    this.otherTraits = const {},
  });
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'abilityScoreIncrease': abilityScoreIncrease,
    'abilityBonuses': abilityBonuses,
    'baseSpeed': baseSpeed,
    'flySpeed': flySpeed,
    'sizeCategories': sizeCategories,
    'languages': languages,
    'traitIds': traitIds,
    'otherTraits': otherTraits,
  };
  
  factory Race.fromJson(Map<String, dynamic> json) => Race(
    id: json['id'] as String,
    name: json['name'] as String,
    description: json['description'] as String?,
    abilityScoreIncrease: json['abilityScoreIncrease'] as int? ?? 0,
    abilityBonuses: (json['abilityBonuses'] as Map<String, dynamic>?)?.cast<String, int>() ?? {},
    baseSpeed: json['baseSpeed'] as int? ?? 30,
    flySpeed: json['flySpeed'] as int?,
    sizeCategories: (json['sizeCategories'] as List<dynamic>?)?.cast<String>() ?? ['Medium'],
    languages: (json['languages'] as List<dynamic>?)?.cast<String>() ?? ['Common'],
    traitIds: (json['traitIds'] as List<dynamic>?)?.cast<String>() ?? [],
    otherTraits: (json['otherTraits'] as Map<String, dynamic>?) ?? {},
  );
  
  @override
  List<Object?> get props => [id, name];
}

// SRD Class model
class DndClass extends Equatable {
  final String id;
  final String name;
  final String? description;
  final String hitDice; // d6, d8, d10, d12
  final int baseHealthAtLevel1;
  final int healthPerLevel;
  final Map<String, int> primaryAbility; // {STR: 1, DEX: 0, etc.}
  final Map<String, int> savingThrows; // {STR: 1, CON: 2, etc.}
  final List<String> armorProficiencies;
  final List<String> weaponProficiencies;
  final List<String> toolProficiencies;
  final List<String> skillProficiencies;
  final int numSkillProficiencies;
  final Map<int, List<String>> featuresByLevel; // Level -> feature IDs
  final Map<int, List<int>> spellSlotsByLevel; // For spellcasters
  
  const DndClass({
    required this.id,
    required this.name,
    this.description,
    required this.hitDice,
    required this.baseHealthAtLevel1,
    required this.healthPerLevel,
    this.primaryAbility = const {},
    this.savingThrows = const {},
    this.armorProficiencies = const [],
    this.weaponProficiencies = const [],
    this.toolProficiencies = const [],
    this.skillProficiencies = const [],
    this.numSkillProficiencies = 2,
    this.featuresByLevel = const {},
    this.spellSlotsByLevel = const {},
  });
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'hitDice': hitDice,
    'baseHealthAtLevel1': baseHealthAtLevel1,
    'healthPerLevel': healthPerLevel,
    'primaryAbility': primaryAbility,
    'savingThrows': savingThrows,
    'armorProficiencies': armorProficiencies,
    'weaponProficiencies': weaponProficiencies,
    'toolProficiencies': toolProficiencies,
    'skillProficiencies': skillProficiencies,
    'numSkillProficiencies': numSkillProficiencies,
    'featuresByLevel': featuresByLevel,
    'spellSlotsByLevel': spellSlotsByLevel,
  };
  
  factory DndClass.fromJson(Map<String, dynamic> json) => DndClass(
    id: json['id'] as String,
    name: json['name'] as String,
    description: json['description'] as String?,
    hitDice: json['hitDice'] as String,
    baseHealthAtLevel1: json['baseHealthAtLevel1'] as int,
    healthPerLevel: json['healthPerLevel'] as int,
    primaryAbility: (json['primaryAbility'] as Map<String, dynamic>?)?.cast<String, int>() ?? {},
    savingThrows: (json['savingThrows'] as Map<String, dynamic>?)?.cast<String, int>() ?? {},
    armorProficiencies: (json['armorProficiencies'] as List<dynamic>?)?.cast<String>() ?? [],
    weaponProficiencies: (json['weaponProficiencies'] as List<dynamic>?)?.cast<String>() ?? [],
    toolProficiencies: (json['toolProficiencies'] as List<dynamic>?)?.cast<String>() ?? [],
    skillProficiencies: (json['skillProficiencies'] as List<dynamic>?)?.cast<String>() ?? [],
    numSkillProficiencies: json['numSkillProficiencies'] as int? ?? 2,
    featuresByLevel: (json['featuresByLevel'] as Map<String, dynamic>?)?.map(
      (k, v) => MapEntry(int.parse(k), (v as List<dynamic>).cast<String>())
    ) ?? {},
    spellSlotsByLevel: (json['spellSlotsByLevel'] as Map<String, dynamic>?)?.map(
      (k, v) => MapEntry(int.parse(k), (v as List<dynamic>).cast<int>())
    ) ?? {},
  );
  
  @override
  List<Object?> get props => [id, name];
}

// Background model
class Background extends Equatable {
  final String id;
  final String name;
  final String? description;
  final List<String> skillProficiencies;
  final List<String> toolProficiencies;
  final List<String> languages;
  final List<String> featureIds;
  final String? personalityTraitOption;
  final String? idealOption;
  final String? bondOption;
  final String? flawOption;
  
  const Background({
    required this.id,
    required this.name,
    this.description,
    this.skillProficiencies = const [],
    this.toolProficiencies = const [],
    this.languages = const [],
    this.featureIds = const [],
    this.personalityTraitOption,
    this.idealOption,
    this.bondOption,
    this.flawOption,
  });
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'skillProficiencies': skillProficiencies,
    'toolProficiencies': toolProficiencies,
    'languages': languages,
    'featureIds': featureIds,
    'personalityTraitOption': personalityTraitOption,
    'idealOption': idealOption,
    'bondOption': bondOption,
    'flawOption': flawOption,
  };
  
  factory Background.fromJson(Map<String, dynamic> json) => Background(
    id: json['id'] as String,
    name: json['name'] as String,
    description: json['description'] as String?,
    skillProficiencies: (json['skillProficiencies'] as List<dynamic>?)?.cast<String>() ?? [],
    toolProficiencies: (json['toolProficiencies'] as List<dynamic>?)?.cast<String>() ?? [],
    languages: (json['languages'] as List<dynamic>?)?.cast<String>() ?? [],
    featureIds: (json['featureIds'] as List<dynamic>?)?.cast<String>() ?? [],
    personalityTraitOption: json['personalityTraitOption'] as String?,
    idealOption: json['idealOption'] as String?,
    bondOption: json['bondOption'] as String?,
    flawOption: json['flawOption'] as String?,
  );
  
  @override
  List<Object?> get props => [id, name];
}
