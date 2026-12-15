import 'package:mediatracker/domain/entities/media_content.dart';

class MediaContentDto {
  final int code;
  final String title;
  final String director;
  final String genre;
  final String releaseDate;
  final String platform;
  final String type;
  final int? durationMinutes;
  final int? seasons;
  final int? episodes;

  const MediaContentDto({
    required this.code,
    required this.title,
    required this.director,
    required this.genre,
    required this.releaseDate,
    required this.platform,
    required this.type,
    this.durationMinutes,
    this.seasons,
    this.episodes,
  });

  factory MediaContentDto.fromJson(Map<String, dynamic> json) {
    return MediaContentDto(
      code: json['code'] as int,
      title: json['title'] as String,
      director: json['director'] as String,
      genre: json['genre'] as String,
      releaseDate: json['releaseDate'] as String,
      platform: json['platform'] as String,
      type: json['type'] as String,
      durationMinutes: json['durationMinutes'] as int?,
      seasons: json['seasons'] as int?,
      episodes: json['episodes'] as int?,
    );
  }

  /// Converts the DTO into a domain entity.
  MediaContent toEntity() {
    final MediaType mediaType;
    if (type == 'P') {
      mediaType = MediaType.movie;
    } else if (type == 'S') {
      mediaType = MediaType.series;
    } else {
      throw ArgumentError('Unknown media type code: $type');
    }

    final DateTime parsedReleaseDate;
    try {
      parsedReleaseDate = DateTime.parse(releaseDate);
    } catch (e) {
      throw ArgumentError('Invalid release date format: $releaseDate');
    }

    return MediaContent(
      code: code,
      title: title,
      director: director,
      genre: genre,
      releaseDate: parsedReleaseDate,
      platform: platform,
      type: mediaType,
      durationMinutes: durationMinutes,
      seasons: seasons,
      episodes: episodes,
    );
  }
}
