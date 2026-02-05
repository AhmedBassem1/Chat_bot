import 'package:chat_bot/features/home/presentation/cubit/chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({super.key});

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  final TextEditingController _controller = TextEditingController();

  void _sendMessage() {
    final message = _controller.text.trim();
    if (message.isNotEmpty) {
      context.read<ChatCubit>().sendMessage(message);
      _controller.clear();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0xff000000).withOpacity(0.13),
              spreadRadius: 0,
              blurRadius: 20,
              offset: Offset(5, 4),
            ),
          ],
        ),
        child: TextField(
          controller: _controller,
          onSubmitted: (data) => _sendMessage(),
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 24, horizontal: 22),
            hintText: 'Write your message',
            hintStyle: TextStyle(
              fontSize: 14,
              fontFamily: 'Nunito',
                fontWeight:FontWeight.w700,
              color: Color(0xffA1A1A1)
            ),
            border: InputBorder.none,
            suffixIcon: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    child: SvgPicture.asset(
                      'assets/image/microphone-2.svg',
                      width: 28,
                      height: 28,
                    ),
                  ),
                  SizedBox(width: 8,),
                  GestureDetector(
                    onTap: _sendMessage,
                    child: SvgPicture.asset(
                      'assets/image/send.svg',
                      width: 28,
                      height: 28,
                    ),
                  ),
                ],
              ),
            ),


          ),


        ),
      ),
    );
  }
}
