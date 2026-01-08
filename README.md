# Todo MVVM - Flutter Uygulaması

MVVM (Model-View-ViewModel) mimarisi kullanılarak geliştirilmiş bir Flutter Todo uygulaması.

## 📋 Özellikler

- ✅ Görev ekleme
- ✅ Görev tamamlama/iptal etme
- ✅ Görev silme
- ✅ Görev oluşturulma tarihi görüntüleme
- ✅ Karanlık tema desteği
- ✅ Responsive tasarım

## Proje Yapısı

Proje MVVM mimarisi prensiplerine uygun olarak organize edilmiştir:

```
lib/
├── main.dart                 # Uygulama giriş noktası
├── models/
│   └── todo.dart            # Todo veri modeli
├── viewmodels/
│   └── todo_viewmodel.dart  # İş mantığı ve durum yönetimi
└── views/
    └── todo_page.dart       # Kullanıcı arayüzü
```

### Model (`models/todo.dart`)
- `Todo` sınıfı: Görev verilerini temsil eder
- Özellikler: `id`, `title`, `createdAt`, `isDone`

### ViewModel (`viewmodels/todo_viewmodel.dart`)
- `TodoViewModel` sınıfı: `ChangeNotifier`'dan türer
- İş mantığını yönetir (ekleme, silme, tamamlama)
- UI güncellemeleri için `notifyListeners()` kullanır

### View (`views/todo_page.dart`)
- `TodoPage` widget'ı: Kullanıcı arayüzünü oluşturur
- `AnimatedBuilder` ile ViewModel değişikliklerini dinler
- Kullanıcı etkileşimlerini ViewModel metodlarına yönlendirir

## Kurulum

1. Projeyi klonlayın veya indirin
2. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
3. Uygulamayı çalıştırın:
   ```bash
   flutter run
   ```

## Kullanım

1. **Görev Ekleme**: Üst kısımdaki metin alanına görev yazın ve "Ekle" butonuna basın veya Enter tuşuna basın
2. **Görev Tamamlama**: Görevin yanındaki checkbox'a tıklayarak tamamlandı olarak işaretleyin
3. **Görev Silme**: Görevin sağındaki çöp kutusu ikonuna tıklayarak görevi silin

## Teknolojiler

- **Flutter**: ^3.9.2
- **Dart**: Modern Dart özellikleri
- **Material Design**: Flutter Material widget'ları

## Mimari Açıklama

Bu proje MVVM (Model-View-ViewModel) mimarisini kullanır:

- **Model**: Veri yapılarını ve iş kurallarını içerir
- **View**: Kullanıcı arayüzünü gösterir ve kullanıcı etkileşimlerini yakalar
- **ViewModel**: View ve Model arasında köprü görevi görür, iş mantığını yönetir ve View'ı günceller

Bu mimari sayesinde:
- Kod daha modüler ve test edilebilir hale gelir
- UI ve iş mantığı birbirinden ayrılır
- Kod tekrarı azalır ve bakım kolaylaşır

## Veri Akışı

1. Kullanıcı bir işlem yapar (ekleme, silme, tamamlama)
2. View, ilgili ViewModel metodunu çağırır
3. ViewModel, Model'i günceller
4. ViewModel, `notifyListeners()` ile değişikliği bildirir
5. `AnimatedBuilder` bu değişikliği algılar ve UI'ı yeniden çizer

## 📄 Lisans

Bu proje eğitim amaçlı geliştirilmiştir.
