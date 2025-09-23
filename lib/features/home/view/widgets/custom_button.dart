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
          // context.read<AppBloc>().add(IncrementEvent());
        },
        child: Text(
            text,
            style: TextStyles.button(fontSize: 25),
        ),
      ),
    );
  }
}
