import 'package:jdpz_movies_app/domain/entities/actor.dart';
import 'package:jdpz_movies_app/infrastructure/models/moviedb/moviedb_credits.dart';

class ActorMapper {
  static Actor castToEntity(Cast cast) => Actor(
        id: cast.id.toString(),
        name: cast.name,
        profilePath: cast.profilePath != null
            ? 'https://image.tmdb.org/t/p/w500${cast.profilePath}'
            : 'https://i.pinimg.com/736x/66/cf/da/66cfda85d97881a4d120cbfc62f936e1.jpg',
        character: cast.character ?? '',
      );
}
