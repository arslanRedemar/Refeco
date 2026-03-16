import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../nutrition/domain/entities/consumption_log.dart';
import '../../../nutrition/domain/entities/nutrient_alert.dart';
import '../../../nutrition/domain/entities/nutrient_status.dart';
import '../../../nutrition/domain/entities/nutrition_report.dart';
import '../providers/consumption_log_providers.dart';
import '../providers/nutrition_providers.dart';
import 'quick_log_bottom_sheet.dart';

// ---------------------------------------------------------------------------
// Nutrient key list used across multiple widgets in this file.
// Each entry: (nutrientKey, displayName, unit, getValue callback).
// ---------------------------------------------------------------------------
typedef _NutrientSpec = ({
  String key,
  String name,
  String unit,
  double Function(NutritionReport) getValue,
});

const List<_NutrientSpec> _nutrientSpecs = [
  (key: 'protein', name: '단백질', unit: 'g', getValue: _getProtein),
  (key: 'carbohydrates', name: '탄수화물', unit: 'g', getValue: _getCarbs),
  (key: 'fat', name: '지방', unit: 'g', getValue: _getFat),
  (key: 'fiber', name: '식이섬유', unit: 'g', getValue: _getFiber),
  (key: 'sugar', name: '당류', unit: 'g', getValue: _getSugar),
  (key: 'saturatedFat', name: '포화지방', unit: 'g', getValue: _getSaturatedFat),
  (key: 'cholesterol', name: '콜레스테롤', unit: 'mg', getValue: _getCholesterol),
  (key: 'transFat', name: '트랜스지방', unit: 'g', getValue: _getTransFat),
  (key: 'sodium', name: '나트륨', unit: 'mg', getValue: _getSodium),
  (key: 'potassium', name: '칼륨', unit: 'mg', getValue: _getPotassium),
  (key: 'calcium', name: '칼슘', unit: 'mg', getValue: _getCalcium),
  (key: 'iron', name: '철', unit: 'mg', getValue: _getIron),
  (key: 'zinc', name: '아연', unit: 'mg', getValue: _getZinc),
  (key: 'phosphorus', name: '인', unit: 'mg', getValue: _getPhosphorus),
  (key: 'vitaminA', name: '비타민A', unit: 'ug', getValue: _getVitaminA),
  (key: 'vitaminC', name: '비타민C', unit: 'mg', getValue: _getVitaminC),
  (key: 'vitaminD', name: '비타민D', unit: 'ug', getValue: _getVitaminD),
  (key: 'folate', name: '엽산', unit: 'ug', getValue: _getFolate),
  (key: 'vitaminB12', name: '비타민B12', unit: 'ug', getValue: _getVitaminB12),
];

// Top-level accessor functions required because const closures cannot capture
// instance members in Dart's record literals.
double _getProtein(NutritionReport r) => r.protein;
double _getCarbs(NutritionReport r) => r.carbohydrates;
double _getFat(NutritionReport r) => r.fat;
double _getFiber(NutritionReport r) => r.fiber;
double _getSugar(NutritionReport r) => r.sugar;
double _getSaturatedFat(NutritionReport r) => r.saturatedFat;
double _getCholesterol(NutritionReport r) => r.cholesterol;
double _getTransFat(NutritionReport r) => r.transFat;
double _getSodium(NutritionReport r) => r.sodium;
double _getPotassium(NutritionReport r) => r.potassium;
double _getCalcium(NutritionReport r) => r.calcium;
double _getIron(NutritionReport r) => r.iron;
double _getZinc(NutritionReport r) => r.zinc;
double _getPhosphorus(NutritionReport r) => r.phosphorus;
double _getVitaminA(NutritionReport r) => r.vitaminA;
double _getVitaminC(NutritionReport r) => r.vitaminC;
double _getVitaminD(NutritionReport r) => r.vitaminD;
double _getFolate(NutritionReport r) => r.folate;
double _getVitaminB12(NutritionReport r) => r.vitaminB12;

