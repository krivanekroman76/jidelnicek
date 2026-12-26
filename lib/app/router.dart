import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/account_screen.dart';
import '../features/family/presentation/family_screen.dart';
import '../features/generator/presentation/generator_settings_screen.dart';
import '../features/generator/presentation/generator_preview_screen.dart';
import '../features/inventory/presentation/inventory_screen.dart';
import '../features/planner/presentation/planner_screen.dart';
import '../features/recipes/presentation/recipe_detail_screen.dart';
import '../features/recipes/presentation/recipe_form_screen.dart';
import '../features/recipes/presentation/recipes_export_screen.dart';
import '../features/recipes/presentation/recipes_import_screen.dart';
import '../features/recipes/presentation/recipes_list_screen.dart';
import '../features/settings/presentation/download_screen.dart';
import '../features/settings/presentation/meal_times_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/settings/presentation/shop_schedule_screen.dart';
import '../features/shopping/presentation/shopping_screen.dart';
import 'responsive_shell.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

/// Provides the application [GoRouter] configured with a responsive [ShellRoute].
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/planner',
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return ResponsiveShell(
            location: state.uri.path,
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/download',
            builder: (context, state) => const DownloadScreen(),
          ),
          GoRoute(
            path: '/planner',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: PlannerScreen(),
            ),
            routes: [
              GoRoute(
                path: 'preview',
                builder: (context, state) => const GeneratorPreviewRouteScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/recipes',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: RecipesListScreen(),
            ),
            routes: [
              GoRoute(
                path: 'export',
                builder: (context, state) => const RecipesExportScreen(),
              ),
              GoRoute(
                path: 'import',
                builder: (context, state) => const RecipesImportScreen(),
              ),
              GoRoute(
                path: 'new',
                builder: (context, state) => const RecipeFormScreen(),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) {
                  final id = state.pathParameters['id']!;
                  return RecipeDetailScreen(recipeId: id);
                },
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (context, state) {
                      final id = state.pathParameters['id']!;
                      return RecipeFormScreen(recipeId: id);
                    },
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: '/shopping',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ShoppingScreen(),
            ),
            routes: [],
          ),
          GoRoute(
            path: '/inventory',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: InventoryScreen(),
            ),
            routes: [],
          ),
          GoRoute(
            path: '/settings',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: SettingsScreen(),
            ),
            routes: [
              GoRoute(
                path: 'account',
                builder: (context, state) => const AccountScreen(),
              ),
              GoRoute(
                path: 'generator',
                builder: (context, state) => const GeneratorSettingsScreen(),
              ),
              GoRoute(
                path: 'shop-schedule',
                builder: (context, state) => const ShopScheduleScreen(),
              ),
              GoRoute(
                path: 'meal-times',
                builder: (context, state) => const MealTimesScreen(),
              ),
              GoRoute(
                path: 'family',
                builder: (context, state) => const FamilyScreen(),
              ),
              GoRoute(
                path: 'download',
                builder: (context, state) => const DownloadScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
