import 'package:flutter/material.dart';
import 'package:m2h/widgets/model_container.dart';
import 'package:m2h/widgets/profile_area_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 3, 0, 51),
        body: ListView(
          padding: EdgeInsets.all(10),
          children: [
            ProfileAreaWidget(),
            Divider(color: Colors.grey, height: 20),
            const SizedBox(height: 20),
            Text(
              'Financial',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            ModelContainer(
              icon: Icon(Icons.money, color: Colors.white),
              name: 'check chitty balace',
              top: true,
              bottom: false,
            ),
            ModelContainer(
              icon: Icon(Icons.insert_page_break_sharp, color: Colors.white),
              name: 'edit contribution amount',
              top: false,
              bottom: false,
            ),
            ModelContainer(
              icon: Icon(Icons.money, color: Colors.white),
              name: 'manage subsribtion',
              top: false,
              bottom: true,
            ),
            const SizedBox(height: 20),
            Text(
              'Extras',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            ModelContainer(
              icon: Icon(Icons.mouse, color: Colors.white),
              name: 'Lucky draw',
              top: true,
              bottom: false,
            ),
            ModelContainer(
              icon: Icon(Icons.language, color: Colors.white),
              name: 'app language',
              top: false,
              bottom: true,
            ),
            const SizedBox(height: 20),
            Divider(color: Colors.grey, height: 20),
            ModelContainer(
              icon: Icon(Icons.login_outlined, color: Colors.white),
              name: 'log out',
              top: true,
              bottom: true,
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,
          backgroundColor: Colors.black,
          selectedItemColor: Colors.yellow,
          unselectedLabelStyle: TextStyle(color: Colors.grey),
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, size: 40),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.window, size: 40, color: Colors.grey),
              label: 'More',
            ),
          ],
        ),
      ),
    );
  }
}
