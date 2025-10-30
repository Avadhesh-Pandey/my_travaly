import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_travaly/core/di/injection_getit.dart';
import 'package:my_travaly/features/presentation/bloc/auth_cubit/auth_cubit.dart';
import 'package:my_travaly/features/presentation/bloc/get_hotels_list_bloc/hotels_bloc.dart';
import 'package:my_travaly/features/presentation/pages/home/subpages/home_subpage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [
      BlocProvider(
        create: (context) => sl<GetHotelsListBloc>(),
      ),
      BlocProvider(
        create: (context) => sl<AuthCubit>(),
      )
    ], child: const HomeSubPage());
  }
}
