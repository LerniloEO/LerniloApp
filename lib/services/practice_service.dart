import 'dart:async';
import 'dart:convert';

import 'package:lernilo/models.dart';
import 'package:web_socket_channel/io.dart';

class PracticeSocketClient {
  PracticeSocketClient({
    required this.baseUrl,
    required this.accessTokenProvider,
  });

  final String baseUrl;
  final Future<String?> Function() accessTokenProvider;

  Future<void> run({
    required FutureOr<int> Function(PracticeQuestion question)
    answerForQuestion,
    void Function(PracticeQuestionMessage message)? onQuestion,
    FutureOr<void> Function(PracticeFeedbackMessage message)? onFeedback,
    void Function(PracticeUnitDoneMessage message)? onUnitDone,
    void Function()? onFinished,
    void Function(Object error)? onError,
  }) async {
    final token = await accessTokenProvider();
    final uri = Uri.parse(
      baseUrl,
    ).replace(path: '/course/practice', queryParameters: null);

    final channel = IOWebSocketChannel.connect(
      uri,
      headers: token == null ? null : {'Authorization': 'Bearer $token'},
    );

    try {
      await for (final event in channel.stream) {
        final message = PracticeWSMessage.fromJson(_decodeEvent(event));

        if (message is PracticeQuestionMessage) {
          onQuestion?.call(message);

          final answer = await answerForQuestion(message.payload);

          channel.sink.add(
            jsonEncode({
              'type': 'answer',
              'question_id': message.questionId,
              'answer': answer,
            }),
          );
        } else if (message is PracticeFeedbackMessage) {
          await onFeedback?.call(message);
        } else if (message is PracticeUnitDoneMessage) {
          onUnitDone?.call(message);
        } else if (message is PracticeFinishMessage) {
          onFinished?.call();
          return;
        }
      }
    } catch (error) {
      onError?.call(error);
      rethrow;
    } finally {
      await channel.sink.close();
    }
  }

  Map<String, dynamic> _decodeEvent(dynamic event) {
    if (event is String) {
      return jsonDecode(event) as Map<String, dynamic>;
    }

    if (event is List<int>) {
      final text = utf8.decode(event);
      return jsonDecode(text) as Map<String, dynamic>;
    }

    throw FormatException(
      'Unsupported websocket event type: ${event.runtimeType}',
    );
  }
}
