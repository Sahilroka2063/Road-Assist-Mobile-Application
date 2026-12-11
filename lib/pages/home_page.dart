import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  Widget serviceCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),

        border: Border(
          left: BorderSide(
            color: color,
            width: 4,
          ),
        ),
      ),

      child: ListTile(
        contentPadding: const EdgeInsets.all(12),

        leading: Icon(
          icon,
          color: color,
          size: 35,
        ),

        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: Colors.black54,
          ),
        ),

        trailing: CircleAvatar(
          backgroundColor: color,

          child: const Icon(
            Icons.phone,
            color: Colors.white,
          ),
        ),

        onTap: () {
          showMessage(
            context,
            '$title coming soon',
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5F5),

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFFF7F5F5),

        title: const Text(
          'Road Assist',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_outlined,
              color: Colors.red,
            ),

            onPressed: () {
              showMessage(
                context,
                'No notifications',
              );
            },
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,

          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Color(0xFFE53935),
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Image.asset(
                    'assets/images/road_assist_logo.png',
                    height: 70,

                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.car_repair,
                        size: 60,
                        color: Colors.white,
                      );
                    },
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Road Assist',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text('Home'),

              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.history),
              title: const Text('History'),

              onTap: () {
                Navigator.pop(context);
                showMessage(context, 'History coming soon');
              },
            ),

            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Profile'),

              onTap: () {
                Navigator.pop(context);
                showMessage(context, 'Profile coming soon');
              },
            ),

            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Settings'),

              onTap: () {
                Navigator.pop(context);
                showMessage(context, 'Settings coming soon');
              },
            ),

            const Divider(),

            ListTile(
              leading: const Icon(
                Icons.logout,
                color: Colors.red,
              ),

              title: const Text('Logout'),

              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/login',
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),

        child: Column(
          children: [
            Card(
              color: Colors.white,
              elevation: 0,

              child: ListTile(
                leading: const Icon(
                  Icons.location_on_outlined,
                  color: Colors.red,
                  size: 30,
                ),

                title: const Text(
                  'CURRENT LOCATION',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 12,
                  ),
                ),

                subtitle: const Text(
                  'Balkhu',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                trailing: TextButton(
                  onPressed: () {
                    showMessage(
                      context,
                      'Map coming soon',
                    );
                  },

                  child: const Text(
                    'Map >',
                    style: TextStyle(
                      color: Colors.red,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            serviceCard(
              context,
              'Garage Appointment',
              'Request Servicing',
              Icons.garage_outlined,
              Colors.blue,
            ),

            serviceCard(
              context,
              'Emergency Request',
              'Roadside Assistance',
              Icons.build,
              Colors.red,
            ),

            serviceCard(
              context,
              'Towing Service',
              'Rescue emergencies',
              Icons.local_shipping,
              Colors.orange,
            ),

            const SizedBox(height: 30),

            GestureDetector(
              onLongPress: () {
                showMessage(
                  context,
                  'SOS Demo - No emergency request sent',
                );
              },

              child: Container(
                width: 150,
                height: 150,

                decoration: const BoxDecoration(
                  color: Color(0xFFFFCCCC),
                  shape: BoxShape.circle,
                ),

                child: Center(
                  child: Container(
                    width: 120,
                    height: 120,

                    decoration: const BoxDecoration(
                      color: Color(0xFFE53935),
                      shape: BoxShape.circle,
                    ),

                    child: const Center(
                      child: Text(
                        'SOS',
                        style: TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Long press for emergency',
              style: TextStyle(
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          if (index == 1) {
            showMessage(
              context,
              'History coming soon',
            );
          }

          if (index == 2) {
            showMessage(
              context,
              'Profile coming soon',
            );
          }
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
