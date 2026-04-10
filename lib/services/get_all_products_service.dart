
import 'package:untitled5/helper/api.dart';
import 'package:untitled5/models/product_model.dart';

class GetAllProductsService {
  Future<List<ProductModel>> getAllProduct() async {
    List<dynamic> data  = await ApiHelper().getData(url: "https://dummyjson.com/products");
    
      List<ProductModel> productList = [];
      for (int i = 0; i < data.length; i++) {
        productList.add(ProductModel.fromJson(data[i]));
      }
      return productList;
    
  }
}
