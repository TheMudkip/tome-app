import 'package:equatable/equatable.dart';
import 'ability.dart';

// Character model - the central data structure
class Character extends Equatable {
  final String id;
  final String name;
  final int level;
  final String? raceId;
  final String? classId;
  final String? backgroundId;
  final String? alignmentId;
  
  // Core stats
  final Map<String, int> abilityScores; // STR, DEX, CON, INT, WIS, CHA
  final int proficiencyBonus;
  final int hitPointMaximum;
  final int currentHitPoints;
  final int temporaryHitPoints;
  final int hitDiceTotal;
  final String hitDiceType; // e.g., "d10"
  
  // Speed & AC
  final int baseArmorClass;
  final int initiative; // Usually just DEX modifier
  final int baseSpeed; // in feet
  final int? flySpeed;
  final int? swimSpeed;
  final int? climbSpeed;
  
  // Proficiencies
  final List<Proficiency> savingThrowProficiencies;
  final List<Proficiency> skillProficiencies;
  final List<Proficiency> weaponProficiencies;
  final List<Proficiency> armorProficiencies;
  final List<Proficiency> toolProficiencies;
  final List<String> languageProficiencies;
  
  // Features & Traits
  final List<String> featureIds; // IDs of features this character has
  final List<String> activeFeatureIds; // IDs of selected features from choices
  
  // Equipment
  final List<CharacterItem> inventory;
  final List<CharacterItem> equippedItems;
  final int copperPiece;
  final int silverPiece;
  final int electrumPiece;
  final int goldPiece;
  final int platinumPiece;
  
  // Spellcasting
  final String? spellcastingAbility; // INT, WIS, or CHA
  final int spellSaveDC;
  final int spellAttackBonus;
  final List<String> knownSpells; // Spell IDs
  final Map<String, int> spellSlots; // Level -> count
  
  // Death saves
  final int deathSaveSuccesses;
  final int deathSaveFailures;
  
  // Notes
  final String? personalityTraits;
  final String? ideals;
  final String? bonds;
  final String? flaws;
  final String? backstory;
  final String? notes;
  
  // Metadata
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPublic; // For sharing
  final String? ownerId;
  
  const Character({
    required this.id,
    required this.name,
    this.level = 1,
    this.raceId,
    this.classId,
    this.backgroundId,
    this.alignmentId,
    this.abilityScores = const {},
    this.proficiencyBonus = 2,
    this.hitPointMaximum = 10,
    this.currentHitPoints = 10,
    this.temporaryHitPoints = 0,
    this.hitDiceTotal = 1,
    this.hitDiceType = 'd8',
    this.baseArmorClass = 10,
    this.initiative = 0,
    this.baseSpeed = 30,
    this.flySpeed,
    this.swimSpeed,
    this.climbSpeed,
    this.savingThrowProficiencies = const [],
    this.skillProficiencies = const [],
    this.weaponProficiencies = const [],
    this.armorProficiencies = const [],
    this.toolProficiencies = const [],
    this.languageProficiencies = const [],
    this.featureIds = const [],
    this.activeFeatureIds = const [],
    this.inventory = const [],
    this.equippedItems = const [],
    this.copperPiece = 0,
    this.silverPiece = 0,
    this.electrumPiece = 0,
    this.goldPiece = 0,
    this.platinumPiece = 0,
    this.spellcastingAbility,
    this.spellSaveDC = 0,
    this.spellAttackBonus = 0,
    this.knownSpells = const [],
    this.spellSlots = const {},
    this.deathSaveSuccesses = 0,
    this.deathSaveFailures = 0,
    this.personalityTraits,
    this.ideals,
    this.bonds,
    this.flaws,
    this.backstory,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
    this.isPublic = false,
    this.ownerId,
  });
  
  // Computed properties
  int get abilityModifier => 0; // Placeholder - will calculate from scores
  
  int get armorClass {
    int ac = baseArmorClass;
    // Add DEX modifier if not armored
    // Add bonuses from equipment/features
    return ac;
  }
  
  int get totalWealth => copperPiece + 
    (silverPiece * 10) + 
    (electrumPiece * 50) + 
    (goldPiece * 100) + 
    (platinumPiece * 1000);
  
  // Calculate modifier for an ability
  int getModifier(String ability) {
    final score = abilityScores[ability] ?? 10;
    return ((score - 10) / 2).floor();
  }
  
