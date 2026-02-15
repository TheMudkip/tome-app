// Core constants for Tome app

class AppConstants {
  static const String appName = 'Tome';
  static const String appVersion = '1.0.0';
  
  // SRD Content identifiers
  static const String srdContentVersion = '5.1';
  
  // Ability score names
  static const List<String> abilityNames = [
    'Strength',
    'Dexterity', 
    'Constitution',
    'Intelligence',
    'Wisdom',
    'Charisma',
  ];
  
  static const List<String> abilityAbbr = ['STR', 'DEX', 'CON', 'INT', 'WIS', 'CHA'];
  
  // Saving throw proficiency levels
  static const int proficiencyNone = 0;
  static const int proficiencyHalf = 1;
  static const int proficiencyProficient = 2;
  static const int proficiencyExpertise = 3;
  
  // Character levels
  static const int maxLevel = 20;
  
  // Dice types
  static const Map<String, int> diceTypes = {
    'd4': 4,
    'd6': 6,
    'd8': 8,
    'd10': 10,
    'd12': 12,
    'd20': 20,
    'd100': 100,
  };
}

// Damage types in 5e
enum DamageType {
  acid,
  bludgeoning,
  cold,
  fire,
  force,
  lightning,
  necrotic,
  piercing,
  poison,
  psychic,
  radiant,
  slashing,
  thunder,
}

// Equipment types
enum EquipmentType {
  weapon,
  armor,
  tool,
  vehicle,
  consumable,
  treasure,
  other,
}

// Armor types
enum ArmorType {
  light,
  medium,
  heavy,
  shield,
}

// Weapon properties
class WeaponProperty {
  static const String ammunition = 'Ammunition';
  static const String finesse = 'Finesse';
  static const String heavy = 'Heavy';
  static const String light = 'Light';
  static const String loading = 'Loading';
  static const String twoHanded = 'Two-Handed';
  static const String versatile = 'Versatile';
  static const String thrown = 'Thrown';
  static const String reach = 'Reach';
}

// Spell casting ability
enum SpellCastingAbility {
  intelligence,
  wisdom,
  charisma,
}
