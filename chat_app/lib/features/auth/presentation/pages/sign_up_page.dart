import 'package:chat_app/core/constants/app_colors.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:chat_app/features/auth/presentation/pages/sign_in_page.dart';
import 'package:chat_app/features/auth/presentation/widgets/ecom_component.dart';
import 'package:chat_app/features/auth/presentation/widgets/text_field_comp.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool checkAgreement = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is UserLoggedInState) {
            // Navigate to home page or show success message
            Navigator.of(context).pushReplacementNamed('/login');
          } else if (state is ErrorState) {
            // Show error message
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(8),
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8.0,
                children: [
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: AppColors.blueButtonColor,
                          size: 20,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      EcomComponent(size: 80),
                    ],
                  ),
                  const Text(
                    'Create Your Account',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                  ),
                  SizedBox(height: 8),
                  const Text('Name'),
                  TextFieldComp(
                    controller: nameController,
                    hintText: 'ex: jon smith',
                  ),
                  const Text('Email'),
                  TextFieldComp(
                    controller: emailController,
                    hintText: 'ex: john.smith@gmail.com',
                    type: TextInputType.emailAddress,
                  ),
                  const Text('Password'),
                  TextFieldComp(
                    controller: passwordController,
                    hintText: '*********',
                    obscureText: true,
                  ),
                  const Text('Confirm Password'),
                  TextFieldComp(
                    controller: confirmPasswordController,
                    hintText: '********',
                    obscureText: true,
                  ),
                  Row(
                    children: [
                      Checkbox(
                        value: checkAgreement,
                        onChanged: (value) {
                          setState(() {
                            checkAgreement = value!;
                          });
                        },
                        side: BorderSide(color: AppColors.blueButtonColor),
                        // checkColor: AppColors.blueButtonColor,
                        activeColor: AppColors.blueButtonColor,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'I Understood the ',
                          style: TextStyle(color: Colors.black54),
                          children: [
                            TextSpan(
                              text: 'terms & policy',
                              style: TextStyle(
                                color: AppColors.blueButtonColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (!checkAgreement) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('please check an agreement', style: TextStyle(color: Colors.red),),
                            ),
                          );
                        }
                        if (nameController.text.isEmpty ||
                            emailController.text.isEmpty ||
                            passwordController.text.isEmpty ||
                            confirmPasswordController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please fill all fields', style: TextStyle(color: Colors.red),),
                            ),
                          );
                          return;
                        }
                        if (passwordController.text !=
                            confirmPasswordController.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Passwords do not match', style: TextStyle(color: Colors.red),),
                            ),
                          );
                          return;
                        }
                        context.read<AuthBloc>().add(
                          RegisterUser(
                            name: nameController.text,
                            email: emailController.text,
                            password: passwordController.text,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: state is LoadingState ? AppColors.greyShade: AppColors.blueButtonColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                      ),
                      child: state is LoadingState ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(),
                      ) : const Text('SIGN UP'),
                    ),
                  ),
                  const SizedBox(height: 130),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: 'Have an account? ',
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 24,
                        ),
                        children: [
                          TextSpan(
                            text: 'SIGN IN',
                            style: TextStyle(
                              color: AppColors.blueButtonColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => SignInPage(),
                                  ),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
