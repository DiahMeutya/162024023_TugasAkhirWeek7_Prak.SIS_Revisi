// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostProduct _$PostProductFromJson(Map<String, dynamic> json) => PostProduct(
  id: (json['id'] as num?)?.toInt(),
  title: json['title'] as String,
  price: json['price'] as num,
  description: json['description'] as String?,
  thumbnail: json['thumbnail'] as String?,
);

Map<String, dynamic> _$PostProductToJson(PostProduct instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'price': instance.price,
      'description': instance.description,
      'thumbnail': instance.thumbnail,
    };
