import 'package:flutter/foundation.dart';
import '../models/todo.dart';

class TodoViewModel extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => List.unmodifiable(_todos);  //Değişiklikler sadece ViewModel metodlarıyla yapılsın diye unmodifiable döndürdüm

  void addTodo(String title) {  //Yeni görev ekler.
    final trimmed = title.trim();  /*Kullanıcı sadece boşluk girerse görev eklenmesini engellemek için.”
    Başındaki ve sonundaki boşlukları temizler*/
    if (trimmed.isEmpty) return;  //Boş görev eklenmesini engelliyor

    _todos.add(  //3- Her görev bir Todo nesnesi olarak listeye eklenir, oluşturuyor.”
      Todo(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: trimmed,  //Görevin başlığı
        createdAt: DateTime.now(), //Görevin oluşturulma tarihi
      ),
    );
    notifyListeners();  //4-- Benim verim değişti, beni dinleyen ekranlar kendini güncellesin.
  }

  void toggleTodo(String id) { //7-- Hangi görev tıklandıysa o bulunur. / Bir görevin tamamlandı / tamamlanmadı durumunu değiştirir
    final index = _todos.indexWhere((t) => t.id == id);
    if (index == -1) return;

    _todos[index].isDone = !_todos[index].isDone; //8-- Görevin tamamlanma durumunu tersine çeviriyor true false
    notifyListeners();/* 9-- UI tekrar güncellenir animated builder tetikleniyor
Checkbox ve yazı üstü çizme değişir */
  }

  void deleteTodo(String id) {  //12--  Görevi listeden siliyor todo listeden çıkarılıyor
    _todos.removeWhere((t) => t.id == id);/*removeWhere neden kullanıldı?”
“Listede doğru görevi filtreleyip silmek için.” */

    notifyListeners(); //13-- güncellenir ve görev ekrndan silinir
  }
}
/*Bunu silsek ne olur notifyListeners()
“Veri değişir ama ekran güncellenmez */