import 'package:flutter/foundation.dart';
//import 'package:flutter_application_3/product_model.dart';
import 'package:form_widgets/product_model.dart';
import 'package:http/http.dart' as http;

class ProductService {
  Future<ProductModel> readApiData() async {
    try {
      final response = await http.get(
        // Uri.parse("https://api.escuelajs.co/api/v1/products"),
        Uri.parse("https://dummyjson.com/products"),
      );
      if (response.statusCode == 200) {
        return compute<String, ProductModel>(productModelFromJson, response.body);
      } else {
        throw Exception("Error status code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
