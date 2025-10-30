import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_travaly/core/di/injection_getit.dart';
import 'package:my_travaly/features/presentation/bloc/auth_cubit/auth_cubit.dart';
import 'package:my_travaly/features/presentation/pages/signin/subpages/signin_subpage.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AuthCubit>(),
      child: SignInSubPage(),
    );
  }
}
