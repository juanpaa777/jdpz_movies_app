import 'package:jdpz_movies_app/domain/domain.dart';
import 'package:jdpz_movies_app/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final videosFromMovieProvider = FutureProvider.family<List<Video>, String>((
  ref,
  movieId,
) {
  final moviesRepository = ref.watch(movieRepositoryProvider);
  return moviesRepository.getYoutubeVideosById(movieId);
});
