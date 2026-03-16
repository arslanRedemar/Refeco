import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../nutrition/domain/entities/user_nutrition_goal.dart';
import '../providers/nutrition_providers.dart';

// ---------------------------------------------------------------------------
// Nutrient spec list for the goal setup screen
// ---------------------------------------------------------------------------

typedef _GoalSpec = ({
  String key,
  String name,
  String unit,
});

/// The 20 tracked nutrients shown in the goal setup list.
const List<_GoalSpec> _goalSpecs = [
  (key: 'calories', name: '에너지', unit: 'kcal'),
  (key: 'protein', name: '단백질', unit: 'g'),
  (key: 'carbohydrates', name: '탄수화물', unit: 'g'),
  (key: 'fat', name: '지방', unit: 'g'),
  (key: 'fiber', name: '식이섬유', unit: 'g'),
  (key: 'sugar', name: '당류', unit: 'g'),
  (key: 'saturatedFat', name: '포화지방', unit: 'g'),
  (key: 'cholesterol', name: '콜레스테롤', unit: 'mg'),
  (key: 'transFat', name: '트랜스지방', unit: 'g'),
  (key: 'sodium', name: '나트륨', unit: 'mg'),
  (key: 'potassium', name: '칼륨', unit: 'mg'),
  (key: 'calcium', name: '칼슘', unit: 'mg'),
  (key: 'iron', name: '철', unit: 'mg'),
  (key: 'zinc', name: '아연', unit: 'mg'),
  (key: 'phosphorus', name: '인', unit: 'mg'),
  (key: 'vitaminA', name: '비타민A', unit: 'ug'),
  (key: 'vitaminC', name: '비타민C', unit: 'mg'),
  (key: 'vitaminD', name: '비타민D', unit: 'ug'),
  (key: 'folate', name: '엽산', unit: 'ug'),
  (key: 'vitaminB12', name: '비타민B12', unit: 'ug'),
];

// ---------------------------------------------------------------------------
// NutritionGoalSetupScreen
// ---------------------------------------------------------------------------

/// Screen for viewing and editing personalised nutrition goals.
///
/// Each row shows the current effective goal and whether it has been
/// manually overridden. Tapping a row opens an inline [AlertDialog] where
/// the user can enter a custom value or restore the automatic calculation.
///
/// The AppBar provides a "전체 초기화" (reset all) button that removes all
/// user overrides after a confirmation dialog.
class NutritionGoalSetupScreen extends ConsumerWidget {
  const NutritionGoalSetupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final effectiveAsync = ref.watch(effectiveGoalsProvider);
    final userGoalsAsync = ref.watch(userNutritionGoalsProvider);

    // Build a quick lookup map: nutrientKey → UserNutritionGoal.
    final Map<String, UserNutritionGoal> userGoalMap = {};
    userGoalsAsync.whenData((goals) {
      for (final g in goals) {
        if (g.isEnabled) {
          userGoalMap[g.nutrientKey] = g;
        }
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('영양소 목표 설정'),
        actions: [
          TextButton(
            onPressed: () => _confirmResetAll(context, ref),
            child: Text(
              '전체 초기화',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
      body: effectiveAsync.when(
        data: (goals) => ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: _goalSpecs.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final spec = _goalSpecs[index];
            final isUserSet = userGoalMap.containsKey(spec.key);
            final currentGoal = goals.goalFor(spec.key);

            return _GoalListTile(
              spec: spec,
              currentGoal: currentGoal,
              isUserSet: isUserSet,
              onTap: () => _showEditDialog(
                context,
                ref,
                spec: spec,
                currentGoal: currentGoal,
                isUserSet: isUserSet,
                autoGoal: isUserSet
                    ? null // auto value fetched inside dialog
                    : null,
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('오류: $e')),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Dialogs
  // ---------------------------------------------------------------------------

  /// Opens the AlertDialog for editing a single nutrient goal.
  Future<void> _showEditDialog(
    BuildContext context,
    WidgetRef ref, {
    required _GoalSpec spec,
    required double currentGoal,
    required bool isUserSet,
    double? autoGoal,
  }) async {
    // We need the profile-based (auto) goal separately from the effective goal.
    // Read it asynchronously so the dialog can show it as the "auto" value.
    final profileGoalValue =
        await ref.read(nutritionGoalsProvider.future).then(
              (goals) => goals.goalFor(spec.key),
            );

    if (!context.mounted) return;

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => _GoalEditDialog(
        spec: spec,
        currentGoal: currentGoal,
        profileGoal: profileGoalValue,
        isUserSet: isUserSet,
        onSave: (value) async {
          await ref
              .read(nutritionGoalNotifierProvider.notifier)
              .setGoal(spec.key, value);
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('목표가 저장되었습니다.')),
            );
          }
        },
        onUseAuto: () async {
          await ref
              .read(nutritionGoalNotifierProvider.notifier)
              .resetGoal(spec.key);
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('자동 계산값으로 초기화되었습니다.')),
            );
          }
        },
      ),
    );
  }

  /// Shows a confirmation dialog then resets all user-defined goals.
  Future<void> _confirmResetAll(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('전체 초기화'),
        content: const Text(
            '모든 목표를 자동 계산값으로 초기화하겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              '초기화',
              style:
                  TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref
          .read(nutritionGoalNotifierProvider.notifier)
          .resetAllGoals();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('목표가 초기화되었습니다.')),
        );
      }
    }
  }
}

