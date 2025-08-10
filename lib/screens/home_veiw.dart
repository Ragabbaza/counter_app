import 'package:flutter/material.dart';

class homeBage extends StatefulWidget {
  homeBage({super.key});

  @override
  State<homeBage> createState() => homeBageState();
}

class homeBageState extends State<homeBage> {
  int points = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    points += 1;
                  });
                },
                icon: Icon(Icons.add, color: Colors.white, size: 70),
              ),
              SizedBox(width: 80),
              Text(
                points.toString(),
                style: TextStyle(color: Colors.white, fontSize: 70),
              ),
              SizedBox(width: 80),
              IconButton(
                onPressed: () {
                  setState(() {
                    points -= 1;
                  });
                },
                icon: Icon(Icons.remove, color: Colors.white, size: 70),
              ),
            ],
          ),

          SizedBox(height: 100),

          ElevatedButton(
            onPressed: () {
              setState(() {
                points = 0;
              });
            },
            child: Text(
              'reset',
              style: TextStyle(
                color: Colors.black,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
