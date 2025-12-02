part of "auth_service.dart";

@Injectable(as: AuthService)
class AuthServiceImp implements AuthService {
  final dio = DioClient();
}
