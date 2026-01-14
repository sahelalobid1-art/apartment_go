import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../database/cache/cache_helper.dart';

// --- 1. الحالة الموحدة (Unified State) ---
class GlobalState extends Equatable {
  final Locale locale;
  final bool isDark;

  const GlobalState({
    required this.locale,
    required this.isDark,
  });

  // هذه الدالة تساعدنا على تحديث متغير واحد مع الاحتفاظ بقيمة الآخر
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

// --- 2. الكيوبت (Cubit) ---
class GlobalCubit extends Cubit<GlobalState> {
  
  // الحالة الابتدائية بقيم افتراضية
  GlobalCubit() : super(const GlobalState(locale: Locale('ar'), isDark: false));

  static GlobalCubit get(BuildContext context) => BlocProvider.of(context);

  // دالة واحدة لتهيئة التطبيق (تستدعى في main)
  void initApp() {
    // 1. استرجاع الثيم
    bool? cachedTheme = CacheHelper.getData(key: 'isDark');
    bool isDark = cachedTheme ?? false;

    // 2. استرجاع اللغة
    String? cachedLang = CacheHelper.getData(key: 'lang');
    Locale locale = cachedLang != null ? Locale(cachedLang) : const Locale('ar');

    // إصدار الحالة الابتدائية المحفوظة
    emit(GlobalState(locale: locale, isDark: isDark));
  }

  // تغيير الثيم
  void switchTheme() {
    final newThemeMode = !state.isDark; // عكس القيمة الحالية الموجودة في الـ State
    CacheHelper.saveData(key: 'isDark', value: newThemeMode);
    
    // نستخدم copyWith لتحديث الثيم فقط مع الحفاظ على اللغة الحالية
    emit(state.copyWith(isDark: newThemeMode));
  }

  // تغيير اللغة
  void switchLang(String langCode) {
    if (state.locale.languageCode == langCode) return; // لا تقم بشيء إذا كانت نفس اللغة

    CacheHelper.saveData(key: 'lang', value: langCode);
  
    // نستخدم copyWith لتحديث اللغة فقط مع الحفاظ على الثيم الحالي
    emit(state.copyWith(locale: Locale(langCode)));
  }
}
