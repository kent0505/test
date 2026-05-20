import 'package:dio/dio.dart';

import '../../../core/error.dart';
import '../models/album.dart';

abstract interface class AlbumRepository {
  const AlbumRepository();

  Future<List<Album>> loadAlbums();
  Future<List<Album>> loadAlbumsError();
}

final class AlbumRepositoryImpl implements AlbumRepository {
  AlbumRepositoryImpl({required Dio dio}) : _dio = dio;

  final Dio _dio;

  @override
  Future<List<Album>> loadAlbums() async {
    try {
      final response = await _dio.get(
        'https://jsonplaceholder.typicode.com/albums',
      );

      switch (response.statusCode) {
        case 200:
          List data = response.data;
          return data.map((json) {
            return Album.fromJson(json);
          }).toList();
        default:
          throw ApiException(error: MyError.server);
      }
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<List<Album>> loadAlbumsError() async {
    try {
      final response = await _dio.get('');

      switch (response.statusCode) {
        case 200:
          List data = response.data;
          return data.map((json) {
            return Album.fromJson(json);
          }).toList();
        default:
          throw ApiException(error: MyError.server);
      }
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
