import 'package:finalproject/utilities/Network_Manager/network_manager.dart';
import 'package:get/instance_manager.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put(NetworkManager());
  }
}
