import 'package:dartz/dartz.dart';
import 'package:client_my_messanger/core/errors/failures.dart';
import '../domain/chat_entity.dart';
import '../domain/chat_repository.dart';
import 'chat_models.dart';
import 'chat_remote_data_source.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource _remoteDataSource;

  ChatRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<ChatEntity>>> getChats() async {
    try {
      final models = await _remoteDataSource.getChats();
      return Right(models.map((model) => _toEntity(model)).toList());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ChatEntity>> createPrivateChat(String userId) async {
    try {
      final model = await _remoteDataSource.createPrivateChat(userId);
      return Right(_toEntity(model));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ChatEntity>> createGroupChat(String name, List<String> userIds) async {
    try {
      final model = await _remoteDataSource.createGroupChat(name, userIds);
      return Right(_toEntity(model));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  ChatEntity _toEntity(ChatModel model) {
    return ChatEntity(
      id: model.id,
      name: model.name,
      lastMessage: model.lastMessage?.content ?? '',
      lastMessageDate: model.lastMessage != null
          ? DateTime.parse(model.lastMessage!.sentAt)
          : DateTime.now(),
      unreadCount: 0,
      isGroup: model.type == 'group',
      participants: model.members.map((m) => m.id).toList(),
    );
  }
}
