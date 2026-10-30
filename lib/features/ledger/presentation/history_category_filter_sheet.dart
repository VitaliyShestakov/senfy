import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/category_filter_sheet_tokens.dart';
import '../../../shared/theme/neutral_surface_theme.dart';
import '../../../shared/theme/selection_grid_tokens.dart';
import '../../../shared/theme/sheet_header_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../../../shared/ui_kit/selection_grid_tile.dart';
import '../../../shared/ui_kit/selection_tile.dart';
import '../../../shared/ui_kit/sheet_header.dart';
import 'category_visuals.dart';
import 'history_category_filter_bloc/history_category_filter_bloc.dart';
import 'home_bloc/home_bloc.dart';
import 'ledger_widgets.dart';

Future<HistoryCategorySelection?> showHistoryCategoryFilter(
  BuildContext context,
) {
  final home = context.read<HomeBloc>();
  return showModalBottomSheet<HistoryCategorySelection>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: false,
    shape: const RoundedRectangleBorder(
      borderRadius: AppSheetHeaderTokens.borderRadius,
    ),
    clipBehavior: .antiAlias,
    sheetAnimationStyle: AppMotion.quickSheet,
    backgroundColor: AppNeutralSurfaceTheme.backgroundFor(
      context.theme.brightness,
    ),
    elevation: 0,
    constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
    builder: (context) {
      final state = home.state;
      final options = _categoryOptions(state, context.l10n);
      return Theme(
        data: AppNeutralSurfaceTheme.build(context.theme),
        child: BlocProvider<HomeBloc>.value(
          value: home,
          child: BlocProvider<HistoryCategoryFilterBloc>(
            create: (_) => HistoryCategoryFilterBloc(
              options: options,
              selectedCategoryIds: state.categoryIds,
            ),
            child: const _HistoryCategoryFilterSheet(),
          ),
        ),
      );
    },
  );
}

List<HistoryCategoryOption> _categoryOptions(
  HomeState state,
  AppLocalizations strings,
) => List<HistoryCategoryOption>.unmodifiable(
  state.historyCategories.map(
    (category) => HistoryCategoryOption(
      category: category,
      label: category.label(strings),
    ),
  ),
);

class _HistoryCategoryFilterSheet extends StatefulWidget {
  const _HistoryCategoryFilterSheet();

  @override
  State<_HistoryCategoryFilterSheet> createState() =>
      _HistoryCategoryFilterSheetState();
}

