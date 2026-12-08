import 'package:app/core/colors.dart';
import 'package:app/cubit/servers/cubit/login_cubit/cubit/Task_state.dart';
import 'package:app/cubit/servers/cubit/login_cubit/cubit/Task_cubit.dart';
import 'package:app/view/MyHomePage.dart';
import 'package:app/widgets/PrimaryButton%20.dart';
import 'package:app/widgets/login_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:app/widgets/LoginInputField.dart';
// import 'package:app/widgets/login_header.dart'; // استورد LoginHeader من ملفها

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => LoginCubit(), child: const _LoginView());
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _validateForm() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const MyHomePage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        final cubit = context.read<LoginCubit>();

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 56, 24, 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const LoginHeader(),
                    const SizedBox(height: 12),
                    Text(
                      "Email",
                      style: const TextStyle(
                        color: Color(0xFF29263D),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    LoginInputField(
                      hint: 'name@example.com',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.email],
                      validator: cubit.validateEmail,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Password",
                      style: const TextStyle(
                        color: Color(0xFF29263D),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    LoginInputField(
                      hint: 'Enter your password',
                      controller: _passwordController,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      obscureText: !state.isPasswordVisible,
                      suffixIcon: Icon(
                        state.isPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: const Color(0xFF77738D),
                        size: 20,
                      ),
                      suffixTooltip: state.isPasswordVisible
                          ? 'Hide password'
                          : 'Show password',
                      onSuffixPressed: cubit.togglePasswordVisibility,
                      validator: cubit.validatePassword,
                    ),
                    const SizedBox(height: 30),
                    PrimaryButton(label: 'Log In', onPressed: _validateForm),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
