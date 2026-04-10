
import 'package:untitled5/helper/api.dart';

class GetCategoriesService {
  Future<List<dynamic>> getCategories() async {
    List<dynamic> jsonData = await ApiHelper().getData(
      url: "https://dummyjson.com/products/categories",
    );

    return jsonData;
  }
}
