/// Role of a dish in a multi-course meal (starter, soup, main, dessert).
enum DishRole {
  starter,
  soup,
  main,
  dessert;

  String get label => switch (this) {
        DishRole.starter => 'Předkrm',
        DishRole.soup => 'Polévka',
        DishRole.main => 'Hlavní jídlo',
        DishRole.dessert => 'Dezert',
      };

  String toJson() => name;

  static DishRole fromJson(String? value) {
    return DishRole.values.firstWhere(
      (r) => r.name == value,
      orElse: () => DishRole.main,
    );
  }
}

/// Preparation method (cooking vs baking).
enum PrepType {
  cook,
  bake;

  String get label => switch (this) {
        PrepType.cook => 'Vaření',
        PrepType.bake => 'Pečení',
      };

  String toJson() => name;

  static PrepType fromJson(String? value) {
    return PrepType.values.firstWhere(
      (p) => p.name == value,
      orElse: () => PrepType.cook,
    );
  }
}
