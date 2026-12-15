import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:snowtracker/app/app_router.dart';
import 'package:snowtracker/app/theme.dart';

class SnowTrackApp extends ConsumerWidget {
  const SnowTrackApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'SNOWTRACK',
      theme: snowTrackTheme,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
