// 162024023 - DIAH MEUTYA AFFIFAH
// TUGAS AKHIR WEEK 7 - MODEL KHUSUS POST PRODUK
import 'package:json_annotation/json_annotation.dart';

part 'post_product.g.dart';

@JsonSerializable()
class PostProduct {
  final int? id;
  final String title;
  final num price;
  final String? description;
  final String? thumbnail;

  const PostProduct({
    this.id,
    required this.title,
    required this.price,
    this.description,
    this.thumbnail,
  });

  factory PostProduct.fromJson(Map<String, dynamic> json) =>
      _$PostProductFromJson(json);

  Map<String, dynamic> toJson() => _$PostProductToJson(this);
}
