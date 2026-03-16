import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/nutrition_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../nutrition/domain/entities/nutrient_status.dart';
import '../../../nutrition/domain/entities/nutrition_report.dart';
import '../providers/nutrition_providers.dart';

/// Screen that shows a 7-day trend line chart for a specific nutrient,
/// along with:
/// - Current / target / achievement summary with [_NutrientStatusBadge]
/// - Goal source label: user-set / profile-based / default
/// - Goal edit button (pencil icon → AlertDialog)
/// - Any active disease alert for this nutrient
/// - Description card for the nutrient's role
class NutrientDetailScreen extends ConsumerWidget {
  final String nutrient;

  const NutrientDetailScreen({super.key, required this.nutrient});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = NutritionConstants.nutrientNames[nutrient] ?? nutrient;
    final unit = NutritionConstants.nutrientUnits[nutrient] ?? '';

    // Use effectiveGoals so user overrides are reflected.
    final effectiveAsync = ref.watch(effectiveGoalsProvider);
    final profileGoalsAsync = ref.watch(nutritionGoalsProvider);
    final userGoalsAsync = ref.watch(userNutritionGoalsProvider);
    final historyAsync = ref.watch(nutritionHistoryProvider(7));
    final alertsAsync = ref.watch(diseaseAlertsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        actions: [
          // Goal edit button
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: '목표 편집',
            onPressed: () => _showGoalEditDialog(
              context,
              ref,
              name: name,
              unit: unit,
              effectiveAsync: effectiveAsync,
              profileGoalsAsync: profileGoalsAsync,
            ),
          ),
        ],
      ),
      body: effectiveAsync.when(
        data: (effectiveGoals) {
          final goal = effectiveGoals.goalFor(nutrient);

          // Determine goal source label.
          final String goalSourceLabel =
              _resolveGoalSourceLabel(userGoalsAsync, profileGoalsAsync);

          return historyAsync.when(
            data: (history) => _buildBody(
              context,
              ref,
              name: name,
              unit: unit,
              goal: goal,
              goalSourceLabel: goalSourceLabel,
              history: history,
              alertsAsync: alertsAsync,
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, s) => Center(child: Text('오류: $e')),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('오류: $e')),
      ),
    );
  }

  /// Resolves which source provided the current goal for [nutrient].
  String _resolveGoalSourceLabel(
    AsyncValue<List<dynamic>> userGoalsAsync,
    AsyncValue<NutritionGoals> profileGoalsAsync,
  ) {
    // Check if user has an enabled override for this nutrient.
    final userGoals = userGoalsAsync.valueOrNull ?? [];
    final hasUserOverride = userGoals.any(
      (g) => g.nutrientKey == nutrient && (g.isEnabled as bool),
    );
    if (hasUserOverride) return '(사용자 설정)';

    // Check if profile-based calculation is available.
    if (profileGoalsAsync.hasValue && profileGoalsAsync.value != null) {
      return '(프로필 기반 자동 계산)';
    }

    return '(기본값)';
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref, {
    required String name,
    required String unit,
    required double goal,
    required String goalSourceLabel,
    required List<NutritionReport?> history,
    required AsyncValue<List<dynamic>> alertsAsync,
  }) {
    // Find today's actual intake from the most recent history entry.
    final todayReport = history.isNotEmpty ? history.last : null;
    final double actualToday;
    if (todayReport != null) {
      actualToday = _getValue(todayReport, nutrient);
    } else {
      actualToday = 0.0;
    }

    // Disease alerts specific to this nutrient.
    final nutrientAlerts = alertsAsync.valueOrNull
            ?.where((a) => (a as dynamic).nutrientKey == nutrient)
            .toList() ??
        [];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Summary card with status badge and goal source label
        _SummaryCard(
          name: name,
          unit: unit,
          goal: goal,
          goalSourceLabel: goalSourceLabel,
          actual: actualToday,
          nutrientKey: nutrient,
        ),
        const SizedBox(height: 16),
        // Disease alert cards for this nutrient (if any)
        if (nutrientAlerts.isNotEmpty) ...[
          ...nutrientAlerts.map((a) {
            final alert = a as dynamic;
            return _DiseaseAlertCard(
              message: alert.message as String,
              severity: alert.severity as String,
            );
          }),
          const SizedBox(height: 8),
        ],
        // 7-day trend line chart
        _TrendLineChart(
          nutrientKey: nutrient,
          unit: unit,
          goal: goal,
          history: history,
        ),
        const SizedBox(height: 16),
        // Description card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '기능 및 설명',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const Divider(),
                Text(_getNutrientDescription(nutrient)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  double _getValue(NutritionReport report, String key) {
    switch (key) {
      case 'calories':
        return report.calories;
      case 'carbohydrates':
        return report.carbohydrates;
      case 'protein':
        return report.protein;
      case 'fat':
        return report.fat;
      case 'fiber':
        return report.fiber;
      case 'sugar':
        return report.sugar;
      case 'saturatedFat':
        return report.saturatedFat;
      case 'cholesterol':
        return report.cholesterol;
      case 'transFat':
        return report.transFat;
      case 'sodium':
        return report.sodium;
      case 'potassium':
        return report.potassium;
      case 'calcium':
        return report.calcium;
      case 'iron':
        return report.iron;
      case 'zinc':
        return report.zinc;
      case 'phosphorus':
        return report.phosphorus;
      case 'vitaminA':
        return report.vitaminA;
      case 'vitaminC':
        return report.vitaminC;
      case 'vitaminD':
        return report.vitaminD;
      case 'folate':
        return report.folate;
      case 'vitaminB12':
        return report.vitaminB12;
      default:
        return 0.0;
    }
  }

  /// Shows an AlertDialog for editing this nutrient's goal.
  Future<void> _showGoalEditDialog(
    BuildContext context,
    WidgetRef ref, {
    required String name,
    required String unit,
    required AsyncValue<NutritionGoals> effectiveAsync,
    required AsyncValue<NutritionGoals> profileGoalsAsync,
  }) async {
    final currentGoal = effectiveAsync.valueOrNull?.goalFor(nutrient) ?? 0.0;
    final profileGoal =
        profileGoalsAsync.valueOrNull?.goalFor(nutrient) ?? currentGoal;

    final controller = TextEditingController(
      text: currentGoal.toStringAsFixed(currentGoal >= 10 ? 0 : 1),
    );
    final formKey = GlobalKey<FormState>();

    if (!context.mounted) return;

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text('$name 목표 설정'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '자동 계산값: ${profileGoal.toStringAsFixed(profileGoal >= 10 ? 0 : 1)} $unit',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.secondary,
                    ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controller,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                ],
                decoration: InputDecoration(
                  labelText: '목표값 입력 ($unit)',
                  border: const OutlineInputBorder(),
                  suffixText: unit,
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
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogCtx);
              await ref
                  .read(nutritionGoalNotifierProvider.notifier)
                  .resetGoal(nutrient);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('자동 계산값으로 초기화되었습니다.')),
                );
              }
            },
            child: const Text('자동 계산값 사용'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: const Text('취소'),
          ),
          FilledButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) return;
              final value = double.parse(controller.text);
              Navigator.pop(dialogCtx);
              await ref
                  .read(nutritionGoalNotifierProvider.notifier)
                  .setGoal(nutrient, value);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('목표가 저장되었습니다.')),
                );
              }
            },
            child: const Text('저장'),
          ),
        ],
      ),
    );
  }

  String _getNutrientDescription(String key) {
    const descriptions = <String, String>{
      'calories': '에너지원으로 신체 활동과 기초 대사에 필요합니다. '
          '적정 칼로리 섭취는 건강한 체중 유지에 중요합니다.',
      'carbohydrates': '주요 에너지원으로 뇌와 근육에 연료를 공급합니다. '
          '복합 탄수화물(잡곡, 채소)을 우선 섭취하는 것이 좋습니다.',
      'protein': '근육, 뼈, 피부, 효소 등 체내 조직을 구성합니다. '
          '세포 수리와 면역 기능에도 필수적입니다.',
      'fat': '세포막 구성, 지용성 비타민(A·D·E·K) 흡수, 에너지 저장에 관여합니다. '
          '불포화지방(견과류, 생선) 섭취를 권장합니다.',
      'fiber': '장 건강을 돕고 혈당과 콜레스테롤 수치를 조절합니다. '
          '채소, 과일, 통곡물에 풍부합니다.',
      'sugar': '빠른 에너지원이지만 과잉 섭취 시 혈당 급등과 충치를 유발합니다. '
          '천연 과일의 당보다 첨가당 섭취를 최소화하세요.',
      'saturatedFat': '과잉 섭취 시 LDL 콜레스테롤을 높여 심혈관 질환 위험을 증가시킵니다. '
          '붉은 육류와 가공식품의 섭취를 제한하세요.',
      'cholesterol': '콜레스테롤은 세포막 구성과 호르몬 합성에 필요하나 과잉 섭취 시 심혈관 질환 위험이 높아집니다. '
          '2025 KDRI 상한 기준 300mg 이하로 관리하세요.',
      'transFat': '트랜스지방은 가공식품에 많이 포함되며 심혈관 질환과 관련 있습니다. '
          '2025 KDRI 기준 하루 2g 이하를 권장합니다.',
      'sodium': '체액 균형과 신경 전달에 필요하지만 과잉 섭취 시 혈압을 높입니다. '
          '가공식품, 인스턴트 식품의 나트륨 함량을 확인하세요.',
      'potassium': '세포 기능, 심장 박동, 근육 수축에 필수적입니다. '
          '바나나, 감자, 시금치 등에 풍부합니다.',
      'calcium': '뼈와 치아 형성, 근육 수축, 신경 전달에 중요합니다. '
          '유제품, 두부, 녹색 채소에서 섭취할 수 있습니다.',
      'iron': '적혈구 내 헤모글로빈 생성에 필수적이며 산소 운반에 관여합니다. '
          '붉은 육류, 두부, 시금치에 풍부하며 비타민 C와 함께 섭취하면 흡수율이 높아집니다.',
      'zinc': '아연은 면역 기능, 상처 치유, 단백질 합성에 중요한 미네랄입니다. '
          '2025 KDRI 기준 성인 남성 10mg, 여성 8mg 권장합니다.',
      'phosphorus': '인은 뼈와 치아를 구성하고 에너지 대사에 관여합니다. '
          '신장질환 시 섭취량 조절이 필요합니다. 2025 KDRI 권장 700mg.',
      'vitaminA': '비타민A는 시력 유지, 면역 기능, 피부 건강에 필수입니다. '
          '2025 KDRI 기준 성인 남성 800ug RAE, 여성 650ug RAE를 권장합니다.',
      'vitaminC': '항산화 작용, 면역 기능, 콜라겐 합성에 중요합니다. '
          '피망, 브로콜리, 감귤류에 풍부합니다.',
      'vitaminD': '비타민D는 칼슘 흡수와 뼈 건강에 중요하며 햇빛 합성이 주된 공급원입니다. '
          '2025 KDRI 기준 성인 10ug(400IU), 65세 이상 15ug(600IU) 권장.',
      'folate': '엽산은 세포 분열과 DNA 합성에 관여하며 임신 중 특히 중요합니다. '
          '2025 KDRI 기준 성인 400ug DFE 권장.',
      'vitaminB12': '비타민B12는 신경계 기능과 적혈구 생성에 필수입니다. '
          '채식 식단에서 결핍되기 쉽습니다. 2025 KDRI 기준 성인 2.4ug 권장.',
    };
    return descriptions[key] ?? '$key에 대한 설명이 없습니다.';
  }
}

