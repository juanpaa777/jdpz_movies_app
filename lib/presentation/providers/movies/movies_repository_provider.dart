import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jdpz_movies_app/infrastructure/infrestructure.dart';

final movieRepositoryProvider = Provider((ref) {
  return MovieRepositoryImpl(MovieDbDatasourceImpl());
});
