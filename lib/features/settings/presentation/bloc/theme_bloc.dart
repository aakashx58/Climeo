import 'package:bloc/bloc.dart';
import 'package:climeo/core/storage/theme_preferences.dart';
import 'package:climeo/core/theme/theme_mode.dart';

/// Theme events
sealed class ThemeEvent {}

/// Request a theme mode change
final class ThemeModeChanged extends ThemeEvent {
  final ThemeMode mode;
  ThemeModeChanged(this.mode);
}

/// Load the saved theme mode on startup
final class ThemeLoaded extends ThemeEvent {}

/// Theme states
sealed class ThemeState {}

/// Initial state before theme is loaded
final class ThemeInitial extends ThemeState {}

/// Theme is loading from persistence
final class ThemeLoading extends ThemeState {}

/// Theme has been loaded
final class ThemeLoadSuccess extends ThemeState {
  final ThemeMode mode;
  ThemeLoadSuccess(this.mode);
}

/// Theme has been changed
final class ThemeChangeSuccess extends ThemeState {
  final ThemeMode mode;
  ThemeChangeSuccess(this.mode);
}

/// Theme operation failed
final class ThemeFailure extends ThemeState {
  final String message;
  ThemeFailure(this.message);
}

/// Manages light/dark/system theme preference
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final ThemePreferences _prefs;

  ThemeBloc(this._prefs) : super(ThemeInitial()) {
    on<ThemeLoaded>(_onThemeLoaded);
    on<ThemeModeChanged>(_onThemeModeChanged);
  }

  Future<void> _onThemeLoaded(
    ThemeLoaded event,
    Emitter<ThemeState> emit,
  ) async {
    emit(ThemeLoading());
    try {
      final mode = _prefs.getThemeMode();
      emit(ThemeLoadSuccess(mode));
    } catch (e) {
      emit(ThemeFailure(e.toString()));
      emit(ThemeLoadSuccess(ThemeMode.system));
    }
  }

  Future<void> _onThemeModeChanged(
    ThemeModeChanged event,
    Emitter<ThemeState> emit,
  ) async {
    emit(ThemeLoading());
    try {
      await _prefs.setThemeMode(event.mode);
      emit(ThemeChangeSuccess(event.mode));
    } catch (e) {
      emit(ThemeFailure(e.toString()));
    }
  }
}
