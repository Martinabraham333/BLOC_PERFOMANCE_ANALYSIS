import 'dart:developer';

import 'package:flutter/material.dart';

class SetstateScreen extends StatefulWidget {
  const SetstateScreen({super.key});

  @override
  State<SetstateScreen> createState() => _SetstateScreenState();
}

int count = 0;

class _SetstateScreenState extends State<SetstateScreen> {
  @override
  Widget build(BuildContext context) {
    log('BETWEEN CONTEXT AND SCAFFOLD ');
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
           SizedBox(height: 100),
          Text(
            'Count : $count',
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton(
                  onPressed: () {
                    setState(() {
                      count = count + 1;
                    });
                  
                  },
                  child: Icon(Icons.add, size: 40, color: Colors.blue),
                ),
                TextButton(
                  onPressed: () {
                       setState(() {
                      count = count - 1;
                    });
                  },
                  child: Icon(Icons.remove, size: 40, color: Colors.blue),
                ),
              ],
            ),
          ),
           Expanded(
                child: ListView.builder(
                  itemCount: 3,
                  itemBuilder: (context, index) {
                     log('INSIDE LISTVIEW BUILDER');
                    return Text('Testing rebuilds.....');
                  },
                ),
              ),
        ],
      ),
    );
  }
}
