import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmen/features/auth/presentation/bloc/auth_cubit/auth_cubit.dart';
import 'package:taskmen/features/bottom_navigation/presentation/view/bottom_nav_view.dart';
import 'package:taskmen/features/login/presentation/view/login_view.dart';
import 'package:taskmen/injection_container.dart';

class AuthWrapperView extends StatelessWidget {
  const AuthWrapperView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AuthCubit>()..credentialCheck(),
      child: const AuthWrapperPage(),
    );
  }
}

class AuthWrapperPage extends StatelessWidget {
  const AuthWrapperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state is Authorized) {
          return const BottomNavView();
        } else {
          return const LoginView();
        }
      },
    );
  }
}
