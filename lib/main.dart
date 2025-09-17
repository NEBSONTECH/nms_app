import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'core/di/service_locator.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/wallet/presentation/bloc/wallet_bloc.dart';
import 'features/bills/presentation/bloc/bills_bloc.dart';
import 'features/topup/presentation/bloc/topup_bloc.dart';
import 'features/rental/presentation/bloc/rental_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  await initializeDateFormatting('fr_FR', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<AuthBloc>()),
        BlocProvider(create: (_) => getIt<WalletBloc>()),
        BlocProvider(create: (_) => getIt<BillsBloc>()),
        BlocProvider(create: (_) => getIt<TopUpBloc>()),
        BlocProvider(create: (_) => getIt<RentalBloc>()),
      ],
      child: MaterialApp.router(
        title: 'NMS Multi-Service',
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
