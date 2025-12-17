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
      home: ListaStateless(),
    );
  }
}

class ListaStateless extends StatelessWidget {
  ListaStateless({super.key});

  final List<String> items = [
    "Elemento 1",
    "Elemento 2",
    "Elemento 3",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text("Lista (StatelessWidget)"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, index) {
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.check_circle, color: Colors.blue),
                    title: Text(items[index]),
                  ),
                );
              },
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ListaStateful()),
              );
            },
            icon: const Icon(Icons.play_arrow),
            label: const Text("Ir al StatefulWidget"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class ListaStateful extends StatefulWidget {
  const ListaStateful({super.key});

  @override
  _ListaStatefulState createState() {
    print("createState() ejecutado");
    return _ListaStatefulState();
  }
}

class _ListaStatefulState extends State<ListaStateful>
    with TickerProviderStateMixin {
  List<String> items = ["Item A", "Item B"];

  final GlobalKey<AnimatedListState> _listKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    print("initState() ejecutado");
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print("didChangeDependencies() ejecutado");
  }

  @override
  void didUpdateWidget(covariant ListaStateful oldWidget) {
    super.didUpdateWidget(oldWidget);
    print("didUpdateWidget() ejecutado");
  }

  @override
  void deactivate() {
    print("deactivate() ejecutado");
    super.deactivate();
  }

  @override
  void dispose() {
    print("dispose() ejecutado");
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("build() ejecutado");

    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text("StatefulWidget"),
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          Expanded(
            child: AnimatedList(
              key: _listKey,
              initialItemCount: items.length,
              itemBuilder: (context, index, animation) {
                return _buildAnimatedItem(items[index], index, animation);
              },
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {
              _agregarElemento();
            },
            icon: const Icon(Icons.add),
            label: const Text("Agregar elemento"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
  void _agregarElemento() {
    final nuevo = "Nuevo Item ${items.length + 1}";
    items.add(nuevo);

    _listKey.currentState!.insertItem(
      items.length - 1,
      duration: const Duration(milliseconds: 300),
    );
  }
  void _eliminarElemento(int index) {
    final eliminado = items[index];

    _listKey.currentState!.removeItem(
      index,
      (context, animation) => _buildAnimatedItem(eliminado, index, animation),
      duration: const Duration(milliseconds: 300),
    );

    items.removeAt(index);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$eliminado eliminado'),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  Widget _buildAnimatedItem(String item, int index, Animation<double> anim) {
    return SizeTransition(
      sizeFactor: anim,
      child: Card(
        child: ListTile(
          leading: const Icon(Icons.label, color: Colors.green),
          title: Text(item),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => _eliminarElemento(index),
          ),
        ),
      ),
    );
  }
}
