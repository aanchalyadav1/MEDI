import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/auth/domain/repositories/auth_repository.dart';

class VerifyOtpUseCase {

  VerifyOtpUseCase(this.repository);
  final AuthRepository repository;

  Future<Either<ApiException, bool>> callEmail({
    required String email,
    required String otp,
  }) {
    return repository.verifyEmailOTP(
      email: email,
      otp: otp,
    );
  }

  Future<Either<ApiException, String>> sendPhoneOTP({
    required String phone,
  }) {
    return repository.sendPhoneOTP(phone: phone);
  }

  Future<Either<ApiException, void>> resendEmailOTP({
    required String email,
  }) {
    return repository.resendEmailOTP(email: email);
  }
}
