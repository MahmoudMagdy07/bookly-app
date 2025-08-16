import 'package:bookly_app/routing/routes.dart';
import 'package:flutter/material.dart';
import '../../../../../routing/theming/styles.dart';

class SplashScreenBody extends StatefulWidget {
  const SplashScreenBody({super.key});

  @override
  State<SplashScreenBody> createState() => _SplashScreenBodyState();
}

class _SplashScreenBodyState extends State<SplashScreenBody>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> fadeAnimation;
  late Animation<double> scaleAnimation;
  late Animation<Color?> colorAnimation;

  @override
  void initState() {
    super.initState();
    startAnimation();
    goToHomeScreen();
  }

  void goToHomeScreen() {
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacementNamed(context, Routes.home);
    });
  }

  void startAnimation() {
    animationController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));

    fadeAnimation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
      parent: animationController,
      curve: Curves.easeIn,
    ));

    scaleAnimation = Tween<double>(begin: 0.8, end: 1.1).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeOutBack),
    );

    colorAnimation = ColorTween(
      begin: Colors.white,
      end: Colors.blueAccent,
    ).animate(animationController);

    animationController.forward();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(seconds: 4),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0A0A0A), Color(0xFF141414), Color(0xFF1F1F1F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: FadeTransition(
          opacity: fadeAnimation,
          child: ScaleTransition(
            scale: scaleAnimation,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedBuilder(
                  animation: colorAnimation,
                  builder: (context, child) => Text(
                    "READ YOUR BOOK",
                    style: AppStyles.textStyle20.copyWith(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                FadeTransition(
                  opacity: fadeAnimation,
                  child: Text(
                    "A world of stories awaits",
                    style: AppStyles.textStyle16.copyWith(
                      color: Colors.white70,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
