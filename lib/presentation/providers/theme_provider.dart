import 'package:riverpod/riverpod.dart';
import 'package:widgets_app/config/theme/app_theme.dart';

//Listado de colores inmutables
final colorListProvider = Provider((ref) => colorList);

//un simple boolean
final isDarkmodeProvider = StateProvider((ref) => false);

//Un simple int
final selectedColorProvider = StateProvider((ref) => 0);

//un objeto de tipo AppTheme (custom)
final themeNotifierProvider = StateNotifierProvider<ThemeNotifier, AppTheme>(
  (ref) => ThemeNotifier(),
);

//Controller o Notifier
class ThemeNotifier extends StateNotifier<AppTheme> {
  ThemeNotifier() : super(AppTheme());

  void tooggleDarkMode() {
    state = state.copywith(isDarkmode: !state.isDarkmode);
  }

  void chageColorIndex(int colorindex,) {
    state = state.copywith(selectedColor: colorindex);
  }
}