  // Calculate skill modifier
  int getSkillModifier(String skillName, {bool includeProficiency = true}) {
    // Map skill to ability
    final skillAbilities = {
      'Acrobatics': 'Dexterity',
      'Animal Handling': 'Wisdom',
      'Arcana': 'Intelligence',
      'Athletics': 'Strength',
      'Deception': 'Charisma',
      'History': 'Intelligence',
      'Insight': 'Wisdom',
      'Intimidation': 'Charisma',
      'Investigation': 'Intelligence',
      'Medicine': 'Wisdom',
      'Nature': 'Intelligence',
      'Perception': 'Wisdom',
      'Performance': 'Charisma',
      'Persuasion': 'Charisma',
      'Religion': 'Intelligence',
      'Sleight of Hand': 'Dexterity',
      'Stealth': 'Dexterity',
      'Survival': 'Wisdom',
    };
    
    final ability = skillAbilities[skillName] ?? 'Dexterity';
    int mod = getModifier(ability);
    
    if (includeProficiency) {
      final prof = skillProficiencies.firstWhere(
        (p) => p.name == skillName,
        orElse: () => const Proficiency(id: '', name: '', category: ''),
      );
      if (prof.proficiencyLevel >= 2) {
        mod += proficiencyBonus;
      }
      if (prof.proficiencyLevel == 3) {
        mod += proficiencyBonus; // Expertise
      }
    }
    
    return mod;
  }
  
  // Calculate saving throw
  int getSavingThrow(String ability, {bool includeProficiency = true}) {
    int mod = getModifier(ability);
    
    if (includeProficiency) {
      final prof = savingThrowProficiencies.firstWhere(
        (p) => p.name == ability,
        orElse: () => const Proficiency(id: '', name: '', category: ''),
      );
      if (prof.proficiencyLevel >= 2) {
        mod += proficiencyBonus;
      }
      if (prof.proficiencyLevel == 3) {
        mod += proficiencyBonus;
      }
    }
    
    return mod;
  }
  
