import 'package:get/get.dart';

class HomeController extends GetxController {
  var counter = 0.obs; // Make the variable observable with .obs

  void increment() {
    counter.value++;
  }
}
