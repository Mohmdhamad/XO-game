import 'package:flutter/material.dart';
import 'package:tasks/core/constants/colors.dart';
import 'package:tasks/features/home/view/screen/calculator_screen.dart';
import 'package:tasks/features/home/view/screen/home_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:tasks/features/home/view/screen/players_screen.dart';
import 'package:tasks/features/home/view/screen/xo_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        routes: {
          '/home': (context) => HomeScreen(title: 'Home',),
          '/calc': (context) => CalculatorScreen(),
          '/xo': (context) => XoGameScreen(),
          '/players': (context) => PlayersScreen(),
        },
        theme: ThemeData(
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusDirectional.circular(10),
                  ),
                ),
              ),
            ),
      home: HomeScreen(title: 'Home',),
        debugShowCheckedModeBanner: false,
    );
    // return MaterialApp.router(
    //   theme: ThemeData(
    //     elevatedButtonTheme: ElevatedButtonThemeData(
    //       style: ElevatedButton.styleFrom(
    //         backgroundColor: AppColors.primary,
    //         shape: RoundedRectangleBorder(
    //           borderRadius: BorderRadiusDirectional.circular(10),
    //         ),
    //       ),
    //     ),
    //   ),
    //   debugShowCheckedModeBanner: false,
    //   routerConfig: _router,
    // );

  }
}

// GoRouter configuration
final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => HomeScreen(title: 'home')),
    GoRoute(path: '/calc', builder: (context, state) => CalculatorScreen()),
    GoRoute(path: '/xo', builder: (context, state) =>  XoGameScreen()),
    GoRoute(path: '/players', builder: (context, state) =>  PlayersScreen()),
  ],
);
