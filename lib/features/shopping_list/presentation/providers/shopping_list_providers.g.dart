// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_list_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$fridgeOnlyModeHash() => r'9f2abd6210a0c965da01230d85286cd4c7ee1fe4';

/// Reads the current fridge-only mode value from SharedPreferences.
///
/// Returns false by default when the key has not been set yet.
///
/// Copied from [fridgeOnlyMode].
@ProviderFor(fridgeOnlyMode)
final fridgeOnlyModeProvider = AutoDisposeFutureProvider<bool>.internal(
  fridgeOnlyMode,
  name: r'fridgeOnlyModeProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$fridgeOnlyModeHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FridgeOnlyModeRef = AutoDisposeFutureProviderRef<bool>;
String _$shoppingListHash() => r'cd442c907eb2a3e8d2844f82a0c9ed664f996d3f';

/// Calculates the aggregated shopping list from all active meal plans.
///
/// Algorithm:
///   1. Filter [mealPlansProvider] to plans where [MealPlan.isActive] == true.
///   2. For each [MealPlanEntry.recipeId] in the active plans, fetch the
///      recipe via [recipeByIdProvider].
///   3. Collect ingredient name, quantity, and unit from each recipe's
///      ingredients list. Identical ingredient names are merged by summing
///      quantities and combining [recipeNames].
///   4. Build the set of fridge ingredient names from [fridgeItemsProvider].
///   5. Set [ShoppingItem.inFridge] based on whether the ingredient name
///      appears in the fridge name set.
///
/// Copied from [shoppingList].
@ProviderFor(shoppingList)
final shoppingListProvider =
    AutoDisposeFutureProvider<List<ShoppingItem>>.internal(
      shoppingList,
      name: r'shoppingListProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$shoppingListHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ShoppingListRef = AutoDisposeFutureProviderRef<List<ShoppingItem>>;
String _$shoppingListNotifierHash() =>
    r'526dbc4e873bbf2b43c841a457ece0a622fb9c9a';

/// Mutable notifier that handles the fridge-only mode toggle.
///
/// Persists the value to SharedPreferences and invalidates [fridgeOnlyModeProvider]
/// and [recommendedRecipesProvider] so the UI reacts immediately.
///
/// Copied from [ShoppingListNotifier].
@ProviderFor(ShoppingListNotifier)
final shoppingListNotifierProvider =
    AutoDisposeNotifierProvider<ShoppingListNotifier, void>.internal(
      ShoppingListNotifier.new,
      name: r'shoppingListNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$shoppingListNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ShoppingListNotifier = AutoDisposeNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
