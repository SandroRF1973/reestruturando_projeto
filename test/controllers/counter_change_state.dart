import 'package:reestruturando_projeto/controllers/change_state.dart';

class CounterChangeState extends ChangeState {
  int counter = 0;

  void increment() {
    counter++;
    notifyCallback();
  }
}
