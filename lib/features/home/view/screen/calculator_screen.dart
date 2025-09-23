import 'package:flutter/material.dart';
import 'package:tasks/core/style/text_style.dart';
import 'package:tasks/features/home/view/widgets/custom_button.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String result = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Calculator', style: TextStyles.title()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          spacing: 10,
          children: [
            Expanded(
              child: Column(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    result,
                    style: TextStyles.title(),
                  ),
                  Text(
                    '$lhs $operator',
                    style: TextStyles.hash(),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Row(
                spacing: 7.0,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomButton(text: '7', function: addDig,),
                  CustomButton(text: '8', function: addDig,),
                  CustomButton(text: '9', function: addDig,),
                  CustomButton(text: '*', function: doOperate,),
                ],
              ),
            ),
            Expanded(
              child: Row(
                spacing: 7.0,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomButton(text: '4', function: addDig,),
                  CustomButton(text: '5', function: addDig,),
                  CustomButton(text: '6', function: addDig,),
                  CustomButton(text: '/', function: doOperate,),
                ],
              ),
            ),
            Expanded(
              child: Row(
                spacing: 7.0,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomButton(text: '1', function: addDig,),
                  CustomButton(text: '2', function: addDig,),
                  CustomButton(text: '3', function: addDig,),
                  CustomButton(text: '+', function: doOperate,),
                ],
              ),
            ),
            Expanded(
              child: Row(
                spacing: 7.0,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomButton(text: '.', function: addDig,),
                  CustomButton(text: '0', function: addDig,),
                  CustomButton(text: '=', function: onEqual,),
                  CustomButton(text: '-', function: doOperate,),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
  void addDig(String text){
    result += text;
    setState(() {

    });
  }
  String lhs = '';
  String operator = '';
  String rhs = '';
  void doOperate (String clickedOperator){
    if(operator.isEmpty){
      lhs =result;
    }else{
       rhs = result;
      lhs = calc(lhs,rhs,operator);
    }
    operator = clickedOperator;
    result = '';
    setState(() {

    });
  }
  void onEqual (String equal){
     rhs = result;
    result = calc(lhs, rhs, operator) ;
    lhs = '';
    operator = '';
    setState(() {
      
    });
  }
  String calc (String lhs ,String rhs , String operator){
    double num1 = double.parse(lhs);
    double num2= double.parse(rhs);
    double res = 0.0;
    switch(operator){
      case '+':
        res = num1 + num2;
        break;
      case '-':
        res = num1 - num2;
        break;
      case '*':
        res = num1 * num2;
        break;
      case'/':
        res = num1/num2;
        break;
    }
    return res.toString();

  }
}
