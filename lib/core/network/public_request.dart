import 'package:dio/dio.dart';
import 'package:protobuf/protobuf.dart';
import 'package:seating_generator_web/core/network/base_request.dart';
import 'package:seating_generator_web/core/network/http_client.dart';

/// Запрос без JWT: не обновляет сессию и не пишет тело в лог, в нём бывают пароли и токены.
abstract class PublicRequest<R> extends BaseRequest<R> {
  const PublicRequest(super.method, GeneratedMessage data, {this.timeout, this.repeatable = false}) : super(data: data);

  final Duration? timeout;
  final bool repeatable;

  @override
  Future<R> execute(MyHttpClient client, {CancelToken? cancelToken}) async {
    final response = await client.postPublic(
      method,
      data!.writeToBuffer(),
      cancelToken: cancelToken,
      timeout: timeout,
      repeatable: repeatable,
    );

    return parse(parseResponseData(response.data));
  }
}
