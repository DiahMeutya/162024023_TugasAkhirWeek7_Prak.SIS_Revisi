// 162024023 - DIAH MEUTYA AFFIFAH
// TUGAS AKHIR WEEK 7 - 2.3 DEFINISI INTERFACE RETROFIT API SERVICE
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/drink.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: 'https://dummyjson.com')
abstract class ApiService {
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;

  /// Detail Produk
  @GET('/products/{id}')
  Future<Drink> getProductDetail(@Path('id') int id);

  /// Tambah Produk
  @POST('/products/add')
  Future<Drink> createProduct(@Body() Map<String, dynamic> body);

  /// Edit Produk
  @PUT('/products/{id}')
  Future<Drink> updateProduct(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  /// Hapus Produk
  @DELETE('/products/{id}')
  Future<void> deleteProduct(@Path('id') int id);
}
