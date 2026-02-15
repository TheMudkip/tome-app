import '../models/content.dart';
import '../models/ability.dart';

/// Repository for SRD content (Classes, Races, Backgrounds, etc.)
/// In a real app, this would load from a database or API
class ContentRepository {
  // SRD Races (basic - would be expanded)
  final List<Race> srdRaces = [
    const Race(
      id: 'human',
      name: 'Human',
      description: 'Humans are the most adaptable and ambitious people among the common races.',
      abilityBonuses: {'Strength': 1, 'Dexterity': 1, 'Constitution': 1, 'Intelligence': 1, 'Wisdom': 1, 'Charisma': 1},
      baseSpeed: 30,
      languages: ['Common', 'One extra language of your choice'],
      traitIds: ['human-versatility'],
    ),
    const Race(
      id: 'elf',
      name: 'Elf',
      description: 'Elves are a magical people of otherworldly grace.',
      abilityBonuses: {'Dexterity': 2, 'Intelligence': 1},
      baseSpeed: 30,
      languages: ['Common', 'Elvish'],
      traitIds: ['keen-senses', 'fey-ancestry', 'trance'],
    ),
    const Race(
      id: 'dwarf',
      name: 'Dwarf',
      description: 'Dwarves are sturdy and toilers of the earth.',
      abilityBonuses: {'Strength': 2, 'Constitution': 1},
      baseSpeed: 25,
      languages: ['Common', 'Dwarvish'],
      traitIds: ['dwarven-resilience', 'stonecunning'],
    ),
    const Race(
      id: 'halfling',
      name: 'Halfling',
      description: 'The diminutive halflings survive in a world full of larger races.',
      abilityBonuses: {'Dexterity': 2, 'Charisma': 1},
      baseSpeed: 25,
      languages: ['Common', 'Halfling'],
      traitIds: ['lucky', 'brave', 'halfling-nimbleness'],
    ),
    const Race(
      id: 'dragonborn',
      name: 'Dragonborn',
      description: 'Dragonborn look very much like dragons.',
      abilityBonuses: {'Strength': 2, 'Charisma': 1},
      baseSpeed: 30,
      languages: ['Common', 'Draconic'],
      traitIds: ['draconic-ancestry', 'breath-weapon'],
    ),
    const Race(
      id: 'gnome',
      name: 'Gnome',
      description: 'Gnomes are small people known for their curiosity.',
      abilityBonuses: {'Intelligence': 2, 'Dexterity': 1},
      baseSpeed: 25,
      languages: ['Common', 'Gnomish'],
      traitIds: ['gnome-cunning'],
    ),
    const Race(
      id: 'half-elf',
      name: 'Half-Elf',
      description: 'Half-elves combine the best qualities of both parent races.',
      abilityBonuses: {'Charisma': 2, 'Dexterity': 1, 'Intelligence': 1},
      baseSpeed: 30,
      languages: ['Common', 'Elvish', 'One extra language of your choice'],
      traitIds: ['fey-ancestry', 'skill-versatility'],
    ),
    const Race(
      id: 'half-orc',
      name: 'Half-Orc',
      description: 'Half-orcs combine the best qualities of both parent races.',
      abilityBonuses: {'Strength': 2, 'Constitution': 1},
      baseSpeed: 30,
      languages: ['Common', 'Orc'],
      traitIds: ['relentless-endurance', 'savage-attacks'],
    ),
    const Race(
      id: 'tiefling',
      name: 'Tiefling',
      description: 'Tieflings are born with an infernal heritage.',
      abilityBonuses: {'Charisma': 2, 'Intelligence': 1},
      baseSpeed: 30,
      languages: ['Common', 'Infernal'],
      traitIds: ['hellish-resistance', 'infernal-legacy'],
    ),
  ];

