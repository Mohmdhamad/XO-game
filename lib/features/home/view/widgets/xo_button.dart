import 'package:flutter/material.dart';
import '../../../../core/style/text_style.dart';

class XoButton extends StatelessWidget {
  XoButton({super.key, required this.text,required this.index,required this.xoClicked});

  final String text;
  final int index;
  Function xoClicked ;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ElevatedButton(
        onPressed:(){
          xoClicked(index);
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
