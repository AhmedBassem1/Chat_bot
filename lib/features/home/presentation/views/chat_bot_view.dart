import 'package:chat_bot/features/home/presentation/views/widgets/adaptive_layout_widget.dart';
import 'package:chat_bot/features/home/presentation/views/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

import 'widgets/chat_bot_mobile_layout_widget.dart';

class ChatBotView extends StatelessWidget {
  const ChatBotView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar:  PreferredSize(
          preferredSize: const Size.fromHeight(78),
          child: CustomAppBar()),
      backgroundColor: Colors.white,
      body: AdaptiveLayout(
          mobileLayout: (context) => const ChatBotMobileLayoutWidget(),
          tabletLayout: (context) => const SizedBox(),
          desktopLayout: (context) => const SizedBox()),
    );
  }
}




