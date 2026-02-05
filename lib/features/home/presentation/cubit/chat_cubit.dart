import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat_bot/features/home/data/chat_api_service.dart';
import 'package:chat_bot/features/home/model/massage_model.dart';
import 'package:chat_bot/features/home/presentation/cubit/chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatApiService _apiService;

  ChatCubit(this._apiService) : super(ChatState(messages: []));

  Future<void> sendMessage(String messageText) async {
    if (messageText.trim().isEmpty) return;

    // Add user message immediately
    final userMessage = MassageModel(
      isUser: true,
      massage: messageText,
      dateTime: DateTime.now(),
    );

    emit(state.copyWith(
      messages: [...state.messages, userMessage],
      isLoading: true,
    ));

    try {
      // Call API to get AI response
      final aiResponse = await _apiService.sendMessage(messageText);

      // Add AI message
      final aiMessage = MassageModel(
        isUser: false,
        massage: aiResponse,
        dateTime: DateTime.now(),
      );

      emit(state.copyWith(
        messages: [...state.messages, aiMessage],
        isLoading: false,
      ));
    } catch (e) {
      // Handle error - add error message
      final errorMessage = MassageModel(
        isUser: false,
        massage: 'Sorry, something went wrong. Please try again.',
        dateTime: DateTime.now(),
      );

      emit(state.copyWith(
        messages: [...state.messages, errorMessage],
        isLoading: false,
      ));
    }
  }
}
