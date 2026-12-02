// 162024023 - DIAH MEUTYA AFFIFAH
// TUGAS AKHIR WEEK 7 - 2.1 MODEL PRODUK (JSON SERIALIZABLE)
import 'package:json_annotation/json_annotation.dart';

part 'drink.g.dart';

@JsonSerializable()
class Drink {
  final int id;
  final String title;
  final num price;
  final String? description;
  final String? thumbnail;

  const Drink({
    required this.id,
    required this.title,
    required this.price,
    this.description,
    this.thumbnail,
  });

  String get name => title;
  String get imageUrl => thumbnail ?? 'assets/espresso.jpeg';

  factory Drink.fromJson(Map<String, dynamic> json) => _$DrinkFromJson(json);

  Map<String, dynamic> toJson() => _$DrinkToJson(this);

  Drink copyWith({
    int? id,
    String? title,
    num? price,
    String? description,
    String? thumbnail,
  }) {
    return Drink(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      description: description ?? this.description,
      thumbnail: thumbnail ?? this.thumbnail,
    );
  }
}
