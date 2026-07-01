import 'package:csas_movies_app/domain/domain.dart';
import 'package:csas_movies_app/infrastructure/infrastructure.dart';

class ActorMapper {
  static Actor castToEntity(Cast cast) => Actor(
    id: cast.id,
    name: cast.name,
    profilePath: cast.profilePath.isNotEmpty
        ? 'https://image.tmdb.org/t/p/w500${cast.profilePath}'
        : 'https://tse4.mm.bing.net/th/id/OIP.dICuFbLaXGFq021UTIIqUgHaHa?rs=1&pid=ImgDetMain&o=7&rm=3',
    character: cast.character,
  );
}