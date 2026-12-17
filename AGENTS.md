# AGENTS.md

Panduan untuk agen AI dan kontributor yang bekerja di proyek ini.

## Ringkasan proyek

Aplikasi percakapan Flutter yang meniru tampilan dan alur aplikasi Claude.
Balasan asisten **bukan dari AI**: teksnya lorem ipsum yang di-stream kata demi
kata supaya terasa seperti sedang mengetik. Arsitektur sengaja dirancang agar
`LoremChatService` dapat diganti service API sungguhan tanpa mengubah UI.

## Tech stack

- Flutter / Dart
- State management: `flutter_riverpod`
- Navigasi: `go_router`
- UI Material: `material_ui` (pengganti `package:flutter/material.dart`)
- Render markdown: `flutter_markdown`
- Penyimpanan lokal (rencana, langkah 6): `drift`, `drift_flutter`, plus
  `drift_dev` dan `build_runner` di dev dependencies

## Struktur proyek

```
lib/
├── main.dart
├── app.dart                      # MaterialApp, tema, router
├── core/
│   ├── theme/                    # warna, tipografi, spacing
│   ├── router/                   # go_router
│   └── utils/
├── features/
│   ├── chat/
│   │   ├── data/                 # lorem_chat_service, chat_repository_impl
│   │   ├── domain/               # message, conversation, chat_service
│   │   └── presentation/         # chat_screen, chat_notifier, widgets/
│   └── conversations/
│       └── presentation/         # daftar percakapan (drawer)
└── shared/
    └── widgets/
test/                             # mencerminkan struktur lib/
integration_test/                 # tes yang berjalan di perangkat/emulator
```

## Arsitektur

Tiga lapisan per fitur: `presentation → domain ← data`.

- **domain**: Dart murni. Model (`Message`, `Conversation`) dan kontrak
  (`ChatService`, nanti `ChatRepository`). Tidak boleh meng-import Flutter,
  drift, atau paket HTTP.
- **data**: implementasi kontrak domain (`LoremChatService`, nanti drift DAO
  dan `ChatRepositoryImpl`).
- **presentation**: layar, widget, dan notifier Riverpod. Boleh bergantung
  pada domain, **tidak boleh meng-import langsung dari `data/`**. Implementasi
  disambungkan lewat provider.

### Kontrak `ChatService`

```dart
abstract class ChatService {
  Stream<String> reply(List<Message> history);
}
```

- Stream mengeluarkan **delta** (potongan teks), bukan teks utuh.
- Membatalkan `StreamSubscription` = tombol "stop generate".
- Jangan mengubah signature ini tanpa diskusi; UI dan notifier bergantung
  padanya.

### Repository

`ChatRepository` (interface di `domain/`, implementasi di `data/`) diperkenalkan
bersamaan dengan drift. Sebelum itu, notifier menyimpan pesan di memori dan
memanggil `ChatService` langsung. Rencana dua implementasi:
`InMemoryChatRepository` (pengembangan dan tes) dan `DriftChatRepository`.

### Alur kirim pesan

1. `Composer` memanggil `ChatNotifier.send(text)`.
2. Notifier menambahkan `Message` role `user`, lalu `Message` kosong role
   `assistant`.
3. Notifier mendengarkan `chatService.reply(history)`.
4. Tiap delta ditambahkan ke pesan asisten via `copyWith(text: ...)`, state
   berubah, UI menggambar ulang.
5. Stream selesai = generate selesai; stop = cancel subscription.

## Konvensi kode

- Import widget Material dari `package:material_ui/material_ui.dart`. Jangan
  memakai `package:flutter/material.dart`; sudah deprecated sejak Flutter 3.47.
- Model **immutable**: `const` constructor, field `final`, sediakan `copyWith`.
- Nama file `snake_case`; satu kelas publik utama per file.
- Tidak ada logika bisnis di widget; taruh di notifier.
- Pakai `const` sedapat mungkin.
- Identifier dalam bahasa Inggris; komentar boleh dalam bahasa Indonesia.
- Jangan menulis ke database di setiap delta streaming. Simpan teks lengkap
  setelah stream selesai.

## Perintah

```
flutter pub get                  # pasang dependency
dart format .                    # format kode
flutter analyze                  # harus bersih tanpa warning
flutter test                     # jalankan semua tes
flutter run                      # jalankan app
dart run build_runner build --delete-conflicting-outputs   # setelah drift ditambahkan
```

## Testing

- File tes mengikuti struktur `lib/` dan berakhiran `_test.dart`, misalnya
  `test/features/chat/data/lorem_chat_service_test.dart`.
- Import tes memakai `package:flutter_conversation/...`, bukan path relatif.
- Service dan notifier dites tanpa UI. Untuk `LoremChatService`, set
  `minDelay` dan `maxDelay` ke `Duration.zero` agar tes cepat.
- Tes widget tetap di `test/`; tes integrasi di `integration_test/`.
- Setiap perubahan logika di domain, data, atau notifier disertai tes.

## Status dan rencana

- [x] 1. Buat proyek dan pasang paket
- [x] 2. Domain dan service palsu: `Message`, `Conversation`, `ChatService`,
      `LoremChatService` (+ tes)
- [x] 3. `ChatScreen` dengan data di memori (`ChatNotifier`, `MessageList`,
      `MessageBubble`, `Composer`)
- [ ] 4. Poles tampilan ala Claude: tema, auto-scroll, indikator mengetik,
      markdown
- [ ] 5. Daftar percakapan dan navigasi `go_router`
- [ ] 6. Penyimpanan drift dan `ChatRepository`
- [ ] 7. Opsional: regenerate, salin pesan, judul otomatis, dark mode
      (tombol stop generate sudah ada di `Composer`)

## Yang perlu dihindari

- Jangan meng-hardcode API key atau rahasia apa pun di repo.
- Jangan menambah dependency tanpa alasan yang jelas.
- Jangan mengubah UI saat hanya mengganti sumber data; perubahan sumber data
  harus berhenti di lapisan `data` dan provider.
- Jangan menaruh implementasi konkret di `domain/`.
