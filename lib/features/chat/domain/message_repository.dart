import 'package:dartz/dartz.dart';
import 'package:client_my_messanger/core/errors/failures.dart';
import 'message_entity.dart';

abstract class MessageRepository {
  Future<Either<Failure, List<MessageEntity>>> getMessages(String chatId, {int? limit, String? cursor});
  Future<Either<Failure, MessageEntity>> sendMessage(String chatId, String content);
  Future<Either<Failure, void>> updateMessageStatus(String messageId, MessageStatus status);
}
