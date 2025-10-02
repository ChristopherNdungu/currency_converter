import 'package:flutter/cupertino.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyApp();
}
class _MyApp extends State<MyApp> {
  double result = 0;
  final TextEditingController textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();

  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();

  }

  @override
  Widget build(BuildContext context) {
    //double result = 0;
    return CupertinoApp(
        home: CupertinoPageScaffold(
      backgroundColor: const Color.fromARGB(255, 41, 63, 80),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color.fromARGB(255, 86, 86, 95),
        //elevation : 0,
        middle: Text('Currency Converter'),
      ),
      child: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: Text(
                'KSH $result',
                style: const TextStyle(
                  backgroundColor: CupertinoColors.systemGrey,
                  color: Color.fromARGB(255, 54, 30, 30),
                  fontWeight: FontWeight.bold,
                  fontSize: 40,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: CupertinoTextField(
                controller: textEditingController,
                style: const TextStyle(color: CupertinoColors.white),
                decoration: BoxDecoration(
                  color:CupertinoColors.black,
                  border: Border.all(),
                  borderRadius:BorderRadius.circular(5),
                ),
                placeholder: 'Please enter amount in USD',
                prefix:const Icon(CupertinoIcons.money_dollar),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30.0),
              child:CupertinoButton(
                  onPressed: () {
                    setState(() {
                      result = double.parse (textEditingController.text) * 128.75;
                    });
                  },
                  color:CupertinoColors.systemGrey,
                  minSize: 50,
                  child: const Text('Convert'),

                  ),
                  ),
            
          ],
        ),
      ),
    ));
  }
}
