import 'package:flutter_dotenv/flutter_dotenv.dart';

class Enviroment {
  static String theMovieDbKey=dotenv.env["MOVIEDB_KEY"] ?? "no hay api";
  static String apiUrl=dotenv.env["API_URL"] ?? "no hay url";
  static String language=dotenv.env["LANGUAJE"] ?? "no hay lenguaje";
}
