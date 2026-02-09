import 'package:flutter/material.dart';

void main() {
  runApp(const RunMyApp());
}

class RunMyApp extends StatefulWidget {
  const RunMyApp({super.key});

  @override
  State<RunMyApp> createState() => _RunMyAppState();
}

class _RunMyAppState extends State<RunMyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Theme Demo',

      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.grey[200],
      ),
      darkTheme: ThemeData.dark(),

      themeMode: _themeMode,

      home: Scaffold(
        appBar: AppBar(title: const Text('Theme Demo')),
        body: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500), // Task 3
            color: _themeMode == ThemeMode.dark
                ? Colors.deepPurpleAccent
                : Colors.redAccent, // Task 1
            padding: const EdgeInsets.all(20),
            width: 300,
            height: 200,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Mobile App Development Testing',
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),

                // Task 2 & 4: Switch with Dynamic Icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _themeMode == ThemeMode.dark
                          ? Icons.nightlight_round
                          : Icons.wb_sunny,
                    ),
                    Switch(
                      value: _themeMode == ThemeMode.dark,
                      onChanged: (isDark) {
                        setState(() {
                          _themeMode =
                              isDark ? ThemeMode.dark : ThemeMode.light;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
