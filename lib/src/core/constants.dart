export 'extensions.dart';

abstract final class Constants {
  static const int milliseconds = 400;
}

abstract final class AppFonts {
  static const String main = 'ComicRelief';
}

abstract final class Assets {
  static const String back = 'assets/icons/back.svg';
}

abstract final class Keys {
  static const String locale = 'locale';
  static const String mode = 'mode';
}

enum Locales {
  en(title: 'English'),
  ru(title: 'Русский');

  const Locales({required this.title});

  final String title;
}
