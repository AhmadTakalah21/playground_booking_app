import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:playground_booking_app/features/auth/service/auth_service.dart';

part 'states/auth_state.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.authService) : super(AuthInitial());
  final AuthService authService;
}
