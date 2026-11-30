import '../repositories/user_repository.dart';
import '../repositories/session_repository.dart';

import '../repositories/configuration_repository.dart';

class AuthService {

  final UserRepository
      _userRepository =
      UserRepository();

  final SessionRepository
      _sessionRepository =
      SessionRepository();

  Future<String?>
      register({

    required String username,

    required String password,

  }) async {

    final existingUser =
        await _userRepository
            .findByUsername(
      username,
    );

    if (existingUser != null) {

      return
          'El usuario ya existe';

    }

    final userId =
        await _userRepository
            .createUser(
      username:
          username,

      passwordHash:
          password,
    );

    await _createDefaultConfiguration(
      userId,
    );

    await _sessionRepository
        .createSession(
      userId,
    );

    return null;
  }

  Future<String?>
      login({

    required String username,

    required String password,

  }) async {

    final user =
        await _userRepository
            .findByUsername(
      username,
    );

    if (user == null) {

      return
          'Usuario no encontrado';

    }

    if (user.passwordHash !=
        password) {

      return
          'Contraseña incorrecta';

    }

    await _sessionRepository
        .createSession(
      user.id,
    );

    return null;
  }

  final ConfigurationRepository
      _configurationRepository =
      ConfigurationRepository();
      
  Future<void>
      _createDefaultConfiguration(
    int userId,
  ) async {

    await _configurationRepository
        .createDefaultConfiguration(
      userId,
    );
  }

  Future<void>
      logout() async {

    await _sessionRepository
        .logout();
  }
}