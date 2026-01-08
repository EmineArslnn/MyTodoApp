import 'package:flutter/material.dart';  //hazır arayüz parçaları,  Buton, yazı, tema,
import 'views/todo_page.dart';

void main() {
  runApp(const MyApp());  //uygulama başlatma
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   return MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: ThemeData.dark(), 
  home: const TodoPage(), //Uygulamanın başlangıç ekranı olarak TodoPage’i home yaptım./ Sen uygulamayı açtığında görünen ekran = TodoPage
);

  }
}