// ---------------------------------------------------------------------------
// Nutrient descriptions shown in the bottom-sheet info panel.
// ---------------------------------------------------------------------------
const Map<String, String> _nutrientDescriptions = {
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

// ---------------------------------------------------------------------------
// NutritionReportScreen
// ---------------------------------------------------------------------------

/// Main nutrition report screen.
///
/// Features:
/// - Mode toggle: Plan (existing) / Consumption (new)
/// - Plan mode: Today / Weekly / Monthly tab views (existing behaviour)
/// - Consumption mode: Today / Weekly / Monthly / Trend tab views (new)
/// - Disease alert section at the top of the Today tab
/// - Health-profile-based personalised goals with user override support
class NutritionReportScreen extends ConsumerStatefulWidget {
  const NutritionReportScreen({super.key});

  @override
  ConsumerState<NutritionReportScreen> createState() =>
      _NutritionReportScreenState();
}

class _NutritionReportScreenState extends ConsumerState<NutritionReportScreen>
    with TickerProviderStateMixin {
  late TabController _planTabController;
  late TabController _consumptionTabController;

  /// The selected date for the "Today" single-day view (both modes).
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _planTabController = TabController(length: 3, vsync: this);
    _consumptionTabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _planTabController.dispose();
    _consumptionTabController.dispose();
    super.dispose();
  }

  // Normalise a DateTime to midnight so provider caching works correctly.
  DateTime get _normalised => DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
      );

  bool get _isToday {
    final now = DateTime.now();
    return _selectedDate.year == now.year &&
        _selectedDate.month == now.month &&
        _selectedDate.day == now.day;
  }

  void _goToPrevDay() {
    setState(() {
      _selectedDate = _selectedDate.subtract(const Duration(days: 1));
    });
  }

  void _goToNextDay() {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    if (_selectedDate.isBefore(tomorrow)) {
      setState(() {
        _selectedDate = _selectedDate.add(const Duration(days: 1));
      });
    }
  }

  void _goToToday() {
    setState(() {
      _selectedDate = DateTime.now();
    });
  }

  @override
  Widget build(BuildContext context) {
    final goalsAsync = ref.watch(effectiveGoalsProvider);
    final mode = ref.watch(nutritionReportModeNotifierProvider);

    // Choose the active tab controller based on current mode.
    final activeTabController = mode == NutritionReportMode.plan
        ? _planTabController
        : _consumptionTabController;

    return Scaffold(
      appBar: AppBar(
        title: const Text('영양 리포트'),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune_outlined),
            tooltip: '목표 설정',
            onPressed: () => context.push('/nutrition/goals'),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(96),
          child: Column(
            children: [
              // Mode toggle
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                child: SegmentedButton<NutritionReportMode>(
                  segments: const [
                    ButtonSegment(
                      value: NutritionReportMode.plan,
                      label: Text('계획'),
                      icon: Icon(Icons.calendar_today_outlined, size: 16),
                    ),
                    ButtonSegment(
                      value: NutritionReportMode.consumption,
                      label: Text('섭취'),
                      icon: Icon(Icons.restaurant_outlined, size: 16),
                    ),
                  ],
                  selected: {mode},
                  onSelectionChanged: (s) {
                    ref
                        .read(
                            nutritionReportModeNotifierProvider.notifier)
                        .setMode(s.first);
                  },
                  style: ButtonStyle(
                    foregroundColor: WidgetStateProperty.resolveWith(
                      (states) => states.contains(WidgetState.selected)
                          ? Colors.white
                          : Colors.white70,
                    ),
                    backgroundColor: WidgetStateProperty.resolveWith(
                      (states) => states.contains(WidgetState.selected)
                          ? Colors.white.withValues(alpha: 0.25)
                          : Colors.transparent,
                    ),
                    side: WidgetStateProperty.all(
                      const BorderSide(color: Colors.white30),
                    ),
                  ),
                ),
              ),
              // Tab bar
              TabBar(
                controller: activeTabController,
                indicatorColor: Colors.white,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                tabs: mode == NutritionReportMode.plan
                    ? const [
                        Tab(text: '오늘'),
                        Tab(text: '주간'),
                        Tab(text: '월간'),
                      ]
                    : const [
                        Tab(text: '오늘'),
                        Tab(text: '주간'),
                        Tab(text: '월간'),
                        Tab(text: '추이'),
                      ],
              ),
            ],
          ),
        ),
      ),
      body: goalsAsync.when(
        skipLoadingOnReload: true,
        data: (goals) => mode == NutritionReportMode.plan
            ? _buildPlanTabView(goals)
            : _buildConsumptionTabView(goals),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('오류: $e')),
      ),
    );
  }

  Widget _buildPlanTabView(NutritionGoals goals) {
    return TabBarView(
      controller: _planTabController,
      children: [
        _TodayView(
          selectedDate: _normalised,
          isToday: _isToday,
          goals: goals,
          onPrevDay: _goToPrevDay,
          onNextDay: _goToNextDay,
          onToday: _goToToday,
        ),
        _PeriodView(
          goals: goals,
          days: 7,
          label: '주간 (최근 7일)',
        ),
        _PeriodView(
          goals: goals,
          days: 30,
          label: '월간 (최근 30일)',
        ),
      ],
    );
  }

  Widget _buildConsumptionTabView(NutritionGoals goals) {
    return TabBarView(
      controller: _consumptionTabController,
      children: [
        _ConsumptionTodayView(
          selectedDate: _normalised,
          isToday: _isToday,
          goals: goals,
          onPrevDay: _goToPrevDay,
          onNextDay: _goToNextDay,
          onToday: _goToToday,
        ),
        _ConsumptionPeriodView(goals: goals, days: 7),
        _ConsumptionMonthlyView(goals: goals),
        _ConsumptionTrendView(goals: goals),
      ],
    );
  }
}

// ===========================================================================
// PLAN MODE VIEWS (existing, unchanged logic)
// ===========================================================================

// ---------------------------------------------------------------------------
// _TodayView — single-day nutrition view with date navigator (plan mode)
// ---------------------------------------------------------------------------

class _TodayView extends ConsumerWidget {
  final DateTime selectedDate;
  final bool isToday;
  final NutritionGoals goals;
  final VoidCallback onPrevDay;
  final VoidCallback onNextDay;
  final VoidCallback onToday;

