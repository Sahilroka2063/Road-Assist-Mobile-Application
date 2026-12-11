import 'package:material_ui/material_ui.dart';
import '../widgets/app_primary_button_widget.dart';
import '../widgets/app_text_field_widget.dart';
import '../widgets/form_validators.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool agree = false;

  void register() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (!agree) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please accept the terms and conditions',
          ),
        ),
      );
      return;
    }

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registration form completed'),
      ),
    );
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F6),

      appBar: AppBar(
        title: const Text('Create Account'),
        backgroundColor: const Color(0xFFF8F6F6),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                'Join the emergency response network to get help faster when it matters most.',
                style: TextStyle(
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Personal Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 20),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Expanded(
                    child: AppTextFieldWidget(
                      label: 'First Name',
                      hint: 'John',
                      controller: firstNameController,
                      validator: FormValidators.requiredField,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: AppTextFieldWidget(
                      label: 'Last Name',
                      hint: 'Doe',
                      controller: lastNameController,
                      validator: FormValidators.requiredField,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              AppTextFieldWidget(
                label: 'Email Address',
                hint: 'john.doe@example.com',
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                validator: FormValidators.email,
              ),

              const SizedBox(height: 20),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Container(
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: const Text('+977'),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: AppTextFieldWidget(
                      label: 'Phone Number',
                      hint: '98XXXXXXXX',
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      validator: FormValidators.phone,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Text(
                'Security',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 20),

              AppTextFieldWidget(
                label: 'Password',
                hint: 'Enter password',
                controller: passwordController,
                obscureText: true,
                icon: Icons.lock_outline,
                validator: FormValidators.password,
              ),

              const SizedBox(height: 20),

              AppTextFieldWidget(
                label: 'Confirm Password',
                hint: 'Confirm password',
                controller: confirmPasswordController,
                obscureText: true,
                icon: Icons.lock_outline,

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Confirm your password';
                  }

                  if (value != passwordController.text) {
                    return 'Passwords do not match';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity:
                    ListTileControlAffinity.leading,
                activeColor: Colors.red,
                value: agree,

                title: const Text(
                  'I agree to the Terms of Service and Privacy Policy.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black,
                  ),
                ),

                onChanged: (value) {
                  setState(() {
                    agree = value ?? false;
                  });
                },
              ),

              const SizedBox(height: 20),

              AppPrimaryButtonWidget(
                text: 'Register',
                onPressed: register,
              ),

              const SizedBox(height: 15),

              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment:
                      WrapCrossAlignment.center,

                  children: [
                    const Text('Already have an account?'),

                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      child: const Text(
                        'Log In',
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}