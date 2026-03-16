import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/utils/dialog_utils.dart';
import '../../domain/entities/health_profile.dart';
import '../providers/dri_provider.dart';
import '../providers/health_profile_providers.dart';
import '../providers/master_data_providers.dart';

// ---------------------------------------------------------------------------
// Activity-level multipliers for TDEE (Mifflin-St Jeor)
// ---------------------------------------------------------------------------
const _activityMultipliers = <String, double>{
  'sedentary': 1.2,
  'light': 1.375,
  'moderate': 1.55,
  'active': 1.725,
  'very_active': 1.9,
};

/// Calculates TDEE (Total Daily Energy Expenditure) using the Mifflin-St Jeor
/// equation. Returns null when weight, height, or age are missing/zero.
double? _calculateTdee(HealthProfile profile) {
  final weight = profile.weightKg;
  final height = profile.heightCm;
  final age = profile.age;

  if (weight == null || height == null || weight <= 0 || height <= 0) {
    return null;
  }

  // Mifflin-St Jeor BMR
  final double bmr;
  if (profile.gender == 'male') {
    bmr = 10 * weight + 6.25 * height - 5 * age + 5;
  } else if (profile.gender == 'female') {
    bmr = 10 * weight + 6.25 * height - 5 * age - 161;
  } else {
    // For unknown gender, use the average of male and female formulas.
    final maleBmr = 10 * weight + 6.25 * height - 5 * age + 5;
    final femaleBmr = 10 * weight + 6.25 * height - 5 * age - 161;
    bmr = (maleBmr + femaleBmr) / 2;
  }

  final multiplier = _activityMultipliers[profile.activityLevel] ?? 1.55;
  return bmr * multiplier;
}

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class HealthProfileScreen extends ConsumerWidget {
  const HealthProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(activeHealthProfileProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('건강 프로필'),
        actions: [
          if (profileAsync.valueOrNull != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: '프로필 삭제',
              onPressed: () async {
                final profile = profileAsync.valueOrNull!.profile;
                final confirmed = await showDeleteConfirmDialog(
                  context,
                  title: '프로필 삭제',
                  content: '${profile.name} 프로필을 삭제하시겠습니까?',
                );
                if (confirmed && context.mounted) {
                  await ref
                      .read(healthProfileNotifierProvider.notifier)
                      .deleteProfile(profile.id);
                  if (context.mounted) {
                    showSuccessSnackBar(context, '프로필이 삭제되었습니다.');
                  }
                }
              },
            ),
        ],
      ),
      body: profileAsync.when(
        data: (profileWithRestrictions) {
          if (profileWithRestrictions == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.person_outline,
                      size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text('건강 프로필을 설정해주세요.',
                      style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: () => _showProfileEditor(context, ref, null),
                    child: const Text('프로필 생성'),
                  ),
                ],
              ),
            );
          }

          final profile = profileWithRestrictions.profile;
          final restrictions = profileWithRestrictions.restrictions;
          final tdee = _calculateTdee(profile);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // ----------------------------------------------------------
              // Item 5: Active profile label
              // ----------------------------------------------------------
              _ActiveProfileBadge(name: profile.name),
              const SizedBox(height: 12),

              // ----------------------------------------------------------
              // Basic info card
              // ----------------------------------------------------------
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('기본 정보',
                              style: Theme.of(context).textTheme.titleMedium),
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => _showProfileEditor(
                                context, ref, profile),
                          ),
                        ],
                      ),
                      const Divider(),
                      _InfoRow('이름', profile.name),
                      _InfoRow('나이', '${profile.age}세'),
                      _InfoRow(
                          '성별',
                          profile.gender == 'male'
                              ? '남성'
                              : profile.gender == 'female'
                                  ? '여성'
                                  : '미설정'),
                      if (profile.weightKg != null)
                        _InfoRow('체중', '${profile.weightKg} kg'),
                      if (profile.heightCm != null)
                        _InfoRow('키', '${profile.heightCm} cm'),
                      if (profile.bmi != null)
                        _InfoRow('BMI', profile.bmi!.toStringAsFixed(1)),
                      _InfoRow('활동 수준', profile.activityLevelLabel),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // ----------------------------------------------------------
              // Item 7: TDEE calculation section
              // ----------------------------------------------------------
              _TdeeCard(profile: profile, tdee: tdee),
              const SizedBox(height: 16),

              // ----------------------------------------------------------
              // DRI 한국인 영양소 섭취기준 카드
              // ----------------------------------------------------------
              _DriCard(profile: profile),
              const SizedBox(height: 16),

              // ----------------------------------------------------------
              // 질환별 식이 가이드라인 카드
              // ----------------------------------------------------------
              if (profile.healthConditions.isNotEmpty) ...[
                _DiseaseGuidelinesCard(profile: profile),
                const SizedBox(height: 16),
              ],

              // ----------------------------------------------------------
              // Restriction card
              // ----------------------------------------------------------
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('영양 제한',
                              style: Theme.of(context).textTheme.titleMedium),
                          TextButton.icon(
                            icon: const Icon(Icons.settings),
                            label: const Text('설정'),
                            onPressed: () =>
                                context.push('/health-profile/restrictions'),
                          ),
                        ],
                      ),
                      const Divider(),
                      if (restrictions.isEmpty)
                        const Text('설정된 영양 제한이 없습니다.',
                            style: TextStyle(color: Colors.grey))
                      else
                        ...restrictions.map((r) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(r.reason ?? r.nutrientKey),
                                  Text(
                                    '${r.nutrientKey} ≤ ${r.maxDailyValue} ${r.unit}',
                                    style:
                                        const TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                            )),
                    ],
                  ),
                ),
              ),

              // ----------------------------------------------------------
              // Health conditions / dietary / allergy chips
              // ----------------------------------------------------------
              if (profile.healthConditions.isNotEmpty ||
                  profile.dietaryPreferences.isNotEmpty ||
                  profile.allergies.isNotEmpty) ...[
                const SizedBox(height: 16),
                _HealthInfoChipsCard(profile: profile),
              ],
              const SizedBox(height: 16),

              // ----------------------------------------------------------
              // Item 5: Inactive profile list
              // ----------------------------------------------------------
              _InactiveProfilesSection(activeProfileId: profile.id),
            ],
          );
        },
        loading: () =>
            const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('오류: $e')),
      ),
    );
  }

  void _showProfileEditor(
      BuildContext context, WidgetRef ref, HealthProfile? existing) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _ProfileEditorSheet(existing: existing),
    );
  }
}

