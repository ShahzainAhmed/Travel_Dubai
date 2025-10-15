import 'package:travel_saudii/resources/app_assets.dart';

class CardModel {
  final String title;
  final String description;
  final String image;

  CardModel({
    required this.title,
    required this.description,
    required this.image,
  });
}

List cardList = [
  AppAssets.pic1,
  AppAssets.pic2,
  AppAssets.pic3,
  AppAssets.pic4,
  AppAssets.pic5,
];
