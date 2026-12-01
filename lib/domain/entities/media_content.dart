enum MediaType { movie, series }

class MediaContent {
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

  MediaContent({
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
  }) {
    if (code <= 0) {
      throw ArgumentError('Code must be greater than zero.');
    }

    if (title.trim().isEmpty) {
      throw ArgumentError('Title cannot be empty.');
    }

    if (director.trim().isEmpty) {
      throw ArgumentError('Director cannot be empty.');
    }

    if (genre.trim().isEmpty) {
      throw ArgumentError('Genre cannot be empty.');
    }

    if (platform.trim().isEmpty) {
      throw ArgumentError('Platform cannot be empty.');
    }

    if (releaseDate.isBefore(DateTime(1888, 1, 1))) {
      throw ArgumentError('Release date cannot be before 1888.');
    }

    if (type == MediaType.movie) {
      if (durationMinutes == null || durationMinutes! <= 0) {
        throw ArgumentError('Movies must have a valid duration in minutes.');
      }
      if (seasons != null || episodes != null) {
        throw ArgumentError('Movies should not have seasons or episodes.');
      }
    } else if (type == MediaType.series) {
      if (seasons == null || seasons! <= 0) {
        throw ArgumentError('Series must have a valid number of seasons.');
      }
      if (episodes == null || episodes! <= 0) {
        throw ArgumentError('Series must have a valid number of episodes.');
      }
      if (durationMinutes != null) {
        throw ArgumentError('Series should not have a duration in minutes.');
      }
    }
  }
}
