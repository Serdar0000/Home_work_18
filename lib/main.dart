import 'package:flutter/material.dart';
import 'package:hw18/app_theme.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark =false;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double dynamicPadding = width > 600 ? 50.0 : 16.0;
    final double horizontalPadding = width > 600 ? 100.0 : 20.0; 
    final double fontSize = width > 600 ? 32.0 : 20.0;          
    final double spacing = width > 600 ? 40.0 : 20.0;
    // print("log");
    // print(size);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "HW18 use theme data",
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,      
      
      home:Scaffold(
        appBar: AppBar(title: const Text("Переключение темы")),
        body: 
        Center(
          child:Padding(
            padding:EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: width > 600
            ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              Text(
                isDark ? "Сейчас Темная Тема" : "Сейчас Светлая Тема",
                style: const TextStyle(fontSize: 24),
              ),
              SizedBox(width: spacing),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    isDark = !isDark;
                  });
                },
                child: const Text("Сменить тему"),
              ),
            ],
            ) 
            : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                isDark ? "Сейчас Темная Тема" : "Сейчас Светлая Тема",
                style: const TextStyle(fontSize: 24),
              ),
              SizedBox(height: spacing),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    isDark = !isDark;
                  });
                },
                child: const Text("Сменить тему"),
              ),
            ],
          ),),
        ),
      ),
    );

  }
}