
import 'package:bookly_app/routing/routes.dart';
import 'package:bookly_app/routing/theming/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'core/di/service_locator.dart';
import 'features/home/data/repo/home_repo_impl.dart';
import 'features/home/ui/manager/all_books_cubit/all_books_cubit.dart';
import 'features/home/ui/manager/best_seller_cubit/best_seller_cubit.dart';
import 'features/home/ui/views/home_screen.dart';
import 'features/splash/ui/views/splash_screen.dart';


final getIt = GetIt.instance;

void main() {
  setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
          AllBooksCubit(getIt.get<HomeRepoImpl>())..getAllBooks(),
        ),
        BlocProvider(
          create: (context) =>
          BestSellerCubit(getIt.get<HomeRepoImpl>())..getBestSellerBooks(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          //
          Routes.home: (context) => const HomeScreen(),
        },
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: AppColors.primaryColor,
        ),
        home: const SplashScreen(),
      ),
    );
  }
}