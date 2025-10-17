import 'package:travel_saudii/resources/app_assets.dart';

class CardModel {
  final String title;
  final String description;
  final String image;
  final double rating;
  final String category;
  final String price;

  CardModel({
    required this.title,
    required this.description,
    required this.image,
    required this.rating,
    required this.category,
    required this.price,
  });
}

List<CardModel> cardList = [
  CardModel(
    title: "Burj Khalifa",
    description:
        "The tallest building in the world, offering breathtaking 360° views of Dubai from its observation decks and a world-class dining experience at At.mosphere.",
    image: AppAssets.pic9,
    rating: 4.8,
    category: "Landmark",
    price: "159",
  ),
  CardModel(
    title: "Dubai Frame",
    description:
        "A stunning architectural landmark that showcases the old and new Dubai, featuring a glass walkway with spectacular panoramic views.",
    image: AppAssets.pic2,
    rating: 4.6,
    category: "Landmark",
    price: "48",
  ),
  CardModel(
    title: "The Dubai Mall",
    description:
        "One of the largest shopping malls in the world, home to luxury brands, an aquarium, an ice rink, and countless entertainment options.",
    image: AppAssets.pic3,
    rating: 4.7,
    category: "Shopping",
    price: "159",
  ),
  CardModel(
    title: "Burj Al Arab",
    description:
        "An iconic seven-star hotel built on an artificial island, symbolizing luxury and architectural brilliance with its sail-shaped design.",
    image: AppAssets.pic5,
    rating: 4.9,
    category: "Luxury Hotel",
    price: "159",
  ),
  CardModel(
    title: "Miracle Garden",
    description:
        "A breathtaking outdoor floral wonderland, showcasing millions of blooming flowers arranged in stunning patterns and shapes.",
    image: AppAssets.pic6,
    rating: 4.7,
    category: "Garden",
    price: "100",
  ),
  CardModel(
    title: "Museum of Future",
    description:
        "An architectural marvel and innovation hub, dedicated to showcasing futuristic concepts, cutting-edge technologies, and immersive exhibitions.",
    image: AppAssets.pic7,
    rating: 4.8,
    category: "Museum",
    price: "169",
  ),
  CardModel(
    title: "Dubai Aquarium",
    description:
        "A mesmerizing underwater world inside Dubai Mall, home to thousands of aquatic animals, including sharks and rays, with walk-through tunnels.",
    image: AppAssets.pic8,
    rating: 4.6,
    category: "Attraction",
    price: "199",
  ),
];
