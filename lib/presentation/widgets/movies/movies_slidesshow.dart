import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:jdpz_movies_app/domain/domain.dart';

class MoviesSlidesshow extends StatelessWidget {
  final List<Movie> movies;
  const MoviesSlidesshow({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return movies.isEmpty
        ? SizedBox(
            height: 200,
            width: double.infinity,
            child: Swiper(
              itemCount: movies.length,
              itemBuilder: (context, index) => Placeholder(),
            ),
          )
        : SizedBox();
  }
}
