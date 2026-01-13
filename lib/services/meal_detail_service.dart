import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/meal_model.dart';

class MealDetailController {
  Future<MealDetail> fetchMealDetail(String mealId) async {
    final response = await http.get(
      Uri.parse(
        'https://www.themealdb.com/api/json/v1/1/lookup.php?i=$mealId',
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return MealDetail.fromJson(data['meals'][0]);
    } else {
      throw Exception('Failed to load meal details');
    }
  }
}
