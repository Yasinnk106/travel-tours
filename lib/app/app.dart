import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/auth/application/auth_controller.dart';
import '../features/auth/presentation/sign_in_screen.dart';
import '../features/shell/presentation/travel_shell.dart';
import 'theme/app_theme.dart';

class TravelAndToursApp extends ConsumerWidget {
  const TravelAndToursApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);

    return MaterialApp(
      title: 'Travel & Tours',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 320),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: authState.isAuthenticated
            ? const TravelShell(key: ValueKey('travelShell'))
            : const SignInScreen(key: ValueKey('signInScreen')),
      ),
    );
  }
}
