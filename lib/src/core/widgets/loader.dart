import 'package:flutter/cupertino.dart';

import '../constants.dart';

class Loader extends StatelessWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Center(
      child: CupertinoActivityIndicator(
        color: colors.primary,
      ),
    );
  }
}
