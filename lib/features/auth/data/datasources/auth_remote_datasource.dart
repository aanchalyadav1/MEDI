import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> loginWithEmail({
    required String email,
    required String password,
  });

  Future<UserModel> registerWithEmail({
    required String email,
    required String password,
    required String fullName,
    required String role,
  });

  Future<String> sendPhoneOTP({
    required String phone,
  });

  Future<UserModel> verifyPhoneOTP({
    required String phone,
    required String otp,
    required String fullName,
    required String role,
  });

  Future<bool> verifyEmailOTP({
    required String email,
    required String otp,
  });

  Future<String> resendEmailOTP({
    required String email,
  });

  Future<UserModel?> getCurrentUser();

  Future<void> logout();

  Future<void> forgotPassword({
    required String email,
  });

  Future<void> resetPassword({
    required String token,
    required String newPassword,
  });

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {

  AuthRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<UserModel> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw const UnauthorizedException(message: 'Login failed');
      }

      final userData = await _getUserData(response.user!.id);
      return userData;
    } on AuthException catch (e) {
      throw ApiException(message: e.message, statusCode: 401);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<UserModel> registerWithEmail({
    required String email,
    required String password,
    required String fullName,
    required String role,
  }) async {
    try {
      final response = await supabaseClient.auth.signUp(
        email: email,
        password: password,
        data: {
          'full_name': fullName,
          'role': role,
        },
      );

      if (response.user == null) {
        throw const BadRequestException(message: 'Registration failed');
      }

      // Create user record in users table
      await supabaseClient.from('users').insert({
        'id': response.user!.id,
        'email': email,
        'full_name': fullName,
        'role': role,
        'is_verified': false,
        'language': 'en',
        'timezone': 'UTC',
      });

      final userData = await _getUserData(response.user!.id);
      return userData;
    } on AuthException catch (e) {
      throw ApiException(message: e.message, statusCode: 400);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<String> sendPhoneOTP({
    required String phone,
  }) async {
    try {
      // Note: Phone OTP requires Twilio or similar service integration
      // For now, return a mock OTP
      await Future.delayed(const Duration(seconds: 1));
      return '123456';
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<UserModel> verifyPhoneOTP({
    required String phone,
    required String otp,
    required String fullName,
    required String role,
  }) async {
    try {
      // Note: Phone OTP verification requires backend integration
      // For now, create a mock user
      final response = await supabaseClient.auth.signInAnonymously();
      
      if (response.user == null) {
        throw const BadRequestException(message: 'Verification failed');
      }

      // Create user record
      await supabaseClient.from('users').insert({
        'id': response.user!.id,
        'phone': phone,
        'full_name': fullName,
        'role': role,
        'is_verified': true,
        'language': 'en',
        'timezone': 'UTC',
      });

      final userData = await _getUserData(response.user!.id);
      return userData;
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<bool> verifyEmailOTP({
    required String email,
    required String otp,
  }) async {
    try {
      await supabaseClient.auth.verifyOTP(
        email: email,
        token: otp,
        type: OtpType.email,
      );
      return true;
    } on AuthException catch (e) {
      throw ApiException(message: e.message, statusCode: 400);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<String> resendEmailOTP({
    required String email,
  }) async {
    try {
      await supabaseClient.auth.resetPasswordForEmail(email);
      return 'OTP sent successfully';
    } on AuthException catch (e) {
      throw ApiException(message: e.message, statusCode: 400);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final user = supabaseClient.auth.currentUser;
      if (user == null) return null;
      return await _getUserData(user.id);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> logout() async {
    try {
      await supabaseClient.auth.signOut();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> forgotPassword({
    required String email,
  }) async {
    try {
      await supabaseClient.auth.resetPasswordForEmail(email);
    } on AuthException catch (e) {
      throw ApiException(message: e.message, statusCode: 400);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    try {
      await supabaseClient.auth.verifyOTP(
        token: token,
        type: OtpType.recovery,
      );
      await supabaseClient.auth.updateUser(
        UserAttributes(password: newPassword),
      );
    } on AuthException catch (e) {
      throw ApiException(message: e.message, statusCode: 400);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final user = supabaseClient.auth.currentUser;
      if (user == null) {
        throw const UnauthorizedException(message: 'User not authenticated');
      }
      
      // Verify current password by attempting to login
      await supabaseClient.auth.signInWithPassword(
        email: user.email!,
        password: currentPassword,
      );

      await supabaseClient.auth.updateUser(
        UserAttributes(password: newPassword),
      );
    } on AuthException catch (e) {
      throw ApiException(message: e.message, statusCode: 400);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  Future<UserModel> _getUserData(String userId) async {
    final response = await supabaseClient
        .from('users')
        .select()
        .eq('id', userId)
        .single();

    return UserModel.fromJson(response);
  }
}
