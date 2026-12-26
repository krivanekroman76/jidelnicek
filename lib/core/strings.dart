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
  static const String navInventory = 'Sklad';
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
  static const String tomorrow = 'Zítra';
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
  static const String recipeStepTextLabel = 'Popis kroku';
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
  static const String deductInventory = 'Odečíst sklad';
  static const String markPurchased = 'Nakoupeno';
  static const String buyByDateWarning = 'Koupit nejpozději do';
  static String buyByDateLabel(String date) => 'Koupit do $date';
  static const String noOpenShopWarning = 'Žádný otevřený obchod v období!';
  static const String inStockLabel = 'Skladem';
  static const String neededLabel = 'Potřeba';
  static const String toBuyLabel = 'Koupit';

  // Inventory (Sklad)
  static const String inventoryTitle = 'Sklad';
  static const String newInventoryItem = 'Nová položka skladu';
  static const String editInventoryItem = 'Upravit položku skladu';
  static const String searchInventoryHint = 'Hledat v zásobách…';
  static const String noInventoryTitle = 'Sklad je prázdný';
  static const String noInventorySubtitle =
      'Přidejte položky do skladu nebo je převodem z nákupního seznamu.';
  static const String inventoryItemSaved = 'Položka byla uložena.';
  static const String inventoryItemDeleted = 'Položka byla smazána.';
  static const String itemNameLabel = 'Název položky';
  static const String itemNameRequired = 'Zadejte název položky.';
  static const String itemAmountLabel = 'Množství';

  // Settings, Shop Schedule & Family
  static const String settingsTitle = 'Nastavení';
  static const String settingsSubtitle =
      'Nastavení zavíracích dnů obchodů a správa aplikace.';
  static const String familyEntryTitle = 'Rodina';
  static const String familyEntrySubtitle =
      'Sdílení jídelníčku a nákupního seznamu s rodinou';
  static const String familyTitle = 'Rodina';
  static const String familyPlaceholderMessage =
      'Rodinné sdílení bude přidáno po napojení na cloud.';
  static const String shopScheduleTitle = 'Zavřené obchody';
  static const String shopScheduleSubtitle =
      'Nastavení dnů v týdnu a konkrétních dat, kdy jsou obchody zavřené';
  static const String closedWeekdaysSection = 'Pravidelně zavřené dny v týdnu';
  static const String specificClosedDatesSection = 'Konkrétní zavřené dny a svátky';
  static const String addClosedDate = 'Přidat zavřený den';
  static const String presetPublicHolidays = 'Státní svátky (předvolba)';
  static const String presetPublicHolidaysSubtitle =
      'Přidat české státní svátky jako upravitelnou předvolbu';
  static const String shopClosed = 'Obchod zavřen';
  static const String dateLabel = 'Datum';
  static const String closedDateNameLabel = 'Název (volitelné)';
  static const String closedDateNameHint = 'Např. Velikonoce, Vánoce, Inventura…';

  // Meal Times & Timing
  static const String mealTimesTitle = 'Časy jídel';
  static const String mealTimesSubtitle =
      'Nastavení koncových časů pro jednotlivá jídla';
  static const String mealEndTimeLabel = 'Konec jídla';
  static const String markTurnedOutWell = 'Povedlo se';
  static String markTurnedOutWellDisabled(String time) =>
      'Půjde označit po jídle (od $time)';

  // Shopping Urgency & Groups
  static const String inStockSection = 'Máš doma';
  static const String shoppingLateWarning =
      'Obchod zavřen - nestihneš nakoupit včas';
  static const String groupLate = 'Nestihneš včas';
  static const String groupTodayTomorrow = 'Dnes a zítra';
  static const String groupThisWeek = 'Tento týden';
  static const String groupThisMonth = 'Tento měsíc';
  static const String groupLater = 'Později';
  static const String legendTitle = 'Legenda urgence';
  static const String pastPeriodEmpty = 'Toto období už uplynulo';

  // Inventory Deduction Settings
  static const String inventoryDeductionSetting = 'Odečítání skladu po jídle';
  static const String deductionModeAsk = 'Vždy se zeptat';
  static const String deductionModeAlways = 'Vždy odečíst';
  static const String deductionModeNever = 'Nikdy neodečítat';
  static const String deductIngredientsTitle = 'Odečíst suroviny ze skladu?';
  static const String deductIngredientsAction = 'Odečíst';
  static const String skipDeductionAction = 'Přeskočit';

  // Generator
  static const String generatorSettingsTitle = 'Plán dnů';
  static const String generatorSettingsSubtitle =
      'Nastavení generátoru jídelníčku a režimů dnů';
  static const String repetitionWindowLabel = 'Okno pro opakování (dny)';
  static const String modeNormal = 'Normální';
  static const String modeConservative = 'Konzervativní (šablona)';
  static const String modeExperimental = 'Experimentální';
  static const String generateMealPlanButton = 'Generovat jídelníček';
  static const String generateDialogTitle = 'Generovat jídelníček';
  static const String startDateLabel = 'Počáteční datum';
  static const String length1Day = '1 den';
  static const String length7Days = '7 dní';
  static const String length30Days = '30 dní';
  static const String overwriteUnlockedLabel = 'Přepsat nezamčená jídla';
  static const String previewTitle = 'Návrh jídelníčku';
  static const String reasonTemplate = 'Šablona';
  static const String reasonExperiment = 'Experiment';
  static const String reasonNormal = 'Normální';
  static const String reasonFromInventory = 'Ze skladu';
  static const String reasonNone = 'Bez receptu';
  static const String applyProposal = 'Použít';
  static const String regerateAll = 'Přegenerovat vše';
  static const String regenerateSelected = 'Přegenerovat vybrané';
  static const String rerollAction = 'Přegenerovat';

  // Auth & Account
  static const String authCancelled = 'Přihlášení bylo zrušeno.';
  static const String authNetworkError = 'Chyba sítě při přihlašování.';
  static const String authUnsupportedPlatform =
      'Přihlášení přes Google není na této platformě podporováno.';
  static String authMissingDesktopConfig(String idKey, String secretKey) =>
      'Chybí konfigurace pro přihlášení na desktopu (definice: $idKey, $secretKey).';
  static const String authFailed = 'Přihlášení se nezdařilo.';
  static const String accountTitle = 'Účet';
  static const String accountUnavailable =
      'Služba Firebase není k dispozici. Aplikace funguje v lokálním režimu.';
  static const String accountSignedOutNote =
      'Aplikace funguje plně bez účtu. Účet je potřeba pouze pro rodinné sdílení a veřejné hodnocení.';
  static const String signInWithGoogle = 'Přihlásit se přes Google';
  static const String signOut = 'Odhlásit se';
  static const String emailLabel = 'E-mail';
  static const String passwordLabel = 'Heslo';
  static const String loginButton = 'Přihlásit se';
  static const String registerButton = 'Registrovat se';
  static const String switchToRegister = 'Nemáte účet? Zaregistrujte se';
  static const String switchToLogin = 'Máte již účet? Přihlaste se';
  static const String orDivider = 'Nebo';
  static const String roleStarter = 'Předkrm';
  static const String roleSoup = 'Polévka';
  static const String roleMain = 'Hlavní chod';
  static const String roleDessert = 'Dezert';
  static const String prepTypeCook = 'Vaření';
  static const String prepTypeBake = 'Pečení';

  // Staples & Shopping
  static const String stapleInStock = 'Máme';
  static const String stapleRunningLow = 'Dochází';
  static const String stapleOut = 'Došlo';
  static const String inventoryTabCounted = 'Zásoby';
  static const String inventoryTabStaples = 'Základní zásoby';
  static const String addStapleTitle = 'Přidat základní zásobu';
  static const String suggestStaplesAction = 'Navrhnout z receptů';
  static const String suggestStaplesTitle = 'Návrh základních zásob z receptů';
  static const String convertToStapleAction = 'Převést na základní zásobu';
  static const String groupStaples = 'Základní zásoby';
  static const String groupManual = 'Ručně přidané';
  static const String addManualItem = 'Přidat ruční položku';
  static const String editPurchasedAmount = 'Upravit množství';
  static const String purchasedAmountLabel = 'Nakupované množství';
  static const String confirmPurchaseTitle = 'Potvrdit nakoupené položky';
  static const String confirmPurchaseSubtitle =
      'Upravte množství položek, které se po nákupu přidají do skladu:';

  // Export / Import
  static const String exportRecipes = 'Exportovat recepty';
  static const String importRecipes = 'Importovat recepty';
  static const String exportSelectAll = 'Vybrat vše';
  static const String exportDeselectAll = 'Zrušit výběr';
  static String exportCount(int count) => 'Exportovat ($count)';
  static const String exportSuccess = 'Recepty byly úspěšně exportovány.';
  static const String exportJsonFormat = 'Formát JSON (Záloha a přenos dat)';
  static const String exportPdfFormat = 'Formát PDF (Recept k vaření / Tisk)';
  static const String importTitle = 'Import receptů';
  static const String importSelectFile = 'Vybrat soubor (.json nebo .pdf)';
  static const String importFilePrompt = 'Vyberte soubor formátu JSON s recepty.';
  static const String pdfImportNotSupported =
      'Soubory PDF slouží pro tisk a přehledné čtení receptů. Pro import do aplikace použijte prosím soubor JSON.';
  static String importPreviewNew(int count) => 'Nové recepty: $count';
  static String importPreviewDuplicates(int count) => 'Duplicitní recepty: $count';
  static const String importPolicyLabel = 'Způsob zpracování duplicit:';
  static const String importPolicySkip = 'Přeskočit duplicity';
  static const String importPolicyCopy = 'Importovat jako kopie';
  static const String importPolicyOverwrite = 'Přepsat stávající';
  static const String importPreviewTitle = 'Náhled importu';
  static const String importConfirmButton = 'Potvrdit import';
  static String importSuccess(int count) => 'Úspěšně importováno $count receptů.';
  static const String importInvalidFormat = 'Neplatný formát souboru pro import receptů.';
  static const String importUnsupportedVersion = 'Soubor pochází z novější verze aplikace.';
}

