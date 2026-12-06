import 'package:flutter/material.dart';

class CanvasPage extends StatelessWidget{
  const CanvasPage({super.key});

@override
Widget build(BuildContext context){
  return Scaffold(
    appBar: AppBar(title: const Text('2nd Page')),
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(15),

            ),
          ),
        ),
      ),
    );
  }
}

