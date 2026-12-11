import 'package:material_ui/material_ui.dart';
import '../widgets/app_primary_button_widget.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() =>
      _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController pageController = PageController();

  int currentPage = 0;

  final List<String> titles = [
    'Book Garage Appointments',
    'Roadside Assistance',
    'Emergency SOS',
  ];

  final List<String> descriptions = [
    'Find nearby garages and book your vehicle servicing easily.',
    'Get help whenever your vehicle breaks down.',
    'Request emergency help and track your mechanic.',
  ];

  final List<IconData> icons = [
    Icons.garage_outlined,
    Icons.car_repair,
    Icons.location_on_outlined,
  ];

  void goToLogin() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  void nextPage() {
    if (currentPage == 2) {
      goToLogin();
    } else {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,

              child: TextButton(
                onPressed: goToLogin,

                child: const Text(
                  'Skip',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: titles.length,

                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },

                itemBuilder: (context, index) {
                  return Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(25),

                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,

                        children: [
                          Container(
                            width: 200,
                            height: 200,

                            decoration: const BoxDecoration(
                              color: Color(0xFFFFE5E5),
                              shape: BoxShape.circle,
                            ),

                            child: Icon(
                              icons[index],
                              size: 100,
                              color: Colors.red,
                            ),
                          ),

                          const SizedBox(height: 40),

                          Text(
                            titles[index],
                            textAlign: TextAlign.center,

                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),

                          const SizedBox(height: 20),

                          Text(
                            descriptions[index],
                            textAlign: TextAlign.center,

                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: List.generate(
                titles.length,
                (index) {
                  return AnimatedContainer(
                    duration: const Duration(
                      milliseconds: 200,
                    ),

                    margin: const EdgeInsets.all(4),
                    width: currentPage == index ? 25 : 10,
                    height: 10,

                    decoration: BoxDecoration(
                      color: currentPage == index
                          ? Colors.red
                          : Colors.grey.shade300,

                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(25),

              child: AppPrimaryButtonWidget(
                text: currentPage == 2
                    ? 'Get Started'
                    : 'Next',

                onPressed: nextPage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}