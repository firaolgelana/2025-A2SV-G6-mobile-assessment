import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:chat_app/features/auth/domain/repositories/user_repository.dart';
import 'package:chat_app/features/auth/domain/entities/user.dart';
import 'package:chat_app/features/auth/domain/usecases/login.dart';

class MockUserRepository extends Mock implements UserRepository {}

void main() {
  late MockUserRepository mockUserRepository;
  late Login loginUsecase;

  setUp(() {
    mockUserRepository = MockUserRepository();
    loginUsecase = Login(mockUserRepository);
  });

  test('should return User on successful login', () async {
    // Arrange
    final user = User(
      email: 'test@example.com',
      password: '1234',
    );
    
    when(
      () => mockUserRepository.loginUser(user),
    ).thenAnswer((_) async => Right(user));

    // Act
    final result = await loginUsecase(user);

    // Assert
    expect(result, Right(user));
    verify(() => mockUserRepository.loginUser(user)).called(1);
    verifyNoMoreInteractions(mockUserRepository);
  });
}
