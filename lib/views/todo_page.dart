import 'package:flutter/material.dart';   //Flutter’ın Material tasarım widget’larını getirir:Scaffold, AppBar, Padding, Column, Row, Expanded, TextField
import '../viewmodels/todo_viewmodel.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> { //Bu sınıf ekrandaki değişen şeyleri yönetir.
  final TodoViewModel vm = TodoViewModel();/* Burada “todo listesi” ve “ekle/sil/tamamla” işlemlerini tutuyor.
  Ekranda karşılığı:
Listeyi nereden alıyor? vm.todos
Silme/toggle nereden geliyor? vm.deleteTodo, vm.toggleTodo
Silersen: Listeyi yöneten mekanizma olmaz, ekle/sil çalışmaz. */
  final TextEditingController controller = TextEditingController(); /*“Yeni görev” kutusuna yazdığın yazıyı controller.text ile alıyoruz.
Controller, TextField’daki metni program olarak okumamı sağlar.” */

  @override 
  void dispose() {   /* “Dispose niye var?”
“Kaynakları serbest bırakmak için.”*/
    controller.dispose();  //TextField’la ilgili kaynakları bırakır
    vm.dispose();   //ChangeNotifier kaynaklarını bırakır
    super.dispose(); //üst sınıfın temizliğini de yapa
  }

  void add() {
    vm.addTodo(controller.text); // 2-- metni vm.addTodo(...) ile listeye ekler.   --Bu satır TodoViewModel.dart’a gider --Artık iş UI’dan çıktı, mantık katmanına geçti
    controller.clear();
  }
    String formatDate(DateTime d) { //DateTime’ı kullanıcıya okunur formatta göstermek için format fonksiyonu yazdım
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.day)}.${two(d.month)}.${d.year} ${two(d.hour)}:${two(d.minute)}';
  }

  @override
  Widget build(BuildContext context) { //Flutter ekranda ne gösterecekse buradan döndürür.
    return AnimatedBuilder(  //5-- AB viewmodel ı dinler. 
    //5-- görev _ekle bitti. notifyListeners gelince UI yeniden çizilir ve yeni görev ekranda görünüyor


      animation: vm,
      builder: (context, _) {

        return Scaffold( //AppBar/body gibi şeyleri koyacağımız yer
          appBar: AppBar(title: const Text('To-Do')),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column( //Column a= alt alta dizme (üstte giriş alanı, altta liste)
            //Column yerine Row olsaydı: her şey yan yana dizilirdi (mantıksız)
              children: [

                Row( //Row ne? TextField ve buton yan yana.
                  children: [
                    Expanded(   //TextField satırda kalan alanı kaplasın diye.
                      child: TextField(
                        controller: controller,
                        decoration: const InputDecoration(
                          labelText: 'Yeni görev',
                          border: OutlineInputBorder(), //kenarlık
                        ),
                        onSubmitted: (_) => add(), //Enter’a basınca da eklesin ama silersen Enter ile ekleme olmaz ama butonla olur
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: add, // 1-- (görev_ekleme ) butona basılınca add fonksiyonu çağırıyor
                      child: const Text('Ekle'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                Expanded(
                  child: vm.todos.isEmpty
                      ? const Center(child: Text('Henüz görev yok.'))

                      : ListView.builder( //soru: görevler ekranda nasıl listeleniyor? cevap: ListView.builder ile, görev sayısı kadar satır üretiliyor.
                          itemCount: vm.todos.length,  //kaç görev varsa o kadar satır üret
                          itemBuilder: (context, i) {  //her satırı nasıl çizeceğini söyler
                            final t = vm.todos[i];

                            return ListTile(
                              leading: Checkbox(
                                value: t.isDone,
                                onChanged: (_) => vm.toggleTodo(t.id), // 6-- (görev_tamamlama başlangıç)checkbox a basınca çalışan fonksiyonumuz toggleTodo.
                              ),
                              
                              title: Text(
                                t.title,
                                style: TextStyle(
                                  decoration: t.isDone //10-- (görev tamamlama bitti) Tik atınca yazının üstü çizili oluyor line ile?”
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              subtitle: Text('Oluşturulma: ${formatDate(t.createdAt)}'),
                              trailing: IconButton(  //11-- görev silme baş
                                icon: const Icon(Icons.delete),
                                onPressed: () => vm.deleteTodo(t.id),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

