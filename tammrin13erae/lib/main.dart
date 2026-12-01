
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashPage(),
    );
  }
}

// Splash Screen
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomePage(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          'assets/logo.png',
          width: 200,
          height: 200,
        ),
      ),
    );
  }
}

// Home Page
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('صفحه اصلی'),
        centerTitle: true,
        backgroundColor: Colors.pink.shade100,
      ),

      body: Center(
        child: ElevatedButton(
          onPressed: () {
            try {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const InfoPage(),
                ),
              );
            } catch (e) {
              print('Error: $e');
            }
          },

          child: const Text('نمایش اطلاعات من'),
        ),
      ),
    );
  }
}

// Information Page
class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    try {
      return Scaffold(
        appBar: AppBar(
          title: const Text('اطلاعات دانشجو'),
          centerTitle: true,
          backgroundColor: Colors.pink.shade100,
        ),

        body: Center(
          child: Card(
            margin: const EdgeInsets.all(25),
            child: Padding(
              padding: const EdgeInsets.all(25),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,

                children: const [

                  Text(
                    'نام: مینا',
                    style: TextStyle(fontSize: 18),
                  ),

                  SizedBox(height: 15),

                  Text(
                    'نام خانوادگی: علی اکبری',
                    style: TextStyle(fontSize: 18),
                  ),

                  SizedBox(height: 15),

                  Text(
                    'شماره دانشجویی: 404058397',
                    style: TextStyle(fontSize: 18),
                  ),

                  SizedBox(height: 15),

                  Text(
                    'رشته: مهندسی نرم افزار',
                    style: TextStyle(fontSize: 18),
                  ),

                ],
              ),
            ),
          ),
        ),
      );
    } catch (e) {
      print('Error: $e');

      return const Scaffold(
        body: Center(
          child: Text('خطا در نمایش اطلاعات'),
        ),
      );
    }
  }
}
