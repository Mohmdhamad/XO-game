import 'package:flutter/material.dart';
import 'package:tasks/core/style/text_style.dart';
import 'package:tasks/features/home/view/widgets/home_appbar.dart';
import 'package:tasks/features/home/view/widgets/home_body.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key,required this.title});
  String title ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title,style: TextStyles.title(),),
      ),
      body: HomeBody(),
    );
  }
}