// ---------------------------------------------------------------------------
// Item 5: Active profile badge widget
// ---------------------------------------------------------------------------

class _ActiveProfileBadge extends StatelessWidget {
  final String name;

  const _ActiveProfileBadge({required this.name});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle,
                  size: 14, color: colorScheme.onPrimaryContainer),
              const SizedBox(width: 4),
              Text(
                '활성 프로필',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          name,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Item 7: TDEE card widget
// ---------------------------------------------------------------------------

class _TdeeCard extends StatelessWidget {
  final HealthProfile profile;
  final double? tdee;

  const _TdeeCard({required this.profile, required this.tdee});

  String _tdeeCategory(double kcal) {
    if (kcal < 1500) return '저';
    if (kcal < 2500) return '보통';
    return '고';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.local_fire_department,
                    color: colorScheme.primary, size: 20),
                const SizedBox(width: 6),
                Text(
                  '권장 일일 섭취량 (TDEE)',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const Divider(),
            if (tdee == null) ...[
              const Text(
                '체중과 키를 입력하면 권장 섭취량을 자동으로 계산합니다.',
                style: TextStyle(color: Colors.grey),
              ),
            ] else ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    tdee!.toStringAsFixed(0),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'kcal / 일',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: Colors.grey),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _tdeeCategory(tdee!),
                      style: TextStyle(
                        color: colorScheme.onSecondaryContainer,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '계산식: Mifflin-St Jeor × 활동계수 (${profile.activityLevelLabel})',
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Item 5: Inactive profiles section
// ---------------------------------------------------------------------------

class _InactiveProfilesSection extends ConsumerWidget {
  final String activeProfileId;

  const _InactiveProfilesSection({required this.activeProfileId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allProfilesAsync = ref.watch(allProfilesProvider);

    return allProfilesAsync.when(
      data: (profiles) {
        final inactive =
            profiles.where((p) => p.id != activeProfileId).toList();

        if (inactive.isEmpty) {
          // Show a button to create an additional profile.
          return OutlinedButton.icon(
            icon: const Icon(Icons.person_add_outlined),
            label: const Text('다른 프로필 추가'),
            onPressed: () => _showProfileCreator(context, ref),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '다른 프로필',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton.icon(
                  icon: const Icon(Icons.person_add_outlined, size: 16),
                  label: const Text('추가'),
                  onPressed: () => _showProfileCreator(context, ref),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...inactive.map(
              (p) => _InactiveProfileTile(profile: p),
            ),
          ],
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  void _showProfileCreator(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => const _ProfileEditorSheet(existing: null),
    );
  }
}

class _InactiveProfileTile extends ConsumerWidget {
  final HealthProfile profile;

  const _InactiveProfileTile({required this.profile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person_outline)),
        title: Text(profile.name),
        subtitle: Text(
          '${profile.age}세 · ${_genderLabel(profile.gender)} · ${profile.activityLevelLabel}',
          style: const TextStyle(fontSize: 12),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Activate button
            TextButton(
              onPressed: () async {
                await ref
                    .read(healthProfileNotifierProvider.notifier)
                    .setActiveProfile(profile.id);
                if (context.mounted) {
                  showSuccessSnackBar(
                      context, '${profile.name} 프로필이 활성화되었습니다.');
                }
              },
              child: const Text('활성화'),
            ),
            // Delete button
            IconButton(
              icon: const Icon(Icons.delete_outline, size: 20),
              tooltip: '프로필 삭제',
              onPressed: () async {
                final confirmed = await showDeleteConfirmDialog(
                  context,
                  title: '프로필 삭제',
                  content: '${profile.name} 프로필을 삭제하시겠습니까?',
                );
                if (confirmed && context.mounted) {
                  await ref
                      .read(healthProfileNotifierProvider.notifier)
                      .deleteProfile(profile.id);
                  if (context.mounted) {
                    showSuccessSnackBar(context, '프로필이 삭제되었습니다.');
                  }
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  String _genderLabel(String gender) {
    switch (gender) {
      case 'male':
        return '남성';
      case 'female':
        return '여성';
      default:
        return '미설정';
    }
  }
}

// ---------------------------------------------------------------------------
// Profile editor bottom sheet (create / edit)
// Handles items 1, 2, 3: dietary preferences, allergies, health conditions
// ---------------------------------------------------------------------------

class _ProfileEditorSheet extends ConsumerStatefulWidget {
  final HealthProfile? existing;

  const _ProfileEditorSheet({this.existing});

  @override
  ConsumerState<_ProfileEditorSheet> createState() =>
      _ProfileEditorSheetState();
}

// ---------------------------------------------------------------------------
// DB 기반 멀티셀렉 섹션 (건강상태 / 식이)
// ---------------------------------------------------------------------------

class _DbMultiSelectSection extends StatelessWidget {
  final String title;
  final List<(String, String)> options; // (key, nameKo)
  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  const _DbMultiSelectSection({
    required this.title,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: Colors.grey)),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: options.map((e) {
            final (key, nameKo) = e;
            final isSelected = selected.contains(key);
            return FilterChip(
              label: Text(nameKo, style: const TextStyle(fontSize: 12)),
              selected: isSelected,
              onSelected: (val) {
                final updated = List<String>.from(selected);
                if (val) {
                  updated.add(key);
                } else {
                  updated.remove(key);
                }
                onChanged(updated);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _ProfileEditorSheetState extends ConsumerState<_ProfileEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _ageController;
  late TextEditingController _weightController;
  late TextEditingController _heightController;
  late String _gender;
  late String _activityLevel;
  late List<String> _healthConditions;
  late List<String> _dietaryPreferences;
  late List<String> _allergies;

  @override
  void initState() {
    super.initState();
    final p = widget.existing;
    _nameController = TextEditingController(text: p?.name ?? '');
    _ageController = TextEditingController(text: (p?.age ?? 30).toString());
    _weightController =
        TextEditingController(text: p?.weightKg?.toString() ?? '');
    _heightController =
        TextEditingController(text: p?.heightCm?.toString() ?? '');
    _gender = p?.gender ?? 'unknown';
    _activityLevel = p?.activityLevel ?? 'moderate';
    _healthConditions = List.from(p?.healthConditions ?? []);
    _dietaryPreferences = List.from(p?.dietaryPreferences ?? []);
    _allergies = List.from(p?.allergies ?? []);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
          16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 16),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.existing == null ? '프로필 생성' : '프로필 수정',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: '이름 *'),
                validator: (v) =>
                    (v == null || v.isEmpty) ? '이름을 입력하세요' : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _ageController,
                      decoration: const InputDecoration(
                          labelText: '나이', suffixText: '세'),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _gender,
                      decoration: const InputDecoration(labelText: '성별'),
                      items: const [
                        DropdownMenuItem(value: 'male', child: Text('남성')),
                        DropdownMenuItem(value: 'female', child: Text('여성')),
                        DropdownMenuItem(
                            value: 'unknown', child: Text('미설정')),
                      ],
                      onChanged: (v) => setState(() => _gender = v!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _weightController,
                      decoration: const InputDecoration(
                          labelText: '체중', suffixText: 'kg'),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _heightController,
                      decoration: const InputDecoration(
                          labelText: '키', suffixText: 'cm'),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _activityLevel,
                decoration: const InputDecoration(labelText: '활동 수준'),
                items: const [
                  DropdownMenuItem(value: 'sedentary', child: Text('비활동적')),
                  DropdownMenuItem(
                      value: 'light', child: Text('가벼운 활동')),
                  DropdownMenuItem(value: 'moderate', child: Text('보통 활동')),
                  DropdownMenuItem(value: 'active', child: Text('활발한 활동')),
                  DropdownMenuItem(
                      value: 'very_active', child: Text('매우 활발')),
                ],
                onChanged: (v) => setState(() => _activityLevel = v!),
              ),
              const SizedBox(height: 16),

              // 건강 상태 (DB)
              _DbHealthConditionsSection(
                selected: _healthConditions,
                onChanged: (list) =>
                    setState(() => _healthConditions = list),
              ),
              const SizedBox(height: 12),

              // 식이 선호도 (DB)
              _DbDietarySection(
                selected: _dietaryPreferences,
                onChanged: (list) =>
                    setState(() => _dietaryPreferences = list),
              ),
              const SizedBox(height: 12),

              // 알레르기 (DB)
              _DbAllergySection(
                selected: _allergies,
                onChanged: (list) => setState(() => _allergies = list),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _save,
                child: const Text('저장'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final profile = HealthProfile(
      id: widget.existing?.id ?? const Uuid().v4(),
      name: _nameController.text.trim(),
      age: int.tryParse(_ageController.text) ?? 30,
      gender: _gender,
      weightKg: double.tryParse(_weightController.text),
      heightCm: double.tryParse(_heightController.text),
      activityLevel: _activityLevel,
      healthConditions: _healthConditions,
      dietaryPreferences: _dietaryPreferences,
      allergies: _allergies,
      // A newly created profile is NOT set as active by default when there is
      // already an active one; the user can activate it from the list.
      // For editing the existing active profile, we preserve isActive=true.
      isActive: widget.existing?.isActive ?? false,
      updatedAt: DateTime.now(),
    );

    await ref
        .read(healthProfileNotifierProvider.notifier)
        .saveProfile(profile);

    // Sync health-condition-based restrictions every time the profile is saved.
    // applyHealthConditionRestrictions deletes all existing restrictions first,
    // then re-creates them from the current healthConditions list, so passing an
    // empty list correctly clears all automatic restrictions.
    await ref
        .read(healthProfileNotifierProvider.notifier)
        .applyHealthConditionRestrictions(profile.id, _healthConditions);

    if (mounted) Navigator.of(context).pop();
  }
}

// ---------------------------------------------------------------------------
// DB 기반 건강 상태 선택 섹션 (카테고리별 그룹)
// ---------------------------------------------------------------------------

class _DbHealthConditionsSection extends ConsumerWidget {
  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  const _DbHealthConditionsSection({
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final diseasesAsync = ref.watch(diseasesProvider);

    return diseasesAsync.when(
      data: (diseases) {
        // 카테고리별 그룹화
        final grouped = <String, List<(String, String)>>{};
        for (final d in diseases) {
          grouped.putIfAbsent(d.category, () => []).add((d.key, d.nameKo));
        }

        const categoryOrder = ['성인질환', '암질환', '소아질환', '기타'];
        final sortedCategories = grouped.keys.toList()
          ..sort((a, b) {
            final ai = categoryOrder.indexOf(a);
            final bi = categoryOrder.indexOf(b);
            if (ai < 0 && bi < 0) return a.compareTo(b);
            if (ai < 0) return 1;
            if (bi < 0) return -1;
            return ai.compareTo(bi);
          });

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('건강 상태',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: Colors.grey)),
            const SizedBox(height: 6),
            ...sortedCategories.map((cat) {
              final items = grouped[cat]!;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(cat,
                      style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: items.map((e) {
                      final (key, nameKo) = e;
                      final isSelected = selected.contains(key);
                      return FilterChip(
                        label: Text(nameKo,
                            style: const TextStyle(fontSize: 12)),
                        selected: isSelected,
                        onSelected: (val) {
                          final updated = List<String>.from(selected);
                          if (val) {
                            updated.add(key);
                          } else {
                            updated.remove(key);
                          }
                          onChanged(updated);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 8),
                ],
              );
            }),
          ],
        );
      },
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Center(
            child: SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(strokeWidth: 2))),
      ),
      error: (_, __) => const Text('건강 상태 목록을 불러오지 못했습니다.',
          style: TextStyle(color: Colors.grey)),
    );
  }
}

// ---------------------------------------------------------------------------
// DB 기반 식이 선호도 선택 섹션
// ---------------------------------------------------------------------------

class _DbDietarySection extends ConsumerWidget {
  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  const _DbDietarySection({
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dietaryAsync = ref.watch(dietaryPreferencesProvider);

    return dietaryAsync.when(
      data: (items) {
        final options =
            items.map((d) => (d.key, d.nameKo)).toList();
        return _DbMultiSelectSection(
          title: '식이 선호',
          options: options,
          selected: selected,
          onChanged: onChanged,
        );
      },
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Center(
            child: SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(strokeWidth: 2))),
      ),
      error: (_, __) => const Text('식이 선호도 목록을 불러오지 못했습니다.',
          style: TextStyle(color: Colors.grey)),
    );
  }
}

// ---------------------------------------------------------------------------
// DB 기반 알레르기 선택 섹션 (커스텀 입력 포함)
// ---------------------------------------------------------------------------

class _DbAllergySection extends ConsumerStatefulWidget {
  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  const _DbAllergySection(
      {required this.selected, required this.onChanged});

  @override
  ConsumerState<_DbAllergySection> createState() =>
      _DbAllergySectionState();
}

class _DbAllergySectionState extends ConsumerState<_DbAllergySection> {
  late List<String> _selected;

  @override
  void initState() {
    super.initState();
    _selected = List.from(widget.selected);
  }

  @override
  void didUpdateWidget(_DbAllergySection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      _selected = List.from(widget.selected);
    }
  }

  void _toggle(String key, bool isSelected) {
    setState(() {
      if (isSelected) {
        if (!_selected.contains(key)) _selected.add(key);
      } else {
        _selected.remove(key);
      }
    });
    widget.onChanged(List.from(_selected));
  }

  void _addCustom() async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('알레르기 직접 입력'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: '예: 키위, 복숭아'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('취소'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(ctx).pop(controller.text.trim()),
            child: const Text('추가'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (result != null && result.isNotEmpty) {
      final key = result.toLowerCase().replaceAll(' ', '_');
      if (!_selected.contains(key)) {
        setState(() => _selected.add(key));
        widget.onChanged(List.from(_selected));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final allergensAsync = ref.watch(allergensProvider);

    return allergensAsync.when(
      data: (allergens) {
        final predefinedKeys =
            allergens.map((a) => a.key).toSet();
        final customItems =
            _selected.where((k) => !predefinedKeys.contains(k)).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('알레르기',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: Colors.grey)),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                ...allergens.map((a) {
                  final isSelected = _selected.contains(a.key);
                  return FilterChip(
                    label: Text(a.nameKo,
                        style: const TextStyle(fontSize: 12)),
                    selected: isSelected,
                    onSelected: (val) => _toggle(a.key, val),
                  );
                }),
                ...customItems.map((key) => Chip(
                      label:
                          Text(key, style: const TextStyle(fontSize: 12)),
                      onDeleted: () {
                        setState(() => _selected.remove(key));
                        widget.onChanged(List.from(_selected));
                      },
                    )),
                ActionChip(
                  avatar: const Icon(Icons.add, size: 16),
                  label: const Text('직접 입력',
                      style: TextStyle(fontSize: 12)),
                  onPressed: _addCustom,
                ),
              ],
            ),
          ],
        );
      },
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Center(
            child: SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(strokeWidth: 2))),
      ),
      error: (_, __) => const Text('알레르기 목록을 불러오지 못했습니다.',
          style: TextStyle(color: Colors.grey)),
    );
  }
}

// ---------------------------------------------------------------------------
// Item 2: Allergy section with predefined chips and custom input
// ---------------------------------------------------------------------------

class _AllergySection extends StatefulWidget {
  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  const _AllergySection({required this.selected, required this.onChanged});

  @override
  State<_AllergySection> createState() => _AllergySectionState();
}

class _AllergySectionState extends State<_AllergySection> {
  static const _predefined = <String, String>{
    'gluten': '글루텐',
    'dairy': '유제품',
    'nuts': '견과류',
    'seafood': '해산물',
    'eggs': '계란',
    'soy': '대두',
    'wheat': '밀',
    'peanuts': '땅콩',
  };

  late List<String> _selected;

  @override
  void initState() {
    super.initState();
    _selected = List.from(widget.selected);
  }

  @override
  void didUpdateWidget(_AllergySection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      _selected = List.from(widget.selected);
    }
  }

  void _toggle(String key, bool isSelected) {
    setState(() {
      if (isSelected) {
        if (!_selected.contains(key)) _selected.add(key);
      } else {
        _selected.remove(key);
      }
    });
    widget.onChanged(List.from(_selected));
  }

  void _addCustom() async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('알레르기 직접 입력'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: '예: 키위, 복숭아',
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
            child: const Text('추가'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (result != null && result.isNotEmpty) {
      final key = result.toLowerCase().replaceAll(' ', '_');
      if (!_selected.contains(key)) {
        setState(() => _selected.add(key));
        widget.onChanged(List.from(_selected));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Custom items are those not in the predefined list.
    final customItems =
        _selected.where((k) => !_predefined.containsKey(k)).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '알레르기',
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: Colors.grey),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            // Predefined allergy chips
            ..._predefined.entries.map((e) {
              final isSelected = _selected.contains(e.key);
              return FilterChip(
                label:
                    Text(e.value, style: const TextStyle(fontSize: 12)),
                selected: isSelected,
                onSelected: (val) => _toggle(e.key, val),
              );
            }),
            // Custom allergy chips (deletable)
            ...customItems.map((key) => Chip(
                  label: Text(key, style: const TextStyle(fontSize: 12)),
                  onDeleted: () {
                    setState(() => _selected.remove(key));
                    widget.onChanged(List.from(_selected));
                  },
                )),
            // "+" button to add custom allergy
            ActionChip(
              avatar: const Icon(Icons.add, size: 16),
              label: const Text('직접 입력',
                  style: TextStyle(fontSize: 12)),
              onPressed: _addCustom,
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// DRI 한국인 영양소 섭취기준 카드
// ---------------------------------------------------------------------------

class _DriCard extends ConsumerWidget {
  final HealthProfile profile;

  const _DriCard({required this.profile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final driAsync = ref.watch(personalizedDriProvider(profile));
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.monitor_heart, color: colorScheme.secondary, size: 20),
                const SizedBox(width: 6),
                Text(
                  '한국인 영양소 섭취기준 (2025)',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const Divider(),
            driAsync.when(
              data: (result) {
                if (result == null) {
                  return const Text(
                    '해당 연령에 맞는 섭취기준 데이터를 찾을 수 없습니다.',
                    style: TextStyle(color: Colors.grey),
                  );
                }
                // 표시 순서 지정 (14개 기본 + 2025 신규 2개)
                const priorityKeys = [
                  'energy_eer_kcal',
                  'protein_rni_g',
                  'carbohydrate_rni_g',
                  'fiber_ai_g',
                  'sodium_cdrr_mg',
                  'potassium_ai_mg',
                  'calcium_rni_mg',
                  'iron_rni_mg',
                  'zinc_rni_mg',
                  'vitaminC_rni_mg',
                  'vitaminD_ai_ug',
                  'folate_rni_ug',
                  'vitaminB12_rni_ug',
                  'vitaminA_rni_ug',
                  'epa_dha_ai_mg',   // 2025 신규
                  'choline_ai_mg',   // 2025 신규
                  // 질환별 추가 상한 (isDiseaseAdjusted)
                  'sugar_max_g',
                  'saturatedFat_max_g',
                  'cholesterol_max_mg',
                  'transFat_max_g',
                  'phosphorus_max_mg',
                ];
                // 우선순위 키 순서대로 정렬, 나머지는 뒤에
                final sortedGoals = List.of(result.goals);
                sortedGoals.sort((a, b) {
                  final ai = priorityKeys.indexOf(a.key);
                  final bi = priorityKeys.indexOf(b.key);
                  if (ai < 0 && bi < 0) return 0;
                  if (ai < 0) return 1;
                  if (bi < 0) return -1;
                  return ai.compareTo(bi);
                });

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 연령 그룹 배지
                    Wrap(
                      spacing: 6,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: colorScheme.secondaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            result.ageGroupLabel,
                            style: TextStyle(
                              color: colorScheme.onSecondaryContainer,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (result.hasAnyDiseaseAdjustment)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.orange.withAlpha(30),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              '질환 조정 적용',
                              style: TextStyle(
                                  color: Colors.orange,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // 영양소 목표 행
                    ...sortedGoals.map((g) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    if (g.isDiseaseAdjusted)
                                      const Padding(
                                        padding: EdgeInsets.only(right: 4),
                                        child: Icon(
                                          Icons.medical_services_outlined,
                                          size: 12,
                                          color: Colors.orange,
                                        ),
                                      ),
                                    Flexible(
                                      child: Text(
                                        g.label,
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: g.isDiseaseAdjusted
                                              ? Colors.orange.shade800
                                              : null,
                                        ),
                                      ),
                                    ),
                                    if (g.isMax)
                                      const Padding(
                                        padding: EdgeInsets.only(left: 4),
                                        child: Text(
                                          '(상한)',
                                          style: TextStyle(
                                              color: Colors.orange,
                                              fontSize: 10),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              Text(
                                '${g.value.toStringAsFixed(g.value.truncateToDouble() == g.value ? 0 : 1)} ${g.unit}',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: g.isDiseaseAdjusted
                                      ? Colors.orange
                                      : g.isMax
                                          ? Colors.orange.shade300
                                          : colorScheme.primary,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        )),
                    // 질환별 안내 문구
                    if (result.diseaseNotes.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      const Divider(),
                      Text(
                        '질환별 영양 조정 안내',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      ...result.diseaseNotes.map((dn) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.info_outline,
                                    size: 13, color: Colors.orange),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    '${dn.conditionLabel}: ${dn.note}',
                                    style: const TextStyle(
                                        fontSize: 11, color: Colors.orange),
                                  ),
                                ),
                              ],
                            ),
                          )),
                    ],
                    const SizedBox(height: 4),
                    Text(
                      '출처: 보건복지부 2025 한국인 영양소 섭취기준',
                      style: TextStyle(
                          color: Colors.grey[500], fontSize: 10),
                    ),
                  ],
                );
              },
              loading: () => const Center(
                  child: SizedBox(
                      height: 40,
                      child: CircularProgressIndicator(strokeWidth: 2))),
              error: (e, _) =>
                  Text('오류: $e', style: const TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    );
  }

}

// ---------------------------------------------------------------------------
// 질환별 식이 가이드라인 카드
// ---------------------------------------------------------------------------

class _DiseaseGuidelinesCard extends ConsumerWidget {
  final HealthProfile profile;

  const _DiseaseGuidelinesCard({required this.profile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final guidelinesAsync =
        ref.watch(diseaseGuidelinesForProfileProvider(profile));
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.medical_information,
                    color: colorScheme.error, size: 20),
                const SizedBox(width: 6),
                Text(
                  '질환별 식이 가이드라인',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const Divider(),
            guidelinesAsync.when(
              data: (guidelines) {
                if (guidelines.isEmpty) {
                  return const Text(
                    '해당 건강 상태에 맞는 가이드라인이 없습니다.',
                    style: TextStyle(color: Colors.grey),
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: guidelines
                      .map((g) => _GuidelineItem(guideline: g))
                      .toList(),
                );
              },
              loading: () => const Center(
                  child: SizedBox(
                      height: 40,
                      child: CircularProgressIndicator(strokeWidth: 2))),
              error: (e, _) =>
                  Text('오류: $e', style: const TextStyle(color: Colors.red)),
            ),
            const SizedBox(height: 4),
            Text(
              '출처: 삼성서울병원 영양팀',
              style: TextStyle(color: Colors.grey[500], fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}

class _GuidelineItem extends StatefulWidget {
  final Map<String, dynamic> guideline;

  const _GuidelineItem({required this.guideline});

  @override
  State<_GuidelineItem> createState() => _GuidelineItemState();
}

class _GuidelineItemState extends State<_GuidelineItem> {
  bool _expanded = false;
  bool _showAllGuidelines = false;
  bool _showAllRecommended = false;
  bool _showAllRestricted = false;

  static const int _previewCount = 5;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final disease = widget.guideline['disease'] as String? ?? '';
    final guidelines =
        (widget.guideline['guidelines'] as List<dynamic>?)?.cast<String>() ??
            [];
    final recommended =
        (widget.guideline['recommended_foods'] as List<dynamic>?)
                ?.cast<String>() ??
            [];
    final restricted =
        (widget.guideline['restricted_foods'] as List<dynamic>?)
                ?.cast<String>() ??
            [];

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: colorScheme.errorContainer.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.medical_services,
                      size: 14, color: colorScheme.error),
                  const SizedBox(width: 6),
                  Text(
                    disease,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: colorScheme.error,
                      fontSize: 13,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: 16,
                    color: colorScheme.error,
                  ),
                ],
              ),
            ),
          ),
          if (_expanded) ...[
            const SizedBox(height: 8),
            if (guidelines.isNotEmpty) ...[
              const Text('핵심 가이드라인',
                  style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              ...((_showAllGuidelines
                          ? guidelines
                          : guidelines.take(_previewCount).toList()))
                      .map((gl) => Padding(
                            padding: const EdgeInsets.only(bottom: 3, left: 4),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('• ',
                                    style: TextStyle(fontSize: 12)),
                                Expanded(
                                    child: Text(gl,
                                        style:
                                            const TextStyle(fontSize: 12))),
                              ],
                            ),
                          )),
              if (guidelines.length > _previewCount)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () => setState(
                        () => _showAllGuidelines = !_showAllGuidelines),
                    style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 0),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                    child: Text(
                      _showAllGuidelines
                          ? '접기'
                          : '더 보기 (${guidelines.length - _previewCount}개 더)',
                      style:
                          const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ),
                ),
              const SizedBox(height: 6),
            ],
            if (recommended.isNotEmpty) ...[
              const Text('권장 식품',
                  style: TextStyle(
                      fontSize: 11,
                      color: Colors.green,
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Wrap(
                spacing: 6,
                runSpacing: 2,
                children: (_showAllRecommended
                        ? recommended
                        : recommended.take(_previewCount).toList())
                    .map((f) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.1),
                            border: Border.all(
                                color: Colors.green.withOpacity(0.3)),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(f,
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.green)),
                        ))
                    .toList(),
              ),
              if (recommended.length > _previewCount)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () => setState(
                        () => _showAllRecommended = !_showAllRecommended),
                    style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 0),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                    child: Text(
                      _showAllRecommended
                          ? '접기'
                          : '더 보기 (${recommended.length - _previewCount}개 더)',
                      style: const TextStyle(
                          fontSize: 11, color: Colors.green),
                    ),
                  ),
                ),
              const SizedBox(height: 6),
            ],
            if (restricted.isNotEmpty) ...[
              const Text('제한 식품',
                  style: TextStyle(
                      fontSize: 11,
                      color: Colors.red,
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Wrap(
                spacing: 6,
                runSpacing: 2,
                children: (_showAllRestricted
                        ? restricted
                        : restricted.take(_previewCount).toList())
                    .map((f) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.1),
                            border: Border.all(
                                color: Colors.red.withOpacity(0.3)),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(f,
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.red)),
                        ))
                    .toList(),
              ),
              if (restricted.length > _previewCount)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () => setState(
                        () => _showAllRestricted = !_showAllRestricted),
                    style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 0),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                    child: Text(
                      _showAllRestricted
                          ? '접기'
                          : '더 보기 (${restricted.length - _previewCount}개 더)',
                      style:
                          const TextStyle(fontSize: 11, color: Colors.red),
                    ),
                  ),
                ),
            ],
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Health info chips card (uses DB for labels)
// ---------------------------------------------------------------------------

class _HealthInfoChipsCard extends ConsumerWidget {
  final HealthProfile profile;

  const _HealthInfoChipsCard({required this.profile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final diseasesAsync = ref.watch(diseasesProvider);
    final dietaryAsync = ref.watch(dietaryPreferencesProvider);
    final allergensAsync = ref.watch(allergensProvider);

    // 각 DB 스트림에서 key→nameKo 맵 구성
    final diseaseLabels = diseasesAsync.valueOrNull
            ?.fold<Map<String, String>>(
              {},
              (map, d) => map..putIfAbsent(d.key, () => d.nameKo),
            ) ??
        {};
    final dietaryLabels = dietaryAsync.valueOrNull
            ?.fold<Map<String, String>>(
              {},
              (map, d) => map..putIfAbsent(d.key, () => d.nameKo),
            ) ??
        {};
    final allergenLabels = allergensAsync.valueOrNull
            ?.fold<Map<String, String>>(
              {},
              (map, a) => map..putIfAbsent(a.key, () => a.nameKo),
            ) ??
        {};

    String conditionLabel(String c) => diseaseLabels[c] ?? c;
    String dietaryLabel(String d) => dietaryLabels[d] ?? d;
    String allergyLabel(String a) => allergenLabels[a] ?? a;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('건강 상태 및 식이 정보',
                style: Theme.of(context).textTheme.titleMedium),
            const Divider(),
            if (profile.healthConditions.isNotEmpty) ...[
              const Text('건강 상태',
                  style: TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 4),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: profile.healthConditions
                    .map((c) => Chip(label: Text(conditionLabel(c))))
                    .toList(),
              ),
              const SizedBox(height: 8),
            ],
            if (profile.dietaryPreferences.isNotEmpty) ...[
              const Text('식이 선호',
                  style: TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 4),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: profile.dietaryPreferences
                    .map((d) => Chip(label: Text(dietaryLabel(d))))
                    .toList(),
              ),
              const SizedBox(height: 8),
            ],
            if (profile.allergies.isNotEmpty) ...[
              const Text('알레르기',
                  style: TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 4),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: profile.allergies
                    .map((a) => Chip(label: Text(allergyLabel(a))))
                    .toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shared info row widget
// ---------------------------------------------------------------------------

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
