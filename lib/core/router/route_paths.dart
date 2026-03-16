class RoutePaths {
  RoutePaths._();

  static const String dashboard = '/';
  static const String fridge = '/fridge';
  static const String fridgeAdd = '/fridge/add';
  static const String fridgeDetail = '/fridge/:itemId';
  static const String recipes = '/recipes';
  static const String recipesRecommend = '/recipes/recommend';
  static const String recipesAdd = '/recipes/add';
  static const String recipeDetail = '/recipes/:recipeId';
  static const String recipeEdit = '/recipes/:recipeId/edit';
  static const String mealPlan = '/meal-plan';
  static const String mealPlanGenerate = '/meal-plan/generate';
  static const String mealPlanDetail = '/meal-plan/:planId';
  static const String nutrition = '/nutrition';
  static const String nutrientDetail = '/nutrition/:nutrient';
  static const String healthProfile = '/health-profile';
  static const String healthRestrictions = '/health-profile/restrictions';

  // Auth routes — rendered outside the bottom-nav shell
  static const String authLogin = '/auth/login';
  static const String authRegister = '/auth/register';

  // Settings routes — rendered inside the shell
  static const String settingsProfile = '/settings/profile';

  // Shopping list — accessible via AppBar icon from dashboard and meal plan detail
  static const String shopping = '/shopping';

  // Budget — accessible via AppBar wallet icon from dashboard and meal plan detail
  static const String budget = '/budget';
  static const String budgetPrices = '/budget/prices';
}