// ---------------------------------------------------------------------------
// _SummaryCard — current / target / ratio with status badge and source label
// ---------------------------------------------------------------------------

class _SummaryCard extends ConsumerWidget {
  final String name;
  final String unit;
  final double goal;
  final String goalSourceLabel;
  final double actual;
  final String nutrientKey;

  const _SummaryCard({
    required this.name,
    required this.unit,
    required this.goal,
    required this.goalSourceLabel,
    required this.actual,
    required this.nutrientKey,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statusAsync = ref.watch(nutrientStatusProvider(nutrientKey, actual));
    final ratio = goal > 0 ? actual / goal : 0.0;
    final pct = (ratio * 100).toStringAsFixed(1);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  '$name 정보',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const Spacer(),
                // Async status badge
                statusAsync.when(
                  data: (status) => _NutrientStatusBadge(status: status),
                  loading: () => const SizedBox(width: 40, height: 16),
                  error: (_, __) => const SizedBox.shrink(),
                ),
              ],
            ),
            const Divider(),
            _InfoRow(label: '단위', value: unit),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '일일 권장량',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.secondary),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${goal.toStringAsFixed(0)} $unit',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      goalSourceLabel,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: goalSourceLabel == '(사용자 설정)'
                                ? const Color(0xFF388E3C)
                                : AppColors.secondary,
                          ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 4),
            _InfoRow(
              label: '오늘 섭취량',
              value: '${actual.toStringAsFixed(1)} $unit',
            ),
            const SizedBox(height: 4),
            _InfoRow(label: '달성률', value: '$pct %'),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _DiseaseAlertCard — shown when this nutrient has an active disease alert
