import 'package:cleanarchi/di_example.dart';
import 'package:get_it/get_it.dart';

final GetIt s1 = GetIt.instance;
void setUpServices() {
  s1.registerSingleton(ButtonInfo("Button Text"));
}
