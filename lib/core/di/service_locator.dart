import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/wallet/data/datasources/wallet_local_datasource.dart';
import '../../features/wallet/data/repositories/wallet_repository_impl.dart';
import '../../features/wallet/domain/repositories/wallet_repository.dart';
import '../../features/wallet/domain/usecases/get_balance_usecase.dart';
import '../../features/wallet/domain/usecases/recharge_wallet_usecase.dart';
import '../../features/wallet/presentation/bloc/wallet_bloc.dart';
import '../../features/bills/data/datasources/bills_local_datasource.dart';
import '../../features/bills/data/repositories/bills_repository_impl.dart';
import '../../features/bills/domain/repositories/bills_repository.dart';
import '../../features/bills/domain/usecases/search_bills_usecase.dart';
import '../../features/bills/domain/usecases/pay_bill_usecase.dart';
import '../../features/bills/presentation/bloc/bills_bloc.dart';
import '../../features/topup/data/datasources/topup_local_datasource.dart';
import '../../features/topup/data/repositories/topup_repository_impl.dart';
import '../../features/topup/domain/repositories/topup_repository.dart';
import '../../features/topup/domain/usecases/get_offers_usecase.dart';
import '../../features/topup/domain/usecases/recharge_phone_usecase.dart';
import '../../features/topup/presentation/bloc/topup_bloc.dart';
import '../../features/rental/data/datasources/rental_local_datasource.dart';
import '../../features/rental/data/repositories/rental_repository_impl.dart';
import '../../features/rental/domain/repositories/rental_repository.dart';
import '../../features/rental/domain/usecases/get_vehicles_usecase.dart';
import '../../features/rental/domain/usecases/rent_vehicle_usecase.dart';
import '../../features/rental/presentation/bloc/rental_bloc.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton(() => sharedPreferences);
  
  // Data sources
  getIt.registerLazySingleton(() => AuthLocalDataSource(getIt()));
  getIt.registerLazySingleton(() => WalletLocalDataSource(getIt()));
  getIt.registerLazySingleton(() => BillsLocalDataSource());
  getIt.registerLazySingleton(() => TopUpLocalDataSource());
  getIt.registerLazySingleton(() => RentalLocalDataSource());
  
  // Repositories
  getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(getIt()));
  getIt.registerLazySingleton<WalletRepository>(() => WalletRepositoryImpl(getIt()));
  getIt.registerLazySingleton<BillsRepository>(() => BillsRepositoryImpl(getIt()));
  getIt.registerLazySingleton<TopUpRepository>(() => TopUpRepositoryImpl(getIt()));
  getIt.registerLazySingleton<RentalRepository>(() => RentalRepositoryImpl(getIt()));
  
  // Use cases
  getIt.registerLazySingleton(() => LoginUseCase(getIt()));
  getIt.registerLazySingleton(() => GetBalanceUseCase(getIt()));
  getIt.registerLazySingleton(() => RechargeWalletUseCase(getIt()));
  getIt.registerLazySingleton(() => SearchBillsUseCase(getIt()));
  getIt.registerLazySingleton(() => PayBillUseCase(getIt()));
  getIt.registerLazySingleton(() => GetOffersUseCase(getIt()));
  getIt.registerLazySingleton(() => RechargePhoneUseCase(getIt()));
  getIt.registerLazySingleton(() => GetVehiclesUseCase(getIt()));
  getIt.registerLazySingleton(() => RentVehicleUseCase(getIt()));
  
  // Blocs
  getIt.registerFactory(() => AuthBloc(getIt()));
  getIt.registerFactory(() => WalletBloc(getIt(), getIt()));
  getIt.registerFactory(() => BillsBloc(getIt(), getIt()));
  getIt.registerFactory(() => TopUpBloc(getIt(), getIt()));
  getIt.registerFactory(() => RentalBloc(getIt(), getIt()));
}
