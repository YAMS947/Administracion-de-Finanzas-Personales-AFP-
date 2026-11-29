import 'session_service.dart';

class DummySessionService implements SessionService {

  @override
  Future<bool> hasSession() async {
    return false;
  }

  @override
  Future<String?> getUsername() async {
    return null;
  }

  @override
  Future<int?> getUserId() async {
    return null;
  }
}
