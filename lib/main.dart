import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Import get
import 'controllers/home_controller.dart'; // Import your controller

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // Use GetMaterialApp
      title: 'GetX App',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  // Register your controller
  final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GetX Counter App')),
      body: Center(
        child: Obx(
          () => Text(
            // Wrap the Text widget with Obx
            'You Clicked: ${homeController.counter.value} Times',
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: homeController.increment, // Call the controller's method
        child: const Icon(Icons.add),
      ),
    );
  }
}
