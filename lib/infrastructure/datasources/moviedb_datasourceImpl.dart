import 'package:dio/dio.dart';
import 'package:jdpz_movies_app/config/config.dart';
import 'package:jdpz_movies_app/domain/datasources/movies_datasource.dart';
import 'package:jdpz_movies_app/domain/entities/actor.dart';
import 'package:jdpz_movies_app/domain/entities/movie.dart';
import 'package:jdpz_movies_app/domain/entities/video.dart';
import 'package:jdpz_movies_app/infrastructure/mappers/actor_mapper.dart';
import 'package:jdpz_movies_app/infrastructure/mappers/movie_mapper.dart';
import 'package:jdpz_movies_app/infrastructure/mappers/video_mapper.dart';
import 'package:jdpz_movies_app/infrastructure/models/moviedb/moviedb_credits.dart';
import 'package:jdpz_movies_app/infrastructure/models/moviedb/moviedb_responce.dart';
import 'package:jdpz_movies_app/infrastructure/models/moviedb/moviedb_videos_response.dart';

class MovieDbDatasourceImpl extends MoviesDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: Environment.apiUrl,
      queryParameters: {
        'api_key': Environment.themeMovieKey,
        'language': Environment.language,
      },
    ),
  );

  @override
  Future<List<Actor>> getActorById(String id) {
    // TODO: implement getActorById
    throw UnimplementedError();
  }

  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    final response = await dio.get(
      '/movie/now_playing',
      queryParameters: {'page': page},
    );
    final MovieDbResponse movieDbResponse = MovieDbResponse.fromJson(
      response.data,
    );

    final List<Movie> movies = movieDbResponse.results
        .map((movieDb) => MovieMapper.movieDbToEntity(movieDb))
        .toList();

    return movies;
  }

  @override
  Future<Movie> getMovieById(String id) async {
    final response = await dio.get('/movie/$id');
    if (response.statusCode != 200) {
      throw Exception('Movie with id: $id not found');
    }
    final datail = MovieDb.fromJson(response.data);
    final Movie movie = MovieMapper.movieDbToEntity(datail);
    return movie;
  }

  @override
  Future<List<Actor>> getActorsByMovie(String movieId) async {
    final response = await dio.get('/movie/$movieId/credits');

    final credit = MovieDbCredits.fromJson(response.data);
    List<Actor> actors = credit.cast
        .map((cast) => ActorMapper.castToEntity(cast))
        .toList();
    return actors;
  }

  @override
  Future<List<Movie>> getPopular({int page = 1}) {
    // TODO: implement getPopular
    throw UnimplementedError();
  }

  @override
  Future<List<Movie>> getSimilarMovies(String movieId) {
    // TODO: implement getSimilarMovies
    throw UnimplementedError();
  }

  @override
  Future<List<Movie>> getTopRated({int page = 1}) {
    // TODO: implement getTopRated
    throw UnimplementedError();
  }

  @override
  Future<List<Movie>> getUpcomming({int page = 1}) {
    // TODO: implement getUpcomming
    throw UnimplementedError();
  }

  @override
  Future<List<Video>> getYoutubeVideosById(String movieId) async {
    final response = await dio.get('/movie/$movieId/videos');
    final videosResponse = MovieDbVideosResponse.fromJson(response.data);
    final videos = <Video>[];
    for (final v in videosResponse.results) {
      if (v.site == 'YouTube' && v.type == 'Trailer') {
        videos.add(VideoMapper.movieDbToEntity(v));
      }
    }

    return videos;
  }

  @override
  Future<List<Movie>> searchMovies(String query) {
    // TODO: implement searchMovies
    throw UnimplementedError();
  }
}
