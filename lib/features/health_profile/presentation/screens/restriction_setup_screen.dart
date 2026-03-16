import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/nutrition_constants.dart';
import '../../domain/entities/health_profile.dart';
import '../providers/health_profile_providers.dart';

// ── 질환별 자동 설정 요약 (사용자 안내용) ─────────────────────────────────────
const _conditionSummaries = <String, _ConditionInfo>{
  'hypertension': _ConditionInfo(
    label: '고혈압',
    description: '나트륨 ≤ 1,500mg',
    detail: '나트륨 1,500mg/일 이하 (2025 KDRI 목표섭취량)',
    icon: Icons.favorite_outline,
    color: Colors.red,
  ),
  'diabetes': _ConditionInfo(
    label: '당뇨',
    description: '단순당 ≤ 50g, 탄수화물 ≤ 275g',
    detail: '단순당 50g 이하, 탄수화물 275g 이하, 포화지방 15g 이하 (대한당뇨병학회)',
    icon: Icons.water_drop_outlined,
    color: Colors.blue,
  ),
  'hyperlipidemia': _ConditionInfo(
    label: '고지혈증',
    description: '포화지방 ≤ 15g, 콜레스테롤 ≤ 200mg',
    detail: '포화지방 15g 이하, 콜레스테롤 200mg 이하, 트랜스지방 2g 이하 (한국지질동맥경화학회)',
    icon: Icons.monitor_heart_outlined,
    color: Colors.orange,
  ),
  'kidney_disease': _ConditionInfo(
    label: '신장질환',
    description: '단백질 ≤ 0.8g/kg, 나트륨 ≤ 2,000mg',
    detail: '단백질 0.8g/kg 이하, 나트륨 2,000mg, 칼륨 2,000mg, 인 800mg 이하 (대한신장학회)',
    icon: Icons.filter_alt_outlined,
    color: Colors.purple,
  ),
  'anemia': _ConditionInfo(
    label: '빈혈',
    description: '식사 철 ≤ 45mg (상한)',
    detail: '철 풍부 식품 섭취 권장, 비타민C와 함께 먹으면 흡수율↑. 식사 철 45mg 이하 (상한섭취량 초과 방지)',
    icon: Icons.bloodtype_outlined,
    color: Colors.deepOrange,
  ),
};

class _ConditionInfo {
  final String label;
  final String description;
  final String detail;
  final IconData icon;
  final Color color;
  const _ConditionInfo({
    required this.label,
    required this.description,
    required this.detail,
    required this.icon,
    required this.color,
  });
}

// ─────────────────────────────────────────────────────────────────────────────

