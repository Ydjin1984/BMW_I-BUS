# Декомпилированный оригинал I-BUS App 2.2.1.4

`sources\app\` — дерево исходников, полученное JADX 1.5.6 из `classes.dex` APK
`com.e39.ak.e39ibus.app` версии 2.2.1.4, с двумя доработками:

1. **Строки расшифрованы.** В APK все строковые константы зашифрованы
   (`d.a.a.a.a(long)`). Деобфускатор собран из трёх классов
   (`tools/a.java`, `tools/b.java`, `tools/c.java`, `tools/Main.java`) и применён
   ко всем 5109 местам вызова — в коде теперь стоят литералы.
2. **Убран шум JADX** (`/* JADX WARN … */`), исходные имена классов сохранены
   в комментариях `compiled from: <Имя>.java`.

Полная карта «обфусцированное имя → исходное»: `..\docs\class-map.md`.

## Состав

| Путь | Что |
|---|---|
| `app\com\e39\ak\e39ibus\app\` | код приложения (145 классов) |
| `app\com\e39\...\d3\` | usb-serial-for-android (CH340, CP210x, FTDI, PL2303, CDC) |
| `app\android*`, `app\androidx*`, `app\org\acra*` | библиотеки Android, ACRA (сбор крэшей) |
| `decoded-strings.tsv` | все 4884 расшифрованные строки: `ключ → текст` |
| `frames.csv` | машинный список всех `new int[]{…}` из кода: файл, строка, метод, hex |
| `tools\` | деобфускатор строк и скрипт извлечения кадров |

## Важно

Это результат декомпиляции, а не оригинальный исходный код: имена полей и
локальных переменных обфусцированы (`f6082a`, `i2`, `z`), часть методов JADX
не восстановил (в коде видно `throw new UnsupportedOperationException`).
Для чтения начинайте с файлов:

| Файл | Класс |
|---|---|
| `app\com\e39\ak\e39ibus\app\o1.java` | `IBUS` — сборка кадров |
| `app\com\e39\ak\e39ibus\app\p1.java` | `IBUSMessageHandling` — разбор входящих |
| `app\com\e39\ak\e39ibus\app\UsbService.java` | транспорт USB |
| `app\com\e39\ak\e39ibus\app\d3\b\i.java` | фабрика драйверов USB-UART |
| `app\com\e39\ak\e39ibus\app\r1\c.java` | `FaultMemory` — память ошибок |
