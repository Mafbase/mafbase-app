import 'package:seating_generator_web/core/network/public_request.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';

/// Повтор безопасен: сервер ещё минуту принимает уже использованный refresh-токен.
class RefreshTokenRequest extends PublicRequest<RefreshTokenEventOut> {
  const RefreshTokenRequest(RefreshTokenEvent event)
      : super('/api/refreshToken', event, timeout: const Duration(seconds: 10), repeatable: true);

  @override
  RefreshTokenEventOut parse(List<int> bytes) {
    return RefreshTokenEventOut.fromBuffer(bytes);
  }
}
