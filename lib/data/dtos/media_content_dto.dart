import 'package:mediatracker/domain/entities/media_content.dart';

class MediaContentDto {
  final int code;
  final String title;
  final String director;
  final String genre;
  final DateTime releaseDate;
  final String platform;
  final MediaType type;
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
      releaseDate: json['releaseDate'] as DateTime,
      platform: json['platform'] as String,
      type: json['type'] as MediaType,
      durationMinutes: json['durationMinutes'] as int?,
      seasons: json['seasons'] as int?,
      episodes: json['episodes'] as int?,
    );
  }

  /// Converts the DTO into a domain entity.
  MediaContent toEntity() {
    return MediaContent(
      code: code,
      title: title,
      director: director,
      genre: genre,
      releaseDate: releaseDate,
      platform: platform,
      type: type,
      durationMinutes: durationMinutes,
      seasons: seasons,
      episodes: episodes,
    );
  }
}
