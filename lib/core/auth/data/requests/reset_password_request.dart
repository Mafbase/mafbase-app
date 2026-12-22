import 'package:seating_generator_web/core/network/public_request.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';

class ResetPasswordRequest extends PublicRequest<ResetPasswordEventOut> {
  const ResetPasswordRequest(ResetPasswordEvent event) : super('/api/resetPassword', event);

  @override
  ResetPasswordEventOut parse(List<int> bytes) {
    return ResetPasswordEventOut.fromBuffer(bytes);
  }
}
