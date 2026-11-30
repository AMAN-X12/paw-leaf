
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/theme.dart';
import 'app/router.dart';

void main() {
  runApp(
    const ProviderScope(
      child: PawLeafApp(),
    ),
  );
}

class PawLeafApp extends StatelessWidget {
  const PawLeafApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'PawLeaf',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      routerConfig: appRouter,
    );
  }
}




