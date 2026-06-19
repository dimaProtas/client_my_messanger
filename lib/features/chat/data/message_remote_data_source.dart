import 'package:dio/dio.dart';
import 'message_models.dart';

abstract class MessageRemoteDataSource {
  Future<List<MessageModel>> getMessages(String chatId, {int? limit, String? before});
  Future<MessageModel> sendMessage(String chatId, String content);
  Future<void> updateMessageStatus(String messageId, String status);
}

class MessageRemoteDataSourceImpl implements MessageRemoteDataSource {
  final Dio _dio;

  MessageRemoteDataSourceImpl(this._dio);

  @override
  Future<List<MessageModel>> getMessages(String chatId, {int? limit, String? before}) async {
    final queryParams = <String, dynamic>{};
    if (limit != null) queryParams['limit'] = limit;
    if (before != null) queryParams['before'] = before;

    final response = await _dio.get(
      '/chats/$chatId/messages',
      queryParameters: queryParams.isNotEmpty ? queryParams : null,
    );

    final List messagesJson = _extractList(response.data, 'messages');
    return messagesJson
        .map((json) => MessageModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<MessageModel> sendMessage(String chatId, String content) async {
    final response = await _dio.post('/chats/$chatId/messages', data: {'content': content});
    final data = response.data;
    if (data is Map<String, dynamic>) {
      return MessageModel.fromJson(data);
    }
    throw Exception('Unexpected response format for sendMessage');
  }

  @override
  Future<void> updateMessageStatus(String messageId, String status) async {
    await _dio.put('/messages/$messageId/status', data: {'status': status});
  }

  List<dynamic> _extractList(dynamic data, String key) {
    if (data is List) {
      return data;
    }
    if (data is Map<String, dynamic>) {
      final list = data[key];
      if (list is List) {
        return list;
      }
    }
    throw Exception('Unexpected response format: expected List or Map with "$key" key');
  }
}
