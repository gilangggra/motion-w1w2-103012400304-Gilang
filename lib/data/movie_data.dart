import 'package:material_ui/material_ui.dart';

class Profile {
  final String title;
  final String tagline;
  final String logo;
  final String? bio;

  const Profile({
    required this.title,
    required this.tagline,
    required this.logo,
    this.bio,
  });
}

class Movie {
  final String title;
  final String genre;
  final String duration;
  final double rating;
  final String poster;
  final String? badge;

  const Movie({
    required this.title,
    required this.genre,
    required this.duration,
    required this.rating,
    required this.poster,
    this.badge,
  });
}

const profile = Profile(
  title: "Film Favorit Gilang",
  tagline: "Komedi - Petualangan - Drama",
  logo: "assets/images/logo_motion_plus.png",
  bio: "Koleksi film animasi favorit Gilang",
);

const List<Movie> movies = [
  Movie(
    title: "Up",
    genre: "Drama",
    duration: "1 Jam 36 Menit",
    rating: 8.3,
    poster: "assets/images/film_up.png",
    badge: null,
  ),

  Movie(
    title: "Finding Nemo",
    genre: "Petualangan",
    duration: "1 Jam 40 Menit",
    rating: 8.2,
    poster: "assets/images/film_nemo.png",
    badge: "Petualangan",
  ),

  Movie(
    title: "Toy Story",
    genre: "Komedi",
    duration: "1 Jam 21 Menit",
    rating: 8.3,
    poster: "assets/images/film_toy_story.png",
    badge: "Klasik Favorit",
  ),
];

const Map<String, Color> genreColor = {
  "Komedi": Color(0xFF43A047),
  "Petualangan": Color(0xFF1E88E5),
  "Drama": Color(0xFFFB8C00),
};

int getTotalMovies(List<Movie> list) => list.length;

double getAverage(List<Movie> list) {
  if (list.isEmpty) {
    return 0;
  }

  double total = 0;
  for (int i = 0; i < list.length; i = i + 1) {
    total = total + list[i].rating;
  }

  double average = total / list.length;
  return double.parse(average.toStringAsFixed(1));
}

int countTop(List<Movie> list) {
  int count = 0;

  for (int i = 0; i < list.length; i = i + 1) {
    if (list[i].rating >= 8.3) {
      count = count + 1;
    }
  }

  return count;
}

String getLabel(Movie movie) {
  if (movie.badge != null) {
    return movie.badge!;
  } else if (movie.rating >= 8.3) {
    return "Wajib Tonton";
  } else {
    return movie.genre;
  }
}
