import 'package:csas_movies_app/domain/domain.dart';
import 'package:csas_movies_app/presentation/providers/providers.dart';
import 'package:flutter_riverpod/legacy.dart';

//state

final ActorsByMovieProvider= StateNotifierProvider((ref){
   final actorsrepository= ref.watch(actorsRepositoryProvider);
   return ActorsByMovieNotifier(getActors: actorsrepository.getActorsByMovie);
});

//notifier


typedef GetActorsCallback=Future<List<Actor>>Function(String moviedb);

class ActorsByMovieNotifier extends StateNotifier<Map<String,List<Actor>>> {
  final GetActorsCallback getActors;
  ActorsByMovieNotifier({
    required this.getActors
  }):super({});

  Future<void> loadActors(String movieId) async{
    if(state[movieId] != null) return;

    final List<Actor> actors = await getActors(movieId);
    state={...state,movieId:actors};
  }
}