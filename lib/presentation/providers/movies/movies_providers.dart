import 'package:flutter_riverpod/legacy.dart';
import 'package:jdpz_movies_app/domain/entities/movie.dart';
import 'package:jdpz_movies_app/presentation/providers/movies/movies_repository_provider.dart';
import 'package:jdpz_movies_app/domain/domain.dart';

final nowPlayingMoviesProvider = StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) { 
  final fetchMoreMovies = ref.watch(movieRepositoryProvider).getNowPlaying;

  return MoviesNotifier(fetchMoreMovies: fetchMoreMovies);
});

typedef MovieCallback = Future<List<Movie>> Function({ required int page });
class MoviesNotifier extends StateNotifier<List<Movie>> {
  
  int currentPage = 0;
  bool isLoading = false;
  MovieCallback fetchMoreMovies;

  MoviesNotifier({required this.fetchMoreMovies}):super([]);
  
  Future<void> loadMovies() async {
    if (isLoading) return;

    isLoading = true;
    currentPage++;
    final List<Movie> movies = await fetchMoreMovies(page: currentPage);
    state = [...state, ...movies];

    await Future.delayed(const Duration(milliseconds: 500));

    isLoading = false;
  }
}
