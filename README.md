# Каталог белков (Protein Catalog) — Flutter

Кроссплатформенное приложение для просмотра и поиска информации о белках на базе живого API [UniProtKB](https://rest.uniprot.org/).

## Предметная область
В каталоге представлены записи о белках со следующими характеристиками:
- **Идентификаторы:** `accession`, `entryName`, `geneName`.
- **Биологическое описание:** полное название белка, организм.
- **Последовательность:** первичная аминокислотная последовательность с форматированием блоками по 10 символов.
- **Связанные белки:** перечень взаимодействующих белков (из блока `INTERACTION` ответа UniProtKB) с параллельной загрузкой через `Future.wait` и переходом на экран деталей.

## Архитектура
Цепочка получения данных: `DioClient` → `ProteinApi` → `NetworkProteinDataSource` → `ProteinRepository` → `Cubit` / `Bloc` → экран.
- `lib/common/network/` — настройка `Dio` (`DioClient`, базовый URL `https://rest.uniprot.org`, таймауты, `LogInterceptor` в debug) и `sealed class LoadException`.
- `lib/common/widgets/` — `AppScaffold`, `ThemeToggleButton`, `LoadErrorView` (локализация ошибок и кнопка «Повторить»).
- `lib/features/protein/domain/` — `ProteinModel`, `ProteinPage`, `ProteinDetailData` и интерфейс `IProteinRepository`.
- `lib/features/protein/data/` — `ProteinApi`, `UniProtEntryDto` / `UniProtSearchPageDto` (`json_serializable`), `NetworkProteinDataSource`, `UniProtEntryDtoMapper`, `ProteinRepository`.
- `lib/features/protein/presentation/` — `ProteinListCubit` (поиск с debounce и пагинация по `cursor`), `ProteinDetailBloc`, экраны списка и деталей.
- `lib/l10n/` — файлы локализации (`app_ru.arb`, `app_en.arb`) и сгенерированный `AppLocalizations`.

## Команды запуска

### Кодогенерация DTO и локализации
```bash
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
```

### Запуск на Windows (Desktop)
```bash
flutter run -d windows
```

### Запуск в браузере (Web)
```bash
flutter run -d chrome
```

### Запуск с принудительной локалью
```bash
flutter run -d chrome --dart-define=LOCALE=en
```

### Проверка анализатором
```bash
flutter analyze
```
