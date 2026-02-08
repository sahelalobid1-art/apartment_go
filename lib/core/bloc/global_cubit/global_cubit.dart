import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../database/cache/cache_helper.dart';

class GlobalState extends Equatable {
  final Locale locale;
  final bool isDark;

  const GlobalState({
    required this.locale,
    required this.isDark,
  });

  GlobalState copyWith({
    Locale? locale,
    bool? isDark,
  }) {
    return GlobalState(
      locale: locale ?? this.locale,
      isDark: isDark ?? this.isDark,
    );
  }

  @override
  List<Object> get props => [locale, isDark];
}

class GlobalCubit extends Cubit<GlobalState> {
  
  GlobalCubit() : super(const GlobalState(locale: Locale('ar'), isDark: false));

  static GlobalCubit get(BuildContext context) => BlocProvider.of(context);

  void initApp() {
    bool? cachedTheme = CacheHelper.getData(key: 'isDark');
    bool isDark = cachedTheme ?? false;

    String? cachedLang = CacheHelper.getData(key: 'lang');
    Locale locale = cachedLang != null ? Locale(cachedLang) : const Locale('ar');

    emit(GlobalState(locale: locale, isDark: isDark));
  }

  void switchTheme() {
    final newThemeMode = !state.isDark;
    CacheHelper.saveData(key: 'isDark', value: newThemeMode);
    
    emit(state.copyWith(isDark: newThemeMode));
  }

  void switchLang(String langCode) {
    if (state.locale.languageCode == langCode) return;

    CacheHelper.saveData(key: 'lang', value: langCode);
    emit(state.copyWith(locale: Locale(langCode)));
  }
}
