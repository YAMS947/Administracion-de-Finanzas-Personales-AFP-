import 'session_service.dart';

import '../repositories/session_repository.dart';
import '../repositories/user_repository.dart';

class DatabaseSessionService implements SessionService {
  final SessionRepository _sessionRepository = SessionRepository();
  final UserRepository _userRepository = UserRepository();

  @override
  Future<bool> hasSession() async {
    final userId = await _sessionRepository.getCurrentUserId();

    if (userId == null) {
      return false;
    }

    final user = await _userRepository.findById(userId);

    if (user == null) {
      await _sessionRepository.logout();
      return false;
    }

    return true;
  }

  @override
  Future<int?> getUserId() async {
    return await _sessionRepository.getCurrentUserId();
  }

  @override
  Future<String?> getUsername() async {
    final userId = await _sessionRepository.getCurrentUserId();

    if (userId == null) {
      return null;
    }

    final user = await _userRepository.findById(userId);

    return user?.username;
  }

  Future<void> logout() async {
    await _sessionRepository.logout();
  }
}