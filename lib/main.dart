import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:device_preview/device_preview.dart';
import 'package:native_geofence/native_geofence.dart';

import 'firebase_options.dart';
import 'core/routes/app_routes.dart';
import 'core/routes/route_generator.dart';

void main() async {
  // 1. MUST be first! This sets up the communication bridge
  WidgetsFlutterBinding.ensureInitialized();
  //lock the app to portrait mode
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // 2. Now you can initialize plugins
  await NativeGeofenceManager.instance.initialize();

  // Hide top & bottom system UI
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // runApp(const MyApp());

  runApp(
    DevicePreview(
      enabled: !bool.fromEnvironment('dart.vm.product'),
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // DevicePreview wiring
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,

      darkTheme: ThemeData.dark(),

      onGenerateRoute: RouteGenerator.generateRoute,
      initialRoute: AppRoutes.authgate,
    );
  }
}
