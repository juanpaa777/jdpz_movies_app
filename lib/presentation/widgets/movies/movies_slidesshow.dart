import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:jdpz_movies_app/domain/domain.dart';

class MoviesSlidesshow extends StatelessWidget {
  final List<Movie> movies;
  const MoviesSlidesshow({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final filteredMovies = movies.take(6).toList();

    return movies.isEmpty
        ? const SizedBox() // Retorna un espacio vacío mientras carga
        : SizedBox(
            height: 200,
            width: double.infinity,
            child: Swiper(
              scale: 0.9,
              viewportFraction: 0.9,
              autoplay: true,
              autoplayDelay: 3600,
              pagination: SwiperPagination(
                builder: DotSwiperPaginationBuilder(
                  activeColor: Theme.of(context).colorScheme.primary,
                  color: Colors.white24,
                ),
              ),
              itemCount: filteredMovies.length,
              itemBuilder: (context, index) => _Slide(movie: filteredMovies[index]),
            ),
          );
  }
}

class _Slide extends StatelessWidget {
  final Movie movie;

  const _Slide({required this.movie});

  @override
  Widget build(BuildContext context) {
    var decoration = BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(color: Colors.black54, blurRadius: 10, offset: Offset(0, 10)),
      ],
    );

    return Padding(
      padding: EdgeInsets.only(bottom: 30),
      child: DecoratedBox(
        decoration: decoration,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: GestureDetector(
            onTap: () {},
            child: Image.network(
              movie.backdropPath,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return FadeIn(child: child);
                return Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
