import 'package:material_ui/material_ui.dart';
import '../widgets/app_primary_button_widget.dart';
import '../widgets/app_text_field_widget.dart';
import '../widgets/form_validators.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    Navigator.pushNamedAndRemoveUntil(
      context,
      '/home',
      (route) => false,
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),

          child: Form(
            key: formKey,

            child: Column(
              children: [
                const SizedBox(height: 25),

                Image.asset(
                  'assets/images/road_assist_logo.png',
                  width: 180,
                  height: 130,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 10),

                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'ROAD ',
                        style: TextStyle(
                          color: Colors.black,
                        ),
                      ),

                      TextSpan(
                        text: 'ASSIST',
                        style: TextStyle(
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),

                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  'Find. Book. Get Help.',
                  style: TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 40),

                AppTextFieldWidget(
                  label: 'Email Address',
                  hint: 'name@example.com',
                  controller: emailController,
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: FormValidators.email,
                ),

                const SizedBox(height: 20),

                AppTextFieldWidget(
                  label: 'Password',
                  hint: 'Enter your password',
                  controller: passwordController,
                  icon: Icons.lock_outline,
                  obscureText: true,
                  validator: FormValidators.password,
                ),

                Align(
                  alignment: Alignment.centerRight,

                  child: TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text('Coming soon'),
                        ),
                      );
                    },

                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                AppPrimaryButtonWidget(
                  text: 'Log In',
                  onPressed: login,
                ),

                const SizedBox(height: 25),

                const Row(
                  children: [
                    Expanded(child: Divider()),

                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15,
                      ),
                      child: Text('OR'),
                    ),

                    Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 20),

                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment:
                      WrapCrossAlignment.center,

                  children: [
                    const Text(
                      "Don't have an account?",
                    ),

                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/signup',
                        );
                      },

                      child: const Text(
                        'Create Account',
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
