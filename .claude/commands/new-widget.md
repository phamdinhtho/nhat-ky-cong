# /new-widget — Tạo Widget mới

Tạo widget `$ARGUMENTS` theo đúng convention của project.

---

## Bước 1 — Chọn loại widget

| Tình huống | Widget type |
|---|---|
| Không cần state, không cần provider | `StatelessWidget` |
| Cần đọc provider, không cần local state | `ConsumerWidget` |
| Cần đọc provider + local state (controller, animation) | `ConsumerStatefulWidget` |
| Dùng flutter_hooks + riverpod | `HookConsumerWidget` |

**Không bao giờ** dùng `StatefulWidget` thuần cho business state — dùng Riverpod Notifier.

---

## Bước 2 — Templates

### StatelessWidget
```dart
import 'package:flutter/material.dart';

class <Widget>Widget extends StatelessWidget {
  const <Widget>Widget({
    super.key,
    required this.<param>,
  });

  final <Type> <param>;

  @override
  Widget build(BuildContext context) {
    return <impl>;
  }
}
```

### ConsumerWidget (chỉ đọc provider)
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class <Widget>Widget extends ConsumerWidget {
  const <Widget>Widget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(someProvider);
    return <impl>;
  }
}
```

### ConsumerStatefulWidget (provider + local state)
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class <Widget>Widget extends ConsumerStatefulWidget {
  const <Widget>Widget({super.key});

  @override
  ConsumerState<<Widget>Widget> createState() => _<Widget>WidgetState();
}

class _<Widget>WidgetState extends ConsumerState<<Widget>Widget> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose(); // LUÔN dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(someProvider);
    return <impl>;
  }
}
```

---

## Bước 3 — Widget test

Tạo `test/shared/widgets/<widget>_widget_test.dart` (hoặc `test/features/<feature>/widgets/`):

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nhatky_cong/shared/widgets/<widget>_widget.dart';

void main() {
  group('<Widget>Widget', () {
    testWidgets('renders correctly', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: Scaffold(body: <Widget>Widget()),
          ),
        ),
      );

      expect(find.byType(<Widget>Widget), findsOneWidget);
    });

    testWidgets('shows correct content', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: <Widget>Widget(param: 'value'),
            ),
          ),
        ),
      );

      expect(find.text('value'), findsOneWidget);
    });
  });
}
```

---

## Bước 4 — Golden test (nếu project dùng golden)

```dart
import 'package:golden_toolkit/golden_toolkit.dart';

void main() {
  group('<Widget>Widget golden', () {
    testGoldens('renders correctly on all devices', (tester) async {
      await loadAppFonts();
      final builder = DeviceBuilder()
        ..overrideDevicesForAllScenarios(devices: [
          Device.phone,
          Device.iphone11,
          Device.tabletPortrait,
        ])
        ..addScenario(
          widget: const <Widget>Widget(),
          name: 'default state',
        );

      await tester.pumpDeviceBuilder(builder);
      await screenMatchesGolden(tester, '<widget>_widget');
    });
  });
}
```

---

## Bước 5 — Checklist accessibility

- [ ] Có `Semantics` label cho widget không phải text thuần
- [ ] `Icon` có `semanticLabel`: `Icon(Icons.close, semanticLabel: 'Đóng')`
- [ ] `Image` có `semanticLabel`: `Image.asset(..., semanticLabel: 'Mô tả ảnh')`
- [ ] `GestureDetector` / `InkWell` có `onLongPress` nếu là action quan trọng
- [ ] Tap target tối thiểu **48×48 dp** (bọc `SizedBox` hoặc dùng `IconButton` với `constraints`)
- [ ] Text color contrast đủ với background (WCAG AA: ≥4.5:1)
- [ ] Widget không hardcode color — lấy từ `Theme.of(context).colorScheme`
- [ ] `const` constructor ở mọi nơi có thể

---

## Vị trí file

| Loại widget | Vị trí |
|---|---|
| Dùng chung nhiều feature | `lib/shared/widgets/<widget>_widget.dart` |
| Chỉ dùng trong 1 feature | `lib/features/<feature>/presentation/widgets/` |
