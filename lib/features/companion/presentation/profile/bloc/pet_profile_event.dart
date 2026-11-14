import 'package:senfy/features/companion/domain/companion.dart';

sealed class PetProfileEvent {
  const PetProfileEvent();
}

final class PetSpeciesSelected extends PetProfileEvent {
  const PetSpeciesSelected(this.species);

  final PetSpecies species;
}

final class PetProfileSubmitted extends PetProfileEvent {
  const PetProfileSubmitted(this.name);

  final String name;
}