// ---------------------------------------------------------------------------

class _DiseaseAlertCard extends StatelessWidget {
  final String message;
  final String severity;

  const _DiseaseAlertCard({
    required this.message,
    required this.severity,
  });

  @override
  Widget build(BuildContext context) {
    final isDanger = severity == 'danger';
    final Color cardColor =
        isDanger ? const Color(0xFFFFEBEE) : const Color(0xFFFFF8E1);
    final Color borderColor =
        isDanger ? const Color(0xFFEF5350) : const Color(0xFFFFCA28);
    final Color iconColor =
        isDanger ? const Color(0xFFC62828) : const Color(0xFFF57F17);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: borderColor, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(
              isDanger ? Icons.warning_amber_rounded : Icons.info_outline,
              color: iconColor,
              size: 22,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: iconColor.withValues(alpha: 0.9),
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _NutrientStatusBadge — compact status indicator
// ---------------------------------------------------------------------------

class _NutrientStatusBadge extends StatelessWidget {
  final NutrientStatus status;

  const _NutrientStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final (IconData icon, Color color, String label) =
        _resolveStyle(context, status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
          ),
        ],
      ),
    );
  }

  (IconData, Color, String) _resolveStyle(
      BuildContext context, NutrientStatus s) {
    switch (s) {
      case NutrientStatus.criticalLow:
        return (
          Icons.arrow_downward_rounded,
          Theme.of(context).colorScheme.error,
          '매우 부족',
        );
      case NutrientStatus.insufficient:
        return (
          Icons.arrow_downward_rounded,
          Colors.orange,
          '부족',
        );
      case NutrientStatus.appropriate:
        return (
          Icons.check_circle_rounded,
          Colors.green,
          '적절',
        );
      case NutrientStatus.slightExcess:
        return (
          Icons.arrow_upward_rounded,
          Colors.orange,
          '조금 과함',
        );
      case NutrientStatus.excessive:
        return (
          Icons.arrow_upward_rounded,
          Theme.of(context).colorScheme.error,
          '과함',
        );
      case NutrientStatus.diseaseCritical:
        return (
          Icons.warning_amber_rounded,
          const Color(0xFFC62828),
          '위험',
        );
    }
  }
}

