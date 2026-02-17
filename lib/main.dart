import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Application name
      debugShowCheckedModeBanner: false,
      title: 'Stateful Widget',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // A widget that will be started on the application startup
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  //initial counter value
  int _counter = 0;
  
  // LEVEL 3: TextEditingController for custom input
  final TextEditingController _textController = TextEditingController();
  
  // BONUS: List to store history for undo 
  List<int> _history = [0];
  
  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
  
  // Method to increment counter by 1
  void _incrementCounter() {
    setState(() {
      if (_counter < 100) {
        _history.add(_counter);
        _counter++;
      }
    });
  }
  
  // Method to decrement counter by 1 (cannot go below 0)
  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _history.add(_counter);
        _counter--;
      }
    });
  }
  
  // Method to reset counter to 0
  void _resetCounter() {
    setState(() {
      _history.add(_counter);
      _counter = 0;
    });
  }
  
  // LEVEL 3: Method to set custom value from TextField
  void _setCustomValue() {
    String inputText = _textController.text;
    
    // check if input is a valid number
    int? newValue = int.tryParse(inputText);
    
    if (newValue == null) {
      // Show error if not a valid number
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please enter a valid number!'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    
    // Check if value exceeds 100
    if (newValue > 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Limit Reached!'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    
    // Check if value is negative
    if (newValue < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Value cannot be negative!'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    
    // Valid input - update counter
    setState(() {
      _history.add(_counter);
      _counter = newValue;
      _textController.clear();
    });
  }
  
  // BONUS: Undo button to revert to previous value
  void _undoCounter() {
    if (_history.length > 1) {
      setState(() {
        _history.removeLast();
        _counter = _history.last;
      });
    }
  }
  
  // Method to determine text color based on counter value
  Color _getTextColor() {
    if (_counter == 0){
      return Colors.red;
    } else if (_counter > 50){
      return Colors.green;
    } else{
      return Colors.black;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateful Widget'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              color: Colors.blue,
              padding: EdgeInsets.all(20),
              child: Text(
                //displays the current number
                '$_counter',
                style: TextStyle(
                  fontSize: 50.0,
                  color: _getTextColor(),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),
          SizedBox(height: 20),
          // LEVEL 1: Add buttons in a Row widget
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: _incrementCounter,
                child: Text('+'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: TextStyle(fontSize: 20),
                ),
              ),
              SizedBox(width: 20),
              ElevatedButton(
                onPressed: _resetCounter,
                child: Text('Reset'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: TextStyle(fontSize: 20),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          // LEVEL 2: Add decrement button
          ElevatedButton(
            onPressed: _decrementCounter,
            child: Text('-'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              textStyle: TextStyle(fontSize: 20),
            ),
          ),
          SizedBox(height: 30),
          // LEVEL 3: Custom input section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
                TextField(
                  controller: _textController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Enter custom value',
                    border: OutlineInputBorder(),
                    hintText: 'Type a number (0-100)',
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _setCustomValue,
                  child: Text('Set Value'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    textStyle: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          // BONUS: Undo button
          ElevatedButton.icon(
            onPressed: _history.length > 1 ? _undoCounter : null,
            icon: Icon(Icons.undo),
            label: Text('Undo'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              textStyle: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}