import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error.dart';
import '../../../core/utils.dart';
import '../../album/data/album_repository.dart';
import '../../album/models/album.dart';

part 'album_event.dart';
part 'album_state.dart';

class AlbumBloc extends Bloc<AlbumEvent, AlbumState> {
  final AlbumRepository _repository;

  AlbumBloc({required AlbumRepository repository})
      : _repository = repository,
        super(AlbumState.initial()) {
    on<AlbumEvent>(
      (event, emit) => switch (event) {
        LoadAlbums() => _loadAlbums(event, emit),
      },
    );
  }

  void _loadAlbums(
    LoadAlbums event,
    Emitter<AlbumState> emit,
  ) async {
    try {
      emit(state.copyWith(
        loading: true,
        error: MyError.none,
      ));

      final albums = event.error
          ? await _repository.loadAlbumsError()
          : await _repository.loadAlbums();

      emit(state.copyWith(
        loading: false,
        albums: albums,
      ));
    } on ApiException catch (e) {
      emit(state.copyWith(
        loading: false,
        albums: [],
        error: e.error,
      ));
    } catch (e) {
      logger('Error loading albums: $e');

      emit(state.copyWith(
        loading: false,
        albums: [],
        error: MyError.unknown,
      ));
    }
  }
}
