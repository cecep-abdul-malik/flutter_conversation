import 'package:material_ui/material_ui.dart';

class Composer extends StatefulWidget {
  const Composer({super.key, required this.onSend});

  final Future<bool> Function(String text) onSend;

  @override
  State<Composer> createState() => _ComposerState();
}

class _ComposerState extends State<Composer> {
  final _textEditingController = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final text = _textEditingController.text.trim();
    if (text.isEmpty || _sending) return;

    setState(() => _sending = true);
    final ok = await widget.onSend(text);
    if (!mounted) return;
    if (ok) _textEditingController.clear();
    setState(() => _sending = false);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: TextField(controller: _textEditingController)),
        ValueListenableBuilder(
          valueListenable: _textEditingController,
          builder: (_, value, _) => IconButton(
            onPressed: _sending || value.text.trim().isEmpty ? null : _submit,
            icon: _sending
                ? const CircularProgressIndicator()
                : const Icon(Icons.send),
          ),
        ),
      ],
    );
  }
}
