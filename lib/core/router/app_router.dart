import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/providers/auth_providers.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/profile_settings_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/fridge/presentation/screens/fridge_screen.dart';
import '../../features/fridge/presentation/screens/add_fridge_item_screen.dart';
import '../../features/fridge/presentation/screens/fridge_item_detail_screen.dart';
import '../../features/recipe/presentation/screens/recipe_list_screen.dart';
import '../../features/recipe/presentation/screens/recipe_recommendation_screen.dart';
import '../../features/recipe/presentation/screens/add_recipe_screen.dart';
import '../../features/recipe/presentation/screens/recipe_detail_screen.dart';
import '../../features/meal_plan/presentation/screens/meal_plan_screen.dart';
import '../../features/meal_plan/presentation/screens/generate_plan_screen.dart';
import '../../features/meal_plan/presentation/screens/meal_plan_detail_screen.dart';
import '../../features/nutrition/presentation/screens/nutrient_detail_screen.dart';
import '../../features/nutrition/presentation/screens/nutrition_goal_setup_screen.dart';
import '../../features/nutrition/presentation/screens/nutrition_report_screen.dart';
import '../../features/health_profile/presentation/screens/health_profile_screen.dart';
import '../../features/health_profile/presentation/screens/restriction_setup_screen.dart';
import '../../features/shopping_list/presentation/screens/shopping_list_screen.dart';
import '../../features/budget/presentation/screens/budget_screen.dart';
import '../../features/budget/presentation/screens/price_settings_screen.dart';
import 'route_paths.dart';

part 'app_router.g.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  // Watch auth state so the router rebuilds when authentication changes.
  final authAsync = ref.watch(authNotifierProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: RoutePaths.dashboard,
    // Re-evaluate the redirect whenever authNotifierProvider changes.
    refreshListenable: _AuthChangeNotifier(ref),
    redirect: (context, state) {
      final authState = authAsync.valueOrNull;
      final isOnAuthPath = state.matchedLocation.startsWith('/auth');

      // While the session is being restored, do not redirect.
      if (authState == null || authState is AuthInitial) return null;

      if (authState is AuthUnauthenticated) {
        // Send unauthenticated users to the login screen, unless they are
        // already on an auth route (login / register).
        return isOnAuthPath ? null : RoutePaths.authLogin;
      }

      if (authState is AuthAuthenticated) {
        // Prevent authenticated users from seeing auth screens.
        if (isOnAuthPath) return RoutePaths.dashboard;
      }

      return null;
    },
    routes: [
      // ------------------------------------------------------------------
      // Shopping list — full-screen, pushed on top of the nav shell
      // ------------------------------------------------------------------
      GoRoute(
        path: RoutePaths.shopping,
        builder: (context, state) => const ShoppingListScreen(),
      ),

      // ------------------------------------------------------------------
      // Budget — full-screen, pushed on top of the nav shell
      // ------------------------------------------------------------------
      GoRoute(
        path: RoutePaths.budget,
        builder: (context, state) => const BudgetScreen(),
        routes: [
          GoRoute(
            path: 'prices',
            builder: (context, state) => const PriceSettingsScreen(),
          ),
        ],
      ),

      // ------------------------------------------------------------------
      // Auth routes — rendered full-screen, outside the bottom-nav shell
      // ------------------------------------------------------------------
      GoRoute(
        path: RoutePaths.authLogin,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.authRegister,
        builder: (context, state) => const RegisterScreen(),
      ),

      // ------------------------------------------------------------------
      // Main shell with bottom navigation bar
      // ------------------------------------------------------------------
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: _shellNavigatorKey,
            routes: [
              GoRoute(
                path: RoutePaths.dashboard,
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.fridge,
                builder: (context, state) => const FridgeScreen(),
                routes: [
                  GoRoute(
                    path: 'add',
                    builder: (context, state) => const AddFridgeItemScreen(),
                  ),
                  GoRoute(
                    path: ':itemId',
                    builder: (context, state) {
                      final itemId = state.pathParameters['itemId']!;
                      return FridgeItemDetailScreen(itemId: itemId);
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.recipes,
                builder: (context, state) => const RecipeListScreen(),
                routes: [
                  GoRoute(
                    path: 'recommend',
                    builder: (context, state) =>
                        const RecipeRecommendationScreen(),
                  ),
                  GoRoute(
                    path: 'add',
                    builder: (context, state) => const AddRecipeScreen(),
                  ),
                  GoRoute(
                    path: ':recipeId',
                    builder: (context, state) {
                      final recipeId = state.pathParameters['recipeId']!;
                      return RecipeDetailScreen(recipeId: recipeId);
                    },
                    routes: [
                      GoRoute(
                        path: 'edit',
                        builder: (context, state) {
                          final recipeId =
                              state.pathParameters['recipeId']!;
                          return AddRecipeScreen(editRecipeId: recipeId);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.mealPlan,
                builder: (context, state) => const MealPlanScreen(),
                routes: [
                  GoRoute(
                    path: 'generate',
                    builder: (context, state) => const GeneratePlanScreen(),
                  ),
                  GoRoute(
                    path: ':planId',
                    builder: (context, state) {
                      final planId = state.pathParameters['planId']!;
                      return MealPlanDetailScreen(planId: planId);
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.nutrition,
                builder: (context, state) => const NutritionReportScreen(),
                routes: [
                  // 'goals' must be listed before ':nutrient' to avoid the
                  // wildcard parameter capturing the literal "goals" segment.
                  GoRoute(
                    path: 'goals',
                    builder: (context, state) =>
                        const NutritionGoalSetupScreen(),
                  ),
                  GoRoute(
                    path: ':nutrient',
                    builder: (context, state) {
                      final nutrient = state.pathParameters['nutrient']!;
                      return NutrientDetailScreen(nutrient: nutrient);
                    },
                  ),
                ],
              ),
              GoRoute(
                path: RoutePaths.healthProfile,
                builder: (context, state) => const HealthProfileScreen(),
                routes: [
                  GoRoute(
                    path: 'restrictions',
                    builder: (context, state) =>
                        const RestrictionSetupScreen(),
                  ),
                ],
              ),
              // Profile settings — accessible from the AppBar account icon
              GoRoute(
                path: RoutePaths.settingsProfile,
                builder: (context, state) => const ProfileSettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

// ---------------------------------------------------------------------------
// Listenable bridge between Riverpod and GoRouter
// ---------------------------------------------------------------------------

/// Bridges [AuthNotifier] state changes to [GoRouter.refreshListenable].
///
/// GoRouter calls [redirect] whenever this notifier fires [notifyListeners].
/// We subscribe to [AuthNotifier] via Riverpod's listener API and forward
/// each state change here so the router evaluates the redirect immediately.
class _AuthChangeNotifier extends ChangeNotifier {
  _AuthChangeNotifier(AppRouterRef ref) {
    ref.listen(
      authNotifierProvider,
      (_, __) => notifyListeners(),
    );
  }
}

// ---------------------------------------------------------------------------
// Bottom navigation shell
// ---------------------------------------------------------------------------

class ScaffoldWithNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: '홈',
          ),
          NavigationDestination(
            icon: Icon(Icons.kitchen_outlined),
            selectedIcon: Icon(Icons.kitchen),
            label: '냉장고',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu_outlined),
            selectedIcon: Icon(Icons.restaurant_menu),
            label: '레시피',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: '식단플랜',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: '영양',
          ),
        ],
      ),
    );
  }
}
