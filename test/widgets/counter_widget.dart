import 'package:flutter/material.dart';
import 'package:reestruturando_projeto/builders/observable_builder.dart';

import '../controllers/observable_counter.dart';

@visibleForTesting
class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

const incrementButtonKey = 'increment_key';

class _CounterWidgetState extends State<CounterWidget> {
  final _counter = ObservableCounter();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ObservableBuilder(observable: _counter, builder: (context, child) => Text('Valor do counter: ${_counter.count}')),
        ElevatedButton(
          key: const Key(incrementButtonKey),
          onPressed: () {
            _counter.increment();
          },
          child: const Text('Incrementar'),
        ),
      ],
    );
  }
}
