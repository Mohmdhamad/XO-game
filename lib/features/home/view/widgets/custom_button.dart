import 'package:flutter/material.dart';

import '../../../../core/style/text_style.dart';

class CustomButton extends StatelessWidget {
  CustomButton({super.key, required this.text,required this.function});

  final String text;
  Function function ;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ElevatedButton(
        onPressed:(){
          function(text);
        },
        child: Text(
            text,
            style: TextStyles.button(fontSize: 20),
        ),
      ),
    );
  }
}
