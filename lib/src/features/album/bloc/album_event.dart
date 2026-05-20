part of 'album_bloc.dart';

@immutable
sealed class AlbumEvent {}

final class LoadAlbums extends AlbumEvent {
  LoadAlbums({required this.error});

  final bool error;
}
