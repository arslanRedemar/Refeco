import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/dialog_utils.dart';
import '../providers/meal_plan_providers.dart';

Future<String?> _showRenameDialog(
    BuildContext context, String currentName) async {
  final controller = TextEditingController(text: currentName);
  return showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('플랜 이름 수정'),
      content: TextField(
        controller: controller,
        decoration: const InputDecoration(labelText: '이름'),
        autofocus: true,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('취소'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(controller.text.trim()),
          child: const Text('저장'),
        ),
      ],
    ),
  );
}

class MealPlanScreen extends ConsumerWidget {
  const MealPlanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plansAsync = ref.watch(mealPlansProvider);
    final dateFormat = DateFormat('MM.dd');

    return Scaffold(
      appBar: AppBar(title: const Text('식단 플랜')),
      body: plansAsync.when(
        data: (plans) {
          if (plans.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.calendar_month_outlined,
                      size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text('식단 플랜이 없습니다.',
                      style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text('플랜 자동 생성'),
                    onPressed: () => context.push('/meal-plan/generate'),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: plans.length,
            itemBuilder: (context, index) {
              final plan = plans[index];
              return Opacity(
                opacity: plan.isActive ? 1.0 : 0.5,
                child: Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () => context.push('/meal-plan/${plan.id}'),
                  borderRadius:
                      const BorderRadius.all(Radius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .primaryContainer,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.calendar_month,
                            color:
                                Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                plan.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${dateFormat.format(plan.startDate)} - ${dateFormat.format(plan.endDate)} · ${plan.durationDays}일',
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 12),
                              ),
                              Text(
                                '총 ${plan.entries.length}끼',
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuButton<String>(
                          onSelected: (value) async {
                            if (value == 'rename') {
                              final newName =
                                  await _showRenameDialog(
                                      context, plan.name);
                              if (newName != null &&
                                  newName.isNotEmpty &&
                                  context.mounted) {
                                await ref
                                    .read(mealPlanNotifierProvider
                                        .notifier)
                                    .renamePlan(plan.id, newName);
                              }
                            } else if (value == 'toggle') {
                              await ref
                                  .read(mealPlanNotifierProvider
                                      .notifier)
                                  .toggleActive(
                                      plan.id, !plan.isActive);
                            } else if (value == 'delete') {
                              final confirmed =
                                  await showDeleteConfirmDialog(
                                context,
                                title: '식단 플랜 삭제',
                                content:
                                    '${plan.name}을(를) 삭제하시겠습니까?',
                              );
                              if (confirmed && context.mounted) {
                                await ref
                                    .read(mealPlanNotifierProvider
                                        .notifier)
                                    .deletePlan(plan.id);
                                if (context.mounted) {
                                  showSuccessSnackBar(context,
                                      '${plan.name}이(가) 삭제되었습니다.');
                                }
                              }
                            }
                          },
                          itemBuilder: (ctx) => [
                            const PopupMenuItem(
                              value: 'rename',
                              child: Text('이름 수정'),
                            ),
                            PopupMenuItem(
                              value: 'toggle',
                              child: Text(plan.isActive
                                  ? '비활성화'
                                  : '활성화'),
                            ),
                            const PopupMenuItem(
                              value: 'delete',
                              child: Text('삭제',
                                  style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
            },
          );
        },
        loading: () =>
            const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('오류: $e')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.auto_awesome),
        label: const Text('플랜 생성'),
        onPressed: () => context.push('/meal-plan/generate'),
      ),
    );
  }
}
