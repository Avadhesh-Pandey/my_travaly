import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_travaly/features/presentation/bloc/auth_cubit/auth_cubit.dart';
import 'package:my_travaly/features/presentation/bloc/auth_cubit/auth_state.dart';
import 'package:my_travaly/features/presentation/pages/home/home_main_page.dart';
import 'package:my_travaly/features/presentation/utility/SnackbarUtility.dart';

class SignInSubPage extends StatefulWidget {
  const SignInSubPage({super.key});

  @override
  State<SignInSubPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInSubPage> {

  @override
  void initState() {
    BlocProvider.of<AuthCubit>(context).getAuthUser();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/tower.jpg'),
                fit: BoxFit.cover,
                filterQuality: FilterQuality.low,
              ),

              color: Colors.yellowAccent,
            ),
          ),
          Container(color: Colors.black38),
          Padding(
            padding: EdgeInsetsGeometry.only(bottom: 180.h, right: 16.w, left: 16.w),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // _buildBody(),
                  Text('Find An Epic Stay With Us!', style: TextStyle(color: Colors.white, fontSize: 24)),
                  SizedBox(height: 16),
                  Text(
                    'Hotels, Resorts, Holiday Homes, Villas, Co-living And More At Best Price',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: BlocListener(
        bloc: BlocProvider.of<AuthCubit>(context),
        listener: (context, state){
          if(state is AuthError){
            SnackbarUtility.showSnackbar(
              context, state.errorMessage,
            );
          }
          else if(state is AuthSuccess)
            {
              debugPrint("Success: ${state.user.toString()}");
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (BuildContext context) {
                    return const HomePage();
                  },
                ),
              );
            });
            }
        }, child: Padding(
        padding: const EdgeInsets.only(bottom: 64),
        child: SizedBox(
          height: 40.h,
          width: 0.7.sw,
          child: ElevatedButton(
            onPressed: () async {
              BlocProvider.of<AuthCubit>(context).login();
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/google.png', width: 24, height: 24),
                SizedBox(width: 12),
                Text("Continue with Google"),
              ],
            ),
          ),
        ),
      ),),
    );
  }
}
