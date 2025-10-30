import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_travaly/core/di/injection_getit.dart' as di;
import 'package:my_travaly/features/data/datasource/local/local_storage_service.dart';
import 'package:my_travaly/features/presentation/pages/signin/signin_page.dart';
import 'package:my_travaly/features/presentation/theme/theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  // Initialize the shared preferences instance
  await LocalStorageService.initialize();
  // Init Dependency Inject
  await di.init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context,
        designSize: const Size(360, 640), minTextAdapt: true, splitScreenMode: true);
    return MaterialApp(
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme,
      home: SignInPage(),
    );
  }
}