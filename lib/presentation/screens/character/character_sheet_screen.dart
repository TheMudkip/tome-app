import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/character.dart';
import '../../bloc/character/character_bloc.dart';

class CharacterSheetScreen extends StatelessWidget {
  final Character character;

  const CharacterSheetScreen({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(character.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // TODO: Navigate to edit
            },
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // TODO: Share character
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Character Header Card
            _CharacterHeaderCard(character: character),
            const SizedBox(height: 16),
            
            // Combat Stats Row
            _CombatStatsRow(character: character),
            const SizedBox(height: 16),
            
            // Ability Scores Section
            _AbilityScoresSection(character: character),
            const SizedBox(height: 16),
            
            // Skills Section
            _SkillsSection(character: character),
            const SizedBox(height: 16),
            
            // Saving Throws Section
            _SavingThrowsSection(character: character),
            const SizedBox(height: 16),
            
            // Combat Info Section
            _CombatInfoSection(character: character),
            const SizedBox(height: 16),
            
            // Personality Section
            _PersonalitySection(character: character),
            const SizedBox(height: 80), // Space for FAB
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Quick actions menu
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _CharacterHeaderCard extends StatelessWidget {
  final Character character;

  const _CharacterHeaderCard({required this.character});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Character Avatar
            CircleAvatar(
              radius: 40,
              backgroundColor: theme.colorScheme.primaryContainer,
              child: Text(
                character.name.isNotEmpty ? character.name[0].toUpperCase() : '?',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Character Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    character.name,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Level ${character.level} ${character.raceId ?? "Human"} ${character.classId ?? "Fighter"}',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _InfoChip(
                        icon: Icons.shield,
                        label: 'AC ${character.armorClass}',
                      ),
                      const SizedBox(width: 8),
                      _InfoChip(
                        icon: Icons.favorite,
                        label: 'HP ${character.currentHitPoints}/${character.hitPointMaximum}',
                      ),
                      const SizedBox(width: 8),
                      _InfoChip(
                        icon: Icons.speed,
                        label: '${character.baseSpeed} ft',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: theme.colorScheme.primary),
          const SizedBox(width: 4),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _CombatStatsRow extends StatelessWidget {
  final Character character;

  const _CombatStatsRow({required this.character});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Hit Points Row
            Row(
              children: [
                Expanded(
                  child: _StatBox(
                    label: 'Current HP',
                    value: '${character.currentHitPoints}',
                    subValue: '/ ${character.hitPointMaximum}',
                    color: theme.colorScheme.error,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatBox(
                    label: 'Temp HP',
                    value: '${character.temporaryHitPoints}',
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Hit Dice & Speed Row
            Row(
              children: [
                Expanded(
                  child: _StatBox(
                    label: 'Hit Dice',
                    value: '${character.hitDiceTotal}',
                    subValue: character.hitDiceType,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatBox(
                    label: 'Proficiency',
                    value: '+${character.proficiencyBonus}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatBox(
                    label: 'Initiative',
                    value: character.initiative >= 0 
                        ? '+${character.initiative}' 
                        : '${character.initiative}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatBox(
                    label: 'Speed',
                    value: '${character.baseSpeed}',
                    suffix: 'ft',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final String? subValue;
  final String? suffix;
  final Color? color;

  const _StatBox({
    required this.label,
    required this.value,
    this.subValue,
    this.suffix,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              if (subValue != null || suffix != null) ...[
                Text(
                  subValue ?? suffix ?? '',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _AbilityScoresSection extends StatelessWidget {
  final Character character;

  const _AbilityScoresSection({required this.character});

  static const abilities = ['Strength', 'Dexterity', 'Constitution', 'Intelligence', 'Wisdom', 'Charisma'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final abilityColors = {
      'Strength': Colors.red,
      'Dexterity': Colors.green,
      'Constitution': Colors.orange,
      'Intelligence': Colors.blue,
      'Wisdom': Colors.purple,
      'Charisma': Colors.pink,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ability Scores',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: abilities.map((ability) {
                final score = character.abilityScores[ability] ?? 10;
                final modifier = character.getModifier(ability);
                final color = abilityColors[ability] ?? theme.colorScheme.primary;
                
                return _AbilityBox(
                  name: ability.substring(0, 3).toUpperCase(),
                  score: score,
                  modifier: modifier,
                  color: color,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _AbilityBox extends StatelessWidget {
  final String name;
  final int score;
  final int modifier;
  final Color color;

  const _AbilityBox({
    required this.name,
    required this.score,
    required this.modifier,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      width: (MediaQuery.of(context).size.width - 64) / 3,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            name,
            style: theme.textTheme.labelMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$score',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              modifier >= 0 ? '+$modifier' : '$modifier',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillsSection extends StatelessWidget {
  final Character character;

  const _SkillsSection({required this.character});

  static const skills = [
    {'name': 'Acrobatics', 'ability': 'Dexterity'},
    {'name': 'Animal Handling', 'ability': 'Wisdom'},
    {'name': 'Arcana', 'ability': 'Intelligence'},
    {'name': 'Athletics', 'ability': 'Strength'},
    {'name': 'Deception', 'ability': 'Charisma'},
    {'name': 'History', 'ability': 'Intelligence'},
    {'name': 'Insight', 'ability': 'Wisdom'},
    {'name': 'Intimidation', 'ability': 'Charisma'},
    {'name': 'Investigation', 'ability': 'Intelligence'},
    {'name': 'Medicine', 'ability': 'Wisdom'},
    {'name': 'Nature', 'ability': 'Intelligence'},
    {'name': 'Perception', 'ability': 'Wisdom'},
    {'name': 'Performance', 'ability': 'Charisma'},
    {'name': 'Persuasion', 'ability': 'Charisma'},
    {'name': 'Religion', 'ability': 'Intelligence'},
    {'name': 'Sleight of Hand', 'ability': 'Dexterity'},
    {'name': 'Stealth', 'ability': 'Dexterity'},
    {'name': 'Survival', 'ability': 'Wisdom'},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Skills',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            ...skills.take(8).map((skill) {
              final isProficient = character.skillProficiencies.any(
                (p) => p.name == skill['name'] && p.isProficient
              );
              final modifier = character.getSkillModifier(skill['name']!);
              
              return _SkillRow(
                name: skill['name']!,
                ability: skill['ability']!.substring(0, 3).toUpperCase(),
                modifier: modifier,
                isProficient: isProficient,
              );
            }),
            // Show expansion hint
            TextButton(
              onPressed: () {
                // TODO: Show all skills
              },
              child: const Text('Show all skills'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SkillRow extends StatelessWidget {
  final String name;
  final String ability;
  final int modifier;
  final bool isProficient;

  const _SkillRow({
    required this.name,
    required this.ability,
    required this.modifier,
    required this.isProficient,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            child: isProficient
                ? Icon(Icons.check_circle, size: 16, color: theme.colorScheme.primary)
                : Icon(Icons.circle_outlined, size: 16, color: theme.colorScheme.outline),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              name,
              style: theme.textTheme.bodyMedium,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              ability,
              style: theme.textTheme.labelSmall,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            modifier >= 0 ? '+$modifier' : '$modifier',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _SavingThrowsSection extends StatelessWidget {
  final Character character;

  const _SavingThrowsSection({required this.character});

  static const saves = ['Strength', 'Dexterity', 'Constitution', 'Intelligence', 'Wisdom', 'Charisma'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Saving Throws',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: saves.map((save) {
                final isProficient = character.savingThrowProficiencies.any(
                  (p) => p.name == save && p.isProficient
                );
                final modifier = character.getSavingThrow(save);
                
                return _SavingThrowChip(
                  ability: save,
                  modifier: modifier,
                  isProficient: isProficient,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _SavingThrowChip extends StatelessWidget {
  final String ability;
  final int modifier;
  final bool isProficient;

  const _SavingThrowChip({
    required this.ability,
    required this.modifier,
    required this.isProficient,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isProficient 
            ? theme.colorScheme.primaryContainer 
            : theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isProficient) ...[
            Icon(Icons.star, size: 14, color: theme.colorScheme.primary),
            const SizedBox(width: 4),
          ],
          Text(
            ability.substring(0, 3).toUpperCase(),
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            modifier >= 0 ? '+$modifier' : '$modifier',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _CombatInfoSection extends StatelessWidget {
  final Character character;

  const _CombatInfoSection({required this.character});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Combat',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _InfoRow(label: 'Armor Class', value: '${character.armorClass}'),
            _InfoRow(label: 'Initiative', value: '${character.initiative >= 0 ? "+" : ""}${character.initiative}'),
            _InfoRow(label: 'Speed', value: '${character.baseSpeed} ft'),
            _InfoRow(label: 'Hit Dice', value: '${character.hitDiceTotal}${character.hitDiceType}'),
            _InfoRow(label: 'Total Wealth', value: '${character.totalWealth} cp'),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: theme.textTheme.bodyMedium),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _PersonalitySection extends StatelessWidget {
  final Character character;

  const _PersonalitySection({required this.character});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personality',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            if (character.personalityTraits?.isNotEmpty == true)
              _PersonalityBlock(title: 'Personality Traits', content: character.personalityTraits!),
            if (character.ideals?.isNotEmpty == true)
              _PersonalityBlock(title: 'Ideals', content: character.ideals!),
            if (character.bonds?.isNotEmpty == true)
              _PersonalityBlock(title: 'Bonds', content: character.bonds!),
            if (character.flaws?.isNotEmpty == true)
              _PersonalityBlock(title: 'Flaws', content: character.flaws!),
            if (character.personalityTraits?.isEmpty == true &&
                character.ideals?.isEmpty == true &&
                character.bonds?.isEmpty == true &&
                character.flaws?.isEmpty == true)
              Text(
                'No personality details added yet.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontStyle: FontStyle.italic,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PersonalityBlock extends StatelessWidget {
  final String title;
  final String content;

  const _PersonalityBlock({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            content,
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
