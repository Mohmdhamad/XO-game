import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tasks/core/constants/colors.dart';
import 'package:tasks/core/style/text_style.dart';

class XoGameScreen extends StatelessWidget {
  const XoGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('XO Game', style: TextStyles.title()),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          spacing: 10,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Player 1 (X)', style: TextStyles.title(fontSize: 25)),
                        Text('0', style: TextStyles.title(fontSize: 25)),
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.secondaryLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Player 2 (O)', style: TextStyles.title(fontSize: 25)),
                        Text('0', style: TextStyles.title()),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Row(
                spacing: 7.0,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('', style: TextStyles.button()),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('', style: TextStyles.button()),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('', style: TextStyles.button()),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Row(
                spacing: 7.0,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('', style: TextStyles.button()),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('', style: TextStyles.button()),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('', style: TextStyles.button()),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Row(
                spacing: 7.0,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('', style: TextStyles.button()),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('', style: TextStyles.button()),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('', style: TextStyles.button()),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  void putX(String x){
    print(x);
  }
  void putO(String o){
    print(o);
  }
}
