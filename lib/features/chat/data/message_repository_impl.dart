import 'package:dartz/dartz.dart';
import 'package:client_my_messanger/core/errors/failures.dart';
import '../domain/message_entity.dart';
import '../domain/message_repository.dart';
import 'message_models.dart';
import 'message_remote_data_source.dart';

class MessageRepositoryImpl implements MessageRepository {
  final MessageRemoteDataSource _remoteDataSource;

  MessageRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<MessageEntity>>> getMessages(String chatId, {int? limit, String? cursor}) async {
    try {
      final models = await _remoteDataSource.getMessages(chatId, limit: limit, before: cursor);
      return Right(models.map((model) => _toEntity(model)).toList());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MessageEntity>> sendMessage(String chatId, String content) async {
    try {
      final model = await _remoteDataSource.sendMessage(chatId, content);
      return Right(_toEntity(model));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateMessageStatus(String messageId, MessageStatus status) async {
    try {
      await _remoteDataSource.updateMessageStatus(messageId, status.name);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  MessageEntity _toEntity(MessageModel model) {
    return MessageEntity(
      id: model.id,
      chatId: model.chatId,
      senderId: model.senderId,
      content: model.content,
      createdAt: DateTime.parse(model.sentAt),
      status: MessageStatus.values.firstWhere(
        (s) => s.name == model.status,
        orElse: () => MessageStatus.error,
      ),
    );
  }
}