  // SRD Classes (basic - would be expanded)
  final List<DndClass> srdClasses = [
    const DndClass(
      id: 'fighter',
      name: 'Fighter',
      description: 'Fighters share an unparalleled mastery with weapons and armor.',
      hitDice: 'd10',
      baseHealthAtLevel1: 10,
      healthPerLevel: 10,
      primaryAbility: {'Strength': 1},
      savingThrows: {'Strength': 2, 'Constitution': 2},
      armorProficiencies: ['Light Armor', 'Medium Armor', 'Heavy Armor', 'Shields'],
      weaponProficiencies: ['Simple Weapons', 'Martial Weapons'],
      skillProficiencies: ['Acrobatics', 'Animal Handling', 'Athletics', 'History', 'Insight', 'Intimidation', 'Perception', 'Survival'],
      numSkillProficiencies: 2,
      featuresByLevel: {
        1: ['fighting-style', 'second-wind'],
        2: ['action-surge'],
        3: ['martial-archetype'],
      },
    ),
    const DndClass(
      id: 'wizard',
      name: 'Wizard',
      description: 'Wizards are supreme magic-users.',
      hitDice: 'd6',
      baseHealthAtLevel1: 6,
      healthPerLevel: 4,
      primaryAbility: {'Intelligence': 1},
      savingThrows: {'Intelligence': 2, 'Wisdom': 2},
      armorProficiencies: [],
      weaponProficiencies: ['Daggers', 'Darts', 'Slings', 'Quarterstaffs', 'Light Crossbows'],
      skillProficiencies: ['Arcana', 'History', 'Insight', 'Investigation', 'Medicine', 'Religion'],
      numSkillProficiencies: 2,
      featuresByLevel: {
        1: ['spellcasting', 'arcane-recovery'],
        2: ['arcane-tradition'],
      },
    ),
    const DndClass(
      id: 'rogue',
      name: 'Rogue',
      description: 'Rogues rely on skill, stealth, and their foes\' vulnerabilities.',
      hitDice: 'd8',
      baseHealthAtLevel1: 8,
      healthPerLevel: 8,
      primaryAbility: {'Dexterity': 1},
      savingThrows: {'Dexterity': 2, 'Intelligence': 2},
      armorProficiencies: ['Light Armor'],
      weaponProficiencies: ['Simple Weapons', 'Hand Crossbows', 'Longswords', 'Rapiers', 'Shortswords'],
      skillProficiencies: ['Acrobatics', 'Athletics', 'Deception', 'Insight', 'Intimidation', 'Investigation', 'Perception', 'Performance', 'Persuasion', 'Sleight of Hand', 'Stealth'],
      numSkillProficiencies: 4,
      featuresByLevel: {
        1: ['expertise', 'sneak-attack', 'thieves-cant'],
        2: ['cunning-action'],
      },
    ),
    const DndClass(
      id: 'cleric',
      name: 'Cleric',
      description: 'Clerics are intermediaries between the mortal world and the divine.',
      hitDice: 'd8',
      baseHealthAtLevel1: 8,
      healthPerLevel: 8,
      primaryAbility: {'Wisdom': 1},
      savingThrows: {'Wisdom': 2, 'Charisma': 2},
      armorProficiencies: ['Light Armor', 'Medium Armor', 'Shields'],
      weaponProficiencies: ['Simple Weapons'],
      skillProficiencies: ['History', 'Insight', 'Medicine', 'Persuasion', 'Religion'],
      numSkillProficiencies: 2,
      featuresByLevel: {
        1: ['spellcasting', 'divine-domain'],
      },
    ),
    const DndClass(
      id: 'ranger',
      name: 'Ranger',
      description: 'Rangers are masters of tracking, hunting, and wilderness survival.',
      hitDice: 'd10',
      baseHealthAtLevel1: 10,
      healthPerLevel: 10,
      primaryAbility: {'Dexterity': 1, 'Wisdom': 1},
      savingThrows: {'Strength': 1, 'Dexterity': 2},
      armorProficiencies: ['Light Armor', 'Medium Armor', 'Shields'],
      weaponProficiencies: ['Simple Weapons', 'Martial Weapons'],
      skillProficiencies: ['Animal Handling', 'Athletics', 'Insight', 'Investigation', 'Nature', 'Perception', 'Stealth', 'Survival'],
      numSkillProficiencies: 3,
      featuresByLevel: {
        1: ['favored-enemy', 'natural-explorer'],
        2: ['fighting-style'],
      },
    ),
    // Add more classes as needed...
  ];

  // Get all races
  List<Race> getAllRaces() => srdRaces;
  
  // Get race by ID
  Race? getRaceById(String id) {
    try {
      return srdRaces.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }
  
  // Get all classes
  List<DndClass> getAllClasses() => srdClasses;
  
  // Get class by ID
  DndClass? getClassById(String id) {
    try {
      return srdClasses.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }
  
  // Get all backgrounds
  List<Background> getAllBackgrounds() {
    return [
      const Background(
        id: 'acolyte',
        name: 'Acolyte',
        description: 'You have spent your life in service to a temple.',
        skillProficiencies: ['Insight', 'Religion'],
        languages: ['Two of your choice'],
        featureIds: ['shelter-of-the-faithful'],
      ),
      const Background(
        id: 'criminal',
        name: 'Criminal',
        description: 'You have a criminal past.',
        skillProficiencies: ['Deception', 'Stealth'],
        toolProficiencies: ['Thieves\' Tools'],
        featureIds: ['criminal-contact', 'secret-identity'],
      ),
      // Add more backgrounds...
    ];
  }
  
  // Custom content (user-created)
  List<Race> customRaces = [];
  List<DndClass> customClasses = [];
  List<Background> customBackgrounds = [];
  List<Feature> customFeatures = [];
  
  void addCustomRace(Race race) {
    customRaces.add(race);
  }
  
  void addCustomClass(DndClass dndClass) {
    customClasses.add(dndClass);
  }
}
