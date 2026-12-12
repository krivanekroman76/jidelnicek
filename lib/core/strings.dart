/// Centralized Czech user-facing UI strings.
///
/// Keeping all UI labels in one place prepares the app for future localization.
abstract final class AppStrings {
  // App
  static const String appTitle = 'Jídelníček';

  // Navigation destinations
  static const String navPlanner = 'Plánovač';
  static const String navRecipes = 'Recepty';
  static const String navShopping = 'Nákup';
  static const String navSettings = 'Nastavení';

  // Common actions & labels
  static const String save = 'Uložit';
  static const String cancel = 'Zrušit';
  static const String delete = 'Smazat';
  static const String edit = 'Upravit';
  static const String add = 'Přidat';
  static const String close = 'Zavřít';
  static const String search = 'Hledat';
  static const String clear = 'Vymazat';
  static const String today = 'Dnes';
  static const String errorGeneric = 'Došlo k neočekávané chybě.';
  static const String loading = 'Načítání…';
  static const String minutesShort = 'min';
  static const String servingsLabel = 'Porce';
  static String servingsCount(int count) => '$count porcí';

  // Meal slots
  static const String mealBreakfast = 'Snídaně';
  static const String mealMorningSnack = 'Dopolední svačina';
  static const String mealLunch = 'Oběd';
  static const String mealAfternoonSnack = 'Odpolední svačina';
  static const String mealDinner = 'Večeře';

  // Ingredient units
  static const String unitG = 'g';
  static const String unitKg = 'kg';
  static const String unitMl = 'ml';
  static const String unitL = 'l';
  static const String unitTsp = 'lžička';
  static const String unitTbsp = 'lžíce';
  static const String unitPcs = 'ks';
  static const String unitPinch = 'špetka';
  static const String unitOther = 'jiné';

  // Days of week (Monday = 1 .. Sunday = 7)
  static const List<String> weekdayNames = [
    'Pondělí',
    'Úterý',
    'Středa',
    'Čtvrtek',
    'Pátek',
    'Sobota',
    'Neděle',
  ];

  // Recipes
  static const String recipesTitle = 'Recepty';
  static const String newRecipe = 'Nový recept';
  static const String editRecipe = 'Upravit recept';
  static const String searchRecipesHint = 'Hledat recept nebo štítek…';
  static const String noRecipesTitle = 'Zatím nemáte žádné recepty';
  static const String noRecipesSubtitle =
      'Přidejte svůj první recept pomocí tlačítka níže.';
  static const String noSearchResults = 'Žádný recept neodpovídá hledání.';
  static const String recipeNotFound = 'Recept nebyl nalezen.';
  static const String deleteRecipeTitle = 'Smazat recept?';
  static String deleteRecipeMessage(String title) =>
      'Opravdu chcete smazat recept „$title“?';
  static const String recipeSaved = 'Recept byl uložen.';
  static const String recipeDeleted = 'Recept byl smazán.';

  // Recipe detail & form
  static const String recipeTitleLabel = 'Název receptu';
  static const String recipeTitleRequired = 'Zadejte název receptu.';
  static const String recipeDescriptionLabel = 'Popis';
  static const String recipeServingsLabel = 'Počet porcí';
  static const String recipePrepTimeLabel = 'Příprava (min)';
  static const String recipeCookTimeLabel = 'Vaření (min)';
  static const String recipeCoursesLabel = 'Chody';
  static const String recipeTagsLabel = 'Štítky (oddělené čárkou)';
  static const String recipeSourceLabel = 'Zdroj (volitelné)';
  static const String recipeCookedLabel = 'Povedlo se';
  static const String ingredientsSection = 'Suroviny';
  static const String addIngredient = 'Přidat surovinu';
  static const String ingredientNameLabel = 'Surovina';
  static const String ingredientNameRequired = 'Zadejte název suroviny.';
  static const String ingredientAmountLabel = 'Množství';
  static const String ingredientAmountInvalid = 'Neplatné číslo.';
  static const String ingredientUnitLabel = 'Jednotka';
  static const String ingredientGroupLabel = 'Skupina (volitelné)';
  static const String ingredientNoteLabel = 'Poznámka (volitelné)';
  static const String stepsSection = 'Postup';
  static const String addStep = 'Přidat krok';
  static String stepNumberLabel(int index) => 'Krok $index';
  static const String stepTextRequired = 'Zadejte popis kroku.';
  static const String stepTimerLabel = 'Časovač (min)';
  static const String noIngredients = 'Žádné suroviny.';
  static const String noSteps = 'Žádný postup.';
  static const String invalidPositiveInt = 'Zadejte platné kladné číslo.';
  static const String invalidNonNegativeInt = 'Zadejte nezáporné číslo.';
  static const String prepTimeShort = 'Příprava';
  static const String cookTimeShort = 'Vaření';
  static const String sourcePrefix = 'Zdroj';

  // Planner
  static const String plannerTitle = 'Plánovač';
  static const String previousWeek = 'Předchozí týden';
  static const String nextWeek = 'Další týden';
  static const String addMealHint = 'Vybrat jídlo';
  static const String pickMealTitle = 'Vybrat jídlo';
  static const String customMealTab = 'Vlastní název';
  static const String fromRecipesTab = 'Z receptů';
  static const String customMealHint = 'Např. Zbytky od včera, Restaurace…';
  static const String customMealRequired = 'Zadejte název jídla.';
  static const String noSavedRecipesForPicker =
      'Zatím nemáte uložené žádné recepty. Vytvořte je v záložce Recepty nebo zadejte vlastní název.';
  static const String clearSlot = 'Odebrat z plánu';
  static const String lockMeal = 'Zamknout jídlo';
  static const String unlockMeal = 'Odemknout jídlo';
  static const String mealLockedMessage =
      'Jídlo je zamčené. Pro úpravu jej nejprve odemkněte.';
  static const String openRecipeTooltip = 'Otevřít detail receptu';
  static const String editSlotTooltip = 'Změnit jídlo';

  // Shopping
  static const String shoppingTitle = 'Nákup';
  static const String rangeDay = 'Den';
  static const String rangeWeek = 'Týden';
  static const String rangeMonth = 'Měsíc';
  static const String previousRange = 'Předchozí období';
  static const String nextRange = 'Další období';
  static const String shoppingEmptyTitle = 'Nákupní seznam je prázdný';
  static const String shoppingEmptySubtitle =
      'Pro vybrané období nejsou naplánovány žádné recepty se surovinami.';
  static const String clearCheckedItems = 'Smazat koupené stavy';
  static const String addCustomShoppingItem = 'Přidat položku';
  static String checkedProgress(int checked, int total) =>
      'Nakoupeno $checked z $total';
  static const String customShoppingSection = 'Vlastní položky';
  static const String plannedShoppingSection = 'Ze surovin v jídelníčku';

  // Settings & Family
  static const String settingsTitle = 'Nastavení';
  static const String settingsSubtitle =
      'Další nastavení aplikace budou doplněna v následujících krocích.';
  static const String familyEntryTitle = 'Rodina';
  static const String familyEntrySubtitle =
      'Sdílení jídelníčku a nákupního seznamu s rodinou';
  static const String familyTitle = 'Rodina';
  static const String familyPlaceholderMessage =
      'Rodinné sdílení bude přidáno po napojení na cloud.';
}
