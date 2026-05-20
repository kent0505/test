import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error.dart';
import '../../../core/widgets/loader.dart';
import '../../../core/widgets/snack.dart';
import '../bloc/album_bloc.dart';
import '../widgets/album_tile.dart';

class AlbumScreen extends StatefulWidget {
  const AlbumScreen({super.key, this.error = false});

  final bool error;

  @override
  State<AlbumScreen> createState() => _AlbumScreenState();
}

class _AlbumScreenState extends State<AlbumScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AlbumBloc>().add(LoadAlbums(error: widget.error));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Album'),
      ),
      body: BlocConsumer<AlbumBloc, AlbumState>(
        listenWhen: (p, c) => c.error != MyError.none,
        listener: (context, state) {
          Snack.show(
            context,
            state.error.getErrorMessage(context),
          );
        },
        builder: (context, state) {
          if (state.loading) return const Loader();

          final albums = state.albums;

          return ListView.builder(
            itemCount: albums.length,
            itemBuilder: (context, index) {
              return AlbumTile(album: albums[index]);
            },
          );
        },
      ),
    );
  }
}
