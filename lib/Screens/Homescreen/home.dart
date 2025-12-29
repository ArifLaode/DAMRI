import 'package:damri/Screens/Homescreen/Sections/jadwal.dart';
import 'package:damri/Screens/Homescreen/Sections/scanhead.dart';
import 'package:damri/widget/container_section.dart';
import 'package:damri/widget/tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:damri/widget/app_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        title: Text("DAMRI"),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/images/icon.png'),
        ),
      ),
      body: ListView(
        children: const [
          Scanhead(),
          SizedBox(height: 24),

          ContainerSection(
              title: 'Jadwal Anda',
              child: JadwalSection()
          ),
        ],
      ),
      bottomNavigationBar: CustomTab(),
    );
  }
}
