part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginRequested(this.email, this.password);

  @override
  List<Object> get props => [email, password];
}

class AuthLogoutRequested extends AuthEvent {}

class AuthRegisterRequested extends AuthEvent {
  final String nombre;
  final String email;
  final String password;
  final String rol;

  const AuthRegisterRequested(this.nombre, this.email, this.password, this.rol);

  @override
  List<Object> get props => [nombre, email, password, rol];
}

class AuthCheckStatusRequested extends AuthEvent {}
