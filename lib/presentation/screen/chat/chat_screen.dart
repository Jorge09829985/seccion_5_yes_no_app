import 'package:flutter/material.dart';
import 'package:yes_no_app/presentation/widgets/chat/his_messagge_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_messagge_bubble.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQcNsAhxc6bap2Z_ivXME0XWhpwNnSqggkyKkIfWI9xsSuhW_VDxz0pxJWVYdIX0Jjl5ck&usqp=CAU'),
          ),
        ),
        title: Text ('MESSI'),
        centerTitle: false,
      ),
      body: _chatView(),
    );
  }
}

class _chatView extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
        children: [
          Expanded(
            child:ListView.builder(
              itemCount: 100,
              itemBuilder: (context, index) {

                return (index % 2 == 0)
                ? const HisMessaggeBubble()
                : const MyMessaggeBubble();
                            
            },
            ),
            ),

            //caja de texto de mensajes

          const MessageFieldBox(),
        ],
            ),
      ),
    );
  }
}