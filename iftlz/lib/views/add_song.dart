import 'dart:io';
import 'package:Iftlz/connection/add_song_api.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class AddSongPage extends StatefulWidget {
  const AddSongPage({super.key});

  @override
  AddSongPageState createState() => AddSongPageState();
}

class AddSongPageState extends State<AddSongPage> {
  File? selectedFile;
  final TextEditingController titleController = TextEditingController();
  final TextEditingController artistController = TextEditingController();

  bool isLoading = false;

  Future<void> pickAudioFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp3'],
    );

    if (result != null && result.files.single.path != null) {
      setState(() {
        selectedFile = File(result.files.single.path!);
      });
    }
  }

  Future<void> handleAddSong() async {
    if (selectedFile == null || titleController.text.isEmpty || artistController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir tous les champs et choisir un fichier.')),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final service = AddSongService();
      final response = await service.addSong(
        selectedFile!,
        titleController.text,
        artistController.text,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Chanson ajoutée avec succès.')),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de l\'ajout du son')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFBA3D2C), Color(0xFFFF9944)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(height: 20),

                  const Center(
                    child: Text(
                      'Ajouter une musique',
                      style: TextStyle(fontSize: 24, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 40),

                  const Text(
                    'Ajouter le fichier audio :',
                    style: TextStyle(fontSize: 16, color: Colors.white, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 10),

                  GestureDetector(
                    onTap: pickAudioFile,
                    child: Container(
                      width: double.infinity,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [BoxShadow(color: Colors.black, blurRadius: 6, offset: Offset(0, 3))],
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.upload, color: Colors.black54, size: 30),
                            const SizedBox(width: 10),
                            Text(
                              selectedFile != null ? 'Fichier sélectionné' : 'Sélectionner un fichier',
                              style: const TextStyle(color: Colors.black54),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                  const Text(
                    'Informations :',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontStyle: FontStyle.italic,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  const SizedBox(height: 10),

                  _buildTextField('Titre', controller: titleController),
                  const SizedBox(height: 15),
                  _buildTextField('Artiste', controller: artistController),

                  const SizedBox(height: 40),

                  Center(
                    child: ElevatedButton(
                      onPressed: isLoading ? null : handleAddSong,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFBA3D2C),
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        elevation: 5,
                      ),
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('Ajouter', style: TextStyle(fontSize: 18, color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, {required TextEditingController controller}) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