// ---------------------------------------------------------------------------
// _TrendLineChart — 7-day LineChart for a single nutrient
// ---------------------------------------------------------------------------

/// Displays a 7-day historical line chart for the given nutrient.
/// The dashed horizontal line shows the daily goal.
class _TrendLineChart extends StatelessWidget {
  final String nutrientKey;
  final String unit;
  final double goal;
  final List<NutritionReport?> history;

  const _TrendLineChart({
    required this.nutrientKey,
    required this.unit,
    required this.goal,
    required this.history,
  });

  double _getValue(NutritionReport report) {
    switch (nutrientKey) {
      case 'calories':
        return report.calories;
      case 'carbohydrates':
        return report.carbohydrates;
      case 'protein':
        return report.protein;
      case 'fat':
        return report.fat;
      case 'fiber':
        return report.fiber;
      case 'sugar':
        return report.sugar;
      case 'saturatedFat':
        return report.saturatedFat;
      case 'cholesterol':
        return report.cholesterol;
      case 'transFat':
        return report.transFat;
      case 'sodium':
        return report.sodium;
      case 'potassium':
        return report.potassium;
      case 'calcium':
        return report.calcium;
      case 'iron':
        return report.iron;
      case 'zinc':
        return report.zinc;
      case 'phosphorus':
        return report.phosphorus;
      case 'vitaminA':
        return report.vitaminA;
      case 'vitaminC':
        return report.vitaminC;
      case 'vitaminD':
        return report.vitaminD;
      case 'folate':
        return report.folate;
      case 'vitaminB12':
        return report.vitaminB12;
      default:
        return 0.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    // Build spots — use 0 for days with no data so chart remains continuous.
    final spots = <FlSpot>[];
    for (int i = 0; i < history.length; i++) {
      final report = history[i];
      spots.add(FlSpot(i.toDouble(), report != null ? _getValue(report) : 0));
    }

    // Build x-axis date labels (oldest on the left).
    final labels = List.generate(history.length, (i) {
      final daysAgo = history.length - 1 - i;
      final date = DateTime(today.year, today.month, today.day - daysAgo);
      return '${date.month}/${date.day}';
    });

    // Compute chart Y-axis max.
    final maxValue = spots.fold(
      goal * 1.2,
      (prev, spot) => spot.y > prev ? spot.y * 1.1 : prev,
    );

    final hasAnyData = history.any((r) => r != null);

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '최근 7일 추이',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                    width: 16,
                    height: 2,
                    color: AppColors.accent.withValues(alpha: 0.7)),
                const SizedBox(width: 4),
                Text(
                  '일일 목표: ${goal.toStringAsFixed(0)} $unit',
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(color: AppColors.secondary),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (!hasAnyData)
              SizedBox(
                height: 180,
                child: Center(
                  child: Text(
                    '최근 7일간 기록된 데이터가 없습니다.',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ),
              )
            else
              SizedBox(
                height: 200,
                child: LineChart(
                  LineChartData(
                    minY: 0,
                    maxY: maxValue,
                    lineBarsData: [
                      // Actual intake line
                      LineChartBarData(
                        spots: spots,
                        isCurved: true,
                        color: AppColors.primary,
                        barWidth: 3,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, _, __, ___) =>
                              FlDotCirclePainter(
                            radius: 4,
                            color: AppColors.primary,
                            strokeColor: Colors.white,
                            strokeWidth: 2,
                          ),
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          color: AppColors.primary.withValues(alpha: 0.08),
                        ),
                      ),
                      // Goal reference line (dashed)
                      LineChartBarData(
                        spots: [
                          FlSpot(0, goal),
                          FlSpot((history.length - 1).toDouble(), goal),
                        ],
                        isCurved: false,
                        color: AppColors.accent.withValues(alpha: 0.7),
                        barWidth: 1.5,
                        dashArray: [6, 4],
                        dotData: const FlDotData(show: false),
                      ),
                    ],
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 44,
                          getTitlesWidget: (value, meta) => Text(
                            value.toStringAsFixed(0),
                            style: const TextStyle(fontSize: 9),
                          ),
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 22,
                          getTitlesWidget: (value, meta) {
                            final idx = value.toInt();
                            if (idx < 0 || idx >= labels.length) {
                              return const SizedBox.shrink();
                            }
                            return Text(
                              labels[idx],
                              style: const TextStyle(fontSize: 9),
                            );
                          },
                        ),
                      ),
                      topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                    ),
                    gridData: const FlGridData(show: true),
                    borderData: FlBorderData(show: false),
                    lineTouchData: LineTouchData(
                      touchTooltipData: LineTouchTooltipData(
                        getTooltipItems: (touchedSpots) {
                          return touchedSpots.map((spot) {
                            // Only show tooltip for the actual intake line (index 0).
                            if (spot.barIndex != 0) return null;
                            return LineTooltipItem(
                              '${spot.y.toStringAsFixed(1)} $unit',
                              const TextStyle(
                                  color: Colors.white, fontSize: 12),
                            );
                          }).toList();
                        },
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Helper widgets
// ---------------------------------------------------------------------------

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.secondary)),
        Text(value,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontWeight: FontWeight.w600)),
      ],
    );
  }
}
