
import 'package:untitled5/helper/api.dart';
import 'package:untitled5/models/product_model.dart';

class CategoriesService {

  Future<List<ProductModel>> getCategoryProducts()async{
    List<dynamic> data = await ApiHelper().getData(url: "");
    List<ProductModel> productList = [];
    for(int i = 0 ; i < data.length ; i++){
      productList.add(ProductModel.fromJson(data[i]));
    }
    return productList;
   }
}