class _HistoryCategoryFilterSheetState
    extends State<_HistoryCategoryFilterSheet> {
  final TextEditingController search = .new();
  final DraggableScrollableController _sheetController = .new();
  double? _dragStartSize;
  double _dragDistance = 0;
  bool _closing = false;

  @override
  void dispose() {
    search.dispose();
    _sheetController.dispose();
    super.dispose();
  }

  void _startHeaderDrag(DragStartDetails details) {
    if (!_sheetController.isAttached || _closing) {
      return;
    }
    _dragStartSize = _sheetController.size;
    _dragDistance = 0;
    _sheetController.jumpTo(_sheetController.size);
    FocusScope.of(context).unfocus();
  }

  void _updateHeaderDrag(
    DragUpdateDetails details,
    double height,
    double minimumSize,
  ) {
    if (_dragStartSize == null ||
        !_sheetController.isAttached ||
        _closing ||
        height <= 0) {
      return;
    }
    _dragDistance += details.delta.dy;
    _sheetController.jumpTo(
      (_sheetController.size - details.delta.dy / height)
          .clamp(minimumSize, 1.0)
          .toDouble(),
    );
  }

  void _endHeaderDrag(
    DragEndDetails details,
    double initialSize,
    double minimumSize,
  ) {
    final startSize = _dragStartSize;
    _dragStartSize = null;
    if (startSize == null || !_sheetController.isAttached || _closing) {
      return;
    }
    final size = _sheetController.size;
    final velocity = details.velocity.pixelsPerSecond.dy;
    final atInitial =
        size <= initialSize + AppCategoryFilterSheetTokens.extentTolerance;
    final startedAtInitial =
        startSize <= initialSize + AppCategoryFilterSheetTokens.extentTolerance;
    if (size < (minimumSize + initialSize) / 2 ||
        (atInitial && velocity > AppCategoryFilterSheetTokens.flingVelocity) ||
        (startedAtInitial &&
            atInitial &&
            _dragDistance > AppCategoryFilterSheetTokens.closeDistance)) {
      _close();
      return;
    }
    final destination = switch (velocity) {
      < -AppCategoryFilterSheetTokens.flingVelocity => 1.0,
      > AppCategoryFilterSheetTokens.flingVelocity => initialSize,
      _ => size >= (initialSize + 1) / 2 ? 1.0 : initialSize,
    };
    _snapTo(destination);
  }

  void _cancelHeaderDrag(double minimumSize) {
    final startSize = _dragStartSize;
    _dragStartSize = null;
    if (startSize != null) {
      _snapTo(startSize.clamp(minimumSize, 1.0).toDouble());
    }
  }

  void _snapTo(double size) {
    if (!_sheetController.isAttached ||
        _closing ||
        ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    if (AppCategoryFilterSheetTokens.reduceMotionFor(context)) {
      _sheetController.jumpTo(size);
    } else {
      unawaited(
        _sheetController.animateTo(
          size,
          duration: AppCategoryFilterSheetTokens.snapDuration,
          curve: AppCategoryFilterSheetTokens.snapCurve,
        ),
      );
    }
  }

  void _close() {
    if (_closing || !mounted || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    _closing = true;
    Navigator.pop<HistoryCategorySelection>(context);
  }

  @override
  Widget build(BuildContext context) => BlocListener<HomeBloc, HomeState>(
    listenWhen: (previous, current) =>
        previous.ledger != current.ledger || previous.type != current.type,
    listener: (context, state) => context.read<HistoryCategoryFilterBloc>().add(
      HistoryCategoryOptionsChanged(
        options: _categoryOptions(state, context.l10n),
      ),
    ),
    child: BlocBuilder<HistoryCategoryFilterBloc, HistoryCategoryFilterState>(
      builder: (context, state) {
        final bloc = context.read<HistoryCategoryFilterBloc>();
        final options = state.visibleOptions;
        return Padding(
          padding: .only(bottom: context.viewInsets.bottom),
          child: SafeArea(
            top: false,
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Keep the original pixel height, including on safe-area devices.
                final initialSize =
                    (context.screenSize.height *
                            AppCategoryFilterSheetTokens.initialFraction /
                            constraints.maxHeight)
                        .clamp(0.0, 1.0);
                final minimumHeight =
                    AppCategoryFilterSheetTokens.minimumHeight *
                    context.textScaler.scale(14) /
                    14;
                final minimumSize = math.min(
                  initialSize,
                  math.max(
                    AppCategoryFilterSheetTokens.minimumFraction,
                    minimumHeight / constraints.maxHeight,
                  ),
                );
                return DraggableScrollableSheet(
                  controller: _sheetController,
                  initialChildSize: initialSize,
                  minChildSize: minimumSize,
                  maxChildSize: 1,
                  expand: false,
                  snap: true,
                  snapSizes: initialSize > minimumSize && initialSize < 1
                      ? <double>[initialSize]
                      : null,
                  shouldCloseOnMinExtent: false,
                  builder: (context, scrollController) => Column(
                    children: [
                      _dragHeader(
                        context,
                        height: constraints.maxHeight,
                        initialSize: initialSize,
                        minimumSize: minimumSize,
                      ),
                      Expanded(
                        child: CustomScrollView(
                          controller: scrollController,
                          physics: const AlwaysScrollableScrollPhysics(),
                          keyboardDismissBehavior: .onDrag,
                          slivers: [
                            SliverToBoxAdapter(
                              child: _filters(context, state, bloc),
                            ),
                            if (options.isEmpty)
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: const .all(AppSpacing.lg),
                                  child: AppEmptyState(
                                    icon: Icons.search_off_rounded,
                                    title: context.l10n.noMatchingCategories,
                                    message:
                                        context.l10n.tryAnotherCategoryQuery,
                                  ),
                                ),
                              )
                            else
                              SliverPadding(
                                padding: const .fromLTRB(
                                  AppSpacing.xxl,
                                  AppSpacing.lg,
                                  AppSpacing.xxl,
                                  AppSpacing.xxl,
                                ),
                                sliver: SliverLayoutBuilder(
                                  builder: (context, gridConstraints) => SliverGrid.builder(
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount:
                                              AppSelectionGridTokens.columnsFor(
                                                context,
                                                gridConstraints.crossAxisExtent,
                                              ),
                                          mainAxisExtent:
                                              AppSelectionGridTokens.extentFor(
                                                context,
                                                withSubtitle: true,
                                              ),
                                          mainAxisSpacing:
                                              AppSelectionGridTokens.gap,
                                          crossAxisSpacing:
                                              AppSelectionGridTokens.gap,
                                        ),
                                    itemCount: options.length,
                                    itemBuilder: (context, index) {
                                      final option = options[index];
                                      final category = option.category;
                                      final typeLabel =
                                          category.type == .expense
                                          ? context.l10n.expense
                                          : context.l10n.income;
                                      return AppSelectionGridTile(
                                        key: ValueKey<String>(category.id),
                                        mode: .multiple,
                                        leading: CategoryAvatar(
                                          category,
                                          size:
                                              AppSelectionGridTokens.avatarSize,
                                          iconSize:
                                              AppSelectionGridTokens.iconSize,
                                        ),
                                        title: option.label,
                                        subtitle: category.archived
                                            ? '$typeLabel · ${context.l10n.archived}'
                                            : typeLabel,
                                        selected: state.selectedCategoryIds
                                            .contains(category.id),
                                        onTap: () => bloc.add(
                                          HistoryCategoryToggled(category.id),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const Divider(),
                      Padding(
                        padding: const .all(AppSpacing.xxl),
                        child: LayoutBuilder(
                          builder: (context, footerConstraints) => Row(
                            children: [
                              Expanded(
                                child: Semantics(
                                  liveRegion: true,
                                  child: Text(
                                    state.selectedCategoryIds.isEmpty
                                        ? context.l10n.allCategories
                                        : context.l10n.selectedCategoriesCount(
                                            state.selectedCategoryIds.length,
                                          ),
                                    textAlign: .start,
                                    style:
                                        AppSelectionGridTokens.selectionCountFor(
                                          context,
                                        ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.lg),
                              ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxWidth:
                                      footerConstraints.maxWidth *
                                      AppSelectionGridTokens
                                          .applyMaxWidthFraction,
                                ),
                                child: AppPrimaryButton.icon(
                                  style: AppSelectionGridTokens.applyStyleFor(
                                    context,
                                  ),
                                  onPressed: () => Navigator.pop(
                                    context,
                                    HistoryCategorySelection(
                                      state.selectedCategoryIds,
                                    ),
                                  ),
                                  icon: const Icon(
                                    Icons.check_rounded,
                                    size: 18,
                                  ),
                                  label: Text(
                                    context.l10n.applyFilters,
                                    textAlign: .center,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    ),
  );

  Widget _dragHeader(
    BuildContext context, {
    required double height,
    required double initialSize,
    required double minimumSize,
  }) => Semantics(
    header: true,
    onIncrease: () => _snapTo(1),
    onDecrease: () {
      if (_sheetController.isAttached &&
          _sheetController.size >
              initialSize + AppCategoryFilterSheetTokens.extentTolerance) {
        _snapTo(initialSize);
      } else {
        _close();
      }
    },
    onDismiss: _close,
    child: GestureDetector(
      behavior: .opaque,
      onVerticalDragStart: _startHeaderDrag,
      onVerticalDragUpdate: (details) =>
          _updateHeaderDrag(details, height, minimumSize),
      onVerticalDragEnd: (details) =>
          _endHeaderDrag(details, initialSize, minimumSize),
      onVerticalDragCancel: () => _cancelHeaderDrag(minimumSize),
      child: AppSheetHeader(title: context.l10n.categories, onClose: _close),
    ),
  );

  Widget _filters(
    BuildContext context,
    HistoryCategoryFilterState state,
    HistoryCategoryFilterBloc bloc,
  ) {
    final allSelected = state.selectedCategoryIds.isEmpty;
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          AppTextField(
            controller: search,
            autocorrect: false,
            textInputAction: .search,
            onChanged: (value) => bloc.add(HistoryCategorySearchChanged(value)),
            decoration: InputDecoration(
              hintText: context.l10n.searchCategories,
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: state.query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: context.l10n.clearSearch,
                      onPressed: () {
                        search.clear();
                        bloc.add(const HistoryCategorySearchChanged(''));
                      },
                      icon: const Icon(Icons.close_rounded),
                    ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            padding: .zero,
            border: AppSelectionGridTokens.outlineFor(
              context,
              selected: allSelected,
            ),
            child: AppSelectionTile(
              mode: .multiple,
              leading: AppTintedIcon(
                icon: Icons.category_outlined,
                color: allSelected
                    ? context.colorScheme.primary
                    : context.colorScheme.onSurfaceVariant,
                size: AppSelectionGridTokens.avatarSize,
                iconSize: AppSelectionGridTokens.iconSize,
              ),
              title: context.l10n.allCategories,
              selected: allSelected,
              onTap: () => bloc.add(const HistoryAllCategoriesSelected()),
            ),
          ),
        ],
      ),
    );
  }
}
