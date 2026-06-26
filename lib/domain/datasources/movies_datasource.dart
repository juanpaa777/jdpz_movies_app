import 'package:jdpz_movies_app/domain/domain.dart';

abstract class MoviesDatasource {
  Future<List<Actor>> getActorById(String id);
  Future<List<Movie>> getNowPlaying({int page = 1});
  Future<List<Movie>> getPopular({int page = 1});
  Future<List<Movie>> getUpcomming({int page = 1});
  Future<List<Movie>> getTopRated({int page = 1});
  Future<Movie> getMovieById(String id);
  Future<List<Movie>> searchMovies(String query);
  Future<List<Movie>> getSimilarMovies(String movieId);
  Future<List<Movie>> getYoutubeVideosById(String movieId);
  Future<List<Actor>> getActorsByMovie(String movieId);
}
