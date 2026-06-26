import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../infrastructure/infrastructure.dart';

final actorsRepositoryProvider=Provider((ref){
  return MovieRepositoryImpl(MoviedbDatasourceImpl());
});