import 'package:flutter/material.dart';

//state hocche kono akta obostha jar poriborton korte para jay.
//setState akta lifecycle method jeta diye build method ta ke rebuild kora jay.

//state - 2 types - local state(akta certain jaygay shudhu oi state ta), shared/application state(multiple jaygay state change)

//shared state er jonno - class(tool) use hoy

//global hoile je keu access kore modify kore felte pare.
//ekhane inherited widget use korbo. context er maddhome broadcast korbo, global instance use korbo na, widget tree er maddhome jabe, inject hoye jabe widget tree te. jekhane pass korbo widget,tar nicher purata tree te inject hoye jabe value ta.
// CounterController counterController = CounterController();//global,jekono file theke pabe

void main() {
  runApp(const MyApp());
}

//theme.of(context). = inherited widget use kore
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  //context, buildcontext - shob bap dada der data ta pass kore and hold kore
  Widget build(BuildContext context) {
    return CounterControllerInheritedWidget(
      counterController: CounterController(),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const MyHomePage(title: 'Flutter Demo Home Page'),
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  //local state
  @override
  Widget build(BuildContext context) {
    final counterController =
        CounterControllerInheritedWidget.of(context).counterController;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed the button this many times:'),
            ListenableBuilder(
              //dependent tai dependedOnInheritedWidgetOfExactType use kortesi.
              listenable: counterController,
              builder: (context, child) {
                return Text(
                  '${counterController.counter}',
                  style: Theme.of(context).textTheme.headlineMedium,
                );
              },
            ),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SettingsScreen()),
                );
              },
              child: Text('Navigate to settings'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: counterController.increment,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counterController =
        CounterControllerInheritedWidget.of(context).counterController;
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: Center(
        child: Column(
          // mainAxisAlignment: .center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //deeepest widget wrap korbo, jototuku rebuild korte hobe, not everything is needed
            ListenableBuilder(
              listenable: counterController,
              builder: (context, child) {
                return Text('Counter: ${counterController.counter}');
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: counterController.increment,
        tooltip: 'Increment',
        child: Text('Add'),
      ),
    );
  }
}

class CounterController extends ChangeNotifier {
  int counter =
      0; //state holder but shobhai ke jananor khomota nai, changenotifier has that superpower to notify everyone.

  void increment() {
    counter++;
    notifyListeners();
  }
}

class CounterControllerInheritedWidget extends InheritedWidget {
  final CounterController counterController;

  const CounterControllerInheritedWidget({
    super.key,
    required super.child,
    required this.counterController,
  });

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return true;
  }

  //amra theme.of(context). - ekhaneo erokom akta inheritedWidget of use hocche.ekhaner of o akta inehrited widget.
  static CounterControllerInheritedWidget of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<
          CounterControllerInheritedWidget
        >()!;
  }
}

//seperation of concern - state concern ta ke alada korsi

//changenotifier diye notify kortese, builder diye oi widget ta build kortese jetar state change hoise.
