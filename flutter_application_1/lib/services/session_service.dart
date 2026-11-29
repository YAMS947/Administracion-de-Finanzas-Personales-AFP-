abstract class SessionService {
  Future<bool> hasSession();

  Future<String?> getUsername();

  Future<int?> getUserId();
}
