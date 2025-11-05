import 'package:flutter/material.dart';

void main() => runApp(MyProfileApp());

class MyProfileApp extends StatelessWidget {
  const MyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      theme: ThemeData(primarySwatch: Colors.teal, fontFamily: 'Roboto'),
      debugShowCheckedModeBanner: false,
      home: WelcomeScreen(),
    );
  }
}

// ────────────────────────────────
// 🖥 Screen 1: Welcome Screen
// ────────────────────────────────
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 6, 170, 28), Color.fromARGB(255, 134, 245, 167)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Welcome to My Profile",
                style: TextStyle(
                  fontSize: 26,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 50),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfileScreen()),
                  );
                },
                child: const Text("View Profile"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ────────────────────────────────
// Screen 2: Profile Screen
// ────────────────────────────────
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile'), centerTitle: true),
      // img : lib\assets\profile.png
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AboutMeScreen()),
          );
        },
        child: const Icon(Icons.info_outline),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage(
                'assets/profile.png',
              ), // Add your image in assets
            ),
            const SizedBox(height: 15),
            const Text(
              'Zahra batool ',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Flutter Developer',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 15),
            const Text(
              'Passionate about creating beautiful and functional Flutter apps. I love coding, learning, and exploring new technologies.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 25),

            // Contact Card
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: const [
                    ListTile(
                      leading: Icon(Icons.email, color: Colors.teal),
                      title: Text('zahra123@gmail.com'),
                    ),
                    ListTile(
                      leading: Icon(Icons.phone, color: Colors.teal),
                      title: Text('0300 1234578'),
                    ),
                    ListTile(
                      leading: Icon(Icons.location_on, color: Colors.teal),
                      title: Text('Gilgit, Pakistan'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Social Icons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.linked_camera), // you can use logos
                  onPressed: () {},
                ),
                IconButton(icon: const Icon(Icons.code), onPressed: () {}),
                IconButton(
                  icon: const Icon(Icons.alternate_email),
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ────────────────────────────────
// 📄 Screen 3: About Me Page
// ────────────────────────────────
class AboutMeScreen extends StatelessWidget {
  const AboutMeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Me'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Education',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          const Text(
            '• BS in Computer Science - Karakoram international University\n• Intermediate in ICS',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 20),

          const Text(
            'Skills',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: const [
              Chip(label: Text('Flutter')),
              Chip(label: Text('Dart')),
              Chip(label: Text('Web development')),
              Chip(label: Text('UI/UX Design')),
              Chip(label: Text('GitHub')),
            ],
          ),
          const SizedBox(height: 20),

          const Text(
            'Hobbies',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          const Text(
            'Reading tech blogs, coding, traveling, and sketching UI ideas.',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
