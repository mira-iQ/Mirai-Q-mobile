import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/storage/profile_store.dart';
import 'router.dart';
import 'theme/app_theme.dart';

class MiraiQApp extends StatefulWidget {
  const MiraiQApp({super.key, required this.store});

  final ProfileStore store;

  @override
  State<MiraiQApp> createState() => _MiraiQAppState();
}

class _MiraiQAppState extends State<MiraiQApp> {
  late final GoRouter _router = buildRouter(widget.store);

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Mirai-Q',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      routerConfig: _router,
    );
  }
}
