import 'package:flutter_test/flutter_test.dart';
import 'package:mediatracker/domain/entities/media_content.dart';

void main() {
  group('MediaContent Entity Tests', () {
    group('Valid instantiations', () {
      test('MC-01: Create valid Movie instance', () {
        final movie = MediaContent(
          code: 1,
          title: 'Inception',
          director: 'Christopher Nolan',
          genre: 'Sci-Fi',
          releaseDate: DateTime(2010, 7, 16),
          platform: 'Cinema',
          type: MediaType.movie,
          durationMinutes: 148,
        );

        expect(movie.code, 1);
        expect(movie.title, 'Inception');
        expect(movie.director, 'Christopher Nolan');
        expect(movie.genre, 'Sci-Fi');
        expect(movie.releaseDate, DateTime(2010, 7, 16));
        expect(movie.platform, 'Cinema');
        expect(movie.type, MediaType.movie);
        expect(movie.durationMinutes, 148);
        expect(movie.seasons, isNull);
        expect(movie.episodes, isNull);
      });

      test('MC-02: Create valid Series instance', () {
        final series = MediaContent(
          code: 2,
          title: 'Chernobyl',
          director: 'Johan Renck',
          genre: 'Drama',
          releaseDate: DateTime(2019, 5, 6),
          platform: 'HBO',
          type: MediaType.series,
          seasons: 1,
          episodes: 5,
        );

        expect(series.code, 2);
        expect(series.title, 'Chernobyl');
        expect(series.director, 'Johan Renck');
        expect(series.genre, 'Drama');
        expect(series.releaseDate, DateTime(2019, 5, 6));
        expect(series.platform, 'HBO');
        expect(series.type, MediaType.series);
        expect(series.durationMinutes, isNull);
        expect(series.seasons, 1);
        expect(series.episodes, 5);
      });
    });

    group('Common domain validations', () {
      test('MC-03: Reject non-positive code (code <= 0)', () {
        expect(
          () => MediaContent(
            code: 0,
            title: 'Test',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.movie,
            durationMinutes: 120,
          ),
          throwsArgumentError,
        );

        expect(
          () => MediaContent(
            code: -5,
            title: 'Test',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.movie,
            durationMinutes: 120,
          ),
          throwsArgumentError,
        );
      });

      test('MC-04: Reject empty or whitespace-only title', () {
        expect(
          () => MediaContent(
            code: 1,
            title: '   ',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.movie,
            durationMinutes: 120,
          ),
          throwsArgumentError,
        );
      });

      test('MC-05: Reject empty or whitespace-only director', () {
        expect(
          () => MediaContent(
            code: 1,
            title: 'Test',
            director: '',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.movie,
            durationMinutes: 120,
          ),
          throwsArgumentError,
        );
      });

      test('MC-06: Reject empty or whitespace-only genre', () {
        expect(
          () => MediaContent(
            code: 1,
            title: 'Test',
            director: 'Test',
            genre: '   ',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.movie,
            durationMinutes: 120,
          ),
          throwsArgumentError,
        );
      });

      test('MC-07: Reject empty or whitespace-only platform', () {
        expect(
          () => MediaContent(
            code: 1,
            title: 'Test',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: '',
            type: MediaType.movie,
            durationMinutes: 120,
          ),
          throwsArgumentError,
        );
      });

      test('MC-08: Reject release date before year 1888', () {
        expect(
          () => MediaContent(
            code: 1,
            title: 'Test',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(1887, 12, 31),
            platform: 'Test',
            type: MediaType.movie,
            durationMinutes: 120,
          ),
          throwsArgumentError,
        );
      });
    });

    group('Movie specific validations', () {
      test('MC-09: Reject null or non-positive durationMinutes for movie', () {
        expect(
          () => MediaContent(
            code: 1,
            title: 'Test',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.movie,
            durationMinutes: null,
          ),
          throwsArgumentError,
        );

        expect(
          () => MediaContent(
            code: 1,
            title: 'Test',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.movie,
            durationMinutes: 0,
          ),
          throwsArgumentError,
        );
      });

      test('MC-10: Reject non-null seasons or episodes for movie', () {
        expect(
          () => MediaContent(
            code: 1,
            title: 'Test',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.movie,
            durationMinutes: 120,
            seasons: 1,
          ),
          throwsArgumentError,
        );

        expect(
          () => MediaContent(
            code: 1,
            title: 'Test',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.movie,
            durationMinutes: 120,
            episodes: 10,
          ),
          throwsArgumentError,
        );
      });
    });

    group('Series specific validations', () {
      test('MC-11: Reject null or non-positive seasons for series', () {
        expect(
          () => MediaContent(
            code: 1,
            title: 'Test',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.series,
            seasons: null,
            episodes: 10,
          ),
          throwsArgumentError,
        );

        expect(
          () => MediaContent(
            code: 1,
            title: 'Test',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.series,
            seasons: 0,
            episodes: 10,
          ),
          throwsArgumentError,
        );
      });

      test('MC-12: Reject null or non-positive episodes for series', () {
        expect(
          () => MediaContent(
            code: 1,
            title: 'Test',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.series,
            seasons: 1,
            episodes: null,
          ),
          throwsArgumentError,
        );

        expect(
          () => MediaContent(
            code: 1,
            title: 'Test',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.series,
            seasons: 1,
            episodes: 0,
          ),
          throwsArgumentError,
        );
      });

      test('MC-13: Reject non-null durationMinutes for series', () {
        expect(
          () => MediaContent(
            code: 1,
            title: 'Test',
            director: 'Test',
            genre: 'Test',
            releaseDate: DateTime(2020, 1, 1),
            platform: 'Test',
            type: MediaType.series,
            durationMinutes: 60,
            seasons: 1,
            episodes: 10,
          ),
          throwsArgumentError,
        );
      });
    });
  });
}
