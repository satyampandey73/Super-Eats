import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/order_model.dart';

class OrderService {
  Future<int> placeOrder(Order order) async {
    final response = await http.post(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(order.toJson()),
    );

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return data['id']; // order ID
    } else {
      throw Exception("Order failed");
    }
  }
}
