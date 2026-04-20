import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
  //dsfds//
  goeza();
}

void goeza(){
  print("hi guys it is my first application");
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'my calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  String buttonText = "اضغط هنا";
  int somme =0;
  String operatornew="";

  void add(String aez){
    operatornew +=aez;
    setState((){
      buttonText="$operatornew";
    });
  }
  void win(){
    setState((){
      buttonText="$operatornew";
    });
  }

  void deletethis(){
    if (operatornew!=""){
      operatornew = operatornew.substring(0, operatornew.length - 1);
      setState((){
        buttonText="$operatornew";
      });
    }
  }

  void operator(){
    int result = 0;
    String number = "";
    String op = "+";

    for (int i = 0; i < operatornew.length; i++) {
      if ("0123456789".contains(operatornew[i])) {
        number += operatornew[i];
      } else {
        int n = int.parse(number);
        if (op == "+") result += n;
        if (op == "-") result -= n;
        if (op == "*") result *= n;
        if (op == "/") result ~/= n;
        op = operatornew[i];
        number = "";
      }
    }
    int n = int.parse(number);
    if (op == "+") result += n;
    if (op == "-") result -= n;
    if (op == "*") result *= n;
    if (op == "/") result ~/= n;

    print(result);
    setState(() {
      somme = result;
      buttonText = "$somme";
    });
    operatornew="";
  }

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: .center,
          children: [

            Text('$somme',
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            SizedBox(height: 30),

            Text('$operatornew',
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            SizedBox(height: 20),


            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    add("7");
                  },
                  child: Text("7"),
                ),

                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    add("8");
                    },
                  child: Text("8"),
                ),

                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    add("9");
                  },
                  child: Text("9"),
                ),

                SizedBox(width: 30),

                ElevatedButton(
                  onPressed: () {
                    add("*");
                    },
                  child: Text("*"),
                )
              ],
            ),

            SizedBox(height:20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    add("4");
                  },
                  child: Text("4"),
                ),

                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    add("5");
                  },
                  child: Text("5"),
                ),

                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    add("6");
                  },
                  child: Text("6"),
                ),

                SizedBox(width: 30),

                ElevatedButton(
                  onPressed: () {
                    add("-");
                  },
                  child: Text("-"),
                )
              ],
            ),

            SizedBox(height:20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    add("1");
                  },
                  child: Text("1"),
                ),

                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    add("2");
                  },
                  child: Text("2"),
                ),

                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    add("3");
                  },
                  child: Text("3"),
                ),

                SizedBox(width: 30),

                ElevatedButton(
                  onPressed: () {
                    add("+");
                  },
                  child: Text("+"),
                )
              ],
            ),

            SizedBox(height:20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed:operator,
                  child: Text("="),
                ),

                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: deletethis,
                  child: Text("delete"),
                ),

              ],
            ),

          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
