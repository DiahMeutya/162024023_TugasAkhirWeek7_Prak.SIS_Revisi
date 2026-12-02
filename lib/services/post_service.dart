// 162024023 - DIAH MEUTYA AFFIFAH
// TUGAS AKHIR WEEK 7 - RETROFIT SERVICE KHUSUS POST
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/post_product.dart';

part 'post_service.g.dart';

@RestApi(baseUrl: 'https://dummyjson.com')
abstract class PostService {
  factory PostService(Dio dio, {String? baseUrl}) = _PostService;

  @POST('/products/add')
  Future<PostProduct> createProduct(@Body() PostProduct postProduct);
}
