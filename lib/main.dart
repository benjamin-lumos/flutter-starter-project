import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_boilerplate/providers/theme_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'core/configs/app_routes.dart';
import 'core/configs/app_themes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown
  ]);
  runApp(
    const ProviderScope(
      child: OrientationLockWrapper(),
    ),
  );
}

class OrientationLockWrapper extends StatelessWidget {
  const OrientationLockWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isTablet = constraints.maxWidth > 600;  //Threshold for tablet

        if (isTablet) {
          // Allow both portrait and 9HZYoC9SIlI  hsKSu2nTPuQ AbuTi7G1OJM ficXuuRuCfQ RR6gnN5RDN8 VAB3Eu7HXm4 9Fu5wt8PjXc 6fclNGQJjXI XicCIRZV2bc 9upi1EbGEh8 8oULq9pHufU wnEeBlB4ITQ UfJHD8gZCOE 4oHqqBAuSCs landscape orientations for tablets
          SystemChrome.setPreferredOrientations([
            DeviceOrientation.portraitUp,
            DeviceOrientation.landscapeLeft,
            DeviceOrientation.landscapeRight,
          ]);
        } else {
          // Lock to portrait for  mobile cnE-TJKcWtU
          SystemChrome.setPreferredOrientations([
            DeviceOrientation.portraitUp,
          ]);
        }

        return const ProviderScope(
          child: MyApp(),
        );
      },
    );
  }
}

class MyApp extends HookConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isThemeDark = ref.watch(themeChangeNotifier);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EXARTH',
      theme: isThemeDark.isThemeDark ? AppThemes.darkTheme : AppThemes.lightTheme,
      initialRoute: AppRoutes.splashScreen,
      routes: AppRoutes.routes,
    );
  }
}