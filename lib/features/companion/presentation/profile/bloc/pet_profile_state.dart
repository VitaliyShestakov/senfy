import 'package:senfy/features/companion/domain/companion.dart';

enum PetProfileFailure { name, storage }

class PetProfileState {
  const PetProfileState({
    required this.species,
    this.saving = false,
    this.saved = false,
    this.failure,
  });

  final PetSpecies species;
  final bool saving;
  final bool saved;
  final PetProfileFailure? failure;
}
