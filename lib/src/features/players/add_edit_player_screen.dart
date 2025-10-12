import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:myapp/src/shared/models/player_model.dart';

class AddEditPlayerScreen extends StatefulWidget {
  final Player? player;

  const AddEditPlayerScreen({super.key, this.player});

  @override
  AddEditPlayerScreenState createState() => AddEditPlayerScreenState();
}

class AddEditPlayerScreenState extends State<AddEditPlayerScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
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
      _skillLevel = widget.player!.skillLevel!;
      _isHousePlayer = widget.player!.isHousePlayer;
      if (widget.player!.photoPath != null) {
        _photo = File(widget.player!.photoPath!);
      }
    }
  }

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _photo = File(pickedFile.path);
      });
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final newPlayer = Player(
        id: widget.player?.id,
        name: _name,
        jerseyNumber: _jerseyNumber,
        position: _position,
        photoPath: _photo?.path,
        skillLevel: _skillLevel,
        isHousePlayer: _isHousePlayer,
      );
      Navigator.of(context).pop(newPlayer);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.player == null ? 'Adicionar Jogador' : 'Editar Jogador'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _submit,
          )
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            Center(
              child: GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: _photo != null ? FileImage(_photo!) : null,
                  child: _photo == null
                      ? const Icon(Icons.camera_alt, size: 50)
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              initialValue: _name,
              decoration: const InputDecoration(labelText: 'Nome'),
              validator: (value) =>
                  value!.isEmpty ? 'Por favor, insira um nome' : null,
              onSaved: (value) => _name = value!,
            ),
            TextFormField(
              initialValue: _jerseyNumber?.toString(),
              decoration: const InputDecoration(labelText: 'Número da Camisa'),
              keyboardType: TextInputType.number,
              onSaved: (value) =>
                  _jerseyNumber = value!.isEmpty ? null : int.parse(value),
            ),
            TextFormField(
              initialValue: _position,
              decoration: const InputDecoration(labelText: 'Posição'),
              onSaved: (value) => _position = value,
            ),
            const SizedBox(height: 16),
            const Text('Nível de Habilidade'),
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
          ],
        ),
      ),
    );
  }
}