// ---------------------------------------------------------------------------
// _GoalListTile — individual nutrient row
// ---------------------------------------------------------------------------

class _GoalListTile extends StatelessWidget {
  final _GoalSpec spec;
  final double currentGoal;
  final bool isUserSet;
  final VoidCallback onTap;

  const _GoalListTile({
    required this.spec,
    required this.currentGoal,
    required this.isUserSet,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color bgColor = isUserSet
        ? const Color(0xFFE8F5E9) // light green for user-set rows
        : Colors.transparent;

    return Material(
      color: bgColor,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              // Nutrient name
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      spec.name,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    if (isUserSet) ...[
                      const SizedBox(height: 2),
                      Text(
                        '(사용자 설정)',
                        style:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: const Color(0xFF388E3C),
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                    ] else ...[
                      const SizedBox(height: 2),
                      Text(
                        '(프로필 기반 자동 계산)',
                        style:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: AppColors.secondary,
                                ),
                      ),
                    ],
                  ],
                ),
              ),
              // Current goal value
              Text(
                '${currentGoal.toStringAsFixed(currentGoal >= 10 ? 0 : 1)} ${spec.unit}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isUserSet
                          ? const Color(0xFF2E7D32)
                          : AppColors.primary,
                    ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.edit_outlined, size: 18, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _GoalEditDialog — AlertDialog for editing a single goal
// ---------------------------------------------------------------------------

class _GoalEditDialog extends StatefulWidget {
  final _GoalSpec spec;
  final double currentGoal;
  final double profileGoal;
  final bool isUserSet;
  final Future<void> Function(double value) onSave;
  final Future<void> Function() onUseAuto;

  const _GoalEditDialog({
    required this.spec,
    required this.currentGoal,
    required this.profileGoal,
    required this.isUserSet,
    required this.onSave,
    required this.onUseAuto,
  });

  @override
  State<_GoalEditDialog> createState() => _GoalEditDialogState();
}

class _GoalEditDialogState extends State<_GoalEditDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.currentGoal
          .toStringAsFixed(widget.currentGoal >= 10 ? 0 : 1),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('${widget.spec.name} 목표 설정'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Auto-calculated reference value
            Text(
              '자동 계산값: ${widget.profileGoal.toStringAsFixed(widget.profileGoal >= 10 ? 0 : 1)} ${widget.spec.unit}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.secondary,
                  ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _controller,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
              ],
              decoration: InputDecoration(
                labelText: '목표값 입력 (${widget.spec.unit})',
                border: const OutlineInputBorder(),
                suffixText: widget.spec.unit,
              ),
              validator: (v) {
                if (v == null || v.isEmpty) return '값을 입력해주세요.';
                final parsed = double.tryParse(v);
                if (parsed == null || parsed <= 0) return '올바른 양수를 입력해주세요.';
                return null;
              },
            ),
          ],
        ),
      ),
      actions: [
        // Use auto-calculation button
        TextButton(
          onPressed: _saving
              ? null
              : () async {
                  setState(() => _saving = true);
                  Navigator.pop(context);
                  await widget.onUseAuto();
                },
          child: const Text('자동 계산값 사용'),
        ),
        // Cancel
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('취소'),
        ),
        // Save
        FilledButton(
          onPressed: _saving
              ? null
              : () async {
                  if (!_formKey.currentState!.validate()) return;
                  final value = double.parse(_controller.text);
                  setState(() => _saving = true);
                  Navigator.pop(context);
                  await widget.onSave(value);
                },
          child: const Text('저장'),
        ),
      ],
    );
  }
}
