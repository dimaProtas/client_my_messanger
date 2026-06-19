import 'package:dio/dio.dart';
import 'chat_models.dart';

abstract class ChatRemoteDataSource {
  Future<List<ChatModel>> getChats();
  Future<ChatModel> createPrivateChat(String userId);
  Future<ChatModel> createGroupChat(String name, List<String> userIds);
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final Dio _dio;

  ChatRemoteDataSourceImpl(this._dio);

  @override
  Future<List<ChatModel>> getChats() async {
    final response = await _dio.get('/chats');
    return (response.data as List).map((json) => ChatModel.fromJson(json)).toList();
  }

  @override
  Future<ChatModel> createPrivateChat(String userId) async {
    final response = await _dio.post('/chats/private', data: {'user_id': userId});
    return ChatModel.fromJson(response.data);
  }

  @override
  Future<ChatModel> createGroupChat(String name, List<String> userIds) async {
    final response = await _dio.post('/chats/group', data: {
      'name': name,
      'member_ids': userIds,
    });
    return ChatModel.fromJson(response.data);
  }
}