  const _TodayView({
    required this.selectedDate,
    required this.isToday,
    required this.goals,
    required this.onPrevDay,
    required this.onNextDay,
    required this.onToday,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nutritionAsync = ref.watch(nutritionByDateProvider(selectedDate));

    return nutritionAsync.when(
      data: (nutrition) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _DiseaseAlertSection(),
          _DateNavigator(
            date: selectedDate,
            isToday: isToday,
            onPrevDay: onPrevDay,
            onNextDay: onNextDay,
            onToday: onToday,
          ),
          const SizedBox(height: 12),
          if (nutrition != null)
            _AchievementBadge(nutrition: nutrition, goals: goals),
          if (nutrition != null) const SizedBox(height: 12),
          _MacroPieCard(nutrition: nutrition, goals: goals),
          const SizedBox(height: 16),
          Text(
            '영양소 달성률',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          ..._buildNutrientBars(context, ref, nutrition, goals),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('오류: $e')),
    );
  }
}

// ---------------------------------------------------------------------------
// _PeriodView — weekly or monthly average bar chart view (plan mode)
// ---------------------------------------------------------------------------

class _PeriodView extends ConsumerWidget {
  final NutritionGoals goals;
  final int days;
  final String label;

  const _PeriodView({
    required this.goals,
    required this.days,
    required this.label,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(nutritionHistoryProvider(days));

    return historyAsync.when(
      data: (history) {
        final today = DateTime.now();
        final averaged = averageReports(history, today);

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              '데이터가 있는 날의 평균값입니다.',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.secondary),
            ),
            const SizedBox(height: 12),
            if (averaged != null) ...[
              _AchievementBadge(nutrition: averaged, goals: goals),
              const SizedBox(height: 12),
            ],
            _MacroPieCard(nutrition: averaged, goals: goals),
            const SizedBox(height: 16),
            if (averaged != null) _PeriodBarChart(history: history, days: days),
            const SizedBox(height: 16),
            Text(
              '영양소 평균 달성률',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            ..._buildNutrientBars(context, ref, averaged, goals),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('오류: $e')),
    );
  }
}

// ===========================================================================
// CONSUMPTION MODE VIEWS (new)
// ===========================================================================

// ---------------------------------------------------------------------------
// _ConsumptionTodayView — daily consumption log view
// ---------------------------------------------------------------------------

class _ConsumptionTodayView extends ConsumerWidget {
  final DateTime selectedDate;
  final bool isToday;
  final NutritionGoals goals;
  final VoidCallback onPrevDay;
  final VoidCallback onNextDay;
  final VoidCallback onToday;

  const _ConsumptionTodayView({
    required this.selectedDate,
    required this.isToday,
    required this.goals,
    required this.onPrevDay,
    required this.onNextDay,
    required this.onToday,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(consumptionLogByDateProvider(selectedDate));
    final nutritionAsync =
        ref.watch(consumptionNutritionByDateProvider(selectedDate));

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: logsAsync.when(
        data: (logs) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _DateNavigator(
                date: selectedDate,
                isToday: isToday,
                onPrevDay: onPrevDay,
                onNextDay: onNextDay,
                onToday: onToday,
              ),
              const SizedBox(height: 12),
              nutritionAsync.when(
                data: (nutrition) => Column(
                  children: [
                    if (nutrition != null) ...[
                      _AchievementBadge(
                          nutrition: nutrition, goals: goals),
                      const SizedBox(height: 12),
                    ],
                    _MacroPieCard(
                        nutrition: nutrition, goals: goals),
                    const SizedBox(height: 16),
                    Text(
                      '영양소 달성률',
                      style:
                          Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    ..._buildNutrientBars(
                        context, ref, nutrition, goals),
                  ],
                ),
                loading: () => const SizedBox(
                    height: 60,
                    child: Center(
                        child: CircularProgressIndicator())),
                error: (e, _) => const SizedBox.shrink(),
              ),
              const SizedBox(height: 16),
              Text(
                '섭취 기록',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (logs.isEmpty)
                const _ConsumptionEmptyState()
              else
                _ConsumptionLogList(logs: logs),
            ],
          );
        },
        loading: () =>
            const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('오류: $e')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            builder: (_) => QuickLogBottomSheet(
              initialDate: selectedDate,
              initialMealType: _currentMealType(),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('직접 기록'),
      ),
    );
  }

  /// Returns the most appropriate meal type based on the current time.
  String _currentMealType() {
    final hour = DateTime.now().hour;
    if (hour < 10) return 'breakfast';
    if (hour < 14) return 'lunch';
    if (hour < 19) return 'dinner';
    return 'snack';
  }
}

// ---------------------------------------------------------------------------
// _ConsumptionEmptyState
// ---------------------------------------------------------------------------

class _ConsumptionEmptyState extends StatelessWidget {
  const _ConsumptionEmptyState();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Icon(
              Icons.restaurant_outlined,
              size: 48,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 12),
            const Text(
              '이 날의 섭취 기록이 없어요\n식단 플랜에서 체크하거나 직접 기록해보세요',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _ConsumptionLogList — grouped by meal type
// ---------------------------------------------------------------------------

class _ConsumptionLogList extends ConsumerWidget {
  final List<ConsumptionLog> logs;

  const _ConsumptionLogList({required this.logs});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Group logs by meal type in display order.
    const order = ['breakfast', 'lunch', 'dinner', 'snack'];
    final grouped = <String, List<ConsumptionLog>>{};
    for (final log in logs) {
      grouped.putIfAbsent(log.mealType, () => []).add(log);
    }

    final widgets = <Widget>[];
    for (final mt in order) {
      final group = grouped[mt];
      if (group == null || group.isEmpty) continue;

      widgets.add(Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 4),
        child: Text(
          group.first.mealTypeLabel,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppColors.secondary,
                fontWeight: FontWeight.w600,
              ),
        ),
      ));

