import 'package:material_ui/material_ui.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() =>
      _SplashScreenPageState();
}

class _SplashScreenPageState
    extends State<SplashScreenPage> {

  @override
  void initState() {
    super.initState();

    // Display splash screen for 3 seconds.
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      // Navigate to the onboarding page.
      Navigator.pushReplacementNamed(
        context,
        '/onboarding',
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox.expand(
        child: Image.asset(
          'assets/images/splash_screen.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}