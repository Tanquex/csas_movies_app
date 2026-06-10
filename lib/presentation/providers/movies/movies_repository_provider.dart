import 'package:csas_movies_app/infrastructure/infrastructure.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final movieRepositoryprovider=Provider((ref) {
  return MovieRepositoryImpl(MoviedbDatasourceImpl());
},);