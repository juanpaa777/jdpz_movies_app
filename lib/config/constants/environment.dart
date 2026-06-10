import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static String themeMovieKey =
      dotenv.env['MMOVIETMDB_KEY'] ?? 'No hay API KEY';
  static String apiUrl = dotenv.env['API_URL'] ?? 'No hay API URL';
  static String language = dotenv.env['LANGUAGE'] ?? 'No hay LANGUAGE';
}
