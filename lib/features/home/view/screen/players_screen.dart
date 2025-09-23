import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tasks/core/style/text_style.dart';

class PlayersScreen extends StatelessWidget {
  const PlayersScreen({super.key});
  static TextEditingController playerOneController = TextEditingController();
  static TextEditingController playerTwoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Players Screen' ,style: TextStyles.title(),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          spacing: 10.0,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: playerOneController,
              decoration: InputDecoration(
                label: Text('player one name', style: TextStyles.subtitle(),),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            TextField(
              controller: playerTwoController,
              decoration: InputDecoration(
                label: Text('player two name', style: TextStyles.subtitle(),),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            ElevatedButton(onPressed: (){
              Navigator.pushNamed(context, '/xo',
              arguments: XoPlayersName(player1: playerOneController.text,
                  player2: playerTwoController.text
              ),
              );
            },
                child: Text('Let\'s Play',style: TextStyles.body(),))
          ],
        ),
      ),
    );
  }
}
class XoPlayersName{
  String player1 ;
  String player2 ;
  XoPlayersName({required this.player1,required this.player2});
}
