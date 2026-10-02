import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../models/practice.dart';

class PracticeSocketClient {
  PracticeSocketClient({
    required this.baseUrl,
    required this.accessTokenProvider,
    required this.onRejected,
  });

  final String baseUrl;
  final Future<String?> Function() accessTokenProvider;
  final Future<void> Function() onRejected;

  Future<void> run({
    required FutureOr<dynamic> Function(PracticeQuestion question)
    answerForQuestion,
    void Function(PracticeQuestionMessage message)? onQuestion,
    FutureOr<void> Function(PracticeFeedbackMessage message)? onFeedback,
    void Function(PracticeUnitDoneMessage message)? onUnitDone,
    void Function(PracticeFinishMessage message)? onFinished,
    void Function(Object error)? onError,
  }) async {
    final uri = Uri.parse(
      baseUrl,
    ).replace(path: '/course/practice', queryParameters: null);

    var rejectedHandled = false;

    while (true) {
      final token = await accessTokenProvider();

      final channel = IOWebSocketChannel.connect(
        uri,
        headers: token == null ? null : {'Authorization': 'Bearer $token'},
      );

      try {
        await channel.ready;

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
            onFinished?.call(message);
            return;
          }
        }
      } on WebSocketChannelException catch (error) {
        final inner = error.inner;

        final statusCode = inner is WebSocketException
            ? inner.httpStatusCode
            : null;

        if ((statusCode == 401 || statusCode == 403) && !rejectedHandled) {
          rejectedHandled = true;

          await onRejected();
          continue;
        }

        // If already handled or wrong error
        onError?.call(error);
        rethrow;
      } catch (error) {
        onError?.call(error);
        rethrow;
      }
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