      for (final log in group) {
        widgets.add(_ConsumptionLogTile(log: log));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }
}

/// A single tile for a [ConsumptionLog] with swipe-to-delete and a popup menu
/// for editing servings.
class _ConsumptionLogTile extends ConsumerWidget {
  final ConsumptionLog log;

  const _ConsumptionLogTile({required this.log});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.only(bottom: 6),
      child: ListTile(
        dense: true,
        leading: const Icon(Icons.restaurant_outlined, size: 20),
        title: Text(log.recipeName),
        subtitle: Text(
          '${log.calories.toStringAsFixed(0)} kcal · '
          '${log.servings % 1 == 0 ? log.servings.toInt() : log.servings} 인분',
        ),
        trailing: PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert, size: 18),
          onSelected: (value) async {
            if (value == 'edit') {
              await _editServings(context, ref);
            } else if (value == 'delete') {
              await _confirmDelete(context, ref);
            }
          },
          itemBuilder: (ctx) => [
            const PopupMenuItem(
              value: 'edit',
              child: Text('인분 수정'),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Text(
                '삭제',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _editServings(BuildContext context, WidgetRef ref) async {
    final controller =
        TextEditingController(text: log.servings.toString());
    final newServingsStr = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('인분 수정'),
        content: TextField(
          controller: controller,
          keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            suffixText: '인분',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('취소'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(ctx).pop(controller.text.trim()),
            child: const Text('저장'),
          ),
        ],
      ),
    );

    if (newServingsStr == null || !context.mounted) return;
    final newServings = double.tryParse(newServingsStr);
    if (newServings == null || newServings <= 0) return;

    try {
      await ref
          .read(consumptionLogNotifierProvider.notifier)
          .updateServings(log, newServings);
      print('[consumption-log/edit] Log #${log.id} servings updated to $newServings');
    } catch (e) {
      print('[consumption-log/edit] ${e.runtimeType}: '
          'updateServings failed for log #${log.id}: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('오류: $e')),
        );
      }
    }
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('기록 삭제'),
        content: const Text('이 섭취 기록을 삭제할까요?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('취소'),
          ),
          FilledButton(
            style:
                FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('삭제'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;
    try {
      await ref
          .read(consumptionLogNotifierProvider.notifier)
          .deleteLog(log);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('섭취 기록이 삭제되었습니다')),
        );
        print('[consumption-log/delete] Log #${log.id} deleted');
      }
    } catch (e) {
      print('[consumption-log/delete] ${e.runtimeType}: '
          'deleteLog failed for log #${log.id}: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('오류: $e')),
        );
      }
    }
  }
}

// ---------------------------------------------------------------------------
// _ConsumptionPeriodView — weekly bar chart for consumption
// ---------------------------------------------------------------------------

class _ConsumptionPeriodView extends ConsumerWidget {
  final NutritionGoals goals;
  final int days;

  const _ConsumptionPeriodView(
      {required this.goals, required this.days});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(consumptionHistoryProvider(days));

    return historyAsync.when(
      data: (history) {
        final today = DateTime.now();
        final averaged = averageReports(history, today);

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              '주간 평균',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              '최근 $days일 섭취 기록 기반',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.secondary),
            ),
            const SizedBox(height: 12),
            if (averaged != null) ...[
              _AchievementBadge(nutrition: averaged, goals: goals),
              const SizedBox(height: 12),
            ],
            _MacroPieCard(nutrition: averaged, goals: goals),
            const SizedBox(height: 16),
            _PeriodBarChart(history: history, days: days),
            const SizedBox(height: 16),
            Text(
              '영양소 평균 달성률',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            ..._buildNutrientBars(context, ref, averaged, goals),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('오류: $e')),
    );
  }
}

// ---------------------------------------------------------------------------
// _ConsumptionMonthlyView — calendar heatmap
// ---------------------------------------------------------------------------

class _ConsumptionMonthlyView extends ConsumerStatefulWidget {
  final NutritionGoals goals;
  const _ConsumptionMonthlyView({required this.goals});

  @override
  ConsumerState<_ConsumptionMonthlyView> createState() =>
      _ConsumptionMonthlyViewState();
}

