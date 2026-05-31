import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kamera App',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ImagePicker _picker = ImagePicker();

  XFile? imageFile;

  Future<void> ambilFoto() async {
    final XFile? foto = await _picker.pickImage(
      source: ImageSource.camera,
    );

    if (foto != null) {
      setState(() {
        imageFile = foto;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi Kamera'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            imageFile == null
                ? Container(
                    width: 300,
                    height: 300,
                    color: Colors.grey[300],
                    child: const Center(
                      child: Text('Belum ada foto'),
                    ),
                  )
                : SizedBox(
                    width: 300,
                    height: 300,
                    child: kIsWeb
                        ? Image.network(
                            imageFile!.path,
                            fit: BoxFit.cover,
                          )
                        : Image.file(
                            File(imageFile!.path),
                            fit: BoxFit.cover,
                          ),
                  ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: ambilFoto,
              child: const Text('Ambil Foto'),
            ),
          ],
        ),
      ),
    );
  }
}