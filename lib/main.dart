import 'package:finalproject/BINDINGS/general_bindings.dart';
import 'package:finalproject/data/repositiories/Authentication_Repository.dart';
import 'package:finalproject/features/authentication/screens/onboarding.dart';
import 'package:finalproject/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

//entry point of flutter appppppp
Future<void> main() async {
  // app widgets bindinggggg
  final WidgetsBinding widgetsBinding =
      WidgetsFlutterBinding.ensureInitialized();

  //init local storageeeeee
  await GetStorage.init();

  //await native splashhhhh
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  //todo:initialize firebaseeeeee

  //todo:initialize authenticationnnnnn
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  ).then((FirebaseApp value) => Get.put(AuthenticationRepository()));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: GeneralBindings(),
      debugShowCheckedModeBanner: false,
      home: Center(child: Onboarding()),
    );
  }
}
