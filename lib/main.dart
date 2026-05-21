import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SpeechPage(),
    );
  }
}

class SpeechPage extends StatefulWidget {
  const SpeechPage({super.key});

  @override
  State<SpeechPage> createState() => _SpeechPageState();
}

class _SpeechPageState extends State<SpeechPage> {
  late stt.SpeechToText _speech;
  late TextEditingController _textController;
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    _textController = TextEditingController();
  }

  /// Reinicia a escuta sempre que o Android parar sozinho
  void _startListening() {
    _speech.listen(
      localeId: "pt_BR",
      partialResults: true,
      listenFor: const Duration(minutes: 5),
      pauseFor: const Duration(seconds: 30),
      onResult: (result) {
        setState(() {
          _textController.text = result.recognizedWords;
          _textController.selection = TextSelection.fromPosition(
            TextPosition(offset: _textController.text.length),
          );
        });
      },
    );
  }

  Future<void> _listen() async {
    // 1. Verifica permissão
    var status = await Permission.microphone.status;

    if (!status.isGranted) {
      status = await Permission.microphone.request();
      if (!status.isGranted) {
        return;
      }
    }

    // 2. Inicia ou para
    if (!_isListening) {
      bool available = await _speech.initialize(
        onStatus: (status) {
          if (_isListening && (status == "done" || status == "notListening")) {
            Future.delayed(const Duration(milliseconds: 300), () {
              if (_isListening) _startListening();
            });
          }
        },
        onError: (error) {
          // print("ERROR: $error");
        },
      );

      if (available) {
        setState(() => _isListening = true);
        _startListening();
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }

  @override
  void dispose() {
    _speech.stop();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Fala Comigo")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              maxLines: 6,
              controller: _textController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Transcrição",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _listen,
              child: Text(_isListening ? "Parar" : "Falar"),
            ),
          ],
        ),
      ),
    );
  }
}
