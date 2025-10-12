import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:myapp/src/shared/models/player_model.dart';
import 'package:provider/provider.dart';
import 'package:myapp/src/features/players/player_provider.dart';

class AddEditPlayerScreen extends StatefulWidget {
  final Player? player;

  const AddEditPlayerScreen({super.key, this.player});

  @override
  AddEditPlayerScreenState createState() => AddEditPlayerScreenState();
}

class AddEditPlayerScreenState extends State<AddEditPlayerScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  int? _jerseyNumber;
  String? _position;
  File? _photo;
  int _skillLevel = 3;
  bool _isHousePlayer = false;

  @override
  void initState() {
    super.initState();
    if (widget.player != null) {
      _name = widget.player!.name;
      _jerseyNumber = widget.player!.jerseyNumber;
      _position = widget.player!.position;
      _photo = widget.player!.photoPath != null ? File(widget.player!.photoPath!) : null;
      _skillLevel = widget.player!.skillLevel!;
      _isHousePlayer = widget.player!.isHousePlayer;
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await ImagePicker().pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _photo = File(pickedFile.path);
      });
    }
  }

  void _showImageSourceActionSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: <Widget>[
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Galeria'),
              onTap: () {
                _pickImage(ImageSource.gallery);
                Navigator.of(context).pop();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text('Câmera'),
              onTap: () {
                _pickImage(ImageSource.camera);
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _savePlayer() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final player = Player(
        id: widget.player?.id,
        name: _name,
        jerseyNumber: _jerseyNumber,
        position: _position,
        photoPath: _photo?.path,
        skillLevel: _skillLevel,
        isHousePlayer: _isHousePlayer,
      );
      final playerProvider = Provider.of<PlayerProvider>(context, listen: false);
      if (widget.player == null) {
        playerProvider.addPlayer(player);
      } else {
        playerProvider.updatePlayer(player);
      }
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.player == null ? 'Adicionar Jogador' : 'Editar Jogador'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              GestureDetector(
                onTap: _showImageSourceActionSheet,
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: _photo != null ? FileImage(_photo!) : null,
                  child: _photo == null ? const Icon(Icons.camera_alt, size: 50) : null,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(labelText: 'Nome'),
                validator: (value) => value!.isEmpty ? 'O nome é obrigatório' : null,
                onSaved: (value) => _name = value!,
              ),
              TextFormField(
                initialValue: _jerseyNumber?.toString(),
                decoration: const InputDecoration(labelText: 'Número da Camisa'),
                keyboardType: TextInputType.number,
                onSaved: (value) => _jerseyNumber = int.tryParse(value!),
              ),
              TextFormField(
                initialValue: _position,
                decoration: const InputDecoration(labelText: 'Posição'),
                onSaved: (value) => _position = value,
              ),
              const SizedBox(height: 16),
              Text('Nível de Habilidade: $_skillLevel'),
              Slider(
                value: _skillLevel.toDouble(),
                min: 1,
                max: 5,
                divisions: 4,
                label: _skillLevel.toString(),
                onChanged: (value) {
                  setState(() {
                    _skillLevel = value.toInt();
                  });
                },
              ),
              SwitchListTile(
                title: const Text('Jogador da Casa'),
                value: _isHousePlayer,
                onChanged: (value) {
                  setState(() {
                    _isHousePlayer = value;
                  });
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _savePlayer,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
