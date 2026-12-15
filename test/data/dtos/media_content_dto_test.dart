import 'package:flutter_test/flutter_test.dart';
import 'package:mediatracker/data/dtos/media_content_dto.dart';
import 'package:mediatracker/domain/entities/media_content.dart';

void main() {
  group('MediaContentDto Tests', () {
    final movieJson = {
      'code': 1,
      'title': 'Inception',
      'director': 'Christopher Nolan',
      'genre': 'Science Fiction',
      'releaseDate': '2010-07-16',
      'platform': 'Cinema',
      'type': 'P',
      'durationMinutes': 148,
      'seasons': null,
      'episodes': null,
    };

    final seriesJson = {
      'code': 13,
      'title': 'Chernobyl',
      'director': 'Johan Renck',
      'genre': 'Historical Drama',
      'releaseDate': '2019-05-06',
      'platform': 'HBO',
      'type': 'S',
      'durationMinutes': null,
      'seasons': 1,
      'episodes': 5,
    };

    group('MediaContentDto.fromJson', () {
      test('DTO-01: Parse valid JSON map for Movie', () {
        final dto = MediaContentDto.fromJson(movieJson);

        expect(dto.code, 1);
        expect(dto.title, 'Inception');
        expect(dto.director, 'Christopher Nolan');
        expect(dto.genre, 'Science Fiction');
        expect(dto.releaseDate, '2010-07-16');
        expect(dto.platform, 'Cinema');
        expect(dto.type, 'P');
        expect(dto.durationMinutes, 148);
        expect(dto.seasons, isNull);
        expect(dto.episodes, isNull);
      });

      test('DTO-02: Parse valid JSON map for Series', () {
        final dto = MediaContentDto.fromJson(seriesJson);

        expect(dto.code, 13);
        expect(dto.title, 'Chernobyl');
        expect(dto.director, 'Johan Renck');
        expect(dto.genre, 'Historical Drama');
        expect(dto.releaseDate, '2019-05-06');
        expect(dto.platform, 'HBO');
        expect(dto.type, 'S');
        expect(dto.durationMinutes, isNull);
        expect(dto.seasons, 1);
        expect(dto.episodes, 5);
      });
    });

    group('MediaContentDto.toEntity', () {
      test('DTO-03: Transform Movie DTO (type "P") to MediaContent entity', () {
        final dto = MediaContentDto.fromJson(movieJson);
        final entity = dto.toEntity();

        expect(entity.code, 1);
        expect(entity.title, 'Inception');
        expect(entity.director, 'Christopher Nolan');
        expect(entity.genre, 'Science Fiction');
        expect(entity.releaseDate, DateTime(2010, 7, 16));
        expect(entity.platform, 'Cinema');
        expect(entity.type, MediaType.movie);
        expect(entity.durationMinutes, 148);
        expect(entity.seasons, isNull);
        expect(entity.episodes, isNull);
      });

      test('DTO-04: Transform Series DTO (type "S") to MediaContent entity', () {
        final dto = MediaContentDto.fromJson(seriesJson);
        final entity = dto.toEntity();

        expect(entity.code, 13);
        expect(entity.title, 'Chernobyl');
        expect(entity.director, 'Johan Renck');
        expect(entity.genre, 'Historical Drama');
        expect(entity.releaseDate, DateTime(2019, 5, 6));
        expect(entity.platform, 'HBO');
        expect(entity.type, MediaType.series);
        expect(entity.durationMinutes, isNull);
        expect(entity.seasons, 1);
        expect(entity.episodes, 5);
      });

      test('DTO-05: Reject unknown media type code in DTO', () {
        const dto = MediaContentDto(
          code: 1,
          title: 'Test',
          director: 'Test',
          genre: 'Test',
          releaseDate: '2020-01-01',
          platform: 'Test',
          type: 'X',
          durationMinutes: 120,
        );

        expect(() => dto.toEntity(), throwsArgumentError);
      });

      test('DTO-06: Reject invalid release date format in DTO', () {
        const dto = MediaContentDto(
          code: 1,
          title: 'Test',
          director: 'Test',
          genre: 'Test',
          releaseDate: 'invalid-date',
          platform: 'Test',
          type: 'P',
          durationMinutes: 120,
        );

        expect(() => dto.toEntity(), throwsArgumentError);
      });

      test('DTO-07: Propagation of domain validation error during toEntity()', () {
        const dto = MediaContentDto(
          code: -1,
          title: 'Test',
          director: 'Test',
          genre: 'Test',
          releaseDate: '2020-01-01',
          platform: 'Test',
          type: 'P',
          durationMinutes: 120,
        );

        expect(() => dto.toEntity(), throwsArgumentError);
      });
    });
  });
}
