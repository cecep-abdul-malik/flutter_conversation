import 'message.dart';

/// Kontrak "otak" percakapan. UI hanya bergantung pada interface ini,
/// jadi LoremChatService bisa diganti service API sungguhan nanti.
abstract class ChatService {
  /// Mengembalikan balasan asisten sebagai aliran potongan teks (delta).
  /// Controller cukup menambahkan tiap potongan ke pesan yang sedang dibuat.
  /// Membatalkan subscription = tombol "stop generate".
  Stream<String> reply(List<Message> history);
}
