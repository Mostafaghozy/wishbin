import 'package:wishbin/features/auth/data/datasources/auth_remote_datasource.dart';
import '../network/dio_client.dart';
import '../network/api_service.dart';
import '../storage/token_storage.dart';
import '../../features/auth/data/repositories/auth_repo.dart';

class ServiceLocator {
  ServiceLocator._();

  static final TokenStorage tokenStorage = TokenStorage();

  static final DioClient dioClient = DioClient(tokenStorage);

  static final ApiService apiService = ApiService(dioClient.dio);

  static final AuthRemoteDataSource authRemoteDataSource = AuthRemoteDataSource(
    apiService,
  );

  static final AuthRepo authRepo = AuthRepo(
    remoteDataSource: authRemoteDataSource,
    tokenStorage: tokenStorage,
  );
}
