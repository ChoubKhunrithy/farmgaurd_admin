import 'package:get/get.dart';

import 'data_sources_controller.dart';

class DataSourcesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DataSourcesController>(() => DataSourcesController());
  }
}