class RestrictionSetupScreen extends ConsumerWidget {
  const RestrictionSetupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(activeHealthProfileProvider);
    final allRestrictionsAsync = ref.watch(allRestrictionsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('영양 제한 설정')),
      body: profileAsync.when(
        data: (profileWithRestrictions) {
          if (profileWithRestrictions == null) {
            return const Center(child: Text('먼저 건강 프로필을 생성해주세요.'));
          }

          final profile = profileWithRestrictions.profile;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // ── 질환 기반 자동 설정 ─────────────────────────────────────
              _DiseaseConditionCard(profile: profile),
              const SizedBox(height: 16),

              // ── 현재 제한 목록 ──────────────────────────────────────────
              Text('현재 영양 제한',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              allRestrictionsAsync.when(
                data: (restrictions) {
                  if (restrictions.isEmpty) {
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Icon(Icons.info_outline,
                                color: Colors.grey.shade400, size: 36),
                            const SizedBox(height: 8),
                            const Text('설정된 영양 제한이 없습니다.',
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(height: 4),
                            const Text(
                              '위 질환 칩을 선택하면 자동 설정되거나, 아래 버튼으로 직접 추가하세요.',
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 12),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return Column(
                    children: restrictions
                        .map((r) => Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: Opacity(
                                opacity: r.isEnabled ? 1.0 : 0.5,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.block,
                                    color: r.isEnabled
                                        ? Colors.red.shade300
                                        : Colors.grey,
                                    size: 20,
                                  ),
                                  title: Text(
                                    NutritionConstants
                                            .nutrientNames[r.nutrientKey] ??
                                        r.nutrientKey,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500),
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${r.maxDailyValue.toStringAsFixed(r.maxDailyValue == r.maxDailyValue.roundToDouble() ? 0 : 1)} ${r.unit} 이하',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                      if (r.reason != null &&
                                          r.reason!.isNotEmpty)
                                        Text(
                                          r.reason!,
                                          style: TextStyle(
                                              color: Colors.grey.shade600,
                                              fontSize: 12),
                                        ),
                                    ],
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Switch(
                                        value: r.isEnabled,
                                        onChanged: (val) async {
                                          await ref
                                              .read(
                                                  healthProfileNotifierProvider
                                                      .notifier)
                                              .updateRestriction(
                                                  r.copyWith(isEnabled: val));
                                        },
                                      ),
                                      IconButton(
                                        icon:
                                            const Icon(Icons.delete_outline),
                                        onPressed: () async {
                                          await ref
                                              .read(
                                                  healthProfileNotifierProvider
                                                      .notifier)
                                              .deleteRestriction(r.id);
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ))
                        .toList(),
                  );
                },
                loading: () => const SizedBox.shrink(),
                error: (_, __) => const SizedBox.shrink(),
              ),
              const SizedBox(height: 16),

              // ── 직접 추가 ───────────────────────────────────────────────
              OutlinedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('영양 제한 직접 추가'),
                onPressed: () =>
                    _showAddRestrictionDialog(context, ref, profile.id),
              ),
              const SizedBox(height: 24),

              // ── 출처 안내 ───────────────────────────────────────────────
              Text(
                '출처: 2025 한국인 영양소 섭취기준 (보건복지부) · 각 학회 진료지침\n'
                '개인 상태에 따라 의사·영양사와 상담 후 조정을 권장합니다.',
                style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 11,
                    height: 1.5),
                textAlign: TextAlign.center,
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('오류: $e')),
      ),
    );
  }

  void _showAddRestrictionDialog(
      BuildContext context, WidgetRef ref, String profileId) {
    String selectedNutrient = 'sodium';
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('영양 제한 추가'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: selectedNutrient,
                decoration: const InputDecoration(labelText: '영양소'),
                items: NutritionConstants.nutrientNames.entries
                    .map((e) => DropdownMenuItem(
                          value: e.key,
                          child: Text(e.value),
                        ))
                    .toList(),
                onChanged: (v) => setState(() => selectedNutrient = v!),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  labelText: '최대 일일 섭취량',
                  suffixText:
                      NutritionConstants.nutrientUnits[selectedNutrient] ?? '',
                  helperText: _getDriHint(selectedNutrient),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('취소'),
            ),
            FilledButton(
              onPressed: () async {
                final max = double.tryParse(controller.text);
                if (max == null) return;
                await ref
                    .read(healthProfileNotifierProvider.notifier)
                    .addRestriction(HealthRestriction(
                      id: const Uuid().v4(),
                      healthProfileId: profileId,
                      nutrientKey: selectedNutrient,
                      maxDailyValue: max,
                      unit: NutritionConstants
                              .nutrientUnits[selectedNutrient] ??
                          '',
                    ));
                if (ctx.mounted) Navigator.of(ctx).pop();
              },
              child: const Text('추가'),
            ),
          ],
        ),
      ),
    );
  }

  /// 영양소별 DRI 참고값 힌트 텍스트
  String? _getDriHint(String key) {
    const hints = <String, String>{
      'sodium': '2025 KDRI: 성인 권고 1,500–2,300mg',
      'sugar': '당뇨 권고: 50g 이하',
      'saturatedFat': '고지혈증 권고: 15g 이하',
      'cholesterol': '고지혈증 권고: 200mg 이하',
      'protein': '신장질환 권고: 체중×0.8g',
      'potassium': '신장질환 권고: 2,000mg 이하',
      'phosphorus': '신장질환 권고: 800mg 이하',
      'iron': '상한섭취량: 45mg (성인)',
      'carbohydrates': '당뇨 권고: 탄수화물 에너지비율 55% 이하',
    };
    return hints[key];
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 질환 기반 자동 설정 카드
// ─────────────────────────────────────────────────────────────────────────────

class _DiseaseConditionCard extends StatelessWidget {
  final HealthProfile profile;
  const _DiseaseConditionCard({required this.profile});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.local_hospital_outlined,
                    size: 18, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 6),
                Text('질환별 자동 설정',
                    style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '질환을 선택하면 2025 한국인 영양소 섭취기준 및 학회 지침 기반 영양 제한이 자동 설정됩니다.\n'
              '복합 질환 시 더 엄격한 기준이 적용됩니다.',
              style: TextStyle(
                  color: Colors.grey.shade600, fontSize: 12, height: 1.4),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _conditionSummaries.entries.map((entry) {
                return _ConditionChip(
                  info: entry.value,
                  conditionKey: entry.key,
                  selected:
                      profile.healthConditions.contains(entry.key),
                  profile: profile,
                );
              }).toList(),
            ),
            // 선택된 질환 상세 설명
            if (profile.healthConditions.isNotEmpty) ...[
              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 8),
              ...profile.healthConditions
                  .where(_conditionSummaries.containsKey)
                  .map((c) {
                final info = _conditionSummaries[c]!;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(info.icon, size: 14, color: info.color),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${info.label}: ${info.detail}',
                          style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade700,
                              height: 1.4),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 질환 선택 칩
// ─────────────────────────────────────────────────────────────────────────────

class _ConditionChip extends ConsumerWidget {
  final _ConditionInfo info;
  final String conditionKey;
  final bool selected;
  final HealthProfile profile;

  const _ConditionChip({
    required this.info,
    required this.conditionKey,
    required this.selected,
    required this.profile,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FilterChip(
      avatar: Icon(info.icon, size: 16, color: selected ? info.color : null),
      label: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(info.label),
          if (selected)
            Text(
              info.description,
              style: TextStyle(
                  fontSize: 10, color: Colors.grey.shade600, height: 1.2),
            ),
        ],
      ),
      selected: selected,
      selectedColor: info.color.withAlpha(30),
      checkmarkColor: info.color,
      onSelected: (isSelected) async {
        final conditions = List<String>.from(profile.healthConditions);
        if (isSelected) {
          conditions.add(conditionKey);
        } else {
          conditions.remove(conditionKey);
        }

        final updatedProfile = profile.copyWith(
          healthConditions: conditions,
          updatedAt: DateTime.now(),
        );

        await ref
            .read(healthProfileNotifierProvider.notifier)
            .saveProfile(updatedProfile);

        await ref
            .read(healthProfileNotifierProvider.notifier)
            .applyHealthConditionRestrictions(
              profile.id,
              conditions,
              weightKg: profile.weightKg,
            );
      },
    );
  }
}
