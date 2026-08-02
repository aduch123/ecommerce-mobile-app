import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/user_repository.dart';
import '../../../core/models/user_profile.dart';
import '../../../core/utils/jwt_decoder.dart';
import '../../auth/providers/auth_provider.dart';

final userRepositoryProvider = Provider((ref) => UserRepository());

final userProfileProvider = FutureProvider<UserProfile>((ref) async {
  final authState = ref.watch(authProvider);
  final token = authState.token;
  if (token == null) throw Exception('Not logged in');

  final payload = JwtDecoder.decodePayload(token);
  final userId = payload['sub'] as int;

  return ref.read(userRepositoryProvider).getUser(userId);
});