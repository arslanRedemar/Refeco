import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../domain/usecases/generate_meal_plan.dart';
import '../providers/meal_plan_providers.dart';

class GeneratePlanScreen extends ConsumerStatefulWidget {
  const GeneratePlanScreen({super.key});

  @override
  ConsumerState<GeneratePlanScreen> createState() =>
      _GeneratePlanScreenState();
}

class _GeneratePlanScreenState extends ConsumerState<GeneratePlanScreen> {
  static const _dietaryTagOptions = [
    '채식',
    '비건',
    '할랄',
    '저염식',
    '고단백',
    '저칼로리',
    '저지방',
    '글루텐프리',
  ];

  final _nameController = TextEditingController();
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(days: 6));
  final _selectedMealTypes = <String>{'breakfast', 'lunch', 'dinner'};
  int _sideCount = 2; // 최소 1개 (0개 옵션 없음)
  bool _isGenerating = false;
  bool _showAdvanced = false;
  PlanGenerationMode _mode = PlanGenerationMode.nutritionGreen;
  List<String> _dietaryTags = [];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('yyyy.MM.dd');

    return Scaffold(
      appBar: AppBar(title: const Text('식단 플랜 생성')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: '플랜 이름'),
          ),
          const SizedBox(height: 16),
          // 날짜 범위
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('기간 설정',
                      style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: _startDate,
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now()
                                  .add(const Duration(days: 365)),
                            );
                            if (picked != null) {
                              setState(() {
                                _startDate = picked;
                                if (_endDate.isBefore(_startDate)) {
                                  _endDate = _startDate
                                      .add(const Duration(days: 6));
                                }
                              });
                            }
                          },
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: '시작일',
                              suffixIcon: Icon(Icons.calendar_today),
                            ),
                            child: Text(dateFormat.format(_startDate)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: InkWell(
                          onTap: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: _endDate,
                              firstDate: _startDate,
                              lastDate: _startDate
                                  .add(const Duration(days: 90)),
                            );
                            if (picked != null) {
                              setState(() => _endDate = picked);
                            }
                          },
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: '종료일',
                              suffixIcon: Icon(Icons.calendar_today),
                            ),
                            child: Text(dateFormat.format(_endDate)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '총 ${_endDate.difference(_startDate).inDays + 1}일',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // 끼니 선택
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('끼니 선택',
                      style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      FilterChip(
                        label: const Text('아침'),
                        selected: _selectedMealTypes.contains('breakfast'),
                        onSelected: (v) => setState(() => v
                            ? _selectedMealTypes.add('breakfast')
                            : _selectedMealTypes.remove('breakfast')),
                      ),
                      FilterChip(
                        label: const Text('점심'),
                        selected: _selectedMealTypes.contains('lunch'),
                        onSelected: (v) => setState(() => v
                            ? _selectedMealTypes.add('lunch')
                            : _selectedMealTypes.remove('lunch')),
                      ),
                      FilterChip(
                        label: const Text('저녁'),
                        selected: _selectedMealTypes.contains('dinner'),
                        onSelected: (v) => setState(() => v
                            ? _selectedMealTypes.add('dinner')
                            : _selectedMealTypes.remove('dinner')),
                      ),
                      FilterChip(
                        label: const Text('간식'),
                        selected: _selectedMealTypes.contains('snack'),
                        onSelected: (v) => setState(() => v
                            ? _selectedMealTypes.add('snack')
                            : _selectedMealTypes.remove('snack')),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // 반찬 수 선택
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('반찬 수 (끼니당)',
                      style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 4),
                  Text(
                    '끼니당 주요리와 함께 제공할 반찬 수를 선택하세요.',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: Colors.grey),
                  ),
                  const SizedBox(height: 12),
                  SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 1, label: Text('1개')),
                      ButtonSegment(value: 2, label: Text('2개')),
                      ButtonSegment(value: 3, label: Text('3개')),
                      ButtonSegment(value: 4, label: Text('4개')),
                    ],
                    selected: {_sideCount},
                    onSelectionChanged: (s) =>
                        setState(() => _sideCount = s.first),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // ── 고급 설정 ─────────────────────────────────────────
          Card(
            child: Column(
              children: [
                ListTile(
                  title: const Text('고급 설정'),
                  trailing: Icon(
                    _showAdvanced
                        ? Icons.expand_less
                        : Icons.expand_more,
                  ),
                  onTap: () =>
                      setState(() => _showAdvanced = !_showAdvanced),
                ),
                if (_showAdvanced) ...[
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 생성 우선순위
                        Text('생성 우선순위',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall),
                        const SizedBox(height: 8),
                        ...[
                          (
                            PlanGenerationMode.balanced,
                            '기본 균형',
                            '영양·냉장고 재료를 균형있게 고려합니다'
                          ),
                          (
                            PlanGenerationMode.fridgeMaximize,
                            '냉장고 재료 최대 활용',
                            '냉장고에 있는 재료로만 레시피를 구성합니다'
                          ),
                          (
                            PlanGenerationMode.expiringFirst,
                            '유통기한 임박 재료 우선',
                            '3일 내 만료되는 재료를 사용하는 레시피를 우선합니다'
                          ),
                          (
                            PlanGenerationMode.budgetFirst,
                            '가격 절약',
                            '예상 비용이 낮은 레시피를 우선합니다'
                          ),
                          (
                            PlanGenerationMode.nutritionGreen,
                            '영양소 올 그린',
                            '영양 티어 1 이상인 레시피만 선택합니다'
                          ),
                        ].map((entry) {
                          final (mode, label, desc) = entry;
                          return RadioListTile<PlanGenerationMode>(
                            value: mode,
                            groupValue: _mode,
                            title: Text(label),
                            subtitle: Text(desc,
                                style: const TextStyle(
                                    fontSize: 12)),
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            onChanged: (v) =>
                                setState(() => _mode = v!),
                          );
                        }),
                        const SizedBox(height: 16),
                        // 식이 필터
                        Text('식이 필터 (다중 선택)',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall),
                        const SizedBox(height: 4),
                        Text(
                          '선택된 태그를 모두 포함하는 레시피만 후보에 포함됩니다.',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: Colors.grey),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children:
                              _dietaryTagOptions.map((tag) {
                            final selected =
                                _dietaryTags.contains(tag);
                            return FilterChip(
                              label: Text(tag),
                              selected: selected,
                              onSelected: (on) => setState(() {
                                if (on) {
                                  _dietaryTags = [
                                    ..._dietaryTags,
                                    tag
                                  ];
                                } else {
                                  _dietaryTags = _dietaryTags
                                      .where((t) => t != tag)
                                      .toList();
                                }
                              }),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 32),
          FilledButton.icon(
            icon: _isGenerating
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white))
                : const Icon(Icons.auto_awesome),
            label:
                Text(_isGenerating ? '생성 중...' : '식단 플랜 자동 생성'),
            onPressed: _isGenerating || _selectedMealTypes.isEmpty
                ? null
                : _generate,
          ),
        ],
      ),
    );
  }

  Future<void> _generate() async {
    setState(() => _isGenerating = true);

    try {
      final name = _nameController.text.trim().isEmpty
          ? '${_startDate.month}월 ${_startDate.day}일 식단'
          : _nameController.text.trim();

      final planId = await ref
          .read(mealPlanNotifierProvider.notifier)
          .generateAndSavePlan(
            name: name,
            startDate: _startDate,
            endDate: _endDate,
            mealTypes: _selectedMealTypes.toList(),
            sideCount: _sideCount,
            mode: _mode,
            dietaryTags: _dietaryTags,
          );

      if (mounted) {
        context.pushReplacement('/meal-plan/$planId');
      }
    } finally {
      if (mounted) setState(() => _isGenerating = false);
    }
  }
}
