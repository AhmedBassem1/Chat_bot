import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/chat_cubit.dart';
import '../../cubit/chat_state.dart';
import 'chat_bubble.dart';
import 'chat_bubble_for_ai.dart';


class ChatMessagesList extends StatelessWidget {
  final ScrollController scrollController;

  const ChatMessagesList({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatCubit, ChatState>(
      builder: (context, state) {
        if (state.messages.isEmpty) {
          return const SizedBox();
        }

        return ListView.builder(
          controller: scrollController,
          padding: const EdgeInsets.only(top: 16),
          itemCount: state.messages.length,
          itemBuilder: (context, index) {
            final message = state.messages[index];
            return message.isUser
                ? ChatBubble(message: message.massage)
                : ChatBubbleForAi(message: message.massage);
          },
        );
      },
    );
  }
}
