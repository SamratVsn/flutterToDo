import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.orange,
        appBar: AppBar(
          title: Text("ICON"),
          backgroundColor: Colors.yellowAccent,
          elevation: 10,
          leading: Icon(Icons.menu),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.login),
            )
          ],
        ),
        body: Center(
          child: Container (
            height: 300,
            width: 300,
            padding: EdgeInsets.all(25),
            color: Colors.blueAccent,
            child: Icon(
              Icons.cabin,
              color: Colors.white,
              size: 64
            )
          ),
        )
      ),
    );
  }
}