class _ConsumptionMonthlyViewState
    extends ConsumerState<_ConsumptionMonthlyView> {
  DateTime _month = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final calendarAsync = ref.watch(
        consumptionCalendarProvider(_month.year, _month.month));
    final historyAsync = ref.watch(consumptionMonthlyNutritionProvider);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Month navigation
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () => setState(() {
                _month = DateTime(_month.year, _month.month - 1);
              }),
            ),
            Text(
              '${_month.year}년 ${_month.month}월',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed:
                  DateTime(_month.year, _month.month).isBefore(
                      DateTime(DateTime.now().year,
                          DateTime.now().month))
                      ? () => setState(() {
                            _month = DateTime(
                                _month.year, _month.month + 1);
                          })
                      : null,
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Calendar heatmap
        calendarAsync.when(
          data: (calMap) => _CalendarHeatmap(
            year: _month.year,
            month: _month.month,
            calorieMap: calMap,
            goalCalories: widget.goals.calories,
            onDayTap: (date) =>
                _showDayLogsSheet(context, ref, date),
          ),
          loading: () => const SizedBox(
              height: 200,
              child: Center(child: CircularProgressIndicator())),
          error: (e, _) => Text('오류: $e'),
        ),
        const SizedBox(height: 16),
        // Monthly summary
        historyAsync.when(
          data: (history) {
            final nonNull =
                history.whereType<NutritionReport>().toList();
            if (nonNull.isEmpty) {
              return const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    '이번 달 섭취 기록이 없습니다.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              );
            }
            final totalCal =
                nonNull.fold(0.0, (s, r) => s + r.calories);
            final avgCal = totalCal / nonNull.length;
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('월 합계',
                        style:
                            Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 8),
                    Text(
                      '기록일: ${nonNull.length}일 · '
                      '총 칼로리: ${totalCal.toStringAsFixed(0)} kcal · '
                      '일평균: ${avgCal.toStringAsFixed(0)} kcal',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            );
          },
          loading: () => const SizedBox.shrink(),
          error: (_, __) => const SizedBox.shrink(),
        ),
      ],
    );
  }

  void _showDayLogsSheet(
      BuildContext context, WidgetRef ref, DateTime date) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _DayLogsSheet(date: date),
    );
  }
}

// ---------------------------------------------------------------------------
// _CalendarHeatmap — custom GridView-based calendar
// ---------------------------------------------------------------------------

class _CalendarHeatmap extends StatelessWidget {
  final int year;
  final int month;
  final Map<DateTime, double> calorieMap;
  final double goalCalories;
  final ValueChanged<DateTime> onDayTap;

  const _CalendarHeatmap({
    required this.year,
    required this.month,
    required this.calorieMap,
    required this.goalCalories,
    required this.onDayTap,
  });

  /// Converts a calorie ratio (0.0–∞) to a heat colour.
  Color _heatColor(double ratio) {
    if (ratio <= 0) return Colors.grey.shade200;
    if (ratio < 0.5) return Colors.lightGreen.shade100;
    if (ratio < 0.8) return Colors.lightGreen.shade300;
    if (ratio < 1.0) return Colors.green.shade400;
    return Colors.green.shade700;
  }

