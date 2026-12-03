import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/app/router.dart';
import 'package:islami_app/core/theme/app_theme.dart';
import 'package:islami_app/features/hadeth/data/hadeth_repo.dart';
import 'package:islami_app/features/prayer_times/data/prayer_times_repo.dart';
import 'package:islami_app/features/prayer_times/presentation/prayer_times_controller.dart';
import 'package:islami_app/features/quran/data/quran_repo.dart';
import 'package:islami_app/features/quran/data/recent_suras_repo.dart';
import 'package:islami_app/features/quran/presentation/quran_controller.dart';
import 'package:islami_app/features/radio/data/radio_repo.dart';
import 'package:islami_app/features/radio/presentation/radio_controller.dart';
import 'package:provider/provider.dart';

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<QuranRepo>(create: (_) => QuranRepo()),
        Provider<HadethRepo>(create: (_) => HadethRepo()),
        Provider<RadioRepo>(create: (_) => RadioRepo()),
        Provider<PrayerTimesRepo>(create: (_) => PrayerTimesRepo()),
        ChangeNotifierProvider(
          create: (_) =>
              QuranController(QuranRepo(), RecentSurasRepo())..load(),
        ),
        ChangeNotifierProvider(
          lazy: false,
          create: (context) =>
              RadioController(context.read<RadioRepo>())..loadAll(),
        ),
        ChangeNotifierProvider(
          lazy: false,
          create: (context) =>
              PrayerTimesController(context.read<PrayerTimesRepo>())..load(),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        minTextAdapt: true,
        builder: (context, child) {
          return MaterialApp.router(
            title: 'سكينة',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: ThemeMode.dark,
            locale: const Locale('ar'),
            supportedLocales: const [Locale('ar')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}
