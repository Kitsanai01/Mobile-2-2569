import 'package:material_ui/material_ui.dart';

import 'foodMenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Menu 4 flutter',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'MENU-4'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Foodmenu> menu = [
    Foodmenu("กุ้งเผา", "500"),
    Foodmenu("กระเพราหมู", "50"),
    Foodmenu("ผัดไทย", "60"),
    Foodmenu("เตี๋ยว", "50"),
    Foodmenu("ข้าวเปล่า", "10"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      body: Center(
        child: ListView.builder(
          itemCount: menu.length,
          itemBuilder: (BuildContext context, int index) {
            Foodmenu food = menu[index];
            return ListTile(
              leading: Icon(Icons.add_shopping_cart_sharp),
              title: Text(
                "เมนูที่ ${index + 1}",
                style: TextStyle(fontSize: 20),
              ),
              subtitle: Text(
                "${food.name} ราคา ${food.price} บาท ",
                style: TextStyle(fontSize: 15, color: Colors.purple),
              ),
            );
          },
        ),
      ),
    );
  }
}
