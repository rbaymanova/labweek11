import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // home: Scaffold(
      //     appBar: AppBar(title: Text('Layout Demo')),
      //     body: Center(
      //       child: Column(
      //           mainAxisAlignment: MainAxisAlignment.center,
      //           children: const [
      //             Task1(),
      //             CustomTitle(text: 'Reusable Widget', color: Colors.amberAccent),
      //             CustomCounter()
      //           ]
      //       ),
      //     )
      // ) //tasks 1-3
      home:
      // Task4Homepage(), //task 4
      // Task5AnimatedBox(), //task 5
      // Task6ExplicitAnimation(), //task 6
      // Task7Gesture() // task 7
      // HomePage() // task 8
      AnimatedListExample() //task9
    );
  }
}

class Task1 extends StatelessWidget{
  const Task1({super.key});

  Widget buildBox(Color color){
    return Container(
      width: 100,
      height: 100,
      color: color,
    );
  }


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text('Column text'),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildBox(Colors.red),
              buildBox(Colors.green),
              buildBox(Colors.blue),
            ],
          ),
          SizedBox(height: 30),
          Text('Wrap'),
          Wrap(
            spacing: 15,
            runSpacing: 10,
            children: [
              buildBox(Colors.orange),
              buildBox(Colors.purple),
              buildBox(Colors.cyan),
              buildBox(Colors.yellow),
              buildBox(Colors.pink),
            ],
          ),
        ],
      ),
    );
  }

}

class CustomTitle extends StatelessWidget{
  final String text;
  final Color color;

  const CustomTitle({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: color
      ),
    );
  }
}

class CustomCounter extends StatefulWidget{
  const CustomCounter({super.key});


  @override
  State<StatefulWidget> createState() => _CustomCounterState();
}

class _CustomCounterState extends State<CustomCounter> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: _decrementCounter,
            child: const Icon(Icons.remove),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              '$_counter',
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ),
          ElevatedButton(
            onPressed: _incrementCounter,
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

class Task4Homepage extends StatelessWidget {
  const Task4Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Task 4: Combined Widgets'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CustomTitle(text: 'Welcome to My App!', color: Colors.blue),
            SizedBox(height: 20),
            CustomTitle(text: 'Counter Demo', color: Colors.green),
            SizedBox(height: 30),
            CustomCounter(),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class Task5AnimatedBox extends StatefulWidget {
  const Task5AnimatedBox({super.key});

  @override
  State<Task5AnimatedBox> createState() => _Task5AnimatedBoxState();
}

class _Task5AnimatedBoxState extends State<Task5AnimatedBox> {
  bool _isTapped = false;

  void _toggleContainer() {
    setState(() {
      _isTapped = !_isTapped;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Task 5: AnimatedContainer'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTitle(text: 'Tap the Box!', color: Colors.deepOrange),
            SizedBox(height: 40),
            GestureDetector(
              onTap: _toggleContainer,
              child: AnimatedContainer(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                width: _isTapped ? 250 : 150,
                height: _isTapped ? 250 : 150,
                decoration: BoxDecoration(
                  color: _isTapped ? Colors.purple : Colors.blue,
                  borderRadius: BorderRadius.circular(_isTapped ? 125 : 20),
                  boxShadow: [
                    BoxShadow(
                      color: (_isTapped ? Colors.purple : Colors.blue),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Center(
                  child: Icon(
                    Icons.touch_app,
                    color: Colors.white,
                    size: 50,
                  ),
                ),
              ),
            ),
            SizedBox(height: 40),
            Text(
              _isTapped ? 'Tapped!' : 'Tap to animate',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}


class Task6ExplicitAnimation extends StatefulWidget {
  const Task6ExplicitAnimation({super.key});

  @override
  State<Task6ExplicitAnimation> createState() => _Task6ExplicitAnimationState();
}

class _Task6ExplicitAnimationState extends State<Task6ExplicitAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _animation = Tween<Offset>(
      begin: Offset(-1.5, 0.0),
      end: Offset(1.5, 0.0),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startAnimation() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Task 6: Explicit Animation'),
        backgroundColor: Colors.indigo,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTitle(text: 'Flutter Logo Animation', color: Colors.blue),
            SizedBox(height: 40),
            SizedBox(
              height: 150,
              child: SlideTransition(
                position: _animation,
                child: FlutterLogo(size: 100),
              ),
            ),
            SizedBox(height: 60),
            ElevatedButton.icon(
              onPressed: _startAnimation,
              icon: Icon(Icons.play_arrow),
              label: Text('Start Animation'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                textStyle: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Task7Gesture extends StatefulWidget {
  const Task7Gesture({super.key});

  @override
  State<Task7Gesture> createState() => _Task7GestureState();
}

class _Task7GestureState extends State<Task7Gesture> {
  Color _color = Colors.white;

  void _changeColor(Color newColor) {
    setState(() {
      _color = newColor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _changeColor(Colors.blue),
      onDoubleTap: () => _changeColor(Colors.green),
      onLongPress: () => _changeColor(Colors.red),
      child: Container(
        color: _color,
        width: double.infinity,
        height: double.infinity,
        child: const Center(
          child: Text(
            'Tap, Double Tap, and Long Press',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}


class LightTheme {
  static ThemeData get theme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: Colors.blue,
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      textTheme: TextTheme(
        bodyMedium: TextStyle(color: Colors.black, fontSize: 16),
        headlineMedium: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: Colors.blue,
      ),
    );
  }
}

class DarkTheme {
  static ThemeData get theme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: Colors.teal,
      scaffoldBackgroundColor: Colors.grey[900],
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      textTheme: TextTheme(
        bodyMedium: TextStyle(color: Colors.white70, fontSize: 16),
        headlineMedium: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: Colors.teal,
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: LightTheme.theme,
      darkTheme: DarkTheme.theme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Theme Toggle Example"),
          actions: [
            Switch(
              value: isDarkMode,
              onChanged: (value) {
                setState(() {
                  isDarkMode = value;
                });
              },
            ),
          ],
        ),
        body: Center(
          child: Text(
            "Hello, Flutter!",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
    );
  }
}

class AnimatedListExample extends StatefulWidget {
  const AnimatedListExample({super.key});

  @override
  State<AnimatedListExample> createState() => _AnimatedListExampleState();
}

class _AnimatedListExampleState extends State<AnimatedListExample> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<String> _items = [];
  int _counter = 1;

  void _addItem() {
    final String newItem = "Item $_counter";
    _items.insert(0, newItem);
    _listKey.currentState?.insertItem(0, duration: const Duration(milliseconds: 500));
    _counter++;
  }

  Widget _buildItem(BuildContext context, int index, Animation<double> animation) {
    final item = _items[index];
    return SizeTransition(
      sizeFactor: animation,
      axis: Axis.vertical,
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        color: Colors.blueAccent,
        child: ListTile(
          title: Text(
            item,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AnimatedList Example"),
        backgroundColor: Colors.blue,
      ),
      body: AnimatedList(
        key: _listKey,
        initialItemCount: _items.length,
        itemBuilder: _buildItem,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addItem,
        child: const Icon(Icons.add),
      ),
    );
  }
}
