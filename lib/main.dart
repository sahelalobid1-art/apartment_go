import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'injection_container.dart' as di;
import 'core/database/cache/cache_helper.dart';
import 'core/style/app_theme.dart';
import 'package:apartment_go/core/bloc/global_cubit/global_cubit.dart';
import 'package:apartment_go/core/localization/app_localizations.dart';
import 'features/auth/presentation/cubit/user_cubit.dart';
import 'features/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 1. تهيئة الكاش
  await CacheHelper.init();
  
  // 2. تهيئة فايربيز
  await Firebase.initializeApp();

  // 3. تهيئة الحقن
  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => GlobalCubit()..initApp(),
        ),
        // UserCubit مسجل كـ Factory، لذا نستدعيه عند الحاجة،
        // ولكن يمكن وضعه هنا إذا أردت استخدامه على مستوى التطبيق (مثلاً للبروفايل لاحقاً)
        BlocProvider(
          create: (context) => di.sl<UserCubit>(),
        ),
      ],
      child: BlocBuilder<GlobalCubit, GlobalState>(
        builder: (context, state) {
          final globalCubit = GlobalCubit.get(context);
          return MaterialApp(
            title: 'Real Estate App',
            debugShowCheckedModeBanner: false,
            
            // --- Theme ---
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: state.isDark ? ThemeMode.dark : ThemeMode.light,

            // --- Localization ---
            locale: state.locale,
            supportedLocales: const [
              Locale('en'),
              Locale('ar'),
            ],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            localeResolutionCallback: (deviceLocale, supportedLocales) {
              for (var locale in supportedLocales) {
                if (deviceLocale != null &&
                    deviceLocale.languageCode == locale.languageCode) {
                  return deviceLocale;
                }
              }
              return supportedLocales.last; // Default to Arabic
            },
            home: const SplashScreen(), // البداية دائماً من السبلاش
          );
        },
      ),
    );
  }
}
