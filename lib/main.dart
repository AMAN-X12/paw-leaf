import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/theme.dart';
import 'app/router.dart';
import 'app/service_locator.dart';
import 'domain/repositories.dart';
import 'presentation/providers/providers.dart';
import 'firebase_options.dart'; // created by: flutterfire configure

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupLocator(); // get_it: connects repositories to the database
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    ProviderScope(
      // the ONE place that connects the providers to the real repositories
      overrides: [
        careItemsRepositoryProvider
            .overrideWithValue(sl<CareItemsRepository>()),
        remindersRepositoryProvider
            .overrideWithValue(sl<RemindersRepository>()),
        photosRepositoryProvider.overrideWithValue(sl<PhotosRepository>()),
        careLogRepositoryProvider.overrideWithValue(sl<CareLogRepository>()),
        breedsRepositoryProvider.overrideWithValue(sl<BreedsRepository>()),
      ],
      child: const PawLeafApp(),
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
