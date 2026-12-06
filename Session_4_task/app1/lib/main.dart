import 'package:flutter/material.dart'; 

void main()
{
  runApp(MyApp());
}

class MyApp extends StatelessWidget
{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context)
  {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home : WaterTrackerPage(),
    );
  }
}

class WaterTrackerPage extends StatefulWidget {
  const WaterTrackerPage({super.key});

  @override
  State<WaterTrackerPage> createState() => _WaterTrackerPageState();
}

class _WaterTrackerPageState extends State<WaterTrackerPage> {
  int _counter = 0;
  final int _Max = 8;

  void _inc()
  {
    setState(() {
      if(_counter < 8)
      {
        _counter++;
      }
    });
  }

  void _dec()
  {
    setState(() {
      if(_counter > 0)
      {
        _counter--;
      }
    });
  }

  void _reset()
  {
    setState(() {
      _counter = 0;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text("Water Tracker",
          style: TextStyle(
          color: Colors.white,
          fontSize: 32
        ),
        ), 
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
          onPressed: _reset, 
          icon: Icon(
            Icons.refresh,
            color: Colors.white,
          )
          )
        ]
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Spacer(),
            Image.asset(
              'assets/cup.jpeg',
              width: 120,
              height: 120,
            ),
            const SizedBox(height: 16),
            Text(
              "$_counter / $_Max Cups",
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FloatingActionButton(
                  onPressed: _dec,
                  backgroundColor: Colors.blue,
                  shape: const CircleBorder(),
                  child: const Icon(
                    Icons.remove,
                    color: Colors.white,
                  ),
                ),
                FloatingActionButton(
                  onPressed: _inc,
                  backgroundColor: Colors.blue,
                  shape: const CircleBorder(),
                  child: const Icon(
                    Icons.add,
                    color: Colors.white,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}