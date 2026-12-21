import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/page_title.dart';
import '../../../../shared/labels.dart';
import '../../controller/routine_providers.dart';
import '../../controller/today_overview_providers.dart';
import '../../controller/today_view_controller.dart';
import '../../../gift_hour/boundary/widgets/gift_hour_card.dart';
import 'today_column_selector.dart';
import 'today_recovery_card.dart';
import 'today_overview_cards.dart';
import 'today_routine_list.dart';

/// Loading, error or the board of today.
class TodayBody extends ConsumerWidget {
  const TodayBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(todayRoutinesProvider).when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(child: Text('Error: $error')),
          data: (items) => ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageMargin,
              AppSpacing.sm,
              AppSpacing.pageMargin,
              96,
            ),
            children: [
              PageTitle(title: 'Hoy', subtitle: spanishDate(DateTime.now())),
              const SizedBox(height: AppSpacing.lg),
              TodayOverviewCards(
                overview: ref.watch(todayOverviewProvider),
                items: items,
                next: ref.watch(todayNextRoutineProvider),
                onOpen: (item) => context.push('/today/${item.routine.id}'),
              ),
              if (ref.watch(pendingRecoveryProvider) case final pending?) ...[
                const SizedBox(height: AppSpacing.lg),
                TodayRecoveryCard(pending: pending),
              ],
              const SizedBox(height: AppSpacing.lg),
              const GiftHourCard(),
              const SizedBox(height: AppSpacing.lg),
              const TodayColumnSelector(),
              const SizedBox(height: AppSpacing.md),
              if (items.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                  child: Text(
                    'No tienes rutinas para hoy. Crea una con "Nueva rutina".',
                    textAlign: TextAlign.center,
                  ),
                ),
              const TodayRoutineList(),
              TextButton(
                onPressed: () => context.push('/routines'),
                child: const Text('Ver todas mis rutinas'),
              ),
            ],
          ),
        );
  }
}
