import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/character.dart';
import '../../../data/repositories/character_repository.dart';

// Events
abstract class CharacterEvent extends Equatable {
  const CharacterEvent();
  
  @override
  List<Object?> get props => [];
}

class LoadCharacters extends CharacterEvent {}

class CreateCharacter extends CharacterEvent {
  final Character character;
  
  const CreateCharacter(this.character);
  
  @override
  List<Object?> get props => [character];
}

class SelectCharacter extends CharacterEvent {
  final Character character;
  
  const SelectCharacter(this.character);
  
  @override
  List<Object?> get props => [character];
}

class UpdateCharacter extends CharacterEvent {
  final Character character;
  
  const UpdateCharacter(this.character);
  
  @override
  List<Object?> get props => [character];
}

class DeleteCharacter extends CharacterEvent {
  final String characterId;
  
  const DeleteCharacter(this.characterId);
  
  @override
  List<Object?> get props => [characterId];
}

class ToggleCharacterPublic extends CharacterEvent {
  final String characterId;
  final bool isPublic;
  
  const ToggleCharacterPublic(this.characterId, this.isPublic);
  
  @override
  List<Object?> get props => [characterId, isPublic];
}

// States
abstract class CharacterState extends Equatable {
  const CharacterState();
  
  @override
  List<Object?> get props => [];
}

class CharacterInitial extends CharacterState {}

class CharacterLoading extends CharacterState {
  final List<Character> characters;
  
  const CharacterLoading({this.characters = const []});
  
  @override
  List<Object?> get props => [characters];
}

class CharacterLoaded extends CharacterState {
  final List<Character> characters;
  final Character? selectedCharacter;
  
  const CharacterLoaded({
    required this.characters,
    this.selectedCharacter,
  });
  
  @override
  List<Object?> get props => [characters, selectedCharacter];
  
  CharacterLoaded copyWith({
    List<Character>? characters,
    Character? selectedCharacter,
  }) {
    return CharacterLoaded(
      characters: characters ?? this.characters,
      selectedCharacter: selectedCharacter ?? this.selectedCharacter,
    );
  }
}

class CharacterError extends CharacterState {
  final String message;
  
  const CharacterError(this.message);
  
  @override
  List<Object?> get props => [message];
}

// BLoC
class CharacterBloc extends Bloc<CharacterEvent, CharacterState> {
  final CharacterRepository _characterRepository;
  
  CharacterBloc({required CharacterRepository characterRepository})
      : _characterRepository = characterRepository,
        super(CharacterInitial()) {
    on<LoadCharacters>(_onLoadCharacters);
    on<CreateCharacter>(_onCreateCharacter);
    on<SelectCharacter>(_onSelectCharacter);
    on<UpdateCharacter>(_onUpdateCharacter);
    on<DeleteCharacter>(_onDeleteCharacter);
    on<ToggleCharacterPublic>(_onToggleCharacterPublic);
  }
  
  Future<void> _onLoadCharacters(
    LoadCharacters event,
    Emitter<CharacterState> emit,
  ) async {
    emit(CharacterLoading());
    try {
      final characters = await _characterRepository.getAllCharacters();
      emit(CharacterLoaded(characters: characters));
    } catch (e) {
      emit(CharacterError(e.toString()));
    }
  }
  
  Future<void> _onCreateCharacter(
    CreateCharacter event,
    Emitter<CharacterState> emit,
  ) async {
    final currentState = state;
    if (currentState is CharacterLoaded) {
      try {
        await _characterRepository.saveCharacter(event.character);
        
        final characters = [...currentState.characters, event.character];
        emit(currentState.copyWith(
          characters: characters,
          selectedCharacter: event.character,
        ));
      } catch (e) {
        emit(CharacterError(e.toString()));
      }
    }
  }
  
  void _onSelectCharacter(
    SelectCharacter event,
    Emitter<CharacterState> emit,
  ) {
    final currentState = state;
    if (currentState is CharacterLoaded) {
      emit(currentState.copyWith(selectedCharacter: event.character));
    }
  }
  
  Future<void> _onUpdateCharacter(
    UpdateCharacter event,
    Emitter<CharacterState> emit,
  ) async {
    final currentState = state;
    if (currentState is CharacterLoaded) {
      try {
        final updatedCharacter = event.character.copyWith(
          updatedAt: DateTime.now(),
        );
        
        await _characterRepository.saveCharacter(updatedCharacter);
        
        final characters = currentState.characters.map((c) {
          return c.id == updatedCharacter.id ? updatedCharacter : c;
        }).toList();
        
        emit(currentState.copyWith(
          characters: characters,
          selectedCharacter: updatedCharacter,
        ));
      } catch (e) {
        emit(CharacterError(e.toString()));
      }
    }
  }
  
  Future<void> _onDeleteCharacter(
    DeleteCharacter event,
    Emitter<CharacterState> emit,
  ) async {
    final currentState = state;
    if (currentState is CharacterLoaded) {
      try {
        await _characterRepository.deleteCharacter(event.characterId);
        
        final characters = currentState.characters
            .where((c) => c.id != event.characterId)
            .toList();
        
        emit(CharacterLoaded(
          characters: characters,
          selectedCharacter: currentState.selectedCharacter?.id == event.characterId
              ? null
              : currentState.selectedCharacter,
        ));
      } catch (e) {
        emit(CharacterError(e.toString()));
      }
    }
  }
  
  Future<void> _onToggleCharacterPublic(
    ToggleCharacterPublic event,
    Emitter<CharacterState> emit,
  ) async {
    final currentState = state;
    if (currentState is CharacterLoaded) {
      try {
        final character = currentState.characters.firstWhere(
          (c) => c.id == event.characterId,
        );
        
        final updatedCharacter = character.copyWith(
          isPublic: event.isPublic,
          updatedAt: DateTime.now(),
        );
        
        await _characterRepository.saveCharacter(updatedCharacter);
        
        final characters = currentState.characters.map((c) {
          return c.id == updatedCharacter.id ? updatedCharacter : c;
        }).toList();
        
        emit(currentState.copyWith(characters: characters));
      } catch (e) {
        emit(CharacterError(e.toString()));
      }
    }
  }
}
