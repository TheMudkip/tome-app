import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/character.dart';
import '../../bloc/character/character_bloc.dart';

class CreateCharacterScreen extends StatefulWidget {
  const CreateCharacterScreen({super.key});

  @override
  State<CreateCharacterScreen> createState() => _CreateCharacterScreenState();
}

class _CreateCharacterScreenState extends State<CreateCharacterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  
  // Character creation state
  String _selectedRace = 'Human';
  String _selectedClass = 'Fighter';
  String _selectedBackground = 'Soldier';
  String _selectedAlignment = 'Lawful Good';
  
  int _strength = 10;
  int _dexterity = 10;
  int _constitution = 10;
  int _intelligence = 10;
  int _wisdom = 10;
  int _charisma = 10;
  
  // Ability roll method
  String _rollMethod = 'Standard Array';
  
  static const races = ['Human', 'Elf', 'Dwarf', 'Halfling', 'Dragonborn', 'Gnome', 'Half-Elf', 'Half-Orc', 'Tiefling'];
  static const classes = ['Fighter', 'Wizard', 'Rogue', 'Cleric', 'Paladin', 'Ranger', 'Barbarian', 'Bard', 'Druid', 'Monk', 'Sorcerer', 'Warlock'];
  static const backgrounds = ['Soldier', 'Sage', 'Criminal', 'Folk Hero', 'Noble', 'Outlander', 'Entertainer', 'Acolyte'];
  static const alignments = ['Lawful Good', 'Neutral Good', 'Chaotic Good', 'Lawful Neutral', 'True Neutral', 'Chaotic Neutral', 'Lawful Evil', 'Neutral Evil', 'Chaotic Evil'];
  
  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
  
  void _rollStandardArray() {
    setState(() {
      _strength = 15;
      _dexterity = 14;
      _constitution = 13;
      _intelligence = 12;
      _wisdom = 10;
      _charisma = 8;
    });
  }
  
  void _rollRandom() {
    final random = DateTime.now().millisecondsSinceEpoch;
    setState(() {
      _strength = 8 + (random % 8) + ((random ~/ 8) % 6);
      _dexterity = 8 + ((random ~/ 48) % 8) + ((random ~/ 384) % 6);
      _constitution = 8 + ((random ~/ 3072) % 8) + ((random ~/ 24576) % 6);
      _intelligence = 8 + ((random ~/ 196608) % 8) + ((random ~/ 1572864) % 6);
      _wisdom = 8 + ((random ~/ 12582912) % 8) + ((random ~/ 100663296) % 6);
      _charisma = 8 + ((random ~/ 805306368) % 8) + 1;
    });
  }

  void _createCharacter() {
    if (!_formKey.currentState!.validate()) return;
    
    final now = DateTime.now();
    final character = Character(
      id: const Uuid().v4(),
      name: _nameController.text.trim(),
      level: 1,
      raceId: _selectedRace,
      classId: _selectedClass,
      backgroundId: _selectedBackground,
      alignmentId: _selectedAlignment,
      abilityScores: {
        'Strength': _strength,
        'Dexterity': _dexterity,
        'Constitution': _constitution,
        'Intelligence': _intelligence,
        'Wisdom': _wisdom,
        'Charisma': _charisma,
      },
      proficiencyBonus: 2,
      hitPointMaximum: _getBaseHP(),
      currentHitPoints: _getBaseHP(),
      temporaryHitPoints: 0,
      hitDiceTotal: 1,
      hitDiceType: _getHitDiceType(),
      baseArmorClass: 10 + ((_dexterity - 10) / 2).floor(),
      initiative: ((_dexterity - 10) / 2).floor(),
      baseSpeed: 30,
      createdAt: now,
      updatedAt: now,
    );
    
    context.read<CharacterBloc>().add(CreateCharacter(character));
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${character.name} created!')),
    );
  }
  
  int _getBaseHP() {
    final hpMap = {
      'Barbarian': 12,
      'Fighter': 10,
      'Paladin': 10,
      'Ranger': 10,
      'Rogue': 8,
      'Bard': 8,
      'Cleric': 8,
      'Druid': 8,
      'Monk': 8,
      'Sorcerer': 6,
      'Warlock': 6,
      'Wizard': 6,
    };
    return hpMap[_selectedClass] ?? 10 + ((_constitution - 10) / 2).floor();
  }
  
  String _getHitDiceType() {
    final diceMap = {
      'Barbarian': 'd12',
      'Fighter': 'd10',
      'Paladin': 'd10',
      'Ranger': 'd10',
      'Rogue': 'd8',
      'Bard': 'd8',
      'Cleric': 'd8',
      'Druid': 'd8',
      'Monk': 'd8',
      'Sorcerer': 'd6',
      'Warlock': 'd6',
      'Wizard': 'd6',
    };
    return diceMap[_selectedClass] ?? 'd8';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Character'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Name Section
              _SectionTitle(title: 'Character Name'),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  hintText: 'Enter character name',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              
              // Basics Section
              _SectionTitle(title: 'The Basics'),
              _DropdownField(
                label: 'Race',
                value: _selectedRace,
                items: races,
                onChanged: (value) => setState(() => _selectedRace = value!),
              ),
              _DropdownField(
                label: 'Class',
                value: _selectedClass,
                items: classes,
                onChanged: (value) => setState(() => _selectedClass = value!),
              ),
              _DropdownField(
                label: 'Background',
                value: _selectedBackground,
                items: backgrounds,
                onChanged: (value) => setState(() => _selectedBackground = value!),
              ),
              _DropdownField(
                label: 'Alignment',
                value: _selectedAlignment,
                items: alignments,
                onChanged: (value) => setState(() => _selectedAlignment = value!),
              ),
              const SizedBox(height: 24),
              
              // Ability Scores Section
              _SectionTitle(title: 'Ability Scores'),
              Row(
                children: [
                  Expanded(
                    child: _RollMethodChip(
                      label: 'Standard Array',
                      isSelected: _rollMethod == 'Standard Array',
                      onTap: () {
                        setState(() => _rollMethod = 'Standard Array');
                        _rollStandardArray();
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _RollMethodChip(
                      label: 'Roll Random',
                      isSelected: _rollMethod == 'Roll Random',
                      onTap: () {
                        setState(() => _rollMethod = 'Roll Random');
                        _rollRandom();
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _AbilitySlider(
                name: 'Strength',
                value: _strength,
                color: Colors.red,
                onChanged: (v) => setState(() => _strength = v),
              ),
              _AbilitySlider(
                name: 'Dexterity',
                value: _dexterity,
                color: Colors.green,
                onChanged: (v) => setState(() => _dexterity = v),
              ),
              _AbilitySlider(
                name: 'Constitution',
                value: _constitution,
                color: Colors.orange,
                onChanged: (v) => setState(() => _constitution = v),
              ),
              _AbilitySlider(
                name: 'Intelligence',
                value: _intelligence,
                color: Colors.blue,
                onChanged: (v) => setState(() => _intelligence = v),
              ),
              _AbilitySlider(
                name: 'Wisdom',
                value: _wisdom,
                color: Colors.purple,
                onChanged: (v) => setState(() => _wisdom = v),
              ),
              _AbilitySlider(
                name: 'Charisma',
                value: _charisma,
                color: Colors.pink,
                onChanged: (v) => setState(() => _charisma = v),
              ),
              const SizedBox(height: 32),
              
              // Create Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _createCharacter,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Create Character'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _DropdownField extends StatelessWidget {
  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _DropdownField({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
        ),
        items: items.map((item) => DropdownMenuItem(
          value: item,
          child: Text(item),
        )).toList(),
        onChanged: onChanged,
      ),
    );
  }
}

class _RollMethodChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _RollMethodChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected 
              ? theme.colorScheme.primaryContainer 
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
          border: isSelected 
              ? Border.all(color: theme.colorScheme.primary, width: 2)
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? theme.colorScheme.onPrimaryContainer : null,
            ),
          ),
        ),
      ),
    );
  }
}

class _AbilitySlider extends StatelessWidget {
  final String name;
  final int value;
  final Color color;
  final ValueChanged<int> onChanged;

  const _AbilitySlider({
    required this.name,
    required this.value,
    required this.color,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final modifier = ((value - 10) / 2).floor();
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              name,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Slider(
              value: value.toDouble(),
              min: 1,
              max: 20,
              divisions: 19,
              activeColor: color,
              onChanged: (v) => onChanged(v.round()),
            ),
          ),
          SizedBox(
            width: 50,
            child: Text(
              '$value',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(
            width: 40,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                modifier >= 0 ? '+$modifier' : '$modifier',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
