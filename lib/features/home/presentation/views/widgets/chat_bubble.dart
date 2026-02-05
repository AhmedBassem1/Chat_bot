import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  
  const ChatBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin:const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.only(left: 16, right: 16, top: 20, bottom: 20),
        decoration: const BoxDecoration(
            color: Color(0xff3369FF),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(26),
              bottomLeft: Radius.circular(26),
              bottomRight: Radius.circular(26),)
        ),
        child:  Text(message,style: const TextStyle(
          fontSize: 14,
          fontFamily: 'Nunito',
          fontWeight:FontWeight.w700,
          color: Colors.white,
        ),
        ),
      ),
    );
  }
}