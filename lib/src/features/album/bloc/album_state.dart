part of 'album_bloc.dart';

final class AlbumState {
  AlbumState({
    required this.albums,
    required this.loading,
    required this.error,
  });

  final List<Album> albums;
  final bool loading;
  final MyError error;

  factory AlbumState.initial() {
    return AlbumState(
      albums: [],
      loading: false,
      error: MyError.none,
    );
  }

  AlbumState copyWith({
    List<Album>? albums,
    bool? loading,
    MyError? error,
  }) {
    return AlbumState(
      albums: albums ?? this.albums,
      loading: loading ?? this.loading,
      error: error ?? this.error,
    );
  }
}