  Character copyWith({
    String? id,
    String? name,
    int? level,
    String? raceId,
    String? classId,
    String? backgroundId,
    String? alignmentId,
    Map<String, int>? abilityScores,
    int? proficiencyBonus,
    int? hitPointMaximum,
    int? currentHitPoints,
    int? temporaryHitPoints,
    int? hitDiceTotal,
    String? hitDiceType,
    int? baseArmorClass,
    int? initiative,
    int? baseSpeed,
    int? flySpeed,
    int? swimSpeed,
    int? climbSpeed,
    List<Proficiency>? savingThrowProficiencies,
    List<Proficiency>? skillProficiencies,
    List<Proficiency>? weaponProficiencies,
    List<Proficiency>? armorProficiencies,
    List<Proficiency>? toolProficiencies,
    List<String>? languageProficiencies,
    List<String>? featureIds,
    List<String>? activeFeatureIds,
    List<CharacterItem>? inventory,
    List<CharacterItem>? equippedItems,
    int? copperPiece,
    int? silverPiece,
    int? electrumPiece,
    int? goldPiece,
    int? platinumPiece,
    String? spellcastingAbility,
    int? spellSaveDC,
    int? spellAttackBonus,
    List<String>? knownSpells,
    Map<String, int>? spellSlots,
    int? deathSaveSuccesses,
    int? deathSaveFailures,
    String? personalityTraits,
    String? ideals,
    String? bonds,
    String? flaws,
    String? backstory,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isPublic,
    String? ownerId,
  }) {
    return Character(
      id: id ?? this.id,
      name: name ?? this.name,
      level: level ?? this.level,
      raceId: raceId ?? this.raceId,
      classId: classId ?? this.classId,
      backgroundId: backgroundId ?? this.backgroundId,
      alignmentId: alignmentId ?? this.alignmentId,
      abilityScores: abilityScores ?? this.abilityScores,
      proficiencyBonus: proficiencyBonus ?? this.proficiencyBonus,
      hitPointMaximum: hitPointMaximum ?? this.hitPointMaximum,
      currentHitPoints: currentHitPoints ?? this.currentHitPoints,
      temporaryHitPoints: temporaryHitPoints ?? this.temporaryHitPoints,
      hitDiceTotal: hitDiceTotal ?? this.hitDiceTotal,
      hitDiceType: hitDiceType ?? this.hitDiceType,
      baseArmorClass: baseArmorClass ?? this.baseArmorClass,
      initiative: initiative ?? this.initiative,
      baseSpeed: baseSpeed ?? this.baseSpeed,
      flySpeed: flySpeed ?? this.flySpeed,
      swimSpeed: swimSpeed ?? this.swimSpeed,
      climbSpeed: climbSpeed ?? this.climbSpeed,
      savingThrowProficiencies: savingThrowProficiencies ?? this.savingThrowProficiencies,
      skillProficiencies: skillProficiencies ?? this.skillProficiencies,
      weaponProficiencies: weaponProficiencies ?? this.weaponProficiencies,
      armorProficiencies: armorProficiencies ?? this.armorProficiencies,
      toolProficiencies: toolProficiencies ?? this.toolProficiencies,
      languageProficiencies: languageProficiencies ?? this.languageProficiencies,
      featureIds: featureIds ?? this.featureIds,
      activeFeatureIds: activeFeatureIds ?? this.activeFeatureIds,
      inventory: inventory ?? this.inventory,
      equippedItems: equippedItems ?? this.equippedItems,
      copperPiece: copperPiece ?? this.copperPiece,
      silverPiece: silverPiece ?? this.silverPiece,
      electrumPiece: electrumPiece ?? this.electrumPiece,
      goldPiece: goldPiece ?? this.goldPiece,
      platinumPiece: platinumPiece ?? this.platinumPiece,
      spellcastingAbility: spellcastingAbility ?? this.spellcastingAbility,
      spellSaveDC: spellSaveDC ?? this.spellSaveDC,
      spellAttackBonus: spellAttackBonus ?? this.spellAttackBonus,
      knownSpells: knownSpells ?? this.knownSpells,
      spellSlots: spellSlots ?? this.spellSlots,
      deathSaveSuccesses: deathSaveSuccesses ?? this.deathSaveSuccesses,
      deathSaveFailures: deathSaveFailures ?? this.deathSaveFailures,
      personalityTraits: personalityTraits ?? this.personalityTraits,
      ideals: ideals ?? this.ideals,
      bonds: bonds ?? this.bonds,
      flaws: flaws ?? this.flaws,
      backstory: backstory ?? this.backstory,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isPublic: isPublic ?? this.isPublic,
      ownerId: ownerId ?? this.ownerId,
    );
  }
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'level': level,
    'raceId': raceId,
    'classId': classId,
    'backgroundId': backgroundId,
    'alignmentId': alignmentId,
    'abilityScores': abilityScores,
    'proficiencyBonus': proficiencyBonus,
    'hitPointMaximum': hitPointMaximum,
    'currentHitPoints': currentHitPoints,
    'temporaryHitPoints': temporaryHitPoints,
    'hitDiceTotal': hitDiceTotal,
    'hitDiceType': hitDiceType,
    'baseArmorClass': baseArmorClass,
    'initiative': initiative,
    'baseSpeed': baseSpeed,
    'flySpeed': flySpeed,
    'swimSpeed': swimSpeed,
    'climbSpeed': climbSpeed,
    'savingThrowProficiencies': savingThrowProficiencies.map((p) => p.toJson()).toList(),
    'skillProficiencies': skillProficiencies.map((p) => p.toJson()).toList(),
    'weaponProficiencies': weaponProficiencies.map((p) => p.toJson()).toList(),
    'armorProficiencies': armorProficiencies.map((p) => p.toJson()).toList(),
    'toolProficiencies': toolProficiencies.map((p) => p.toJson()).toList(),
    'languageProficiencies': languageProficiencies,
    'featureIds': featureIds,
    'activeFeatureIds': activeFeatureIds,
    'inventory': inventory.map((i) => i.toJson()).toList(),
    'equippedItems': equippedItems.map((i) => i.toJson()).toList(),
    'copperPiece': copperPiece,
    'silverPiece': silverPiece,
    'electrumPiece': electrumPiece,
    'goldPiece': goldPiece,
    'platinumPiece': platinumPiece,
    'spellcastingAbility': spellcastingAbility,
    'spellSaveDC': spellSaveDC,
    'spellAttackBonus': spellAttackBonus,
    'knownSpells': knownSpells,
    'spellSlots': spellSlots,
    'deathSaveSuccesses': deathSaveSuccesses,
    'deathSaveFailures': deathSaveFailures,
    'personalityTraits': personalityTraits,
    'ideals': ideals,
    'bonds': bonds,
    'flaws': flaws,
    'backstory': backstory,
    'notes': notes,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    'isPublic': isPublic,
    'ownerId': ownerId,
  };
  
  factory Character.fromJson(Map<String, dynamic> json) => Character(
    id: json['id'] as String,
    name: json['name'] as String,
    level: json['level'] as int? ?? 1,
    raceId: json['raceId'] as String?,
    classId: json['classId'] as String?,
    backgroundId: json['backgroundId'] as String?,
    alignmentId: json['alignmentId'] as String?,
    abilityScores: (json['abilityScores'] as Map<String, dynamic>?)?.cast<String, int>() ?? {},
    proficiencyBonus: json['proficiencyBonus'] as int? ?? 2,
    hitPointMaximum: json['hitPointMaximum'] as int? ?? 10,
    currentHitPoints: json['currentHitPoints'] as int? ?? 10,
    temporaryHitPoints: json['temporaryHitPoints'] as int? ?? 0,
    hitDiceTotal: json['hitDiceTotal'] as int? ?? 1,
    hitDiceType: json['hitDiceType'] as String? ?? 'd8',
    baseArmorClass: json['baseArmorClass'] as int? ?? 10,
    initiative: json['initiative'] as int? ?? 0,
    baseSpeed: json['baseSpeed'] as int? ?? 30,
    flySpeed: json['flySpeed'] as int?,
    swimSpeed: json['swimSpeed'] as int?,
    climbSpeed: json['climbSpeed'] as int?,
    savingThrowProficiencies: (json['savingThrowProficiencies'] as List<dynamic>?)
        ?.map((p) => Proficiency.fromJson(p as Map<String, dynamic>))
        .toList() ?? [],
    skillProficiencies: (json['skillProficiencies'] as List<dynamic>?)
        ?.map((p) => Proficiency.fromJson(p as Map<String, dynamic>))
        .toList() ?? [],
    weaponProficiencies: (json['weaponProficiencies'] as List<dynamic>?)
        ?.map((p) => Proficiency.fromJson(p as Map<String, dynamic>))
        .toList() ?? [],
    armorProficiencies: (json['armorProficiencies'] as List<dynamic>?)
        ?.map((p) => Proficiency.fromJson(p as Map<String, dynamic>))
        .toList() ?? [],
    toolProficiencies: (json['toolProficiencies'] as List<dynamic>?)
        ?.map((p) => Proficiency.fromJson(p as Map<String, dynamic>))
        .toList() ?? [],
    languageProficiencies: (json['languageProficiencies'] as List<dynamic>?)?.cast<String>() ?? [],
    featureIds: (json['featureIds'] as List<dynamic>?)?.cast<String>() ?? [],
    activeFeatureIds: (json['activeFeatureIds'] as List<dynamic>?)?.cast<String>() ?? [],
    inventory: (json['inventory'] as List<dynamic>?)
        ?.map((i) => CharacterItem.fromJson(i as Map<String, dynamic>))
        .toList() ?? [],
    equippedItems: (json['equippedItems'] as List<dynamic>?)
        ?.map((i) => CharacterItem.fromJson(i as Map<String, dynamic>))
        .toList() ?? [],
    copperPiece: json['copperPiece'] as int? ?? 0,
    silverPiece: json['silverPiece'] as int? ?? 0,
    electrumPiece: json['electrumPiece'] as int? ?? 0,
    goldPiece: json['goldPiece'] as int? ?? 0,
    platinumPiece: json['platinumPiece'] as int? ?? 0,
    spellcastingAbility: json['spellcastingAbility'] as String?,
    spellSaveDC: json['spellSaveDC'] as int? ?? 0,
    spellAttackBonus: json['spellAttackBonus'] as int? ?? 0,
    knownSpells: (json['knownSpells'] as List<dynamic>?)?.cast<String>() ?? [],
    spellSlots: (json['spellSlots'] as Map<String, dynamic>?)?.cast<String, int>() ?? {},
    deathSaveSuccesses: json['deathSaveSuccesses'] as int? ?? 0,
    deathSaveFailures: json['deathSaveFailures'] as int? ?? 0,
    personalityTraits: json['personalityTraits'] as String?,
    ideals: json['ideals'] as String?,
    bonds: json['bonds'] as String?,
    flaws: json['flaws'] as String?,
    backstory: json['backstory'] as String?,
    notes: json['notes'] as String?,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
    isPublic: json['isPublic'] as bool? ?? false,
    ownerId: json['ownerId'] as String?,
  );
  
  @override
  List<Object?> get props => [id, name, level, raceId, classId];
}

