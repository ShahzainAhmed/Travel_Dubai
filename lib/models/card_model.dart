import 'package:travel_saudii/resources/app_assets.dart';

class CardModel {
  final String title;
  final String description;
  final String image;
  final double rating;
  final String category;

  CardModel({
    required this.title,
    required this.description,
    required this.image,
    required this.rating,
    required this.category,
  });
}

List<CardModel> cardList = [
  CardModel(
    title: "Burj Khalifa",
    description:
        "The tallest building in the world, offering breathtaking 360° views of Dubai from its observation decks and a world-class dining experience at At.mosphere.",
    image: AppAssets.pic1,
    rating: 4.8,
    category: "Landmark",
  ),
  CardModel(
    title: "Dubai Frame",
    description:
        "A stunning architectural landmark that showcases the old and new Dubai, featuring a glass walkway with spectacular panoramic views.",
    image: AppAssets.pic2,
    rating: 4.6,
    category: "Landmark",
  ),
  CardModel(
    title: "The Dubai Mall",
    description:
        "One of the largest shopping malls in the world, home to luxury brands, an aquarium, an ice rink, and countless entertainment options.",
    image: AppAssets.pic3,
    rating: 4.7,
    category: "Shopping",
  ),
  CardModel(
    title: "Dubai Marina",
    description:
        "A vibrant waterfront district filled with skyscrapers, yacht cruises, fine dining, and a stunning promenade perfect for evening walks.",
    image: AppAssets.pic4,
    rating: 4.5,
    category: "Waterfront",
  ),
  CardModel(
    title: "Burj Al Arab",
    description:
        "An iconic seven-star hotel built on an artificial island, symbolizing luxury and architectural brilliance with its sail-shaped design.",
    image: AppAssets.pic5,
    rating: 4.9,
    category: "Luxury Hotel",
  ),
];
