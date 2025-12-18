import 'package:app/core/services/service_locator/injection.dart';
import 'package:app/route/route_constants.dart';
import 'package:app/route/router.dart' as router;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main()  {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
        ),
        child: GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Cart App",
          themeMode: ThemeMode.light,
          onGenerateRoute: router.generateRoute,
          initialRoute: splashRoute,
        ));
  }
}
