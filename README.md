# 🎰 Учебное приложение. Слот-машина

Простое Flutter-приложение — симулятор казино. Крути барабаны, собирай одинаковые символы и выигрывай монеты!

## 📱 Скриншоты

<table>
  <tr>
    <td align="center"><b>Главный экран</b></td>
    <td align="center"><b>Победа</b></td>
    <td align="center"><b>Монеты закончились</b></td>
  </tr>
  <tr>
    <td><img src="img/mainpic.png" width="250"/></td>
    <td><img src="img/winpic.png" width="250"/></td>
    <td><img src="img/losepic.png" width="250"/></td>
  </tr>
</table>

## 🎮 Как играть

- Нажмите **КРУТИТЬ** чтобы запустить барабаны
- Три одинаковых символа — победа (+3 монеты)
- Три семёрки — джекпот (+10 монет)
- Разные символы — проигрыш (-1 монета)
- Начните заново кнопкой **Начать заново**

## 🚀 Запуск проекта

**Требования:** Flutter 3.x, Dart 3.x

```bash
# Клонировать репозиторий
git clone https://github.com/MorastGit/flutter_lab9

# Перейти в папку
cd название_репозитория

# Установить зависимости
flutter pub get

# Запустить в Chrome
flutter run -d chrome
```

## 📦 Установка на Android

Скачайте готовый APK:
[app-release.apk](build/app/outputs/flutter-apk/app-release.apk)

## 🛠 Технологии

- Flutter
- Dart
- Платформы: Web, Android
- Пакеты: `audioplayers` (звук), `flutter_launcher_icons` (иконка)

## 🧠 Что изучено

- `StatefulWidget` и управление состоянием через `setState()`
- Работа с локальными изображениями через `Image.asset()`
- Генерация случайных чисел через `dart:math`
- Анимация через `async/await` и асинхронное обновление UI
- Работа со звуком и генерация иконок

## Автор
Козубенко Елена - группа ИСП-241
Лабораторная работа №10