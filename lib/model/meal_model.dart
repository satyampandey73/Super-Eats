class MealDetail {
  final String id;
  final String name;
  final String image;
  final String category;
  final String area;
  final String description;
  final double price;
  final String instructions;
  final String youtube;
  final List<Ingredient> ingredients;

  MealDetail({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.area,
    required this.description,
    required this.price,
    required this.instructions,
    required this.youtube,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    List<Ingredient> ingredientList = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        ingredientList.add(
          Ingredient(
            name: ingredient,
            measure: measure ?? '',
          ),
        );
      }
    }

    return MealDetail(
      id: json['idMeal'],
      name: json['strMeal'],
      image: json['strMealThumb'],
      category: json['strCategory'],
      area: json['strArea'],
      description: json['strInstructions']
          .toString()
          .split('.')
          .first, // short description
      price: 199.0, // mock price (API doesn’t provide price)
      instructions: json['strInstructions'],
      youtube: json['strYoutube'] ?? '',
      ingredients: ingredientList,
    );
  }
}

class Ingredient {
  final String name;
  final String measure;

  Ingredient({
    required this.name,
    required this.measure,
  });
}
