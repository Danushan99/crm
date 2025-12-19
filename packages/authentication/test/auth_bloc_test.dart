import 'package:authentication/authentication.dart';
import 'package:authentication/src/models/user.dart';
import 'package:authentication/src/models/tokens.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late AuthBloc authBloc;
  late MockAuthRepository mockAuthRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    authBloc = AuthBloc(authRepository: mockAuthRepository);
  });

  tearDown(() {
    authBloc.close();
  });

  group('AuthBloc', () {
    const email = 'test@example.com';
    const password = 'password';
    final user = User(
      id: '1',
      firstName: 'Test',
      lastName: 'User',
      email: email,
      role: 'user',
      isActive: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    final tokens = Tokens(
      accessToken: 'access',
      refreshToken: 'refresh',
      expiresIn: '3600',
    );
    final loginResponseSuccess = LoginResponse(
      success: true,
      message: 'Success',
      data: LoginData(user: user, tokens: tokens),
    );
    final loginResponseFailure = LoginResponse(
      success: false,
      message: 'Invalid credentials',
    );

    test('initial state is correct', () {
      expect(authBloc.state, const AuthState(status: AuthStatus.initial));
    });

    blocTest<AuthBloc, AuthState>(
      'emits [loading, authenticated] when login is successful',
      setUp: () {
        when(() => mockAuthRepository.login(email: email, password: password))
            .thenAnswer((_) async => loginResponseSuccess);
      },
      build: () => authBloc,
      act: (bloc) => bloc.add(const LoginSubmitted(email: email, password: password)),
      expect: () => [
        const AuthState(status: AuthStatus.loading),
        AuthState(
          status: AuthStatus.authenticated,
          user: user,
          tokens: tokens,
        ),
      ],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [loading, error] when login fails',
      setUp: () {
        when(() => mockAuthRepository.login(email: email, password: password))
            .thenAnswer((_) async => loginResponseFailure);
      },
      build: () => authBloc,
      act: (bloc) => bloc.add(const LoginSubmitted(email: email, password: password)),
      expect: () => [
        const AuthState(status: AuthStatus.loading),
        const AuthState(
          status: AuthStatus.error,
          errorMessage: 'Invalid credentials',
        ),
      ],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [unauthenticated] when logout is requested',
      build: () => authBloc,
      act: (bloc) => bloc.add(LogoutRequested()),
      expect: () => [
        const AuthState(status: AuthStatus.unauthenticated),
      ],
    );
  });
}