// Item in character's inventory
class CharacterItem extends Equatable {
  final String id;
  final String name;
  final String? description;
  final String itemType; // weapon, armor, tool, consumable, etc.
  final int quantity;
  final int weight;
  final int? cost; // in gold pieces * 100 (so 100 = 1gp)
  final bool isEquipped;
  final Map<String, dynamic> properties; // Weapon damage, armor AC, etc.
  
  const CharacterItem({
    required this.id,
    required this.name,
    this.description,
    required this.itemType,
    this.quantity = 1,
    this.weight = 0,
    this.cost,
    this.isEquipped = false,
    this.properties = const {},
  });
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'itemType': itemType,
    'quantity': quantity,
    'weight': weight,
    'cost': cost,
    'isEquipped': isEquipped,
    'properties': properties,
  };
  
  factory CharacterItem.fromJson(Map<String, dynamic> json) => CharacterItem(
    id: json['id'] as String,
    name: json['name'] as String,
    description: json['description'] as String?,
    itemType: json['itemType'] as String,
    quantity: json['quantity'] as int? ?? 1,
    weight: json['weight'] as int? ?? 0,
    cost: json['cost'] as int?,
    isEquipped: json['isEquipped'] as bool? ?? false,
    properties: (json['properties'] as Map<String, dynamic>?) ?? {},
  );
  
  @override
  List<Object?> get props => [id, name, itemType, quantity, isEquipped];
}
