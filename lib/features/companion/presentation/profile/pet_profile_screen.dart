import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/features/companion/domain/companion_repository.dart';
import 'package:senfy/features/companion/presentation/profile/bloc/pet_profile_bloc.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/inputs/app_text_form_field.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';

class PetProfileScreen extends StatelessWidget {
  const PetProfileScreen({super.key, required this.progress});

  final CompanionProgress progress;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => PetProfileBloc(
      repository: context.read<CompanionRepository>(),
      species: progress.species ?? .cat,
    ),
    child: _PetProfileView(initialName: progress.name),
  );
}

class _PetProfileView extends StatefulWidget {
  const _PetProfileView({required this.initialName});

  final String initialName;

  @override
  State<_PetProfileView> createState() => _PetProfileViewState();
}

class _PetProfileViewState extends State<_PetProfileView> {
  late final TextEditingController _name;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<PetProfileBloc, PetProfileState>(
        listenWhen: (previous, current) => !previous.saved && current.saved,
        listener: (context, state) => Navigator.pop(context),
        builder: (context, state) => Scaffold(
          appBar: AppBar(title: Text(context.l10n.companionProfile)),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
              child: ListView(
                padding: AppSpacing.page,
                children: [
                  Text(
                    context.l10n.companionIntroTitle,
                    style: context.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(context.l10n.companionIntroDescription),
                  const SizedBox(height: AppSpacing.xxl),
                  Row(
                    crossAxisAlignment: .start,
                    children: List<Widget>.generate(PetSpecies.values.length, (
                      index,
                    ) {
                      final species = PetSpecies.values[index];
                      return Expanded(
                        child: Padding(
                          padding: const .all(AppSpacing.xs),
                          child: _SpeciesCard(
                            species: species,
                            selected: state.species == species,
                            onSelected: state.saving
                                ? null
                                : () => context.read<PetProfileBloc>().add(
                                    PetSpeciesSelected(species),
                                  ),
                          ),
                        ),
                      );
                    }, growable: false),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  AppTextFormField(
                    controller: _name,
                    maxLength: 24,
                    maxLines: 1,
                    enabled: !state.saving,
                    decoration: InputDecoration(
                      labelText: context.l10n.name,
                      hintText: context.l10n.companionNameHint,
                      errorText: switch (state.failure) {
                        .name => context.l10n.companionNameHint,
                        .storage => context.l10n.errorGeneric,
                        null => null,
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  AppPrimaryButton(
                    onPressed: state.saving
                        ? null
                        : () => context.read<PetProfileBloc>().add(
                            PetProfileSubmitted(_name.text),
                          ),
                    child: Text(context.l10n.continueAction),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}

class _SpeciesCard extends StatelessWidget {
  const _SpeciesCard({
    required this.species,
    required this.selected,
    required this.onSelected,
  });

  final PetSpecies species;
  final bool selected;
  final VoidCallback? onSelected;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    button: true,
    child: AppCard(
      padding: .zero,
      border: BorderSide(
        color: selected
            ? context.colorScheme.primary
            : context.colorScheme.outlineVariant,
        width: selected ? 2 : 1,
      ),
      child: InkWell(
        onTap: onSelected,
        child: Padding(
          padding: const .all(AppSpacing.md),
          child: Column(
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: Image.asset(
                  'assets/companion/${species.code}_neutral.png',
                  cacheWidth: 512,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(context.l10n.companionSpecies(species.code)),
              const SizedBox(height: AppSpacing.sm),
              Icon(
                selected ? Icons.check_circle_rounded : Icons.circle_outlined,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
