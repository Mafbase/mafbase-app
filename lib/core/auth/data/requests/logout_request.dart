import 'package:seating_generator_web/core/network/public_request.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';

class LogoutRequest extends PublicRequest<void> {
  const LogoutRequest(LogoutEvent event)
      : super('/api/logout', event, timeout: const Duration(seconds: 5), repeatable: true);

  @override
  void parse(List<int> bytes) {}
}
