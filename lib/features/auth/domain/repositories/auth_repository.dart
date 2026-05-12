import 'package:dartz/dartz.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/auth/domain/entities/user.dart';

abstract class AuthRepository {
  // Email Authentication
  Future<Either<ApiException, User>> loginWithEmail({
    required String email,
    required String password,
  });

  Future<Either<ApiException, User>> registerWithEmail({
    required String email,
    required String password,
    required String fullName,
    required String role,
  });

  // Phone Authentication
  Future<Either<ApiException, String>> sendPhoneOTP({
    required String phone,
  });

  Future<Either<ApiException, User>> verifyPhoneOTP({
    required String phone,
    required String otp,
    required String fullName,
    required String role,
  });

  // OTP Verification
  Future<Either<ApiException, bool>> verifyEmailOTP({
    required String email,
    required String otp,
  });

  Future<Either<ApiException, String>> resendEmailOTP({
    required String email,
  });

  // Session Management
  Future<Either<ApiException, User>> getCurrentUser();

  Future<Either<ApiException, void>> logout();

  Future<Either<ApiException, void>> refreshToken();

  // Password Management
  Future<Either<ApiException, void>> forgotPassword({
    required String email,
  });

  Future<Either<ApiException, void>> resetPassword({
    required String token,
    required String newPassword,
  });

  Future<Either<ApiException, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  // Social Authentication (Future)
  // Future<Either<ApiException, User>> loginWithGoogle();
  // Future<Either<ApiException, User>> loginWithApple();
}
