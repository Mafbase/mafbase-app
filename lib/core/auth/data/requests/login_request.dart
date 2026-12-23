import 'package:seating_generator_web/core/network/public_request.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';

class LoginRequest extends PublicRequest<LoginEventOut> {
  const LoginRequest(LoginEvent event, {super.timeout}) : super('/api/login', event);

  @override
  LoginEventOut parse(List<int> bytes) {
    return LoginEventOut.fromBuffer(bytes);
  }
}
