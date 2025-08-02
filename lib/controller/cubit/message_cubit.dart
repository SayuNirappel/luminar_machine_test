import 'package:bloc/bloc.dart';

class MessageCubit extends Cubit<List<String>> {
  MessageCubit() : super([]);

  void sendMessage(String msg) {
    final updatedMessages = [...state, msg];
    emit(updatedMessages);
  }

  void clearMessages() {
    emit([]);
  }
}
