import 'package:dartz/dartz.dart';
import 'package:client_my_messanger/core/errors/failures.dart';
import 'chat_entity.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<ChatEntity>>> getChats();
  Future<Either<Failure, ChatEntity>> createPrivateChat(String userId);
  Future<Either<Failure, ChatEntity>> createGroupChat(String name, List<String> userIds);
}
