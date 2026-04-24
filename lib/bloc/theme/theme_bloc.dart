import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(ThemeState(
    themeMode: ThemeMode.light,
    locale: const Locale('en'),
  )) {

    on<ToggleTheme>((event, emit) {
      final newMode = state.themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
      emit(ThemeState(themeMode: newMode, locale: state.locale));
    });

    on<ChangeLanguage>((event, emit) {
      emit(ThemeState(
        themeMode: state.themeMode,
        locale: Locale(event.languageCode),
      ));
    });
  }
}