import 'package:jdpz_movies_app/infrastructure/datasources/moviedb_datasourceImpl.dart';
import 'package:jdpz_movies_app/infrastructure/repositories/movie_repository_impl.dart';
import 'package:riverpod/riverpod.dart';

final actorsRepositoryProvider = Provider((ref) {
  return MovieRepositoryImpl(MovieDbDatasourceImpl());
});
