
# Heplink — Developer README (current status)

Bu repository Heplink uygulamasının Flutter tabanlı kaynak kodunu içerir. Bu README, mevcut geliştirme durumunu, son yapılan değişiklikleri, önemli sorunları ve nasıl çalıştırılacağını özetler.

Not: Bu belge, aktif geliştirme sırasında güncellenmiştir (son değişiklik: dili/sürümü uyumlu küçük refactorlar, drawer/drawer-state centralization, follow-system fixes, route değişiklikleri).

## Kısa durum özeti

- Platform: Flutter (multi-platform), bu depo Windows üzerinde aktif olarak test edilmiştir.
- Önemli yenilikler:
	- Uygulama kabuğu (`AppShell`) artık merkezi bir drawer (yan menü) kullanıyor ve açık/kapalı durumu `drawerProvider` ile yönetiliyor.
	- Drawer açıldığında ana içerik push/resize animasyonu uygulanıyor (translate + scale). Drawer genişliği geliştirici isteğiyle %50 olarak ayarlandı.
	- Drawer içeriği (`AppSideDrawer`) sadeleştirildi; tema/dil kontrolleri Settings sayfasına taşındı.
	- `CreatorProfilePage` ve `ContentManagementPage` gibi sayfalar shell branch içinde render edilecek şekilde router güncellendi; böylece alt navigasyon (bottom nav) ve drawer her zaman görünür/işlevsel kalır.
	- Takip (follow/unfollow) sistemi gözden geçirildi: provider ve mock repository senkronizasyonu sağlandı. Takip butonlarının metinleri, toggle akışları ve MockRepository toggle logic için debug logging eklendi.

## Hızlı çalışma ve test (Windows)

1. Gereksinimler
	 - Flutter SDK (stable) yüklü olmalı
	 - Windows için gerekli build araçları (Visual Studio ve CMake vb.)

2. Bağımlılıkları çek

```powershell
flutter pub get
```

3. Analiz

```powershell
flutter analyze --no-fatal-infos
```

4. Uygulamayı çalıştır (Windows)

```powershell
flutter run -d windows
```

Not: Kod üzerinde debug print'leri eklendi; drawer ve follow toggle işlemleri konsola loglanır. Bu loglar, takip akışını ve drawer toggle çağrılarını takip etmek için faydalıdır.

## Önemli dosyalar / nerede bakmalı

- `lib/app/view/app_shell.dart` — Stateful shell, drawer animasyonu ve main scaffold transform.
- `lib/core/providers/drawer_provider.dart` — Drawer state notifier (open/close/toggle + debounce için debug prints).
- `lib/shared/widgets/app_side_drawer.dart` — Drawer içeriği ve navigation handling.
- `lib/features/creator/presentation/pages/creator_profile_page.dart` — Creator profile; follow butonu ve profil içeriği.
- `lib/core/providers/data_providers.dart` — `followManagerProvider`, `creatorLinksProvider`, `currentUserIdProvider`.
- `lib/shared/data/mock_repository.dart` — Mock veri deposu (users, links, follows) ve `toggleFollow` implementasyonu.
- `lib/core/router/app_router.dart` — GoRouter konfigürasyonu; shell branches ve route taşımaları burada.

## Bilinen problemler / dikkat edilmesi gerekenler

- Bazı sayfalarda drawer animasyonu veya pointer event davranışı bozuluyordu; bunların çoğu shell taşımaları ve Stack sıralaması düzeltilerek giderildi. Hâlâ bazı edge-case'ler olabilir.
- `withOpacity` ve Matrix4.translate/scale metodları gibi birkaç deprecated kullanım analyzer tarafından raporlanmıştır (info level). Bunlar fonksiyonel olarak uygulamayı bozmaz ama ileride temizlenmeli.
- Takip akışı: mock repository ve provider'lar arasında id uyumsuzluğu varsa follow UI beklenildiği gibi görünmeyebilir. `currentUserIdProvider` ve `globalCurrentUserProvider`'a dikkat edilmelidir.

## Nasıl test edilir (adım adım)

1. Uygulamayı başlatın.
2. Drawer'ı açıp kapayın; terminalde `[DrawerNotifier]` loglarını görmelisiniz.
3. Bir içerik üreticisinin profilini açın (örn. `creator-deniz` veya `creator-elif`). Terminalde `[CreatorProfilePage] viewerId=... creatorId=... isFollowing=...` satırını görmelisiniz.
4. Follow/Unfollow butonuna basın; terminalde hem `[FollowNotifier]` hem `[MockRepository]` logları görünmelidir (ekleme/çıkarma işlemleri).
5. Drawer > İçerik Yönetimi öğesini seçin; sayfa push ile açılmalı ve üstteki geri tuşu ile geri dönülebilmelidir.

