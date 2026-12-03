import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:islami_app/app/app.dart';
import 'package:islami_app/core/services/sharedpreferences_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Intl.defaultLocale = 'ar';
  await initializeDateFormatting('ar');
  await SharedpreferencesService.init();
  runApp(const IslamiApp());
}
