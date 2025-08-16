import 'package:bookly_app/features/splash/ui/views/widgets/splash_screen_body.dart';
import 'package:bookly_app/routing/theming/styles.dart';
import 'package:flutter/material.dart';
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
    body: SplashScreenBody()
    );
  }
}
