import 'package:flutter/material.dart';
import 'package:tasks/core/constants/colors.dart';
import 'package:tasks/core/style/text_style.dart';
import 'package:tasks/features/home/view/screen/players_screen.dart';
import 'package:tasks/features/home/view/widgets/custom_button.dart';
import 'package:tasks/features/home/view/widgets/xo_button.dart';

class XoGameScreen extends StatefulWidget {
   const XoGameScreen({super.key});

  @override
  State<XoGameScreen> createState() => _XoGameScreenState();
}

class _XoGameScreenState extends State<XoGameScreen> {
  List<String>boardState = [
    '','','',
    '','','',
    '','','',
  ];
  int player1Score = 0;
  int player2Score = 0;

  @override
  Widget build(BuildContext context) {
    XoPlayersName? args = ModalRoute.of(context)?.settings.arguments as XoPlayersName;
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
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('${args.player1} ( X )', style: TextStyles.title(fontSize: 25,color: AppColors.textDark)),
                      Text('$player1Score', style: TextStyles.title(fontSize: 25)),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('${args.player2} ( O )', style: TextStyles.title(fontSize: 25)),
                      Text('$player2Score', style: TextStyles.title(fontSize: 25)),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: Row(
                spacing: 7.0,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  XoButton(
                    xoClicked: xoClicked,
                    text: boardState[0],
                    index: 0,
                  ),
                  XoButton(
                    xoClicked: xoClicked,
                    text: boardState[1],
                    index: 1,
                  ),
                  XoButton(
                    xoClicked: xoClicked,
                    text: boardState[2],
                    index: 2,
                  ),

                ],
              ),
            ),
            Expanded(
              child: Row(
                spacing: 7.0,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  XoButton(
                    xoClicked: xoClicked,
                    text: boardState[3],
                    index: 3,
                  ),
                  XoButton(
                    xoClicked: xoClicked,
                    text: boardState[4],
                    index: 4,
                  ),
                  XoButton(
                    xoClicked: xoClicked,
                    text: boardState[5],
                    index: 5,
                  ),

                ],
              ),
            ),
            Expanded(
              child: Row(
                spacing: 7.0,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  XoButton(
                    xoClicked: xoClicked,
                    text: boardState[6],
                    index: 6,
                  ),
                  XoButton(
                    xoClicked: xoClicked,
                    text: boardState[7],
                    index: 7,
                  ),
                  XoButton(
                    xoClicked: xoClicked,
                    text: boardState[8],
                    index: 8,
                  ),

                ],
              ),
            ),

          ],
        ),
      ),
    );
  }

  int counter = 0 ;

   void xoClicked (int index){
     if(boardState[index].isNotEmpty){
       return ;
     }
     if (counter % 2 == 0){
       boardState[index] = 'X';
     }else{
       boardState[index] = 'O';
     }
     counter++;
     if (checkWinner('X')){
       player1Score += 5 ;
       resetGame();
     }else if (checkWinner('O')){
       player2Score += 5 ;
       resetGame();
     }else if (counter == 9){
       resetGame();
     }
     setState(() {
     });
   }
   bool checkWinner(String symbol){
     for (int i = 0 ; i < 9 ;i+=3){
       if (boardState[i] == symbol && boardState[i+1] == symbol && boardState[i+2] == symbol){
         return true;
       }
     }
     for (int i = 0 ; i < 3 ;i++){
       if (boardState[i] == symbol && boardState[i+3] == symbol && boardState[i+6] == symbol){
         return true;
       }
     }
     if (boardState[0] == symbol && boardState[4] == symbol && boardState[8] == symbol){
       return true;
     }
     if (boardState[2] == symbol && boardState[4] == symbol && boardState[6] == symbol){
       return true;
     }
     return false ;
   }
   void resetGame() {
     boardState = [
       '', '', '',
       '', '', '',
       '', '', '',
     ];
     counter = 0;
   }
}
