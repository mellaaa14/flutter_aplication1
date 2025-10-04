import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Widgets Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo Flutter Widgets')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            '1️⃣ Hello World',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Center(child: Text('Hello World!')),
          const Divider(),

          // 2. Widget Column
          const Text(
            '2️⃣ Widget Column',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Column(
            children: const [
              Text('Teks 1'),
              Text('Teks 2'),
              Text('Teks 3'),
            ],
          ),
          const Divider(),

          // 3. Widget Row
          const Text(
            '3️⃣ Widget Row',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.star, color: Colors.orange),
              SizedBox(width: 10),
              Text('Bintang'),
            ],
          ),
          const Divider(),

          // 4. Stateless dan Stateful
          const Text(
            '4️⃣ StatelessWidget & StatefulWidget',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const ExampleStateless(),
          const SizedBox(height: 8),
          const ExampleStateful(),
          const Divider(),

          // 5. Form Input
          const Text(
            '5️⃣ Membuat Form Input',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const MyForm(),
          const Divider(),

          // 6. Pemisahan Widget ke fungsi
          const Text(
            '6️⃣ Pemisahan Widget ke Dalam Fungsi',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const FungsiWidgetContoh(),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------
// 4. Stateless Widget
class ExampleStateless extends StatelessWidget {
  const ExampleStateless({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Ini dari Stateless Widget'));
  }
}

// 4. Stateful Widget
class ExampleStateful extends StatefulWidget {
  const ExampleStateful({super.key});

  @override
  State<ExampleStateful> createState() => _ExampleStatefulState();
}

class _ExampleStatefulState extends State<ExampleStateful> {
  int angka = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Angka: $angka', style: const TextStyle(fontSize: 18)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () => setState(() => angka--),
              icon: const Icon(Icons.remove_circle),
              color: Colors.red,
            ),
            IconButton(
              onPressed: () => setState(() => angka++),
              icon: const Icon(Icons.add_circle),
              color: Colors.green,
            ),
          ],
        ),
      ],
    );
  }
}

// ----------------------------------------------------------
// 5. Form Input
class MyForm extends StatefulWidget {
  const MyForm({super.key});

  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final TextEditingController _controller = TextEditingController();

  void _tampilkanNama() {
    final nama = _controller.text;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Halo, $nama!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _controller,
          decoration: const InputDecoration(
            labelText: 'Masukkan Nama Anda',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: _tampilkanNama,
          child: const Text('Kirim'),
        ),
      ],
    );
  }
}

// ----------------------------------------------------------
// 6. Pemisahan Widget ke Dalam Fungsi
class FungsiWidgetContoh extends StatelessWidget {
  const FungsiWidgetContoh({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        buatTeks('Widget dari fungsi'),
        const SizedBox(height: 8),
        buatTombol(),
      ],
    );
  }

  Widget buatTeks(String teks) {
    return Text(
      teks,
      style: const TextStyle(fontSize: 18, color: Colors.blue),
    );
  }

  Widget buatTombol() {
    return ElevatedButton(
      onPressed: () {},
      child: const Text('Klik Saya'),
    );
  }
}
