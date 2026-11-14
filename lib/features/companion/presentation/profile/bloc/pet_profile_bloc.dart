import 'package:characters/characters.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/features/companion/domain/companion_repository.dart';
import 'package:senfy/features/companion/presentation/profile/bloc/pet_profile_event.dart';
import 'package:senfy/features/companion/presentation/profile/bloc/pet_profile_state.dart';

export 'package:senfy/features/companion/presentation/profile/bloc/pet_profile_event.dart';
export 'package:senfy/features/companion/presentation/profile/bloc/pet_profile_state.dart';

class PetProfileBloc extends Bloc<PetProfileEvent, PetProfileState> {
  PetProfileBloc({required this.repository, required PetSpecies species})
    : super(PetProfileState(species: species)) {
    on<PetSpeciesSelected>(_onSpeciesSelected);
    on<PetProfileSubmitted>(_onSubmitted);
  }

  final CompanionRepository repository;

  void _onSpeciesSelected(
    PetSpeciesSelected event,
    Emitter<PetProfileState> emit,
  ) {
    if (!state.saving) {
      emit(PetProfileState(species: event.species));
    }
  }

  Future<void> _onSubmitted(
    PetProfileSubmitted event,
    Emitter<PetProfileState> emit,
  ) async {
    if (state.saving || state.saved) {
      return;
    }
    final name = event.name.trim();
    final species = state.species;
    if (name.isEmpty ||
        name.characters.length > 24 ||
        name.contains(RegExp(r'[\x00-\x1f\x7f]'))) {
      emit(PetProfileState(species: species, failure: .name));
      return;
    }
    emit(PetProfileState(species: species, saving: true));
    try {
      await repository.update(
        (current) => current.copyWith(species: species, name: name),
      );
      if (!emit.isDone) {
        emit(PetProfileState(species: species, saved: true));
      }
    } catch (_) {
      if (!emit.isDone) {
        emit(PetProfileState(species: species, failure: .storage));
      }
    }
  }
}
