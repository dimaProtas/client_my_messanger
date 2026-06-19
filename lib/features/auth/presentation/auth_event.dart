import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class AuthCheckEvent extends AuthEvent {}

class LoginRequested extends AuthEvent {
  final String phone;
  final String password;
  const LoginRequested(this.phone, this.password);

  @override
  List<Object?> get props => [phone, password];
}

class RegisterRequested extends AuthEvent {
  final String phone;
  final String password;
  final String username;
  const RegisterRequested(this.phone, this.password, this.username);

  @override
  List<Object?> get props => [phone, password, username];
}

class LogoutRequested extends AuthEvent {}
