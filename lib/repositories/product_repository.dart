// 162024023 - DIAH MEUTYA AFFIFAH
// TUGAS AKHIR WEEK 7 - 3.1 PRODUCT REPOSITORY & ERROR HANDLING
import 'dart:io';

import 'package:dio/dio.dart';

import '../models/drink.dart';
import '../models/post_product.dart';
import '../services/api_service.dart';
import '../services/dio_client.dart';
import '../services/post_service.dart';

class ProductRepository {
  final ApiService _apiService;
  final PostService _postService;

  ProductRepository({ApiService? apiService, PostService? postService})
    : _apiService = apiService ?? ApiService(DioClient.createDio()),
      _postService = postService ?? PostService(DioClient.createDio());

  /// Detail Produk (GET)
  Future<Drink> getProductDetail(int id) async {
    try {
      return await _apiService.getProductDetail(id);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    } catch (e) {
      throw Exception('Gagal memuat detail produk: $e');
    }
  }

  /// Tambah Produk menggunakan PostService & PostProduct (POST)
  Future<Drink> createProduct({
    required String title,
    required num price,
    required String description,
    required String thumbnail,
  }) async {
    try {
      final payload = PostProduct(
        title: title,
        price: price,
        description: description,
        thumbnail: thumbnail,
      );
      final response = await _postService.createProduct(payload);

      return Drink(
        id: response.id ?? DateTime.now().millisecondsSinceEpoch,
        title: response.title,
        price: response.price,
        description: response.description ?? description,
        thumbnail: response.thumbnail ?? thumbnail,
      );
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    } catch (e) {
      throw Exception('Gagal menambahkan produk: $e');
    }
  }

  /// Edit Produk (PUT)
  Future<Drink> updateProduct({
    required int id,
    required String title,
    required num price,
    required String description,
    required String thumbnail,
  }) async {
    try {
      return await _apiService.updateProduct(id, {
        'title': title,
        'price': price,
        'description': description,
        'thumbnail': thumbnail,
      });
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    } catch (e) {
      throw Exception('Gagal memperbarui produk: $e');
    }
  }

  /// Hapus Produk (DELETE)
  Future<void> deleteProduct(int id) async {
    try {
      await _apiService.deleteProduct(id);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    } catch (e) {
      throw Exception('Gagal menghapus produk: $e');
    }
  }

  /// Helper terjemahan DioExceptionType ke pesan Bahasa Indonesia
  String _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Waktu koneksi habis (Timeout). Periksa koneksi internet Anda.';
      case DioExceptionType.badResponse:
        final code = error.response?.statusCode;
        switch (code) {
          case 400:
            return 'Permintaan tidak valid (Bad Request 400).';
          case 401:
            return 'Tidak memiliki izin akses (Unauthorized 401).';
          case 404:
            return 'Data produk tidak ditemukan di server (Not Found 404).';
          case 500:
            return 'Terjadi gangguan pada server (Internal Server Error 500).';
          default:
            return 'Gagal memproses data dari server (Status $code).';
        }
      case DioExceptionType.connectionError:
        if (error.error is SocketException) {
          return 'Tidak ada koneksi internet. Pastikan perangkat terhubung ke jaringan.';
        }
        return 'Tidak ada koneksi internet atau gagal terhubung ke server API.';
      case DioExceptionType.cancel:
        return 'Permintaan ke server dibatalkan.';
      default:
        return error.message ??
            'Terjadi kesalahan jaringan yang tidak diketahui.';
    }
  }
}
