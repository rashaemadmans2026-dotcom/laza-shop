abstract class ThemeEvent {}

class ToggleTheme extends ThemeEvent {}

class ChangeLanguage extends ThemeEvent {
  final String languageCode;
  ChangeLanguage(this.languageCode);
}