  @override
  Widget build(BuildContext context) {
    const dayHeaders = ['월', '화', '수', '목', '금', '토', '일'];

    final firstDay = DateTime(year, month, 1);
    // Weekday: 1=Mon..7=Sun; offset = 0-based column for day 1.
    final startOffset = firstDay.weekday - 1;
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final totalCells = startOffset + daysInMonth;

    return Column(
      children: [
        // Day-of-week headers
        Row(
          children: dayHeaders
              .map(
                (h) => Expanded(
                  child: Center(
                    child: Text(
                      h,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(
                              color: AppColors.secondary,
                              fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 4),
        // Calendar grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
            childAspectRatio: 1,
          ),
          itemCount: totalCells,
          itemBuilder: (context, index) {
            if (index < startOffset) {
              return const SizedBox.shrink();
            }
            final day = index - startOffset + 1;
            final date = DateTime(year, month, day);
            final calories = calorieMap[date] ?? 0.0;
            final ratio =
                goalCalories > 0 ? calories / goalCalories : 0.0;
            final color = _heatColor(ratio);

            return GestureDetector(
              onTap: () => onDayTap(date),
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(
                  child: Text(
                    '$day',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: ratio >= 0.8
                          ? Colors.white
                          : Colors.black87,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 8),
        // Legend
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _LegendDot(
                color: Colors.grey.shade200, label: '기록 없음'),
            const SizedBox(width: 12),
            _LegendDot(
                color: Colors.lightGreen.shade300, label: '50%'),
            const SizedBox(width: 12),
            _LegendDot(
                color: Colors.green.shade400, label: '100%'),
            const SizedBox(width: 12),
            _LegendDot(
                color: Colors.green.shade700, label: '초과'),
          ],
        ),
      ],
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 4),
        Text(label,
            style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// _DayLogsSheet — bottom sheet showing logs for a tapped calendar day
// ---------------------------------------------------------------------------

class _DayLogsSheet extends ConsumerWidget {
  final DateTime date;
  const _DayLogsSheet({required this.date});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(consumptionLogByDateProvider(date));
    final weekdays = ['월', '화', '수', '목', '금', '토', '일'];
    final label =
        '${date.month}월 ${date.day}일 (${weekdays[date.weekday - 1]})';

    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    '$label 기록',
                    style:
                        Theme.of(context).textTheme.titleMedium,
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(),
            Expanded(
              child: logsAsync.when(
                loading: () => const Center(
                    child: CircularProgressIndicator()),
                error: (e, _) =>
                    Center(child: Text('오류: $e')),
                data: (logs) {
                  if (logs.isEmpty) {
                    return const Center(
                      child: Text(
                        '이 날의 섭취 기록이 없어요',
                        style: TextStyle(color: Colors.grey),
                      ),
                    );
                  }
                  return ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: logs.length,
                    itemBuilder: (_, i) =>
                        _ConsumptionLogTile(log: logs[i]),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// _ConsumptionTrendView — 30-day line chart for a selected nutrient
// ---------------------------------------------------------------------------

class _ConsumptionTrendView extends ConsumerStatefulWidget {
  final NutritionGoals goals;
  const _ConsumptionTrendView({required this.goals});

  @override
  ConsumerState<_ConsumptionTrendView> createState() =>
      _ConsumptionTrendViewState();
}

class _ConsumptionTrendViewState
    extends ConsumerState<_ConsumptionTrendView> {
  String _selectedNutrient = 'calories';

  static const _nutrients = [
    ('calories', '칼로리', 'kcal'),
    ('protein', '단백질', 'g'),
    ('carbohydrates', '탄수화물', 'g'),
    ('fat', '지방', 'g'),
    ('sodium', '나트륨', 'mg'),
    ('iron', '철분', 'mg'),
  ];

  double _getValue(NutritionReport r) {
    switch (_selectedNutrient) {
      case 'calories':
        return r.calories;
      case 'protein':
        return r.protein;
      case 'carbohydrates':
        return r.carbohydrates;
      case 'fat':
        return r.fat;
      case 'sodium':
        return r.sodium;
      case 'iron':
        return r.iron;
      default:
        return 0.0;
    }
  }

  double get _goalValue => widget.goals.goalFor(_selectedNutrient);

  @override
  Widget build(BuildContext context) {
    final historyAsync = ref.watch(consumptionHistoryProvider(30));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          '추이',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 4),
        Text(
          '최근 30일 섭취 기록',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: AppColors.secondary),
        ),
        const SizedBox(height: 12),
        // Nutrient selection chips
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: _nutrients.map((n) {
            final (key, label, _) = n;
            return FilterChip(
              label: Text(label),
              selected: _selectedNutrient == key,
              onSelected: (_) =>
                  setState(() => _selectedNutrient = key),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        historyAsync.when(
          data: (history) {
            final spots = <FlSpot>[];
            for (int i = 0; i < history.length; i++) {
              final report = history[i];
              spots.add(FlSpot(
                i.toDouble(),
                report == null ? 0.0 : _getValue(report),
              ));
            }

            final today = DateTime.now();
            final labels = List.generate(30, (i) {
              final d = today.subtract(Duration(days: 29 - i));
              return '${d.month}/${d.day}';
            });

            final maxY = [
              ...spots.map((s) => s.y),
              _goalValue,
            ].fold(0.0, (a, b) => a > b ? a : b) * 1.2;

            final (_, nutrientLabel, unit) = _nutrients.firstWhere(
              (n) => n.$1 == _selectedNutrient,
              orElse: () => ('calories', '칼로리', 'kcal'),
            );

            return Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$nutrientLabel 추이 (30일)',
                      style:
                          Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 200,
                      child: LineChart(
                        LineChartData(
                          lineBarsData: [
                            // Actual intake line
                            LineChartBarData(
                              spots: spots,
                              isCurved: true,
                              color: AppColors.primary,
                              barWidth: 2,
                              dotData: const FlDotData(show: false),
                            ),
                            // Goal line (dashed)
                            if (_goalValue > 0)
                              LineChartBarData(
                                spots: [
                                  FlSpot(0, _goalValue),
                                  FlSpot(29, _goalValue),
                                ],
                                isCurved: false,
                                color: Colors.orange,
                                barWidth: 1,
                                dashArray: [4, 4],
                                dotData:
                                    const FlDotData(show: false),
                              ),
                          ],
                          titlesData: FlTitlesData(
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 44,
                                getTitlesWidget: (v, _) => Text(
                                  v.toStringAsFixed(0),
                                  style: const TextStyle(
                                      fontSize: 9),
                                ),
                              ),
                            ),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 22,
                                interval: 7,
                                getTitlesWidget: (v, _) {
                                  final idx = v.toInt();
                                  if (idx < 0 ||
                                      idx >= labels.length) {
                                    return const SizedBox.shrink();
                                  }
                                  return Text(
                                    labels[idx],
                                    style: const TextStyle(
                                        fontSize: 9),
                                  );
                                },
                              ),
                            ),
                            topTitles: const AxisTitles(
                                sideTitles:
                                    SideTitles(showTitles: false)),
                            rightTitles: const AxisTitles(
                                sideTitles:
                                    SideTitles(showTitles: false)),
                          ),
                          borderData: FlBorderData(show: false),
                          gridData: const FlGridData(show: true),
                          maxY: maxY > 0 ? maxY : 10,
                          minY: 0,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          width: 16,
                          height: 3,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 4),
                        Text('실제 섭취',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall),
                        const SizedBox(width: 16),
                        Container(
                          width: 16,
                          height: 3,
                          color: Colors.orange,
                        ),
                        const SizedBox(width: 4),
                        Text('목표',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall),
                        const Spacer(),
                        Text(
                          '단위: $unit',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                  color: AppColors.secondary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
          loading: () => const SizedBox(
              height: 200,
              child: Center(child: CircularProgressIndicator())),
          error: (e, _) => Text('오류: $e'),
        ),
      ],
    );
  }
}

// ===========================================================================
// SHARED WIDGETS (used in both plan and consumption mode)
// ===========================================================================

// ---------------------------------------------------------------------------
// _DiseaseAlertSection — disease warning cards at the top of the Today view
// ---------------------------------------------------------------------------

class _DiseaseAlertSection extends ConsumerWidget {
  const _DiseaseAlertSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alertsAsync = ref.watch(diseaseAlertsProvider);

    return alertsAsync.when(
      data: (alerts) {
        if (alerts.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...alerts.map((alert) => _AlertCard(alert: alert)),
            const SizedBox(height: 12),
          ],
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

class _AlertCard extends StatelessWidget {
  final NutrientAlert alert;

  const _AlertCard({required this.alert});

  String get _conditionLabel {
    switch (alert.condition) {
      case 'hypertension':
        return '고혈압';
      case 'diabetes':
        return '당뇨';
      case 'hyperlipidemia':
        return '고지혈증';
      case 'kidney_disease':
        return '신장질환';
      case 'anemia':
        return '빈혈';
      default:
        return alert.condition;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDanger = alert.severity == 'danger';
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
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.push('/nutrition/${alert.nutrientKey}'),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(
                isDanger ? Icons.warning_amber_rounded : Icons.info_outline,
                color: iconColor,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _conditionLabel,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: iconColor,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      alert.message,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: iconColor.withValues(alpha: 0.85),
                          ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: iconColor, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _NutrientStatusBadge — compact status indicator shown on each progress row
// ---------------------------------------------------------------------------

class _NutrientStatusBadge extends StatelessWidget {
  final NutrientStatus status;

  const _NutrientStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final (IconData icon, Color color, String label) =
        _resolveStyle(context, status);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 2),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
                fontSize: 10,
              ),
        ),
      ],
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
// Shared helper — builds nutrient progress bars list
// ---------------------------------------------------------------------------

List<Widget> _buildNutrientBars(
  BuildContext context,
  WidgetRef ref,
  NutritionReport? nutrition,
  NutritionGoals goals,
) {
  if (nutrition == null) {
    return [
      const Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            '해당 기간의 식사 데이터가 없습니다.',
            style: TextStyle(color: Colors.grey),
          ),
        ),
      ),
    ];
  }

  return _nutrientSpecs.map((spec) {
    final actual = spec.getValue(nutrition);
    final goal = goals.goalFor(spec.key);
    final ratio = goal > 0 ? (actual / goal).clamp(0.0, 1.5) : 0.0;

    final Color barColor;
    if (ratio > 1.0) {
      barColor = Theme.of(context).colorScheme.error;
    } else if (ratio >= 0.8) {
      barColor = AppColors.secondary;
    } else {
      barColor = Colors.orange;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.push('/nutrition/${spec.key}'),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      spec.name,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  Text(
                    '${actual.toStringAsFixed(1)} / ${goal.toStringAsFixed(0)} ${spec.unit}',
                    style: TextStyle(
                      color: barColor,
                      fontSize: 12,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: _AsyncStatusBadge(
                      nutrientKey: spec.key,
                      actual: actual,
                    ),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _showNutrientInfo(
                        context, spec.key, spec.name, goal, spec.unit),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: Icon(
                        Icons.info_outline,
                        size: 18,
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: ratio.clamp(0.0, 1.0),
                backgroundColor: AppColors.surface,
                valueColor: AlwaysStoppedAnimation<Color>(barColor),
                minHeight: 6,
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          ),
        ),
      ),
    );
  }).toList();
}

class _AsyncStatusBadge extends ConsumerWidget {
  final String nutrientKey;
  final double actual;

  const _AsyncStatusBadge({
    required this.nutrientKey,
    required this.actual,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statusAsync =
        ref.watch(nutrientStatusProvider(nutrientKey, actual));

    return statusAsync.when(
      data: (status) => _NutrientStatusBadge(status: status),
      loading: () => const SizedBox(width: 40, height: 14),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

void _showNutrientInfo(
  BuildContext context,
  String key,
  String name,
  double goal,
  String unit,
) {
  final description =
      _nutrientDescriptions[key] ?? '$name에 대한 설명이 없습니다.';

  showModalBottomSheet<void>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.muted,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.science_outlined,
                      color: AppColors.primary, size: 22),
                  const SizedBox(width: 8),
                  Text(
                    name,
                    style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '일일 권장량: ${goal.toStringAsFixed(0)} $unit',
                style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w500,
                    ),
              ),
              const SizedBox(height: 12),
              Text(
                description,
                style: Theme.of(ctx).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    context.push('/nutrition/$key');
                  },
                  child: const Text('추이 보기'),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

// ---------------------------------------------------------------------------
// _DateNavigator widget
// ---------------------------------------------------------------------------

class _DateNavigator extends StatelessWidget {
  final DateTime date;
  final bool isToday;
  final VoidCallback onPrevDay;
  final VoidCallback onNextDay;
  final VoidCallback onToday;

  const _DateNavigator({
    required this.date,
    required this.isToday,
    required this.onPrevDay,
    required this.onNextDay,
    required this.onToday,
  });

  String _formatDate(DateTime d) {
    final now = DateTime.now();
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    final today = DateTime(now.year, now.month, now.day);

    if (d.year == today.year &&
        d.month == today.month &&
        d.day == today.day) {
      return '오늘';
    }
    if (d.year == yesterday.year &&
        d.month == yesterday.month &&
        d.day == yesterday.day) {
      return '어제';
    }
    return '${d.year}.${d.month.toString().padLeft(2, '0')}.${d.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final canGoForward = date.isBefore(
      DateTime(tomorrow.year, tomorrow.month, tomorrow.day),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: onPrevDay,
              tooltip: '이전 날',
            ),
            GestureDetector(
              onTap: isToday ? null : onToday,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _formatDate(date),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                  ),
                  if (!isToday)
                    Text(
                      '오늘로 이동',
                      style:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.accent,
                              ),
                    ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: canGoForward ? onNextDay : null,
              tooltip: '다음 날',
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _AchievementBadge widget
// ---------------------------------------------------------------------------

class _AchievementBadge extends StatelessWidget {
  final NutritionReport nutrition;
  final NutritionGoals goals;

  const _AchievementBadge({
    required this.nutrition,
    required this.goals,
  });

  @override
  Widget build(BuildContext context) {
    int achieved = 0;
    final allKeys = [
      (key: 'calories', getValue: (NutritionReport r) => r.calories),
      ..._nutrientSpecs.map((s) => (key: s.key, getValue: s.getValue)),
    ];

    for (final item in allKeys) {
      final actual = item.getValue(nutrition);
      final goal = goals.goalFor(item.key);
      if (goal <= 0) continue;
      final ratio = actual / goal;
      if (ratio >= 0.8 && ratio <= 1.0) achieved++;
    }

    final total =
        allKeys.where((item) => goals.goalFor(item.key) > 0).length;

    final Color badgeColor;
    final String message;

    if (achieved == total) {
      badgeColor = const Color(0xFF2E7D32);
      message = '모든 영양소 목표 달성!';
    } else if (achieved >= total * 0.7) {
      badgeColor = AppColors.secondary;
      message = '$achieved/$total 영양소 목표 달성 (80%~100%)';
    } else {
      badgeColor = AppColors.accent;
      message = '$achieved/$total 영양소 목표 달성 (80%~100%)';
    }

    return Card(
      color: badgeColor.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: badgeColor.withValues(alpha: 0.4)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(
              achieved == total
                  ? Icons.emoji_events
                  : Icons.track_changes,
              color: badgeColor,
              size: 28,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '오늘의 달성 현황',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: badgeColor,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Text(
                    message,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: badgeColor,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _MacroPieCard widget
// ---------------------------------------------------------------------------

class _MacroPieCard extends StatelessWidget {
  final NutritionReport? nutrition;
  final NutritionGoals goals;

  const _MacroPieCard({required this.nutrition, required this.goals});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              '영양 현황',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: nutrition == null
                  ? const Center(
                      child: Text(
                        '기록된 식사가 없습니다.',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : PieChart(
                      PieChartData(
                        sections: [
                          PieChartSectionData(
                            value: nutrition!.carbohydrates * 4,
                            title: '탄수화물',
                            color: AppColors.primary,
                            radius: 60,
                            titleStyle: const TextStyle(
                                fontSize: 11, color: Colors.white),
                          ),
                          PieChartSectionData(
                            value: nutrition!.protein * 4,
                            title: '단백질',
                            color: AppColors.secondary,
                            radius: 60,
                            titleStyle: const TextStyle(
                                fontSize: 11, color: Colors.white),
                          ),
                          PieChartSectionData(
                            value: nutrition!.fat * 9,
                            title: '지방',
                            color: AppColors.accent,
                            radius: 60,
                            titleStyle: const TextStyle(
                                fontSize: 11, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
            ),
            if (nutrition != null) ...[
              const SizedBox(height: 8),
              Text(
                '총 ${nutrition!.calories.toStringAsFixed(0)} kcal '
                '/ 목표 ${goals.calories.toStringAsFixed(0)} kcal',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _PeriodBarChart widget — bar chart for weekly/monthly calorie overview
// ---------------------------------------------------------------------------

class _PeriodBarChart extends StatelessWidget {
  final List<NutritionReport?> history;
  final int days;

  const _PeriodBarChart({required this.history, required this.days});

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    final bars = <BarChartGroupData>[];
    for (int i = 0; i < history.length; i++) {
      final report = history[i];
      bars.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: report?.calories ?? 0,
              color: AppColors.primary,
              width: days <= 7 ? 24 : 10,
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        ),
      );
    }

    final labels = List.generate(history.length, (i) {
      final daysAgo = history.length - 1 - i;
      final date = DateTime(today.year, today.month, today.day - daysAgo);
      return '${date.month}/${date.day}';
    });

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '일별 칼로리 추이',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 180,
              child: BarChart(
                BarChartData(
                  barGroups: bars,
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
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
                          if (days > 7 && idx % 5 != 0) {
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
                  borderData: FlBorderData(show: false),
                  gridData: const FlGridData(show: true),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
