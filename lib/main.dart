import 'dart:io';
import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';
import 'set.dart';



void main() async {

WidgetsFlutterBinding.ensureInitialized();

if (Platform.isWindows || Platform.isMacOS || Platform.isLinux){
  final window = WindowManager.instance.getCurrent()!; 

  window.minimumSize = const Size(1024, 640).toNative();

  //
  window.setSize(const Size(1280, 720).toNative(), false);
  window.center();
  window.show();

  
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuickShare',
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const MyHomePage(title: 'QuickShare'),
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
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F0),
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      drawer: Theme(
        data: Theme.of(context).copyWith(
          dividerTheme: const DividerThemeData(
            color: Colors.transparent,
          )
        ),

        child: Drawer(
          
            backgroundColor: const Color(0xFFFCA895),
        child: ListView(
            padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                ),
                child: const Text(
                  'QuickShare Menu',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const CloseButton(color: Colors.white,),

              ListTile(
                leading: const Icon(Icons.brush),
                title: const Text('Open Canvas'),
                onTap: () {
                  Navigator.pop(context);
                    Navigator.push(
                      context, 
                       MaterialPageRoute(
                        builder: (_) => const CanvasPage(),
                    ),
                  );
                },
              )




          ],
        )
      ),
    ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Flexible(
              child: Align(
                alignment: Alignment.topRight,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxHeight: 1080,
                      maxWidth: 720,
                    ),
                  child: Card(
                    color: Colors.green.shade100,
                    child: const SizedBox(
                      width: double.infinity,
                      height: double.infinity,


                    child: Padding(
                      padding: const EdgeInsets.all(16),
                        child: const Text('First Card'),

                    )
                ),
              ),
            )
          )
        )
          ],
        ),
      ),
      
    );
  }
}
