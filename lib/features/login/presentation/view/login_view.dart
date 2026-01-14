import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskmen/app/widgets/custom_dialog_widget.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';
import 'package:taskmen/app/widgets/custom_textfield.dart';
import 'package:taskmen/app/widgets/primary_button.dart';
import 'package:taskmen/features/bottom_navigation/presentation/view/bottom_nav_view.dart';
import 'package:taskmen/features/login/domain/usecase/login_usecase.dart';
import 'package:taskmen/features/login/presentation/bloc/login_cubit/login_cubit.dart';
import 'package:taskmen/injection_container.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LoginCubit>(),
      child: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _keyForm = GlobalKey<FormState>();
  final TextEditingController _usernameC = TextEditingController();
  final TextEditingController _passwordC = TextEditingController();
  bool isObscure = true;

  @override
  void dispose() {
    _passwordC.dispose();
    _usernameC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Form(
          key: _keyForm,
          child: ListView(
            children: [
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.25,
              ),
              const Center(
                child: CustomTextWidget(
                  text: 'T A S K M E N',
                  size: 32,
                  weight: FontWeight.w800,
                ),
              ),
              SizedBox(
                height: 64.h,
              ),
              CustomTextField(
                hintText: 'Username',
                controller: _usernameC,
                validator: (val) => val!.isEmpty ? 'Tidak boleh kosong' : null,
              ),
              SizedBox(
                height: 24.h,
              ),
              CustomTextField(
                controller: _passwordC,
                hintText: 'Password',
                obscureText: isObscure,
                validator: (val) => val!.isEmpty ? 'Tidak boleh kosong' : null,
                suffixIcon: GestureDetector(
                    onTap: () {
                      setState(() {
                        isObscure = !isObscure;
                      });
                    },
                    child: Icon(
                        isObscure ? Icons.visibility : Icons.visibility_off)),
              ),
              SizedBox(
                height: 40.h,
              ),
              loginConsumer()
            ],
          ),
        ),
      ),
    );
  }

  Widget loginConsumer() {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        switch (state) {
          case LoginSuccess():
            Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const BottomNavPage()),
                (route) => false);
          case LoginFailed():
            showDialog(
                context: context,
                builder: (_) => ErrorDialog(message: state.error.message));
          default:
            LoginInitial();
        }
      },
      builder: (context, state) {
        return PrimaryButton(
          isLoading: state is LoginLoading,
          onPressed: () {
            FocusManager.instance.primaryFocus?.unfocus();
            if (_keyForm.currentState!.validate()) {
              context.read<LoginCubit>().login(
                  params: LoginParams(
                      username: _usernameC.text, password: _passwordC.text));
            }
          },
          title: 'Login',
        );
      },
    );
  }
}
