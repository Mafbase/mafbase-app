import 'package:seating_generator_web/core/network/public_request.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';

class ForgotPasswordRequest extends PublicRequest<ForgotPasswordEventOut> {
  const ForgotPasswordRequest(ForgotPasswordEvent event) : super('/api/forgotPassword', event);

  @override
  ForgotPasswordEventOut parse(List<int> bytes) {
    return ForgotPasswordEventOut.fromBuffer(bytes);
  }
}
