import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/di/injection.dart';
import '../../../core/l10n/l10n_extension.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/stamp_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../catalog/domain/animal.dart';
import '../../catalog/domain/catalog_repository.dart';
import 'widgets/flow_scaffold.dart';

/// 3.7 — "Discordou. Então qual bicho você é?" Pick a catalog animal or invent
/// a codename.
class SelectorPage extends StatefulWidget {
  const SelectorPage({super.key, required this.token});

  final String token;

  @override
  State<SelectorPage> createState() => _SelectorPageState();
}

class _SelectorPageState extends State<SelectorPage> {
  final TextEditingController _codename = TextEditingController();
  late final Future<List<Animal>> _animals = getIt<CatalogRepository>().getAnimals();

  Animal? _selected;

  @override
  void initState() {
    super.initState();
    _codename.addListener(() {
      if (_codename.text.trim().isNotEmpty && _selected != null) {
        setState(() => _selected = null); // typing a codename clears chip choice
      } else {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _codename.dispose();
    super.dispose();
  }

  String? get _chosenName {
    final String typed = _codename.text.trim();
    if (typed.isNotEmpty) return typed;
    return _selected?.name;
  }

  String get _chosenId {
    final String typed = _codename.text.trim();
    if (typed.isNotEmpty) {
      return typed.toLowerCase().replaceAll(RegExp(r'\s+'), '-');
    }
    return _selected?.id ?? '';
  }

  void _submit() {
    final String? name = _chosenName;
    if (name == null) return;
    context.push(
      '${Routes.authFor(widget.token)}?animal=${Uri.encodeComponent(name)}&animalId=$_chosenId',
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppL10n l10n = context.l10n;
    return FlowScaffold(
      showBack: true,
      bottom: StampButton(
        label: l10n.selectorButton,
        enabled: _chosenName != null,
        onPressed: _submit,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SizedBox(height: 12),
          Text(l10n.selectorTitle, style: AppTypography.display(36)),
          const SizedBox(height: 14),
          Text(l10n.selectorBody, style: AppTypography.hanken(fontSize: 15, height: 1.4, color: AppColors.inkMuted)),
          const SizedBox(height: 20),
          TextField(
            controller: _codename,
            style: AppTypography.hanken(fontSize: 16, fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              hintText: l10n.selectorInputHint,
              hintStyle: AppTypography.hanken(fontSize: 16, color: AppColors.inkMuted),
              contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100),
                borderSide: const BorderSide(color: AppColors.tinta, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100),
                borderSide: const BorderSide(color: AppColors.vermelhao, width: 2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          FutureBuilder<List<Animal>>(
            future: _animals,
            builder: (BuildContext context, AsyncSnapshot<List<Animal>> snap) {
              if (!snap.hasData) {
                return const Center(child: CircularProgressIndicator(color: AppColors.vermelhao));
              }
              return Wrap(
                spacing: 10,
                runSpacing: 12,
                children: <Widget>[
                  for (final Animal a in snap.data!)
                    _AnimalChip(
                      animal: a,
                      selected: _selected?.id == a.id,
                      onTap: () {
                        _codename.clear();
                        setState(() => _selected = a);
                      },
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _AnimalChip extends StatelessWidget {
  const _AnimalChip({required this.animal, required this.selected, required this.onTap});

  final Animal animal;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(100),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
        decoration: BoxDecoration(
          color: selected ? AppColors.tinta : Colors.transparent,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: AppColors.tinta, width: 1.5),
        ),
        child: Text(
          animal.name.toUpperCase(),
          style: AppTypography.stamp(
            13,
            color: selected ? AppColors.paper : AppColors.tinta,
          ),
        ),
      ),
    );
  }
}
