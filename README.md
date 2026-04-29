# Page Indicator

A highly customizable and lightweight **Flutter page indicator** package that supports multiple styles, animations, and seamless integration with `PageController`.

---

## ✨ Features

* ✅ Dot & Worm indicator styles
* 🎞 Smooth animations
* 🎯 PageController integration (auto sync)
* 👆 Clickable indicators (navigate pages)
* ↔️ Horizontal & Vertical support
* 🎨 Custom colors, spacing & duration
* 🧱 Clean & modular architecture
* ⚡ Lightweight & performance-friendly

---

## 📸 Preview



https://github.com/user-attachments/assets/ddb7e461-185f-447c-8bac-ea640f620a0c


---

## 🚀 Getting Started

### Installation (Local Path)

Add dependency in your `pubspec.yaml`:

```yaml
dependencies:
  page_indicator:
    path: ../
```
### 🔄 After Adding Dependency

```bash
flutter pub get
```
---

## 🧩 Usage

### 1. Create PageController

```dart
final PageController pageController = PageController();
```

---

### 2. Use with PageView

```dart
PageView(
  controller: pageController,
  children: [
    Container(color: Colors.red),
    Container(color: Colors.green),
    Container(color: Colors.blue),
  ],
)
```

---

### 3. Add PageIndicator

```dart
PageIndicator(
  controller: pageController,
  itemCount: 3,
  type: IndicatorType.worm,
  axis: Axis.horizontal,
  activeColor: Colors.blue,
  inactiveColor: Colors.grey,
  spacing: 6,
  duration: Duration(milliseconds: 300),
  onDotClicked: (index) {},
)
```

---

## ⚙️ Parameters

| Parameter     | Type           | Default    | Description                  |
| ------------- | -------------- | ---------- | ---------------------------- |
| controller    | PageController | required   | Controls and syncs page view |
| itemCount     | int            | required   | Total number of pages        |
| type          | IndicatorType  | dot        | Indicator style (dot / worm) |
| axis          | Axis           | horizontal | Layout direction             |
| activeColor   | Color          | blue       | Active indicator color       |
| inactiveColor | Color          | grey       | Inactive indicator color     |
| spacing       | double         | 6          | Space between indicators     |
| duration      | Duration       | 300ms      | Animation duration           |
| onDotClicked  | Function(int)? | null       | Callback on indicator tap    |

---

## 🎯 Indicator Types

```dart
IndicatorType.dot
IndicatorType.worm
```

---

## ⚠️ Important Notes

* Use the **same PageController** for both `PageView` and `PageIndicator`
* Make sure `itemCount` matches number of pages
* Dispose controller properly

---

## 🏗️ Architecture

```
lib/
 ├── page_indicator.dart
 └── src/
     ├── page_indicator.dart
     ├── indicator_type.dart
     ├── dot_indicator.dart
     ├── worm_indicator.dart
     └── indicator_utils.dart
```
---

## 📄 License

MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

