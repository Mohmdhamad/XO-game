import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tasks/core/style/text_style.dart';
import 'package:tasks/features/home/view/screen/calculator_screen.dart';
import 'package:tasks/features/home/view/screen/xo_screen.dart';

class HomeBody extends StatelessWidget {
   const HomeBody({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton(
              onPressed: (){
                Navigator.pushNamed(context, '/players');
                // context.push('/players');
                // Navigator.push(context, MaterialPageRoute(builder: (context)=>XoGameScreen()));
              },
              child: Text('XO Game',style: TextStyles.button(),)),
          ElevatedButton(
              onPressed: (){
                // GoRouter.of(context).push('/calc');
                Navigator.pushNamed(context, '/calc');

                // Navigator.push(context, MaterialPageRoute(builder: (context)=>CalculatorScreen()));

              },
              child: Text('Calculator',style: TextStyles.button(),)),
        ],
      ),
    );
  }
}
