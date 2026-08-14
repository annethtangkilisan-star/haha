import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const SlotApp());
}

class SlotApp extends StatelessWidget {
  const SlotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SlotPage(),
    );
  }
}

class SlotPage extends StatefulWidget {
  const SlotPage({super.key});

  @override
  State<SlotPage> createState() => _SlotPageState();
}

class _SlotPageState extends State<SlotPage> {
  final Random random = Random();
  final List<String> symbols = ['🫈', '🧌', '🦸', '💎', '7'];

  String reel1 = '🫈';
  String reel2 = '🧌';
  String reel3 = '🦸';

  int balance = 1000;
  int bet = 10;
  String result = 'Tekan SPIN';

  void spin() {
    if (balance < bet) {
      setState(() {
        result = 'Saldo tidak cukup';
      });
      return;
    }

    setState(() {
      balance -= bet;

      reel1 = symbols[random.nextInt(symbols.length)];
      reel2 = symbols[random.nextInt(symbols.length)];
      reel3 = symbols[random.nextInt(symbols.length)];

      if (reel1 == reel2 && reel2 == reel3) {
        balance += bet * 10;
        result = 'JACKPOT! +\${bet * 10}';
      } else if (reel1 == reel2 || reel2 == reel3 || reel1 == reel3) {
        balance += bet * 2;
        result = 'Menang +\${bet * 2}';
      } else {
        result = 'Kalah -\$bet';
      }
    });
  }

  Widget reel(String symbol) {
    return Container(
      width: 80,
      height: 80,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        symbol,
        style: const TextStyle(fontSize: 40),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade900,
      appBar: AppBar(
        title: const Text('Simulator Slot Edukasi'),
        backgroundColor: Colors.indigo,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Saldo: \$balance',
              style: const TextStyle(color: Colors.white, fontSize: 24),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                reel(reel1),
                const SizedBox(width: 10),
                reel(reel2),
                const SizedBox(width: 10),
                reel(reel3),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: spin,
              child: const Text('SPIN'),
            ),
            const SizedBox(height: 20),
            Text(
              result,
              style: const TextStyle(color: Colors.yellow, fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
