import 'package:flutter_riverpod/legacy.dart';
import 'package:jdpz_movies_app/domain/domain.dart';
import 'package:jdpz_movies_app/presentation/providers/actors/actors_repository_provider.dart';

//state
final actorsByMovieProvider = StateNotifierProvider<ActorsByMovieNotifier, Map<String, List<Actor>>>((ref) {
  final movieRepository = ref.watch(actorsRepositoryProvider);
  return ActorsByMovieNotifier(getActors: movieRepository.getActorsByMovie);
});

//notifier

typedef GetActorsCallback = Future<List<Actor>> Function(String movieId);

class ActorsByMovieNotifier extends StateNotifier<Map<String, List<Actor>>> {
  final GetActorsCallback getActors;

  ActorsByMovieNotifier({required this.getActors}) : super({});

  Future<void> loadActors(String movieId) async {
    if (state[movieId] != null) return;
    final List<Actor> actors = await getActors(movieId);
    state = {...state, movieId: actors};
  }
}
