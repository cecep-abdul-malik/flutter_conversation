import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_conversation/app.dart';
import 'package:flutter_conversation/features/chat/chat_providers.dart';
import 'package:flutter_conversation/features/chat/domain/chat_service.dart';
import 'package:flutter_conversation/features/chat/domain/message.dart';

/// Balasan tetap dan singkat supaya tes deterministik.
class _FixedChatService implements ChatService {
  @override
  Stream<String> reply(List<Message> history) =>
      Stream.value('Balasan singkat');
}

Widget _app() => ProviderScope(
      overrides: [chatServiceProvider.overrideWithValue(_FixedChatService())],
      child: const App(),
    );

void main() {
  testWidgets('mengirim pesan menampilkan pesan pengguna dan balasan',
      (tester) async {
    await tester.pumpWidget(_app());
    expect(find.text('Mulai percakapan'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Halo');
    await tester.pump();
    await tester.tap(find.byIcon(Icons.arrow_upward));
    await tester.pumpAndSettle();

    expect(find.text('Halo'), findsOneWidget);
    expect(find.text('Balasan singkat'), findsOneWidget);
    expect(find.text('Mulai percakapan'), findsNothing);
  });

  testWidgets('tombol kirim nonaktif saat input kosong', (tester) async {
    await tester.pumpWidget(_app());

    final button = tester.widget<IconButton>(
      find.widgetWithIcon(IconButton, Icons.arrow_upward),
    );
    expect(button.onPressed, isNull);
  });
}
