import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app/app.dart';
import 'app/theme/tokens.dart';
import 'core/storage/profile_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: MQColors.mist,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  final store = await ProfileStore.open();
  runApp(MiraiQApp(store: store));
}
