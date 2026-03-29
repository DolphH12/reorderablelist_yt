import 'package:flutter/material.dart';
import 'package:reorderablelist_yt/widgets/card_list.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reorderable Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: ReordeableExamplePage(),
    );
  }
}

class ReordeableExamplePage extends StatefulWidget {
  const ReordeableExamplePage({super.key});

  @override
  State<ReordeableExamplePage> createState() => _ReordeableExamplePageState();
}

class _ReordeableExamplePageState extends State<ReordeableExamplePage> {
  static const String _itemsKey = 'reordeable_items';

  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  List<String> _items = [
    'Aprender Flutter',
    'Grabar Tutorial',
    'Tomar café',
    'Subir video a Youtube',
    'Responder comentarios',
  ];

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ReorderableListView')),
      body: ReorderableListView.builder(
        itemCount: _items.length,
        onReorder: (oldIndex, newIndex) async {
          setState(() {
            if (newIndex > oldIndex) {
              newIndex -= 1;
            }

            final item = _items.removeAt(oldIndex);
            _items.insert(newIndex, item);
          });

          await _saveItems();
        },
        itemBuilder: (context, index) {
          final item = _items[index];

          return CardList(key: ValueKey(item), item: item, index: index);
        },
      ),
    );
  }

  Future<void> _saveItems() async {
    await _prefs.setStringList(_itemsKey, _items);
  }

  Future<void> _loadItems() async {
    final savedItems = await _prefs.getStringList(_itemsKey);

    if (savedItems != null && savedItems.isNotEmpty) {
      setState(() {
        _items = savedItems;
      });
    }
  }
}
