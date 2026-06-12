import 'package:jdpz_movies_app/domain/entities/movie.dart';
import 'package:jdpz_movies_app/infrastructure/models/moviedb/moviedb_responce.dart';

class MovieMapper {
  static Movie movieDbToEntity(MovieDb movieDb) => Movie(
    adult: movieDb.adult,
    backdropPath: (movieDb.backdropPath != '')
        ? 'https://image.tmdb.org/t/p/w500${movieDb.backdropPath}'
        : 'https://sd.keepcalm-o-matic.com/i/no-movie-available-poster.png',
    genreIds: movieDb.genreIds,
    id: movieDb.id,
    title: movieDb.title,
    originalLanguage: movieDb.originalLanguage,
    originalTitle: movieDb.originalTitle,
    overview: movieDb.overview,
    popularity: movieDb.popularity,
    posterPath: (movieDb.posterPath != '')
        ? 'https://image.tmdb.org/t/p/w500${movieDb.posterPath}'
        : 'https://sd.keepcalm-o-matic.com/i/no-movie-available-poster.png',
    releaseDate: movieDb.releaseDate,
    video: movieDb.video,
    voteAverage: movieDb.voteAverage,
    voteCount: movieDb.voteCount,
  );
}
