import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:jdpz_movies_app/presentation/providers/movies/movies_providers.dart';

void main() {
  test('test provider creation', () async {
    try {
      await dotenv.load(fileName: ".env");
      final container = ProviderContainer();
      final notifier = container.read(nowPlayingMoviesProvider.notifier);
      print('SUCCESS: Notifier successfully created: $notifier');
    } catch (e, stack) {
      print('ERROR CREATING PROVIDER: $e');
      print('STACK TRACE: $stack');
    }
  });
}
