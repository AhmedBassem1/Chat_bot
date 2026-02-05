import 'package:chat_bot/features/home/presentation/views/widgets/custom_text_field.dart';
import 'package:chat_bot/features/home/presentation/cubit/chat_cubit.dart';
import 'package:chat_bot/features/home/presentation/cubit/chat_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'chat_bubble.dart';
import 'chat_bubble_for_ai.dart';
import 'chat_massage_list.dart';

class ChatBotMobileLayoutWidget extends StatefulWidget {
  const ChatBotMobileLayoutWidget({super.key});

  @override
  State<ChatBotMobileLayoutWidget> createState() => _ChatBotMobileLayoutWidgetState();
}

class _ChatBotMobileLayoutWidgetState extends State<ChatBotMobileLayoutWidget> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return BlocListener<ChatCubit, ChatState>(
      listener: (context, state) {
        _scrollToBottom();
      },
      child: Column(
        children: [
          Expanded(
            child:ChatMessagesList(scrollController: _scrollController),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 36),
            child: CustomTextField(),
          )
        ],
      ),
    );
  }
}






