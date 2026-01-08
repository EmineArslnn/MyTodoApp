class Todo {
  final String id;
  final String title;
  final DateTime createdAt;
  bool isDone;

  Todo({
    required this.id,
    required this.title,
    required this.createdAt, 
    this.isDone = false,
  });
}
 //anahtar kelimeler, requıred net değeri var diğerleri değişebilir
 //Veri yapısı (Todo nesnesi)