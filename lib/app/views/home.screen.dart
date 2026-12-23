import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController textController = TextEditingController();
  final TextEditingController num1 = TextEditingController();
  final TextEditingController num2 = TextEditingController();
  int total = 0;

  void calculate(String operator){
    final a = int.tryParse(num1.text) ?? 0;
    final b = int.tryParse(num2.text) ?? 0;
    setState(() {
      if(operator == '+'){ 
        total = a + b;
      } else {
        total = a - b;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(32, 16, 32, 16),
            child: TextField(
              controller: textController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter text'
              ),
            ),
          ),
          ElevatedButton(
            onPressed: (){
              String text = textController.text;

              showDialog(
                context: context, 
                builder: (BuildContext context){
                  return AlertDialog(
                    title: Text('Koperasi PDRM'),
                    content: Text("Anda taip: $text", style: TextStyle(fontSize: 18),),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: Text('OK'))
                    ],
                  );
                }
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, elevation: 25),
            child: Text('Press Me', style: TextStyle(color: Colors.white),),
          ),
          SizedBox(height: 50),
          Text('Calculator App', style: TextStyle(fontSize: 32, color: Colors.green, fontWeight: FontWeight.w200,)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: num1,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter first number'
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: num2,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter second number'
              ),
            ),
          ),
          Text('Result: $total', style: TextStyle(fontSize: 26, color: Colors.brown, fontWeight: FontWeight.normal)),
          //circle button               
          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: ShapeDecoration(shape: CircleBorder(), color: Colors.lightBlue),
                child: IconButton(onPressed: (){
                  calculate('+');
                }, icon: Icon(Icons.add)),
              ),
              SizedBox(width: 10,),
              Container(
                decoration: ShapeDecoration(shape: CircleBorder(), color: Colors.lightBlue),
                child: IconButton(onPressed: (){
                  calculate('-');
                }, icon: Icon(Icons.remove)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}