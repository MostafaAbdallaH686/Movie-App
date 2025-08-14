import 'package:movie_catalog_app/helper/app_images.dart';

class MovieModel {
  final String title;
  final String desc;
  final double rating;
  final DateTime releaseDate;
  final String image;
  final bool isBookmarked;
  final bool isFeatured;

  MovieModel({
    required this.title,
    required this.desc,
    required this.rating,
    required this.releaseDate,
    required this.image,
    required this.isBookmarked,
    required this.isFeatured,
  });

  static final List<MovieModel> _movies = _generateMovies();

  static List<MovieModel> getFakeMovies() => _movies;

  static List<MovieModel> _generateMovies() {
    final List<MovieModel> movies = [];

    final List<String> movieTitles = [
      "Shadow of the Empire",
      "Neon Skies",
      "Crimson Horizon",
      "City of Echoes",
      "Frozen Ashes",
      "Into the Abyss",
      "The Iron Pact",
      "Whispering Sands",
      "Glass Kingdom",
      "The Last Signal",
      "Moonlight Siege",
      "Chasing Tomorrow",
      "The Silent Oath",
      "Under the Black Sun",
      "Fragments of Destiny",
      "Starlight Rebellion",
      "The Forgotten War",
      "Edge of Eternity",
      "Rise of the Phoenix",
      "Beyond the Veil",
    ];

    final List<String> descriptions = [
      "An epic sci-fi saga filled with betrayal, power, and destiny.",
      "A cyberpunk thriller set in a city where the lights never fade.",
      "A post-apocalyptic journey across a scorched wasteland.",
      "A detective’s race against time to stop a shadowy conspiracy.",
      "An emotional drama about love, loss, and second chances.",
      "A chilling horror where reality bends into nightmare.",
    ];

    final List<String> images = [
      AppImages.book3,
      AppImages.book2,
      AppImages.book5,
      AppImages.book,
      AppImages.book1,
      AppImages.book4,
    ];

    for (int i = 0; i < 100; i++) {
      final int titleIndex = i % movieTitles.length;
      final int descIndex = i % descriptions.length;
      final int imageIndex = i % images.length;

      final String title = movieTitles[titleIndex];
      final String desc = descriptions[descIndex];
      final double rating = (6.0 + (i % 40) / 10).clamp(6.0, 9.9);

      final DateTime releaseDate = DateTime(
        2015 + (i % 10),
        1 + (i % 12),
        1 + (i % 28),
      );
      final String image = images[imageIndex];
      final bool isBookmarked = false;
      final bool isFeatured = i % 7 == 0;

      movies.add(
        MovieModel(
          title: title,
          desc: desc,
          rating: rating,
          releaseDate: releaseDate,
          image: image,
          isBookmarked: isBookmarked,
          isFeatured: isFeatured,
        ),
      );
    }

    return movies;
  }
}