## Önerilen kısa yol haritası (next steps)

- Deprecated API'leri (Matrix4.translate/scale, Color.withOpacity) güncelle (low-risk refactor).
- Drawer UX: animasyon eğrisini/kümülatif transform değerlerini incele ve mobil küçük ekranlarda test et.
- Takip akışı: unit test ekle (FollowNotifier) ve küçük widget testiyle creator profile'daki buton davranışını doğrula.
- MockRepository'nin veri modelini (özellikle user ids) production backend'e bağlarken dikkatli eşleme yap.

## Yardım / iletişim

Eğer daha fazla test etmemi isterseniz, hangi sayfada veya hangi kullanıcı kimliğiyle (viewer) test etmek istediğinizi söyleyin; ben yerel olarak test edip logları burada paylaşırım.

---
README otomatik güncellendi — mevcut branch üzerinde yapılan son refactor ve düzeltmeleri yansıtır.

## Katkıda bulunma (Contribution)

Projeye katkıda bulunmak isterseniz lütfen şu kuralları takip edin:

- Fork → branch → PR akışı kullanın. Branch adı: feature/xxx veya fix/xxx.
- PR açıklaması kısa ve net olsun; hangi problemi çözdüğünü veya yeni davranışı açıklayın.
- Büyük değişiklikler için önce bir issue açın ve taslak tartışın.
- Kod değişiklikleri küçük, gözden geçirilebilir commit'lere bölünsün.
- PR'larda ilgili testleri ekleyin veya var olan testleri güncelleyin.

PR kabul kriterleri (örnek):

- Kod derleniyor ve analyzer hata/çok ciddi uyarı vermiyor.
- Yeni bir davranış ekleniyorsa ilgili birim testi veya widget testi eklenmiş.
- UI değişiklikleri için kısa ekran görüntüleri veya gif eklenmiş.

## Kod stili ve kurallar

- Dart/Flutter idiomlarına uyun. `dart format` ile biçimlendirin.
- Linter kuralları: proje `analysis_options.yaml` dosyasındaki lint kurallarını takip eder.
- `flutter_riverpod` ve provider pattern'ine sadık kalın; state yönetimi `StateNotifier`/`StateNotifierProvider` ile yapılır.
- UI için küçük, yeniden kullanılabilir widget'lar yazın; büyük ekran mantığı page-level dosyalarda olsun.
- Debug ve print satırlarını production kodunda bırakarak merge etmeyin; debug log'lar `kDebugMode` içinde tutuluyor ancak PR öncesi temizleyin.

Önerilen komutlar:

```powershell
# Kod biçimlendirme
dart format .

# Analyzer
flutter analyze

# Kısa test çalıştırma
flutter test
```

## Continuous Integration (örnek GitHub Actions)

Projeye basit bir CI pipeline eklemek için aşağıdaki adımları README'ye referans olarak bırakıyoruz. Aşağıdaki örnek, her PR veya `push` için `flutter analyze` ve `flutter test` çalıştırır.

Örnek workflow (kopyala yapıştır için `.github/workflows/ci.yml`):

```yaml
name: Flutter CI

on: [push, pull_request]

jobs:
	analyze-and-test:
		runs-on: ubuntu-latest
		steps:
			- uses: actions/checkout@v4
			- uses: subosito/flutter-action@v2
				with:
					flutter-version: 'stable'
			- name: Install dependencies
				run: flutter pub get
			- name: Analyze
				run: flutter analyze --no-fatal-infos
			- name: Run tests
				run: flutter test --reporter=expanded
```

Bu basit pipeline'ı genişleterek platform build'leri (macOS/iOS/Windows/Linux) ve widget testi matrixleri ekleyebilirsiniz.

## Testler ve doğrulama

- Birim testleri `flutter test` ile çalışır. Widget testleri de eklenmelidir; önemli UI davranışları (drawer open/close, follow button toggle) için küçük widget testleri yazılması tavsiye edilir.
- Manuel smoke test adımları README'nin üstündeki "Nasıl test edilir" bölümünde listelenmiştir.

## Hata ayıklama (Troubleshooting)

- Eğer `flutter run` sırasında build hatası alırsanız, önce `flutter pub get` ve `flutter clean` deneyin.
- Windows build problemlerinde Visual Studio / CMake sürümlerine dikkat edin.
- Analiz uyarıları (deprecated API v.b.) uygulamayı derlemez ama gelecekte sorun olabilir; kısa vadede öncelik fonksiyonel hatalar.

---
Eğer README'de başka bir bölüm isterseniz (örn. sürümleme politikası, release checklist, ya da CONTRIBUTING.md dosyası oluşturma), söyleyin; ben hemen ekleyeyim.
