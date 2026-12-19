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
      title: 'Menu flutter',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'MENU'),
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
    Foodmenu("กระเพราไก่", "50"),
    Foodmenu("กระเพรากุ้ง", "70"),
    Foodmenu("ข้าวผัดหมู", "50"),
    Foodmenu("ข้าวผัดกุ้ง", "70"),
    Foodmenu("ผัดซีอิ๊ว", "50"),
    Foodmenu("ราดหน้า", "50"),
    Foodmenu("ผัดกะหล่ำปลีหมู", "50"),
    Foodmenu("คะน้าหมูกรอบ", "60"),
    Foodmenu("หมูกระเทียม", "55"),
    Foodmenu("ไก่กระเทียม", "55"),
    Foodmenu("ต้มยำกุ้ง", "120"),
    Foodmenu("ต้มจืดเต้าหู้หมูสับ", "70"),
    Foodmenu("ไข่เจียวหมูสับ", "50"),
    Foodmenu("หมูทอด", "60"),
    Foodmenu("ไก่ทอด", "60"),
    Foodmenu("ส้มตำ", "50"),
    Foodmenu("ยำวุ้นเส้น", "70")
  ];

  @override
  Widget build(BuildContext context) {

    
    int totalPrice = 0;

    for (Foodmenu food in menu) {
      totalPrice = totalPrice + int.parse(food.price);
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      body: Column(
        children: [

          
          // แสดงจำนวนเมนูและราคารวม
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(12),
          child: Text(
            "ร้านนี้ มี ${menu.length} เมนู\nรวมราคาทุกเมนู เท่ากับ $totalPrice บาท",
            textAlign: TextAlign.left,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),


          Expanded(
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
        ],
      ),
    );
  }
}